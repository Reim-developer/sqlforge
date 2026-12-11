//! Schema derivation: build a `Schema` from DDL statements.
//!
//! Statements apply in order: CREATE TABLE/VIEW add tables,
//! ALTER TABLE mutates them, DROP removes them. Validation
//! is shared with the checker (check.zig): a statement that
//! fails validation contributes diagnostics and derivation
//! fails. Non-DDL statements are ignored with an unchecked
//! note (transaction control is a silent no-op).

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const errors = @import("diag");
const mem = @import("mem");
const lexer = @import("lex");
const parser_mod = @import("parser");
const parse_dialect = @import("dialect");
const interner_mod = @import("interner");
const model = @import("model.zig");
const check_mod = @import("check.zig");

const Schema = model.Schema;
const Table = model.Table;
const Column = model.Column;
const Report = model.Report;
const Dialect = model.Dialect;
const Diagnostic = model.Diagnostic;
const Unchecked = model.Unchecked;

pub const DeriveError = error{ OutOfMemory, DeriveFailed, NotImplemented };

/// Derive a schema from DDL text under `dialect`. The
/// schema owns an arena; call `deinit`.
pub fn fromDdl(alloc: std.mem.Allocator, ddl: []const u8, dialect: Dialect) DeriveError!Schema {
    var report: Report = emptyReport();
    defer report.deinit();
    return fromDdlWithDiagnostic(alloc, ddl, dialect, &report);
}

fn emptyReport() Report {
    return .{
        .status = .failed,
        .diagnostics = &.{},
        .unchecked = &.{},
        .result_columns = &.{},
        .statement_kind = .ddl,
        .arena = null,
    };
}

/// Like `fromDdl`, filling `out_report` with the collected
/// diagnostics and unchecked notes (on success and on
/// failure). Arena ownership: on success the schema owns
/// the arena and the report borrows from it (valid until
/// the schema is deinitialized; `report.deinit` is then a
/// no-op for the arena). On `DeriveFailed` the report owns
/// the arena; call `deinit` on it. On `OutOfMemory` the
/// report is left as an empty failed report.
pub fn fromDdlWithDiagnostic(
    alloc: std.mem.Allocator,
    ddl: []const u8,
    dialect: Dialect,
    out_report: *Report,
) DeriveError!Schema {
    out_report.* = emptyReport();
    if (dialect.mode == .postgres) return error.NotImplemented;
    const arena = try alloc.create(std.heap.ArenaAllocator);
    arena.* = std.heap.ArenaAllocator.init(alloc);
    const a = arena.allocator();

    var parse_diag: errors.Diagnostic = undefined;
    var parsed = parseAll(a, ddl, dialect.mode, &parse_diag) catch |err| switch (err) {
        error.OutOfMemory => {
            arena.deinit();
            alloc.destroy(arena);
            return error.OutOfMemory;
        },
        error.ParseError => {
            const lc = span_mod.lineCol(ddl, parse_diag.span.start);
            const message = std.fmt.allocPrint(a, "parse error at {d}:{d}: {s}", .{
                lc.line, lc.col, diagText(parse_diag.kind),
            }) catch {
                arena.deinit();
                alloc.destroy(arena);
                return error.OutOfMemory;
            };
            var diags: mem.SmallVector(Diagnostic, 1) = .{};
            diags.append(a, .{ .span = parse_diag.span, .kind = .parse_error, .message = message }) catch {
                arena.deinit();
                alloc.destroy(arena);
                return error.OutOfMemory;
            };
            out_report.* = .{
                .status = .failed,
                .diagnostics = mem.finishSlice(a, Diagnostic, diags.constItems()) catch {
                    arena.deinit();
                    alloc.destroy(arena);
                    return error.OutOfMemory;
                },
                .unchecked = &.{},
                .result_columns = &.{},
                .statement_kind = .ddl,
                .arena = arena,
            };
            return error.DeriveFailed;
        },
    };
    defer parsed.deinit();
    return deriveInto(
        interner_mod.Interner,
        arena,
        &parsed.interner,
        ddl,
        parsed.statements,
        dialect,
        out_report,
    );
}

