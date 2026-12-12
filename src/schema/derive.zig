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
const parse_dialect = @import("dialect");
const interner_mod = @import("interner");
const model = @import("model.zig");
const dialect_mod = @import("dialect.zig");
const check_mod = @import("check.zig");
const parse_with = @import("parse_with.zig");

const Schema = model.Schema;
const Table = model.Table;
const Column = model.Column;
const Report = model.Report;
const Dialect = model.Dialect;
const Diagnostic = model.Diagnostic;
const Unchecked = model.Unchecked;

/// Errors returned by the schema derivation entry
/// points. `DeriveFailed` means the DDL did not
/// derive: a parse failure, or a statement that
/// failed validation. Use a `WithDiagnostic` variant
/// to recover the collected diagnostics and unchecked
/// notes. `NotImplemented` means the selected dialect
/// surface is not implemented. `OutOfMemory` is an
/// allocation failure; no partial schema is returned.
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
                lc.line, lc.col, check_mod.parseDiagText(parse_diag),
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
        .tables = outcome.objects.tables,
        .dialect = dialect,
        .indexes = outcome.objects.indexes,
        .triggers = outcome.objects.triggers,
        .functions = outcome.objects.functions,
        .sequences = outcome.objects.sequences,
        .types = outcome.objects.types,
        .schemas = outcome.objects.schemas,
        .extensions = outcome.objects.extensions,
        .arena = arena,
    };
}

/// The outcome of a derivation run: the tables built so far
/// plus collected diagnostics and unchecked notes. Strings
/// are deep-copied into `alloc` memory, so the result does
/// not borrow from the parse.
pub const DeriveOutcome = struct {
    objects: model.Objects,
    diagnostics: []const Diagnostic,
    unchecked: []const Unchecked,
};

/// The shared derivation core, generic over the interner
/// implementation for the comptime layer.
fn remapIdentity(alloc: std.mem.Allocator, refs: []const model.Identity, from: model.Identity, to: model.Identity) DeriveError![]const model.Identity {
    var out: mem.SmallVector(model.Identity, 4) = .{};
    for (refs) |ref| {
        try out.append(alloc, if (ref.eql(from)) to else ref);
    }
    return mem.finishSlice(alloc, model.Identity, out.constItems());
}

