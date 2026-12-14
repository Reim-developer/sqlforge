//! Schema checker: validates a parsed statement against a
//! schema and reports structured diagnostics.
//!
//! One validation core serves the runtime API and the
//! comptime layer: it allocates only through the caller's
//! allocator (an arena at runtime, a bump allocator plus
//! typed pools at comptime) and resolves names through the
//! parse's interner, whichever interner implementation
//! produced the AST.
//!
//! Dialect behavior comes from the schema's `Dialect` value
//! (see dialect.zig); this file contains no per-dialect
//! branches beyond reading that struct.
//!
//! Honesty rule: a construct outside the checker's coverage
//! is reported in `Report.unchecked`, never silently passed.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const errors = @import("diag");
const mem = @import("mem");
const parse_dialect = @import("dialect");
const interner_mod = @import("interner");
const model = @import("model.zig");
const dialect_mod = @import("dialect.zig");
const expr_mod = @import("expr.zig");
const query_mod = @import("query.zig");
const dml_mod = @import("dml.zig");
const ddl_mod = @import("ddl.zig");
const builtins_mod = @import("builtins.zig");
const parse_with = @import("parse_with.zig");

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const TypeClass = model.TypeClass;
const Dialect = model.Dialect;
const Schema = model.Schema;
const Table = model.Table;
const Column = model.Column;
const Diagnostic = model.Diagnostic;
const DiagnosticKind = model.DiagnosticKind;
const Unchecked = model.Unchecked;
const ResultColumn = model.ResultColumn;
const Report = model.Report;
const Options = model.Options;

const Expr = ast.Expr;
const Statement = ast.Statement;
const Query = ast.Query;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

/// The raw outcome of a check, before arena ownership is
/// attached. Slices are allocated with the allocator given
/// to the core; at comptime they point at comptime storage.
pub const Outcome = struct {
    diagnostics: []const Diagnostic = &.{},
    unchecked: []const Unchecked = &.{},
    result_columns: []const ResultColumn = &.{},
    statement_kind: model.StatementKind = .other,

    pub fn status(self: Outcome) model.Status {
        if (self.diagnostics.len > 0) return .failed;
        if (self.unchecked.len > 0) return .ok_with_unchecked;
        return .ok;
    }
};

/// Copy every string a report exposes into its
/// arena. Checker outcomes borrow name text from
/// the parse interner, whose lifetime ends before
/// the report's; without the copy a long result
/// name reads freed storage.
fn ownOutcome(
    arena: *std.heap.ArenaAllocator,
    outcome: Outcome,
) CheckError!Report {
    const a = arena.allocator();
    const diagnostics = try a.dupe(Diagnostic, outcome.diagnostics);
    for (diagnostics) |*d| {
        d.name = try a.dupe(u8, d.name);
        d.message = try a.dupe(u8, d.message);
    }
    const cols = try a.dupe(ResultColumn, outcome.result_columns);
    for (cols) |*c| {
        c.name = try a.dupe(u8, c.name);
        if (c.collation) |v| c.collation = try a.dupe(u8, v);
        c.declared = try a.dupe(u8, c.declared);
        c.type_key = try a.dupe(u8, c.type_key);
        c.type_schema_key = try a.dupe(u8, c.type_schema_key);
        if (c.string_literal) |v| c.string_literal = try a.dupe(u8, v);
    }
    return .{
        .status = outcome.status(),
        .diagnostics = diagnostics,
        .unchecked = try a.dupe(model.Unchecked, outcome.unchecked),
        .result_columns = cols,
        .statement_kind = outcome.statement_kind,
        .arena = arena,
    };
}