/// Derive a schema from already-parsed statements. Names
/// resolve through `interner`; spans index into `source`.
pub fn fromParsed(
    alloc: std.mem.Allocator,
    interner: *const interner_mod.Interner,
    source: []const u8,
    statements: []const ast.Statement,
    dialect: Dialect,
) DeriveError!Schema {
    var report: Report = emptyReport();
    defer report.deinit();
    return fromParsedWithDiagnostic(alloc, interner, source, statements, dialect, &report);
}

/// Like `fromParsed`, filling `out_report` with the
/// collected diagnostics and unchecked notes. Arena
/// ownership matches `fromDdlWithDiagnostic`.
pub fn fromParsedWithDiagnostic(
    alloc: std.mem.Allocator,
    interner: *const interner_mod.Interner,
    source: []const u8,
    statements: []const ast.Statement,
    dialect: Dialect,
    out_report: *Report,
) DeriveError!Schema {
    out_report.* = emptyReport();
    const arena = try alloc.create(std.heap.ArenaAllocator);
    arena.* = std.heap.ArenaAllocator.init(alloc);
    return deriveInto(interner_mod.Interner, arena, interner, source, statements, dialect, out_report);
}

fn deriveInto(
    comptime InternerT: type,
    arena: *std.heap.ArenaAllocator,
    interner: *const InternerT,
    source: []const u8,
    statements: []const ast.Statement,
    dialect: Dialect,
    out_report: *Report,
) DeriveError!Schema {
    const a = arena.allocator();
    const outcome = deriveCore(InternerT, a, interner, source, statements, dialect) catch |err| {
        arena.deinit();
        arena.child_allocator.destroy(arena);
        return err;
    };
    const failed = outcome.diagnostics.len > 0;
    out_report.* = .{
        .status = if (failed)
            .failed
        else if (outcome.unchecked.len > 0)
            .ok_with_unchecked
        else
            .ok,
        .diagnostics = @constCast(outcome.diagnostics),
        .unchecked = @constCast(outcome.unchecked),
        .result_columns = &.{},
        .statement_kind = .ddl,
        // Exactly one owner: the report on failure, the
        // schema on success.
        .arena = if (failed) arena else null,
    };
    if (failed) return error.DeriveFailed;
    return .{
        .tables = outcome.tables,
        .dialect = dialect,
        .indexes = outcome.indexes,
        .triggers = outcome.triggers,
        .arena = arena,
    };
}

/// The outcome of a derivation run: the tables built so far
/// plus collected diagnostics and unchecked notes. Strings
/// are deep-copied into `alloc` memory, so the result does
/// not borrow from the parse.
pub const DeriveOutcome = struct {
    tables: []const Table,
    indexes: []const model.Index = &.{},
    triggers: []const model.Trigger = &.{},
    diagnostics: []const Diagnostic,
    unchecked: []const Unchecked,
};

/// The shared derivation core, generic over the interner
/// implementation for the comptime layer.
fn remapIdentity(alloc: std.mem.Allocator, refs: []const []const u8, from: []const u8, to: []const u8) DeriveError![]const []const u8 {
    var out: mem.SmallVector([]const u8, 4) = .{};
    for (refs) |ref| {
        try out.append(alloc, if (std.mem.eql(u8, ref, from)) to else ref);
    }
    return mem.finishSlice(alloc, []const u8, out.constItems());
}

fn remapIdentityPrefix(alloc: std.mem.Allocator, refs: []const []const u8, from: []const u8, to: []const u8) DeriveError![]const []const u8 {
    var out: mem.SmallVector([]const u8, 4) = .{};
    for (refs) |ref| {
        if (std.mem.startsWith(u8, ref, from)) {
            try out.append(alloc, try std.fmt.allocPrint(alloc, "{s}{s}", .{ to, ref[from.len..] }));
        } else {
            try out.append(alloc, ref);
        }
    }
    return mem.finishSlice(alloc, []const u8, out.constItems());
}