fn remapIdentityTable(alloc: std.mem.Allocator, refs: []const model.Identity, from: []const u8, to: []const u8) DeriveError![]const model.Identity {
    var out: mem.SmallVector(model.Identity, 4) = .{};
    for (refs) |ref| {
        try out.append(alloc, if (std.mem.eql(u8, ref.table, from)) .{ .table = to, .column = ref.column } else ref);
    }
    return mem.finishSlice(alloc, model.Identity, out.constItems());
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

pub fn deriveCore(
    comptime InternerT: type,
    alloc: std.mem.Allocator,
    interner: *const InternerT,
    source: []const u8,
    statements: []const ast.Statement,
    dialect: Dialect,
) DeriveError!DeriveOutcome {
    var ctx = check_mod.Ctx(InternerT).init(alloc, dialect, .{}, interner, source, .{});
    var state: DeriveState = .{};
    for (statements) |*stmt| {
        ctx.tables = state.tables.constItems();
        ctx.indexes = state.indexes.constItems();
        ctx.triggers = state.triggers.constItems();
        ctx.functions = state.functions.constItems();
        ctx.sequences = state.sequences.constItems();
        ctx.types = state.types.constItems();
        ctx.schemas = state.schemas.constItems();
        ctx.extensions = state.extensions.constItems();
        switch (stmt.kind) {
            .create_table => try deriveCreateRelation(alloc, &ctx, &state, stmt),
            .create_view => try deriveCreateRelation(alloc, &ctx, &state, stmt),
            .create_virtual_table => try deriveCreateRelation(alloc, &ctx, &state, stmt),
            .create_index => try deriveCreateIndexTrigger(alloc, &ctx, &state, stmt),
            .create_trigger => try deriveCreateIndexTrigger(alloc, &ctx, &state, stmt),
            .create_function => |cf| {
                try ctx.noteUnchecked(stmt.span, if (cf.procedure)
                    "CREATE PROCEDURE"
                else
                    "CREATE FUNCTION");
            },
            .create_type => try ctx.noteUnchecked(stmt.span, "CREATE TYPE"),
            .create_domain => try ctx.noteUnchecked(stmt.span, "CREATE DOMAIN"),
            .create_schema => try ctx.noteUnchecked(stmt.span, "CREATE SCHEMA"),
            .create_sequence => try ctx.noteUnchecked(stmt.span, "CREATE SEQUENCE"),
            .create_extension => try ctx.noteUnchecked(stmt.span, "CREATE EXTENSION"),
            .create_operator_class => try ctx.noteUnchecked(stmt.span, "CREATE OPERATOR CLASS"),
            .create_operator_family => try ctx.noteUnchecked(stmt.span, "CREATE OPERATOR FAMILY"),
            .drop => try deriveDrop(alloc, &ctx, &state, stmt),
            .alter_table => try deriveAlter(alloc, &ctx, &state, stmt),
            .begin, .commit, .rollback, .savepoint, .release => {},
            else => {
                try ctx.noteUnchecked(stmt.span, "non-DDL statement ignored during derivation");
            },
        }
    }
    // Deep-copy strings so the schema does not borrow from
    // the parse's interner.
    return .{
        .objects = .{
            .tables = try model.deepCopy(alloc, []const Table, state.tables.constItems()),
            .indexes = try model.deepCopy(alloc, []const model.Index, state.indexes.constItems()),
            .triggers = try model.deepCopy(alloc, []const model.Trigger, state.triggers.constItems()),
            .functions = try model.deepCopy(alloc, []const model.UserFunction, state.functions.constItems()),
            .sequences = try model.deepCopy(alloc, []const model.Sequence, state.sequences.constItems()),
            .types = try model.deepCopy(alloc, []const model.UserType, state.types.constItems()),
            .schemas = try model.deepCopy(alloc, []const model.UserSchema, state.schemas.constItems()),
            .extensions = try model.deepCopy(alloc, []const model.Extension, state.extensions.constItems()),
        },
        .diagnostics = try mem.finishSlice(alloc, Diagnostic, ctx.diags.constItems()),
        .unchecked = try mem.finishSlice(alloc, Unchecked, ctx.unchecked.constItems()),
    };
}

/// The schema state one derivation threads through
/// its statements.
const DeriveState = struct {
    tables: mem.SmallVector(Table, 4) = .{},
    indexes: mem.SmallVector(model.Index, 2) = .{},
    triggers: mem.SmallVector(model.Trigger, 2) = .{},
    functions: mem.SmallVector(model.UserFunction, 2) = .{},
    sequences: mem.SmallVector(model.Sequence, 2) = .{},
    types: mem.SmallVector(model.UserType, 2) = .{},
    schemas: mem.SmallVector(model.UserSchema, 2) = .{},
    extensions: mem.SmallVector(model.Extension, 2) = .{},
};

/// Derive one CREATE TABLE, VIEW, or VIRTUAL
/// TABLE statement into the state.
fn deriveCreateRelation(alloc: std.mem.Allocator, ctx: anytype, state: *DeriveState, stmt: *const ast.Statement) DeriveError!void {
    switch (stmt.kind) {
        .create_table => |*ct| {
            if (try ctx.deriveCreateTable(ct)) |table| {
                try state.tables.append(alloc, table);
            }
        },
        .create_view => |*cv| {
            if (try ctx.deriveCreateView(cv)) |table| {
                try state.tables.append(alloc, table);
            }
        },
        .create_virtual_table => |*vt| {
            if (try ctx.deriveCreateVirtualTable(vt)) |table| {
                try state.tables.append(alloc, table);
            }
        },
        else => unreachable,
    }
}

/// Derive one CREATE INDEX or CREATE TRIGGER
/// statement into the state when it checks clean.
fn deriveCreateIndexTrigger(alloc: std.mem.Allocator, ctx: anytype, state: *DeriveState, stmt: *const ast.Statement) DeriveError!void {
    switch (stmt.kind) {
        .create_index => |*ci| {
            const diags_before = ctx.diags.len;
            if (try ctx.checkCreateIndex(ci)) |idx| {
                if (ctx.diags.len == diags_before) {
                    try state.indexes.append(alloc, idx);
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
                try state.triggers.append(alloc, trg);
            }
        },
        else => unreachable,
    }
}

/// Derive one DROP statement: remove the named
/// objects and their dependents from the state.
fn deriveDrop(alloc: std.mem.Allocator, ctx: anytype, state: *DeriveState, stmt: *const ast.Statement) DeriveError!void {
    switch (stmt.kind) {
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
                            for (state.indexes.constItems()) |idx| {
                                if (!std.mem.eql(u8, idx.key, key)) try kept.append(alloc, idx);
                            }
                            state.indexes = kept;
                        }
                    },
                    .trigger => {
                        for (drop.names.constItems()) |qn| {
                            const parts = qn.parts.constItems();
                            const key = try ctx.nameKey(parts[parts.len - 1]);
                            var kept: mem.SmallVector(model.Trigger, 2) = .{};
                            for (state.triggers.constItems()) |trg| {
                                if (!std.mem.eql(u8, trg.key, key)) try kept.append(alloc, trg);
                            }
                            state.triggers = kept;
                        }
                    },
                    else => {},
                }
            }
            if (drop.kind == .table or drop.kind == .view) {
                for (drop.names.constItems()) |qn| {
                    const parts = qn.parts.constItems();
                    const key = try ctx.nameKey(parts[parts.len - 1]);
                    const drop_temp = parts.len == 2 and std.mem.eql(u8, try ctx.nameKey(parts[0]), ctx.dialect.temp_schema);
                    var kept: mem.SmallVector(Table, 4) = .{};
                    for (state.tables.constItems()) |t| {
                        const matches = std.mem.eql(u8, t.key, key) and (parts.len != 2 or t.temp == drop_temp);
                        const kind_matches = (drop.kind == .table and !t.is_view) or
                            (drop.kind == .view and t.is_view);
                        if (!(matches and kind_matches)) {
                            try kept.append(alloc, t);
                        }
                    }
                    state.tables = kept;
                    if (drop.behavior == .cascade) {
                        // Dependent views and partitions
                        // drop with the relation.
                        var kept2: mem.SmallVector(Table, 4) = .{};
                        for (state.tables.constItems()) |t| {
                            var depends = std.mem.eql(u8, t.partition_parent_key, key);
                            for (t.view_refs) |ref| {
                                if (std.mem.eql(u8, ref.table, key)) depends = true;
                            }
                            if (!depends) try kept2.append(alloc, t);
                        }
                        state.tables = kept2;
                    }
                    var kept_indexes: mem.SmallVector(model.Index, 2) = .{};
                    for (state.indexes.constItems()) |idx| {
                        if (!std.mem.eql(u8, idx.table_key, key)) try kept_indexes.append(alloc, idx);
                    }
                    state.indexes = kept_indexes;
                    var kept_triggers: mem.SmallVector(model.Trigger, 2) = .{};
                    for (state.triggers.constItems()) |trg| {
                        if (!std.mem.eql(u8, trg.table_key, key)) try kept_triggers.append(alloc, trg);
                    }
                    state.triggers = kept_triggers;
                }
            }
        },
        else => unreachable,
    }
}