/// Check one SQL statement (parsed from `sql`) against
/// `schema`. Parse failures become a single `parse_error`
/// diagnostic. The report owns an arena; call `deinit`.
pub fn check(
    alloc: std.mem.Allocator,
    schema: *const Schema,
    sql: []const u8,
    options: Options,
) CheckError!Report {
    const arena = try alloc.create(std.heap.ArenaAllocator);
    errdefer alloc.destroy(arena);
    arena.* = std.heap.ArenaAllocator.init(alloc);
    errdefer arena.deinit();
    const a = arena.allocator();

    var parse_diag: errors.Diagnostic = undefined;
    var parsed = parseOne(a, sql, schema.dialect.mode, &parse_diag) catch |err| switch (err) {
        error.OutOfMemory => return error.OutOfMemory,
        error.ParseError => {
            const lc = span_mod.lineCol(sql, parse_diag.span.start);
            const message = try std.fmt.allocPrint(a, "parse error at {d}:{d}: {s}", .{
                lc.line, lc.col, parseDiagText(parse_diag),
            });
            var diags: SmallVector(Diagnostic, 1) = .{};
            try diags.append(a, .{
                .span = parse_diag.span,
                .kind = .parse_error,
                .message = message,
            });
            return .{
                .status = .failed,
                .diagnostics = try mem.finishSlice(a, Diagnostic, diags.constItems()),
                .unchecked = &.{},
                .result_columns = &.{},
                .statement_kind = .other,
                .arena = arena,
            };
        },
    };
    defer parsed.deinit();
    const outcome = try runCheck(
        interner_mod.Interner,
        a,
        schema.dialect,
        schema.objects(),
        &parsed.interner,
        sql,
        &parsed.statements[0],
        options,
    );
    return ownOutcome(arena, outcome);
}