/// Replace every occurrence of `from` in `text`
/// with `to` (used to follow renames inside
/// structural comparison keys, whose column
/// segments embed table and column match keys).
fn replaceAll(alloc: std.mem.Allocator, text: []const u8, from: []const u8, to: []const u8) DeriveError![]const u8 {
    if (from.len == 0 or std.mem.indexOf(u8, text, from) == null) return text;
    var out: mem.SmallVector(u8, 64) = .{};
    var rest = text;
    while (std.mem.indexOf(u8, rest, from)) |at| {
        for (rest[0..at]) |c| try out.append(alloc, c);
        for (to) |c| try out.append(alloc, c);
        rest = rest[at + from.len ..];
    }
    for (rest) |c| try out.append(alloc, c);
    return mem.finishSlice(alloc, u8, out.constItems());
}

fn dupeTexts(alloc: std.mem.Allocator, texts: []const []const u8) DeriveError![]const []const u8 {
    var out: mem.SmallVector([]const u8, 4) = .{};
    for (texts) |t| try out.append(alloc, try alloc.dupe(u8, t));
    return mem.finishSlice(alloc, []const u8, out.constItems());
}

pub fn deriveCore(
    comptime InternerT: type,
    alloc: std.mem.Allocator,
    interner: *const InternerT,
    source: []const u8,
    statements: []const ast.Statement,
    dialect: Dialect,
) DeriveError!DeriveOutcome {
    var ctx = check_mod.Ctx(InternerT).init(alloc, dialect, &.{}, interner, source, .{});
    var tables: mem.SmallVector(Table, 4) = .{};
    var indexes: mem.SmallVector(model.Index, 2) = .{};
    var triggers: mem.SmallVector(model.Trigger, 2) = .{};
    for (statements) |*stmt| {
        ctx.tables = tables.constItems();
        ctx.indexes = indexes.constItems();
        ctx.triggers = triggers.constItems();
        switch (stmt.kind) {
            .create_table => |*ct| {
                if (try ctx.deriveCreateTable(ct)) |table| {
                    try tables.append(alloc, table);
                }
            },
            .create_view => |*cv| {
                if (try ctx.deriveCreateView(cv)) |table| {
                    try tables.append(alloc, table);
                }
            },
            .create_virtual_table => |*vt| {
                if (try ctx.deriveCreateVirtualTable(vt)) |table| {
                    try tables.append(alloc, table);
                }
            },
            .create_index => |*ci| {
                const diags_before = ctx.diags.len;
                if (try ctx.checkCreateIndex(ci)) |idx| {
                    if (ctx.diags.len == diags_before) {
                        try indexes.append(alloc, idx);
                    }
                }
            },
            .create_trigger => |*ct| {
                const diags_before = ctx.diags.len;
                try ctx.checkCreateTrigger(ct);
                if (ctx.diags.len == diags_before) {
                    const name_parts = ct.name.parts.constItems();
                    const table_parts = ct.table.parts.constItems();
                    var trg: model.Trigger = .{
                        .name = ctx.nameText(name_parts[name_parts.len - 1]),
                        .key = try ctx.nameKey(name_parts[name_parts.len - 1]),
                        .table_key = try ctx.nameKey(table_parts[table_parts.len - 1]),
                        .instead_of = ct.timing == .instead_of,
                    };
                    for (ct.events.constItems()) |event| {
                        switch (event) {
                            .insert => trg.on_insert = true,
                            .update => trg.on_update = true,
                            .delete => trg.on_delete = true,
                        }
                    }
                    try triggers.append(alloc, trg);
                }
            },
            .drop => |*drop| {
                const diags_before = ctx.diags.len;
                try ctx.checkDrop(drop);
                if (ctx.diags.len == diags_before) {
                    switch (drop.kind) {
                        .index => {
                            for (drop.names.constItems()) |qn| {
                                const parts = qn.parts.constItems();
                                const key = try ctx.nameKey(parts[parts.len - 1]);
                                var kept: mem.SmallVector(model.Index, 2) = .{};
                                for (indexes.constItems()) |idx| {
                                    if (!std.mem.eql(u8, idx.key, key)) try kept.append(alloc, idx);
                                }
                                indexes = kept;
                            }
                        },
                        .trigger => {
                            for (drop.names.constItems()) |qn| {
                                const parts = qn.parts.constItems();
                                const key = try ctx.nameKey(parts[parts.len - 1]);
                                var kept: mem.SmallVector(model.Trigger, 2) = .{};
                                for (triggers.constItems()) |trg| {
                                    if (!std.mem.eql(u8, trg.key, key)) try kept.append(alloc, trg);
                                }
                                triggers = kept;
                            }
                        },
                        else => {},
                    }
                }
                if (drop.kind == .table or drop.kind == .view) {
                    for (drop.names.constItems()) |qn| {
                        const parts = qn.parts.constItems();
                        const key = try ctx.nameKey(parts[parts.len - 1]);
                        const drop_temp = parts.len == 2 and std.mem.eql(u8, try ctx.nameKey(parts[0]), "temp");
                        var kept: mem.SmallVector(Table, 4) = .{};
                        for (tables.constItems()) |t| {
                            const matches = std.mem.eql(u8, t.key, key) and (parts.len != 2 or t.temp == drop_temp);
                            const kind_matches = (drop.kind == .table and !t.is_view) or
                                (drop.kind == .view and t.is_view);
                            if (!(matches and kind_matches)) {
                                try kept.append(alloc, t);
                            }
                        }
                        tables = kept;
                        var kept_indexes: mem.SmallVector(model.Index, 2) = .{};
                        for (indexes.constItems()) |idx| {
                            if (!std.mem.eql(u8, idx.table_key, key)) try kept_indexes.append(alloc, idx);
                        }
                        indexes = kept_indexes;
                        var kept_triggers: mem.SmallVector(model.Trigger, 2) = .{};
                        for (triggers.constItems()) |trg| {
                            if (!std.mem.eql(u8, trg.table_key, key)) try kept_triggers.append(alloc, trg);
                        }
                        triggers = kept_triggers;
                    }
                }
            },
            .alter_table => |*alter| {
                const parts = alter.name.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                if (try ctx.applyAlter(alter)) |mutated| {
                    for (tables.items()) |*t| {
                        if (!std.mem.eql(u8, t.key, key)) continue;
                        // Remap renamed columns and the
                        // table key in modeled indexes and
                        // triggers.
                        const old_cols = t.columns;
                        t.* = mutated;
                        if (!std.mem.eql(u8, mutated.key, key)) {
                            const old_prefix = try std.fmt.allocPrint(alloc, "C{d}:{s}", .{ key.len, key });
                            const new_prefix = try std.fmt.allocPrint(alloc, "C{d}:{s}", .{ mutated.key.len, mutated.key });
                            for (indexes.items()) |*idx| {
                                if (std.mem.eql(u8, idx.table_key, key)) {
                                    idx.table_key = mutated.key;
                                    idx.where_key = try replaceAll(alloc, idx.where_key, old_prefix, new_prefix);
                                    var keys: mem.SmallVector([]const u8, 4) = .{};
                                    for (idx.expr_keys) |ek| {
                                        try keys.append(alloc, try replaceAll(alloc, ek, old_prefix, new_prefix));
                                    }
                                    idx.expr_keys = try mem.finishSlice(alloc, []const u8, keys.constItems());
                                }
                            }
                            for (triggers.items()) |*trg| {
                                if (std.mem.eql(u8, trg.table_key, key)) trg.table_key = mutated.key;
                            }
                        }
                        if (old_cols.len == mutated.columns.len) {
                            for (old_cols, mutated.columns) |old_c, new_c| {
                                if (std.mem.eql(u8, old_c.key, new_c.key)) continue;
                                for (indexes.items()) |*idx| {
                                    if (!std.mem.eql(u8, idx.table_key, mutated.key)) continue;
                                    var cols: mem.SmallVector([]const u8, 4) = .{};
                                    for (idx.columns) |ck| {
                                        try cols.append(alloc, if (std.mem.eql(u8, ck, old_c.key)) new_c.key else ck);
                                    }
                                    idx.columns = try mem.finishSlice(alloc, []const u8, cols.constItems());
                                    // Structural keys embed the
                                    // column segment; follow the
                                    // rename inside them.
                                    const predkey = @import("predkey.zig");
                                    const old_seg = try predkey.columnSegment(alloc, key, old_c.key);
                                    const new_seg = try predkey.columnSegment(alloc, mutated.key, new_c.key);
                                    idx.where_key = try replaceAll(alloc, idx.where_key, old_seg, new_seg);
                                    var keys: mem.SmallVector([]const u8, 4) = .{};
                                    for (idx.expr_keys) |ek| {
                                        try keys.append(alloc, try replaceAll(alloc, ek, old_seg, new_seg));
                                    }
                                    idx.expr_keys = try mem.finishSlice(alloc, []const u8, keys.constItems());
                                }
                                // Dependent view/FK identities
                                // follow the rename.
                                const old_identity = try std.fmt.allocPrint(alloc, "{s}.{s}", .{ key, old_c.key });
                                const new_identity = try std.fmt.allocPrint(alloc, "{s}.{s}", .{ mutated.key, new_c.key });
                                for (tables.items()) |*other| {
                                    other.view_refs = try remapIdentity(alloc, other.view_refs, old_identity, new_identity);
                                    other.fk_refs = try remapIdentity(alloc, other.fk_refs, old_identity, new_identity);
                                }
                            }
                        }
                        if (!std.mem.eql(u8, mutated.key, key)) {
                            const prefix_old = try std.fmt.allocPrint(alloc, "{s}.", .{key});
                            const prefix_new = try std.fmt.allocPrint(alloc, "{s}.", .{mutated.key});
                            for (tables.items()) |*other| {
                                other.view_refs = try remapIdentityPrefix(alloc, other.view_refs, prefix_old, prefix_new);
                                other.fk_refs = try remapIdentityPrefix(alloc, other.fk_refs, prefix_old, prefix_new);
                            }
                        }
                    }
                }
            },
            .begin, .commit, .rollback, .savepoint, .release => {},
            else => {
                try ctx.noteUnchecked(stmt.span, "non-DDL statement ignored during derivation");
            },
        }
    }
    // Deep-copy strings so the schema does not borrow from
    // the parse's interner.
    var owned: mem.SmallVector(Table, 4) = .{};
    for (tables.constItems()) |t| {
        var cols: mem.SmallVector(Column, 8) = .{};
        for (t.columns) |c| {
            try cols.append(alloc, .{
                .name = try alloc.dupe(u8, c.name),
                .key = try alloc.dupe(u8, c.key),
                .declared = try alloc.dupe(u8, c.declared),
                .class = c.class,
                .nullable = c.nullable,
                .primary_key = c.primary_key,
                .generated = c.generated,
                .has_default = c.has_default,
                .hidden = c.hidden,
                .generated_expr = try alloc.dupe(u8, c.generated_expr),
                .generated_stored = c.generated_stored,
                .collation = try alloc.dupe(u8, c.collation),
            });
        }
        var uniques: mem.SmallVector([]const []const u8, 2) = .{};
        for (t.uniques) |set| {
            var copied: mem.SmallVector([]const u8, 4) = .{};
            for (set) |k| try copied.append(alloc, try alloc.dupe(u8, k));
            try uniques.append(alloc, try mem.finishSlice(alloc, []const u8, copied.constItems()));
        }
        try owned.append(alloc, .{
            .name = try alloc.dupe(u8, t.name),
            .key = try alloc.dupe(u8, t.key),
            .columns = try mem.finishSlice(alloc, Column, cols.constItems()),
            .without_rowid = t.without_rowid,
            .strict = t.strict,
            .is_view = t.is_view,
            .virtual = t.virtual,
            .module = if (t.module) |m| try alloc.dupe(u8, m) else null,
            .uniques = try mem.finishSlice(alloc, []const []const u8, uniques.constItems()),
            .unknown_columns = t.unknown_columns,
            .view_error = t.view_error,
            .view_error_diag = t.view_error_diag,
            .temp = t.temp,
            .checks = try dupeTexts(alloc, t.checks),
            .view_refs = try dupeTexts(alloc, t.view_refs),
            .fk_refs = try dupeTexts(alloc, t.fk_refs),
            .read_only = t.read_only,
        });
    }
    var owned_indexes: mem.SmallVector(model.Index, 2) = .{};
    for (indexes.constItems()) |idx| {
        var cols: mem.SmallVector([]const u8, 4) = .{};
        for (idx.columns) |k| try cols.append(alloc, try alloc.dupe(u8, k));
        try owned_indexes.append(alloc, .{
            .name = try alloc.dupe(u8, idx.name),
            .key = try alloc.dupe(u8, idx.key),
            .table_key = try alloc.dupe(u8, idx.table_key),
            .unique = idx.unique,
            .columns = try mem.finishSlice(alloc, []const u8, cols.constItems()),
            .where_text = try alloc.dupe(u8, idx.where_text),
            .where_key = try alloc.dupe(u8, idx.where_key),
            .where_unknown = idx.where_unknown,
            .expr_texts = try dupeTexts(alloc, idx.expr_texts),
            .expr_keys = try dupeTexts(alloc, idx.expr_keys),
            .collates = try dupeTexts(alloc, idx.collates),
        });
    }
    var owned_triggers: mem.SmallVector(model.Trigger, 2) = .{};
    for (triggers.constItems()) |trg| {
        try owned_triggers.append(alloc, .{
            .name = try alloc.dupe(u8, trg.name),
            .key = try alloc.dupe(u8, trg.key),
            .table_key = try alloc.dupe(u8, trg.table_key),
            .instead_of = trg.instead_of,
            .on_insert = trg.on_insert,
            .on_update = trg.on_update,
            .on_delete = trg.on_delete,
        });
    }
    return .{
        .tables = try mem.finishSlice(alloc, Table, owned.constItems()),
        .indexes = try mem.finishSlice(alloc, model.Index, owned_indexes.constItems()),
        .triggers = try mem.finishSlice(alloc, model.Trigger, owned_triggers.constItems()),
        .diagnostics = try mem.finishSlice(alloc, Diagnostic, ctx.diags.constItems()),
        .unchecked = try mem.finishSlice(alloc, Unchecked, ctx.unchecked.constItems()),
    };
}