/// Derive one ALTER TABLE statement: apply it and
/// remap dependent indexes, triggers, and refs.
fn deriveAlter(alloc: std.mem.Allocator, ctx: anytype, state: *DeriveState, stmt: *const ast.Statement) DeriveError!void {
    switch (stmt.kind) {
        .alter_table => |*alter| {
            const parts = alter.name.parts.constItems();
            const key = try ctx.nameKey(parts[parts.len - 1]);
            const diags_before = ctx.diags.len;
            if (try ctx.applyAlter(alter)) |mutated| {
                if (ctx.diags.len == diags_before) {
                    for (alter.actions.constItems()) |action| {
                        switch (action) {
                            .attach_partition => |attach| {
                                const cparts = attach.name.parts.constItems();
                                const ckey = try ctx.nameKey(cparts[cparts.len - 1]);
                                for (state.tables.items()) |*t| {
                                    if (std.mem.eql(u8, t.key, ckey)) t.partition_parent_key = mutated.key;
                                }
                            },
                            .detach_partition => |detach| {
                                const cparts = detach.name.parts.constItems();
                                const ckey = try ctx.nameKey(cparts[cparts.len - 1]);
                                for (state.tables.items()) |*t| {
                                    if (std.mem.eql(u8, t.key, ckey)) t.partition_parent_key = "";
                                }
                            },
                            else => {},
                        }
                    }
                }
                for (state.tables.items()) |*t| {
                    if (!std.mem.eql(u8, t.key, key)) continue;
                    // Remap renamed columns and the
                    // table key in modeled indexes and
                    // state.triggers.
                    const old_cols = t.columns;
                    t.* = mutated;
                    if (!std.mem.eql(u8, mutated.key, key)) {
                        const old_prefix = try std.fmt.allocPrint(alloc, "C{d}:{s}", .{ key.len, key });
                        const new_prefix = try std.fmt.allocPrint(alloc, "C{d}:{s}", .{ mutated.key.len, mutated.key });
                        for (state.indexes.items()) |*idx| {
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
                        for (state.triggers.items()) |*trg| {
                            if (std.mem.eql(u8, trg.table_key, key)) trg.table_key = mutated.key;
                        }
                    }
                    if (old_cols.len == mutated.columns.len) {
                        for (old_cols, mutated.columns) |old_c, new_c| {
                            if (std.mem.eql(u8, old_c.key, new_c.key)) continue;
                            for (state.indexes.items()) |*idx| {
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
                            const old_identity: model.Identity = .{ .table = key, .column = old_c.key };
                            const new_identity: model.Identity = .{ .table = mutated.key, .column = new_c.key };
                            for (state.tables.items()) |*other| {
                                other.view_refs = try remapIdentity(alloc, other.view_refs, old_identity, new_identity);
                                other.fk_refs = try remapIdentity(alloc, other.fk_refs, old_identity, new_identity);
                            }
                        }
                    }
                    if (!std.mem.eql(u8, mutated.key, key)) {
                        for (state.tables.items()) |*other| {
                            other.view_refs = try remapIdentityTable(alloc, other.view_refs, key, mutated.key);
                            other.fk_refs = try remapIdentityTable(alloc, other.fk_refs, key, mutated.key);
                            if (std.mem.eql(u8, other.partition_parent_key, key)) {
                                other.partition_parent_key = mutated.key;
                            }
                        }
                    }
                }
            }
        },
        else => unreachable,
    }
}

const ParsedAll = parse_with.ParsedOwned;

fn parseAll(alloc: std.mem.Allocator, source: []const u8, mode: parse_dialect.Mode, out_diag: *errors.Diagnostic) !ParsedAll {
    return parse_with.parseOwned(alloc, source, mode, out_diag);
}