/// Statement dispatch: route one parsed statement to
/// its checker and return its result columns.
fn checkStatementKind(self: anytype, stmt: *const Statement) CheckError![]const ResultColumn {
    switch (stmt.kind) {
        .query => |q| {
            self.statement_kind = .query;
            const outcome = try self.checkQuery(q, null);
            return outcome.cols;
        },
        .insert => |ins| {
            self.statement_kind = .insert;
            return self.checkInsert(ins);
        },
        .update => |upd| {
            self.statement_kind = .update;
            return self.checkUpdate(upd);
        },
        .delete => |del| {
            self.statement_kind = .delete;
            return self.checkDelete(del);
        },
        .merge => |m| {
            self.statement_kind = .other;
            return self.checkMerge(m);
        },
        .set_stmt => |set_stmt| {
            self.statement_kind = .other;
            try self.checkSet(set_stmt);
            return &.{};
        },
        .show_stmt => |show_stmt| {
            self.statement_kind = .other;
            return self.checkShow(show_stmt);
        },
        .reset_stmt => |reset_stmt| {
            self.statement_kind = .other;
            try self.checkReset(reset_stmt);
            return &.{};
        },
        .truncate => |truncate| {
            self.statement_kind = .other;
            try self.checkTruncate(truncate);
            return &.{};
        },
        .prepare => |prepare| {
            self.statement_kind = .other;
            _ = try self.checkPrepare(prepare);
            return &.{};
        },
        .execute_stmt => |execute_stmt| {
            self.statement_kind = .other;
            return self.checkExecute(execute_stmt);
        },
        .deallocate => |deallocate| {
            self.statement_kind = .other;
            _ = try self.checkDeallocate(deallocate);
            return &.{};
        },
        .grant => |grant| {
            self.statement_kind = .other;
            try self.checkGrant(grant);
            return &.{};
        },
        .comment => |comment| {
            self.statement_kind = .other;
            try self.checkComment(comment);
            return &.{};
        },
        .create_rule => |create_rule| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateRule(create_rule);
            return &.{};
        },
        .alter_rule => |alter_rule| {
            self.statement_kind = .ddl;
            _ = try self.checkAlterRule(alter_rule);
            return &.{};
        },
        .create_policy => |create_policy| {
            self.statement_kind = .ddl;
            _ = try self.checkCreatePolicy(create_policy);
            return &.{};
        },
        .alter_policy => |alter_policy| {
            self.statement_kind = .ddl;
            _ = try self.checkAlterPolicy(alter_policy);
            return &.{};
        },
        .create_role => |create_role| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateRole(create_role);
            return &.{};
        },
        .alter_role => |alter_role| {
            self.statement_kind = .ddl;
            _ = try self.checkAlterRole(alter_role);
            return &.{};
        },
        .create_materialized_view => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateMaterializedView(v);
            return &.{};
        },
        .alter_materialized_view => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkAlterMaterializedView(v);
            return &.{};
        },
        .create_cast => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateCast(v);
            return &.{};
        },
        .create_operator => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateOperator(v);
            return &.{};
        },
        .create_aggregate => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateAggregate(v);
            return &.{};
        },
        .alter_aggregate => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkAlterAggregate(v);
            return &.{};
        },
        .refresh_materialized_view => |v| {
            self.statement_kind = .other;
            try self.checkRefreshMaterializedView(v);
            return &.{};
        },
        .alter_operator => |v| {
            self.statement_kind = .ddl;
            try self.checkAlterOperator(v);
            return &.{};
        },
        .create_table => |ct| {
            self.statement_kind = .ddl;
            if (try self.deriveCreateTable(ct)) |table| {
                return self.tableResultColumns(table);
            }
            return &.{};
        },
        .create_view => |*cv| {
            self.statement_kind = .ddl;
            if (try self.deriveCreateView(cv)) |table| {
                return self.tableResultColumns(table);
            }
            return &.{};
        },
        .create_virtual_table => |*vt| {
            self.statement_kind = .ddl;
            _ = try self.deriveCreateVirtualTable(vt);
            return &.{};
        },
        .create_index => |*ci| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateIndex(ci);
            return &.{};
        },
        .create_trigger => |*ct| {
            self.statement_kind = .ddl;
            try self.checkCreateTrigger(ct);
            return &.{};
        },
        .create_function => |cf| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateFunction(cf);
            return &.{};
        },
        .create_type => |ct| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateType(ct);
            return &.{};
        },
        .create_domain => |cd| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateDomain(cd);
            return &.{};
        },
        .create_schema => |cs| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateSchema(cs);
            if (cs.elements.len > 0) {
                try self.noteUnchecked(stmt.span, "CREATE SCHEMA elements");
            }
            return &.{};
        },
        .create_sequence => |cs| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateSequence(cs);
            return &.{};
        },
        .create_extension => |ce| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateExtension(ce);
            return &.{};
        },
        .create_operator_class => |coc| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateOperatorClass(coc);
            return &.{};
        },
        .create_operator_family => |cof| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateOperatorFamily(cof);
            return &.{};
        },
        .drop => |*drop| {
            self.statement_kind = .ddl;
            try self.checkDrop(drop);
            return &.{};
        },
        .alter_table => |*alter| {
            self.statement_kind = .ddl;
            _ = try self.applyAlter(alter);
            return &.{};
        },
        .create_foreign_table => |cft| {
            self.statement_kind = .ddl;
            if (try self.deriveCreateForeignTable(cft)) |table| {
                return self.tableResultColumns(table);
            }
            return &.{};
        },
        .alter_foreign_table => |*alter| {
            self.statement_kind = .ddl;
            _ = try self.applyAlterForm(alter, true);
            return &.{};
        },
        .alter_index => |ai| {
            self.statement_kind = .ddl;
            _ = try self.alterIndex(ai);
            return &.{};
        },
        .alter_sequence => |as| {
            self.statement_kind = .ddl;
            _ = try self.alterSequence(as);
            return &.{};
        },
        .alter_type => |at| {
            self.statement_kind = .ddl;
            _ = try self.alterType(at);
            return &.{};
        },
        .alter_domain => |ad| {
            self.statement_kind = .ddl;
            _ = try self.alterDomain(ad);
            return &.{};
        },
        .alter_function => |af| {
            self.statement_kind = .ddl;
            _ = try self.alterFunction(af);
            return &.{};
        },
        .explain => |*explain| {
            return checkStatementKind(self, explain.statement);
        },
        .pragma => {
            self.statement_kind = .other;
            try self.noteUnchecked(stmt.span, "PRAGMA");
            return &.{};
        },
        .analyze => |*a| {
            self.statement_kind = .other;
            if (self.dialect.object_namespace == .postgres) {
                return self.checkAnalyzePg(a);
            }
            if (a.name) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const idx = if (parts.len == 2)
                    self.findIndexInSchema(key, try self.nameKey(parts[0]))
                else
                    self.findIndex(key);
                const tbl = if (parts.len == 2)
                    self.findTableInSchema(key, try self.nameKey(parts[0]))
                else
                    self.findTable(key);
                if (tbl == null and idx != null) {
                    try self.recordResolution(qn.span, .index, .resolved, self.nameText(parts[parts.len - 1]), "", 0);
                } else {
                    _ = try self.resolveTable(qn);
                }
            }
            return &.{};
        },
        .reindex => |r| {
            self.statement_kind = .other;
            if (r.kind == .schema) {
                if (r.name) |qn| {
                    const parts = qn.parts.constItems();
                    const schema_key = try self.nameKey(parts[parts.len - 1]);
                    if (!self.knownSchema(schema_key) and !self.dialect.isCatalogSchema(schema_key)) {
                        try self.fail(qn.span, .unknown_schema, self.nameText(parts[parts.len - 1]), "schema does not exist: {s}", .{self.nameText(parts[parts.len - 1])});
                    }
                }
                return &.{};
            }
            if (r.kind == .database or r.kind == .system) {
                // Database identity is outside the
                // modeled schema; existence of the
                // named database is unchecked.
                try self.noteUnchecked(stmt.span, "REINDEX DATABASE/SYSTEM target");
                return &.{};
            }
            if (r.name) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = try self.qualifiedText(qn);
                if (parts.len == 2) {
                    const schema_key = try self.nameKey(parts[0]);
                    if (!self.knownSchema(schema_key) and !self.dialect.isCatalogSchema(schema_key)) {
                        try self.fail(qn.span, .unknown_schema, self.nameText(parts[0]), "schema does not exist: {s}", .{self.nameText(parts[0])});
                        try self.recordResolution(qn.span, .index, .unresolved, "", "", 0);
                        return &.{};
                    }
                }
                const idx = if (parts.len == 2)
                    self.findIndexInSchema(key, try self.nameKey(parts[0]))
                else
                    self.findIndex(key);
                const tbl = if (parts.len == 2)
                    self.findTableInSchema(key, try self.nameKey(parts[0]))
                else
                    self.findTable(key);
                const want_index = r.kind == .index or (r.kind == .bare and idx != null);
                if (want_index and idx != null) {
                    try self.recordResolution(qn.span, .index, .resolved, idx.?.name, "", 0);
                } else if (r.kind != .index and tbl != null and !tbl.?.is_view) {
                    try self.recordResolution(qn.span, .table, .resolved, tbl.?.name, "", 0);
                } else if (self.dialect.collation_mode == .sqlite_at_use and (std.mem.eql(u8, key, "binary") or std.mem.eql(u8, key, "nocase") or std.mem.eql(u8, key, "rtrim"))) {
                    try self.recordResolution(qn.span, .collation, .resolved, display, "", 0);
                } else {
                    try self.fail(qn.span, .unknown_index, display, "no such index: {s}", .{display});
                    try self.recordResolution(qn.span, .index, .unresolved, "", "", 0);
                }
            }
            return &.{};
        },
        .attach => |a| {
            self.statement_kind = .other;
            const scope = try self.newScope(null);
            _ = try self.checkExpr(a.expr, scope, .{ .allow_agg = false, .allow_window = false });
            if (a.key) |key_expr| {
                _ = try self.checkExpr(key_expr, scope, .{ .allow_agg = false, .allow_window = false });
            }
            return &.{};
        },
        .vacuum => |*v| {
            self.statement_kind = .other;
            if (self.dialect.object_namespace == .postgres) {
                return self.checkVacuumPg(v);
            }
            if (v.into) |into| {
                const scope = try self.newScope(null);
                _ = try self.checkExpr(into, scope, .{ .allow_agg = false, .allow_window = false });
            }
            return &.{};
        },
        .create_publication => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreatePublication(v);
            return &.{};
        },
        .alter_publication => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterPublication(v);
            return &.{};
        },
        .create_subscription => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateSubscription(v);
            return &.{};
        },
        .alter_subscription => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterSubscription(v);
            return &.{};
        },
        .create_foreign_data_wrapper => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateForeignDataWrapper(v);
            return &.{};
        },
        .alter_foreign_data_wrapper => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterForeignDataWrapper(v);
            return &.{};
        },
        .create_server => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateServer(v);
            return &.{};
        },
        .alter_server => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterServer(v);
            return &.{};
        },
        .create_user_mapping => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateUserMapping(v);
            return &.{};
        },
        .alter_user_mapping => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterUserMapping(v);
            return &.{};
        },
        .drop_user_mapping => |v| {
            self.statement_kind = .ddl;
            try self.checkDropUserMapping(v);
            return &.{};
        },
        .create_access_method => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateAccessMethod(v);
            return &.{};
        },
        .create_language => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateLanguage(v);
            return &.{};
        },
        .alter_language => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterLanguage(v);
            return &.{};
        },
        .create_tablespace => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateTablespace(v);
            return &.{};
        },
        .alter_tablespace => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterTablespace(v);
            return &.{};
        },
        .create_collation => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateCollation(v);
            return &.{};
        },
        .alter_collation => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterCollation(v);
            return &.{};
        },
        .create_conversion => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateConversion(v);
            return &.{};
        },
        .alter_conversion => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterConversion(v);
            return &.{};
        },
        .create_database => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateDatabase(v);
            return &.{};
        },
        .alter_database => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterDatabase(v);
            return &.{};
        },
        .alter_system => |v| {
            self.statement_kind = .ddl;
            try self.checkAlterSystem(v);
            return &.{};
        },
        .create_event_trigger => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateEventTrigger(v);
            return &.{};
        },
        .alter_event_trigger => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterEventTrigger(v);
            return &.{};
        },
        .create_statistics => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateStatistics(v);
            return &.{};
        },
        .alter_statistics => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterStatistics(v);
            return &.{};
        },
        .alter_extension => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterExtension(v);
            return &.{};
        },
        .alter_operator_class => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterOperatorClass(v);
            return &.{};
        },
        .alter_schema => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterSchema(v);
            return &.{};
        },
        .create_text_search => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateTextSearch(v);
            return &.{};
        },
        .alter_text_search => |v| {
            self.statement_kind = .ddl;
            _ = try self.alterTextSearch(v);
            return &.{};
        },
        .create_transform => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkCreateTransform(v);
            return &.{};
        },
        .alter_view => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkAlterView(v);
            return &.{};
        },
        .alter_trigger => |v| {
            self.statement_kind = .ddl;
            _ = try self.checkAlterTrigger(v);
            return &.{};
        },
        .alter_large_object => |v| {
            self.statement_kind = .ddl;
            try self.checkAlterLargeObject(v);
            return &.{};
        },
        .alter_default_privileges => |v| {
            self.statement_kind = .ddl;
            try self.checkAlterDefaultPrivileges(v);
            return &.{};
        },
        .utility => |utility| {
            self.statement_kind = .other;
            return self.checkUtility(utility);
        },
        .mysql_utility => |utility| {
            self.statement_kind = .other;
            try self.checkMysqlUtilityCharsets(utility);
            try self.noteUnchecked(utility.span, "MySQL utility statement");
            return &.{};
        },
        .begin, .commit, .rollback, .savepoint, .release, .detach => {
            self.statement_kind = .other;
            return &.{};
        },
    }
}