const ParsedAll = struct {
    arena: std.heap.ArenaAllocator,
    interner: interner_mod.Interner,
    statements: []ast.Statement,

    fn deinit(self: *ParsedAll) void {
        self.interner.deinit();
        self.arena.deinit();
    }
};

fn parseAll(alloc: std.mem.Allocator, source: []const u8, mode: parse_dialect.Mode, out_diag: *errors.Diagnostic) !ParsedAll {
    return switch (mode) {
        inline else => |m| try parseAllMode(m, alloc, source, out_diag),
    };
}

fn parseAllMode(comptime mode: parse_dialect.Mode, alloc: std.mem.Allocator, source: []const u8, out_diag: *errors.Diagnostic) !ParsedAll {
    const desc = parse_dialect.descForMode(mode);
    var arena = std.heap.ArenaAllocator.init(alloc);
    errdefer arena.deinit();
    const a = arena.allocator();
    var interner_state = interner_mod.Interner.init(alloc);
    errdefer interner_state.deinit();
    const lexed = try lexer.lexWithOptions(a, source, .{
        .dollar_quoting = desc.dollar_quoting,
        .e_strings = desc.e_strings,
    });
    var p = parser_mod.ParserFor(mode).init(a, &interner_state, source, lexed);
    const statements = p.parseStatements() catch |err| {
        if (p.diag) |pd| out_diag.* = pd;
        return err;
    };
    return .{ .arena = arena, .interner = interner_state, .statements = statements };
}

fn diagText(kind: errors.Kind) []const u8 {
    return switch (kind) {
        .not_implemented => "dialect not implemented",
        .unexpected_token => "unexpected token",
        .unexpected_eof => "unexpected end of input",
        .unterminated_string => "unterminated string literal",
        .unterminated_quoted_ident => "unterminated quoted identifier",
        .unterminated_comment => "unterminated comment",
        .unterminated_dollar_string => "unterminated dollar-quoted string",
        .invalid_number => "invalid numeric literal",
        .invalid_character => "invalid character",
        .invalid_escape => "invalid escape sequence",
        .invalid_blob => "invalid blob literal",
        .expected_expression => "expected expression",
        .expected_identifier => "expected identifier",
        .expected_statement => "expected statement",
        .empty_input => "empty input",
        .trailing_input => "unexpected trailing input",
        .too_deep => "nesting too deep",
        .invalid_parameter => "invalid parameter",
        .unsupported => "unsupported construct",
    };
}