/// Check an already-parsed statement against `schema`. The
/// statement's names resolve through `interner`, and spans
/// index into `source`. The report owns an arena; call
/// `deinit`.
pub fn checkStatement(
    alloc: std.mem.Allocator,
    schema: *const Schema,
    interner: *const interner_mod.Interner,
    source: []const u8,
    stmt: *const Statement,
    options: Options,
) CheckError!Report {
    const arena = try alloc.create(std.heap.ArenaAllocator);
    errdefer alloc.destroy(arena);
    arena.* = std.heap.ArenaAllocator.init(alloc);
    errdefer arena.deinit();
    const outcome = try runCheck(
        interner_mod.Interner,
        arena.allocator(),
        schema.dialect,
        schema.objects(),
        interner,
        source,
        stmt,
        options,
    );
    return ownOutcome(arena, outcome);
}

/// The shared validation core. Generic over the interner
/// implementation so the comptime layer can run it over
/// `ComptimeInterner` with a bump allocator.
pub fn runCheck(
    comptime InternerT: type,
    alloc: std.mem.Allocator,
    dialect: Dialect,
    objects: model.Objects,
    interner: *const InternerT,
    source: []const u8,
    stmt: *const Statement,
    options: Options,
) CheckError!Outcome {
    return runCheckInner(InternerT, alloc, dialect, objects, interner, source, stmt, options, null, alloc);
}

/// `runCheck` with a resolution log attached: every name
/// resolution the core performs appends a `Resolution`
/// to `log`. Log storage grows with `log_alloc`; the
/// caller frees the log with that allocator. Verdicts
/// are identical to `runCheck`.
pub fn runCheckWithResolutions(
    comptime InternerT: type,
    alloc: std.mem.Allocator,
    dialect: Dialect,
    objects: model.Objects,
    interner: *const InternerT,
    source: []const u8,
    stmt: *const Statement,
    options: Options,
    log: *SmallVector(Resolution, 8),
    log_alloc: std.mem.Allocator,
) CheckError!Outcome {
    return runCheckInner(InternerT, alloc, dialect, objects, interner, source, stmt, options, log, log_alloc);
}

fn runCheckInner(
    comptime InternerT: type,
    alloc: std.mem.Allocator,
    dialect: Dialect,
    objects: model.Objects,
    interner: *const InternerT,
    source: []const u8,
    stmt: *const Statement,
    options: Options,
    log: ?*SmallVector(Resolution, 8),
    log_alloc: std.mem.Allocator,
) CheckError!Outcome {
    var ctx = Ctx(InternerT).init(alloc, dialect, objects, interner, source, options);
    ctx.resolution_log = log;
    ctx.resolution_log_alloc = log_alloc;
    const result_columns = try checkStatementKind(&ctx, stmt);
    if (dialect.param_gap_reject and ctx.param_max > 0) {
        var n: u32 = 1;
        while (n <= ctx.param_max and n <= 256) : (n += 1) {
            if (ctx.param_seen & (@as(u256, 1) << @intCast(n - 1)) == 0) {
                try ctx.fail(ctx.param_span, .constraint_violation, "", "could not determine data type of parameter ${d}", .{n});
                break;
            }
        }
    }
    return .{
        .diagnostics = try mem.finishSlice(alloc, Diagnostic, ctx.diags.constItems()),
        .unchecked = try mem.finishSlice(alloc, Unchecked, ctx.unchecked.constItems()),
        .result_columns = result_columns,
        .statement_kind = ctx.statement_kind,
    };
}

/// `checkStatement` with a resolution log attached.
/// The report and the log describe the same check:
/// every name the checker resolved, failed to resolve,
/// or left unchecked appears in the log. Log storage
/// grows with `alloc`; free the log with `alloc`.
pub fn checkStatementWithResolutions(
    alloc: std.mem.Allocator,
    schema: *const Schema,
    interner: *const interner_mod.Interner,
    source: []const u8,
    stmt: *const Statement,
    options: Options,
    log: *SmallVector(Resolution, 8),
) CheckError!Report {
    const arena = try alloc.create(std.heap.ArenaAllocator);
    errdefer alloc.destroy(arena);
    arena.* = std.heap.ArenaAllocator.init(alloc);
    errdefer arena.deinit();
    const outcome = try runCheckWithResolutions(
        interner_mod.Interner,
        arena.allocator(),
        schema.dialect,
        schema.objects(),
        interner,
        source,
        stmt,
        options,
        log,
        alloc,
    );
    return ownOutcome(arena, outcome);
}

const ParsedOne = parse_with.ParsedOwned;

fn parseOne(alloc: std.mem.Allocator, sql: []const u8, mode: parse_dialect.Mode, out_diag: *errors.Diagnostic) !ParsedOne {
    var parsed = try parse_with.parseOwned(alloc, sql, mode, out_diag);
    errdefer parsed.deinit();
    if (parsed.statements.len == 0) {
        out_diag.* = .{ .span = .{ .start = 0, .len = 0 }, .kind = .empty_input };
        return error.ParseError;
    }
    if (parsed.statements.len > 1) {
        out_diag.* = .{ .span = parsed.statements[1].span, .kind = .trailing_input, .expected = "end of input" };
        return error.ParseError;
    }
    return parsed;
}

pub fn parseDiagText(diag: errors.Diagnostic) []const u8 {
    return switch (diag.kind) {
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

// ---------------------------------------------------------------------
// Type-class helpers
// ---------------------------------------------------------------------

const context_mod = @import("context.zig");
pub const Resolution = context_mod.Resolution;
pub const Ctx = context_mod.Ctx;
pub const CheckError = context_mod.CheckError;
