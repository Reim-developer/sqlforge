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
        .opclasses = outcome.objects.opclasses,
        .roles = outcome.objects.roles,
        .policies = outcome.objects.policies,
        .rules = outcome.objects.rules,
        .casts = outcome.objects.casts,
        .operators = outcome.objects.operators,
        .aggregates = outcome.objects.aggregates,
        .prepared = outcome.objects.prepared,
        .cursors = outcome.objects.cursors,
        .publications = outcome.objects.publications,
        .subscriptions = outcome.objects.subscriptions,
        .foreign_data_wrappers = outcome.objects.foreign_data_wrappers,
        .foreign_servers = outcome.objects.foreign_servers,
        .user_mappings = outcome.objects.user_mappings,
        .access_methods = outcome.objects.access_methods,
        .languages = outcome.objects.languages,
        .tablespaces = outcome.objects.tablespaces,
        .collations = outcome.objects.collations,
        .conversions = outcome.objects.conversions,
        .databases = outcome.objects.databases,
        .event_triggers = outcome.objects.event_triggers,
        .statistics = outcome.objects.statistics,
        .text_search = outcome.objects.text_search,
        .transforms = outcome.objects.transforms,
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
        try out.append(alloc, if (std.mem.eql(u8, ref.table, from)) .{ .table = to, .column = ref.column, .schema = ref.schema } else ref);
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
    if (dialect.object_namespace == .postgres) {
        // The modeled database preinstalls plpgsql,
        // as PostgreSQL does.
        try state.extensions.append(alloc, .{ .name = "plpgsql", .key = "plpgsql" });
    }
    for (statements) |*stmt| {
        syncCtx(&ctx, &state);
        const owned_before = OwnedCounts.capture(&state);
        switch (stmt.kind) {
            .create_table => try deriveCreateRelation(alloc, &ctx, &state, stmt),
            .create_view => try deriveCreateRelation(alloc, &ctx, &state, stmt),
            .create_virtual_table => try deriveCreateRelation(alloc, &ctx, &state, stmt),
            .create_index => try deriveCreateIndexTrigger(alloc, &ctx, &state, stmt),
            .create_trigger => try deriveCreateIndexTrigger(alloc, &ctx, &state, stmt),
            .create_function,
            .create_type,
            .create_domain,
            .create_schema,
            .create_sequence,
            .create_extension,
            .create_operator_class,
            .create_operator_family,
            .create_rule,
            .create_policy,
            .create_role,
            .create_cast,
            .create_operator,
            .create_aggregate,
            .create_publication,
            .create_subscription,
            .create_foreign_data_wrapper,
            .create_server,
            .create_user_mapping,
            .create_access_method,
            .create_language,
            .create_tablespace,
            .create_collation,
            .create_conversion,
            .create_database,
            .create_event_trigger,
            .create_statistics,
            .create_text_search,
            .create_transform,
            => try deriveCreateObject(alloc, &ctx, &state, stmt),
            .create_materialized_view => try deriveCreateRelation(alloc, &ctx, &state, stmt),
            .create_foreign_table => try deriveCreateRelation(alloc, &ctx, &state, stmt),
            .drop => try deriveDrop(alloc, &ctx, &state, stmt),
            .alter_table => try deriveAlter(alloc, &ctx, &state, stmt),
            .alter_foreign_table => try deriveAlter(alloc, &ctx, &state, stmt),
            .alter_index,
            .alter_sequence,
            .alter_type,
            .alter_domain,
            .alter_function,
            .alter_rule,
            .alter_policy,
            .alter_role,
            .alter_materialized_view,
            .alter_operator,
            .alter_aggregate,
            .alter_publication,
            .alter_subscription,
            .alter_foreign_data_wrapper,
            .alter_server,
            .alter_user_mapping,
            .alter_language,
            .alter_tablespace,
            .alter_collation,
            .alter_conversion,
            .alter_database,
            .alter_system,
            .alter_event_trigger,
            .alter_statistics,
            .alter_extension,
            .alter_operator_class,
            .alter_schema,
            .alter_text_search,
            .alter_view,
            .alter_trigger,
            => try deriveAlterObject(alloc, &ctx, &state, stmt),
            .drop_user_mapping => |v| {
                const diags_before = ctx.diags.len;
                try ctx.checkDropUserMapping(v);
                if (ctx.diags.len == diags_before) {
                    const role_key = try ctx.userMappingRoleKey(v.role);
                    const server_key = try ctx.nameKey(v.server);
                    var kept: mem.SmallVector(model.UserMapping, 2) = .{};
                    for (state.user_mappings.constItems()) |mapping| {
                        if (!(std.mem.eql(u8, mapping.role_key, role_key) and
                            std.mem.eql(u8, mapping.server_key, server_key)))
                        {
                            try kept.append(alloc, mapping);
                        }
                    }
                    state.user_mappings = kept;
                }
            },
            .query => try deriveSelectInto(alloc, &ctx, &state, stmt),
            .set_stmt,
            .show_stmt,
            .reset_stmt,
            .truncate,
            .prepare,
            .execute_stmt,
            .deallocate,
            .grant,
            .comment,
            .refresh_materialized_view,
            .utility,
            .alter_large_object,
            .alter_default_privileges,
            => try deriveAdmin(alloc, &ctx, &state, stmt),
            .begin, .commit, .rollback, .savepoint, .release => {},
            else => {
                try ctx.noteUnchecked(stmt.span, "non-DDL statement ignored during derivation");
            },
        }
        owned_before.stamp(&state);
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
            .opclasses = try model.deepCopy(alloc, []const model.OperatorClass, state.opclasses.constItems()),
            .roles = try model.deepCopy(alloc, []const model.Role, state.roles.constItems()),
            .policies = try model.deepCopy(alloc, []const model.Policy, state.policies.constItems()),
            .rules = try model.deepCopy(alloc, []const model.Rule, state.rules.constItems()),
            .casts = try model.deepCopy(alloc, []const model.Cast, state.casts.constItems()),
            .operators = try model.deepCopy(alloc, []const model.Operator, state.operators.constItems()),
            .aggregates = try model.deepCopy(alloc, []const model.Aggregate, state.aggregates.constItems()),
            .prepared = try model.deepCopy(alloc, []const model.Prepared, state.prepared.constItems()),
            .cursors = try model.deepCopy(alloc, []const model.Cursor, state.cursors.constItems()),
            .publications = try model.deepCopy(alloc, []const model.Publication, state.publications.constItems()),
            .subscriptions = try model.deepCopy(alloc, []const model.Subscription, state.subscriptions.constItems()),
            .foreign_data_wrappers = try model.deepCopy(alloc, []const model.ForeignDataWrapper, state.foreign_data_wrappers.constItems()),
            .foreign_servers = try model.deepCopy(alloc, []const model.ForeignServer, state.foreign_servers.constItems()),
            .user_mappings = try model.deepCopy(alloc, []const model.UserMapping, state.user_mappings.constItems()),
            .access_methods = try model.deepCopy(alloc, []const model.AccessMethod, state.access_methods.constItems()),
            .languages = try model.deepCopy(alloc, []const model.Language, state.languages.constItems()),
            .tablespaces = try model.deepCopy(alloc, []const model.Tablespace, state.tablespaces.constItems()),
            .collations = try model.deepCopy(alloc, []const model.Collation, state.collations.constItems()),
            .conversions = try model.deepCopy(alloc, []const model.Conversion, state.conversions.constItems()),
            .databases = try model.deepCopy(alloc, []const model.Database, state.databases.constItems()),
            .event_triggers = try model.deepCopy(alloc, []const model.EventTrigger, state.event_triggers.constItems()),
            .statistics = try model.deepCopy(alloc, []const model.Statistics, state.statistics.constItems()),
            .text_search = try model.deepCopy(alloc, []const model.TextSearchObject, state.text_search.constItems()),
            .transforms = try model.deepCopy(alloc, []const model.Transform, state.transforms.constItems()),
        },
        .diagnostics = try mem.finishSlice(alloc, Diagnostic, ctx.diags.constItems()),
        .unchecked = try mem.finishSlice(alloc, Unchecked, ctx.unchecked.constItems()),
    };
}

/// Counts of the owned-object collections before
/// one statement, so objects it creates can be
/// stamped with the current owner.
const OwnedCounts = struct {
    tables: usize,
    functions: usize,
    sequences: usize,
    types: usize,
    schemas: usize,
    extensions: usize,
    opclasses: usize,
    aggregates: usize,
    publications: usize,
    subscriptions: usize,
    foreign_data_wrappers: usize,
    foreign_servers: usize,
    languages: usize,
    tablespaces: usize,
    collations: usize,
    conversions: usize,
    databases: usize,
    event_triggers: usize,
    statistics: usize,
    text_search: usize,

    fn capture(state: *const DeriveState) OwnedCounts {
        return .{
            .tables = state.tables.len,
            .functions = state.functions.len,
            .sequences = state.sequences.len,
            .types = state.types.len,
            .schemas = state.schemas.len,
            .extensions = state.extensions.len,
            .opclasses = state.opclasses.len,
            .aggregates = state.aggregates.len,
            .publications = state.publications.len,
            .subscriptions = state.subscriptions.len,
            .foreign_data_wrappers = state.foreign_data_wrappers.len,
            .foreign_servers = state.foreign_servers.len,
            .languages = state.languages.len,
            .tablespaces = state.tablespaces.len,
            .collations = state.collations.len,
            .conversions = state.conversions.len,
            .databases = state.databases.len,
            .event_triggers = state.event_triggers.len,
            .statistics = state.statistics.len,
            .text_search = state.text_search.len,
        };
    }

    fn stamp(self: OwnedCounts, state: *DeriveState) void {
        if (state.current_owner.len == 0) return;
        for (state.tables.items()[self.tables..]) |*item| item.owner_key = state.current_owner;
        for (state.functions.items()[self.functions..]) |*item| item.owner_key = state.current_owner;
        for (state.sequences.items()[self.sequences..]) |*item| item.owner_key = state.current_owner;
        for (state.types.items()[self.types..]) |*item| item.owner_key = state.current_owner;
        for (state.schemas.items()[self.schemas..]) |*item| item.owner_key = state.current_owner;
        for (state.extensions.items()[self.extensions..]) |*item| item.owner_key = state.current_owner;
        for (state.opclasses.items()[self.opclasses..]) |*item| item.owner_key = state.current_owner;
        for (state.aggregates.items()[self.aggregates..]) |*item| item.owner_key = state.current_owner;
        for (state.publications.items()[self.publications..]) |*item| item.owner_key = state.current_owner;
        for (state.subscriptions.items()[self.subscriptions..]) |*item| item.owner_key = state.current_owner;
        for (state.foreign_data_wrappers.items()[self.foreign_data_wrappers..]) |*item| item.owner_key = state.current_owner;
        for (state.foreign_servers.items()[self.foreign_servers..]) |*item| item.owner_key = state.current_owner;
        for (state.languages.items()[self.languages..]) |*item| if (item.owner_key.len == 0) {
            item.owner_key = state.current_owner;
        };
        for (state.tablespaces.items()[self.tablespaces..]) |*item| if (item.owner_key.len == 0) {
            item.owner_key = state.current_owner;
        };
        for (state.collations.items()[self.collations..]) |*item| if (item.owner_key.len == 0) {
            item.owner_key = state.current_owner;
        };
        for (state.conversions.items()[self.conversions..]) |*item| if (item.owner_key.len == 0) {
            item.owner_key = state.current_owner;
        };
        for (state.databases.items()[self.databases..]) |*item| if (item.owner_key.len == 0) {
            item.owner_key = state.current_owner;
        };
        for (state.event_triggers.items()[self.event_triggers..]) |*item| if (item.owner_key.len == 0) {
            item.owner_key = state.current_owner;
        };
        for (state.statistics.items()[self.statistics..]) |*item| if (item.owner_key.len == 0) {
            item.owner_key = state.current_owner;
        };
        for (state.text_search.items()[self.text_search..]) |*item| if (item.owner_key.len == 0) {
            item.owner_key = state.current_owner;
        };
    }
};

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
    opclasses: mem.SmallVector(model.OperatorClass, 2) = .{},
    roles: mem.SmallVector(model.Role, 2) = .{},
    policies: mem.SmallVector(model.Policy, 2) = .{},
    rules: mem.SmallVector(model.Rule, 2) = .{},
    casts: mem.SmallVector(model.Cast, 2) = .{},
    operators: mem.SmallVector(model.Operator, 2) = .{},
    aggregates: mem.SmallVector(model.Aggregate, 2) = .{},
    prepared: mem.SmallVector(model.Prepared, 2) = .{},
    cursors: mem.SmallVector(model.Cursor, 2) = .{},
    publications: mem.SmallVector(model.Publication, 2) = .{},
    subscriptions: mem.SmallVector(model.Subscription, 2) = .{},
    foreign_data_wrappers: mem.SmallVector(model.ForeignDataWrapper, 2) = .{},
    foreign_servers: mem.SmallVector(model.ForeignServer, 2) = .{},
    user_mappings: mem.SmallVector(model.UserMapping, 2) = .{},
    access_methods: mem.SmallVector(model.AccessMethod, 2) = .{},
    languages: mem.SmallVector(model.Language, 2) = .{},
    tablespaces: mem.SmallVector(model.Tablespace, 2) = .{},
    collations: mem.SmallVector(model.Collation, 2) = .{},
    conversions: mem.SmallVector(model.Conversion, 2) = .{},
    databases: mem.SmallVector(model.Database, 2) = .{},
    event_triggers: mem.SmallVector(model.EventTrigger, 2) = .{},
    statistics: mem.SmallVector(model.Statistics, 2) = .{},
    text_search: mem.SmallVector(model.TextSearchObject, 2) = .{},
    transforms: mem.SmallVector(model.Transform, 2) = .{},
    /// Match key of the role SET ROLE or SET
    /// SESSION AUTHORIZATION selected; empty for
    /// the default session owner. Objects created
    /// under it carry it as their owner.
    current_owner: []const u8 = "",
};

/// Derive one CREATE TABLE, VIEW, or VIRTUAL
/// TABLE statement into the state.
fn deriveCreateRelation(alloc: std.mem.Allocator, ctx: anytype, state: *DeriveState, stmt: *const ast.Statement) DeriveError!void {
    switch (stmt.kind) {
        .create_table => |ct| {
            const diags_before = ctx.diags.len;
            if (try ctx.deriveCreateTable(ct)) |table| {
                try state.tables.append(alloc, table);
                if (ctx.diags.len == diags_before) {
                    try registerImplicitSequences(alloc, ctx, state, table);
                }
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
        .create_materialized_view => |cmv| {
            if (try ctx.checkCreateMaterializedView(cmv)) |table| {
                try state.tables.append(alloc, table);
            }
        },
        .create_foreign_table => |cft| {
            const diags_before = ctx.diags.len;
            if (try ctx.deriveCreateForeignTable(cft)) |table| {
                try state.tables.append(alloc, table);
                if (ctx.diags.len == diags_before) {
                    try registerImplicitSequences(alloc, ctx, state, table);
                }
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
                    .table_schema_key = if (table_parts.len == 2)
                        ctx.relationSchemaKey(try ctx.nameKey(table_parts[0]))
                    else if (ctx.findTable(try ctx.nameKey(table_parts[table_parts.len - 1]))) |table|
                        table.schema_key
                    else
                        "",
                    .instead_of = ct.timing == .instead_of,
                };
                for (ct.events.constItems()) |event| {
                    switch (event) {
                        .insert => trg.on_insert = true,
                        .update => trg.on_update = true,
                        .delete => trg.on_delete = true,
                        .truncate => {},
                    }
                }
                try state.triggers.append(alloc, trg);
            }
        },
        else => unreachable,
    }
}

/// Derive one PostgreSQL utility statement:
/// validate it against the modeled state, and
/// register or remove prepared statements.
/// Other utility statements change no modeled
/// object.
fn deriveAdmin(alloc: std.mem.Allocator, ctx: anytype, state: *DeriveState, stmt: *const ast.Statement) DeriveError!void {
    switch (stmt.kind) {
        .set_stmt => |set_stmt| {
            const diags_before = ctx.diags.len;
            try ctx.checkSet(set_stmt);
            if (ctx.diags.len == diags_before) {
                switch (set_stmt.kind) {
                    .role => |role| state.current_owner = if (role) |name|
                        try ctx.nameKey(name)
                    else
                        "",
                    .session_authorization => |role| state.current_owner = if (role) |name|
                        try ctx.nameKey(name)
                    else
                        "",
                    else => {},
                }
            }
        },
        .show_stmt => |show_stmt| _ = try ctx.checkShow(show_stmt),
        .reset_stmt => |reset_stmt| {
            try ctx.checkReset(reset_stmt);
            switch (reset_stmt.kind) {
                .role, .session_authorization => state.current_owner = "",
                else => {},
            }
        },
        .truncate => |truncate| try ctx.checkTruncate(truncate),
        .prepare => |prepare| {
            const diags_before = ctx.diags.len;
            if (try ctx.checkPrepare(prepare)) |prepared| {
                if (ctx.diags.len == diags_before) {
                    try state.prepared.append(alloc, prepared);
                }
            }
        },
        .execute_stmt => |execute_stmt| _ = try ctx.checkExecute(execute_stmt),
        .grant => |grant| try ctx.checkGrant(grant),
        .comment => |comment| try ctx.checkComment(comment),
        .refresh_materialized_view => |v| try ctx.checkRefreshMaterializedView(v),
        .alter_large_object => |v| try ctx.checkAlterLargeObject(v),
        .alter_default_privileges => |v| try ctx.checkAlterDefaultPrivileges(v),
        .utility => |utility| switch (utility.kind) {
            .declare_cursor => |*decl| {
                const diags_before = ctx.diags.len;
                if (try ctx.checkDeclareCursor(decl)) |cursor| {
                    if (ctx.diags.len == diags_before) {
                        try state.cursors.append(alloc, cursor);
                    }
                }
            },
            .close_cursor => |cursor| {
                const diags_before = ctx.diags.len;
                _ = try ctx.checkUtility(utility);
                if (ctx.diags.len != diags_before) return;
                if (cursor) |name| {
                    const key = try ctx.nameKey(name);
                    var kept: mem.SmallVector(model.Cursor, 2) = .{};
                    for (state.cursors.constItems()) |existing| {
                        if (!std.mem.eql(u8, existing.key, key)) {
                            try kept.append(alloc, existing);
                        }
                    }
                    state.cursors = kept;
                } else {
                    state.cursors = .{};
                }
            },
            .reassign_owned => |*reassign| {
                const diags_before = ctx.diags.len;
                _ = try ctx.checkUtility(utility);
                if (ctx.diags.len == diags_before) {
                    const to_key = try ownedRoleKey(ctx, &reassign.to);
                    for (reassign.from.constItems()) |*role| {
                        const from_key = try ownedRoleKey(ctx, role);
                        reassignOwned(state, from_key, to_key);
                    }
                }
            },
            .drop_owned => |*drop| {
                const diags_before = ctx.diags.len;
                _ = try ctx.checkUtility(utility);
                if (ctx.diags.len == diags_before) {
                    for (drop.roles.constItems()) |*role| {
                        const key = try ownedRoleKey(ctx, role);
                        try dropOwned(alloc, state, key, drop.cascade);
                    }
                }
            },
            .discard => |target| {
                _ = try ctx.checkUtility(utility);
                if (target == .all) {
                    state.prepared = .{};
                    state.cursors = .{};
                }
            },
            else => _ = try ctx.checkUtility(utility),
        },
        .deallocate => |deallocate| {
            const diags_before = ctx.diags.len;
            if (try ctx.checkDeallocate(deallocate)) |key| {
                if (ctx.diags.len != diags_before) return;
                if (key.len == 0) {
                    state.prepared = .{};
                } else {
                    var kept: mem.SmallVector(model.Prepared, 2) = .{};
                    for (state.prepared.constItems()) |prepared| {
                        if (!std.mem.eql(u8, prepared.key, key)) {
                            try kept.append(alloc, prepared);
                        }
                    }
                    state.prepared = kept;
                }
            }
        },
        else => unreachable,
    }
}

/// Derive one DROP statement: remove the named
/// objects and their modeled dependents from the
/// state, only when validation added no
/// diagnostic.
fn deriveDrop(alloc: std.mem.Allocator, ctx: anytype, state: *DeriveState, stmt: *const ast.Statement) DeriveError!void {
    const drop = switch (stmt.kind) {
        .drop => |*d| d,
        else => unreachable,
    };
    const diags_before = ctx.diags.len;
    try ctx.checkDrop(drop);
    if (ctx.diags.len != diags_before) return;
    const cascade = drop.behavior == .cascade;
    switch (drop.kind) {
        .index => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                const target = if (parts.len == 2)
                    ctx.findIndexInSchema(key, try ctx.nameKey(parts[0]))
                else
                    ctx.findIndex(key);
                const idx = target orelse continue;
                var kept: mem.SmallVector(model.Index, 2) = .{};
                for (state.indexes.constItems()) |candidate| {
                    if (!(std.mem.eql(u8, candidate.key, idx.key) and
                        std.mem.eql(u8, candidate.schema_key, idx.schema_key)))
                    {
                        try kept.append(alloc, candidate);
                    }
                }
                state.indexes = kept;
                syncCtx(ctx, state);
            }
        },
        .trigger => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                var kept: mem.SmallVector(model.Trigger, 2) = .{};
                for (state.triggers.constItems()) |trg| {
                    var matches = std.mem.eql(u8, trg.key, key);
                    if (matches and drop.on_table != null) {
                        const on_parts = drop.on_table.?.parts.constItems();
                        const on_key = try ctx.nameKey(on_parts[on_parts.len - 1]);
                        matches = std.mem.eql(u8, trg.table_key, on_key);
                        if (matches and on_parts.len == 2) {
                            const on_schema = try ctx.nameKey(on_parts[0]);
                            matches = std.mem.eql(u8, trg.table_schema_key, ctx.relationSchemaKey(on_schema));
                        }
                    }
                    if (!matches) try kept.append(alloc, trg);
                }
                state.triggers = kept;
                syncCtx(ctx, state);
            }
        },
        .table, .view, .foreign_table => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                const found = if (parts.len == 2)
                    ctx.findTableInSchema(key, try ctx.nameKey(parts[0]))
                else
                    ctx.findTable(key);
                const table = found orelse continue;
                try removeTableCascade(alloc, state, table.key, table.schema_key, table.temp, cascade);
                syncCtx(ctx, state);
            }
        },
        .function, .procedure, .routine => {
            for (drop.signatures.constItems()) |signature| {
                const index = (try ctx.resolveFunctionSignature(
                    signature,
                    if (drop.kind == .routine) null else drop.kind == .procedure,
                    true,
                    drop.span,
                )) orelse continue;
                const function = state.functions.constItems()[index];
                if (cascade) {
                    const identity = try std.fmt.allocPrint(alloc, "{s}.{s}", .{ function.schema_key, function.key });
                    var kept_tables: mem.SmallVector(Table, 4) = .{};
                    for (state.tables.constItems()) |table| {
                        var depends = false;
                        for (table.view_function_keys) |used| {
                            if (std.mem.eql(u8, used, identity)) depends = true;
                        }
                        if (!depends) try kept_tables.append(alloc, table);
                    }
                    state.tables = kept_tables;
                }
                var kept: mem.SmallVector(model.UserFunction, 2) = .{};
                for (state.functions.constItems(), 0..) |candidate, i| {
                    if (i != index) try kept.append(alloc, candidate);
                }
                state.functions = kept;
                syncCtx(ctx, state);
            }
        },
        .type, .domain => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                const schema_key = (try ctx.objectSchemaKey(qn)) orelse continue;
                const ty = ctx.findTypeIn(key, schema_key, parts.len == 1) orelse continue;
                try removeTypeCascade(alloc, state, ty.schema_key, ty.key, cascade);
                syncCtx(ctx, state);
            }
        },
        .sequence => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                const schema_key = (try ctx.objectSchemaKey(qn)) orelse continue;
                const seq = ctx.findSequenceIn(key, schema_key, parts.len == 1) orelse continue;
                var kept: mem.SmallVector(model.Sequence, 2) = .{};
                for (state.sequences.constItems()) |candidate| {
                    if (!(std.mem.eql(u8, candidate.key, seq.key) and
                        candidate.temp == seq.temp and
                        std.mem.eql(u8, candidate.schema_key, seq.schema_key)))
                    {
                        try kept.append(alloc, candidate);
                    }
                }
                state.sequences = kept;
                syncCtx(ctx, state);
            }
        },
        .schema => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                const is_main = std.mem.eql(u8, key, ctx.dialect.main_schema);
                const schema_key = if (is_main) "" else key;
                if (cascade) try removeSchemaContents(alloc, state, schema_key);
                if (!is_main) {
                    var kept: mem.SmallVector(model.UserSchema, 2) = .{};
                    for (state.schemas.constItems()) |schema| {
                        if (!std.mem.eql(u8, schema.key, key)) try kept.append(alloc, schema);
                    }
                    state.schemas = kept;
                }
                syncCtx(ctx, state);
            }
        },
        .extension => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                const extension = ctx.findExtension(key) orelse continue;
                if (std.mem.eql(u8, key, "vector")) {
                    try removeTypeCascade(alloc, state, extension.schema_key, "vector", cascade);
                }
                if (cascade and std.mem.eql(u8, key, "plpgsql")) {
                    var kept_functions: mem.SmallVector(model.UserFunction, 2) = .{};
                    for (state.functions.constItems()) |function| {
                        if (!std.mem.eql(u8, function.language_key, "plpgsql")) {
                            try kept_functions.append(alloc, function);
                        }
                    }
                    state.functions = kept_functions;
                }
                var kept: mem.SmallVector(model.Extension, 2) = .{};
                for (state.extensions.constItems()) |candidate| {
                    if (!std.mem.eql(u8, candidate.key, key)) try kept.append(alloc, candidate);
                }
                state.extensions = kept;
                syncCtx(ctx, state);
            }
        },
        .operator_class, .operator_family => {
            const family = drop.kind == .operator_family;
            const method_key = if (drop.method) |method| try ctx.nameKey(method) else "";
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                const schema_key = (try ctx.objectSchemaKey(qn)) orelse continue;
                var kept: mem.SmallVector(model.OperatorClass, 2) = .{};
                for (state.opclasses.constItems()) |oc| {
                    var matches = std.mem.eql(u8, oc.key, key) and oc.family == family and
                        (method_key.len == 0 or std.mem.eql(u8, oc.method_key, method_key));
                    if (matches) {
                        matches = if (parts.len == 1)
                            oc.schema_key.len == 0 or
                                (ctx.default_schema_key.len > 0 and std.mem.eql(u8, oc.schema_key, ctx.default_schema_key))
                        else
                            std.mem.eql(u8, oc.schema_key, schema_key);
                    }
                    if (!matches) try kept.append(alloc, oc);
                }
                state.opclasses = kept;
                syncCtx(ctx, state);
            }
        },
        .materialized_view => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                const found = if (parts.len == 2)
                    ctx.findTableInSchema(key, try ctx.nameKey(parts[0]))
                else
                    ctx.findTable(key);
                const table = found orelse continue;
                try removeTableCascade(alloc, state, table.key, table.schema_key, table.temp, cascade);
                syncCtx(ctx, state);
            }
        },
        .rule => {
            const on_table = drop.on_table orelse return;
            const on_parts = on_table.parts.constItems();
            const table_key = try ctx.nameKey(on_parts[on_parts.len - 1]);
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                var kept: mem.SmallVector(model.Rule, 2) = .{};
                for (state.rules.constItems()) |rule| {
                    if (!(std.mem.eql(u8, rule.key, key) and
                        std.mem.eql(u8, rule.table_key, table_key)))
                    {
                        try kept.append(alloc, rule);
                    }
                }
                state.rules = kept;
                syncCtx(ctx, state);
            }
        },
        .policy => {
            const on_table = drop.on_table orelse return;
            const on_parts = on_table.parts.constItems();
            const table_key = try ctx.nameKey(on_parts[on_parts.len - 1]);
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                var kept: mem.SmallVector(model.Policy, 2) = .{};
                for (state.policies.constItems()) |policy| {
                    if (!(std.mem.eql(u8, policy.key, key) and
                        std.mem.eql(u8, policy.table_key, table_key)))
                    {
                        try kept.append(alloc, policy);
                    }
                }
                state.policies = kept;
                syncCtx(ctx, state);
            }
        },
        .role, .user, .group => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                var kept: mem.SmallVector(model.Role, 2) = .{};
                for (state.roles.constItems()) |role| {
                    if (!std.mem.eql(u8, role.key, key)) {
                        try kept.append(alloc, role);
                    }
                }
                state.roles = kept;
                syncCtx(ctx, state);
            }
        },
        .cast => {
            if (drop.cast) |cast| {
                const source_id = (try ctx.typeNameInfo(cast.source, .cast)).type_id;
                const target_id = (try ctx.typeNameInfo(cast.target, .cast)).type_id;
                var kept: mem.SmallVector(model.Cast, 2) = .{};
                for (state.casts.constItems()) |modeled| {
                    if (!(std.mem.eql(u8, modeled.source_id, source_id) and
                        std.mem.eql(u8, modeled.target_id, target_id)))
                    {
                        try kept.append(alloc, modeled);
                    }
                }
                state.casts = kept;
                syncCtx(ctx, state);
            }
        },
        .operator => {
            for (drop.operators.constItems()) |sig| {
                const left_id: []const u8 = if (sig.left) |left|
                    (try ctx.typeNameInfo(left, .cast)).type_id
                else
                    "";
                const right_id = (try ctx.typeNameInfo(sig.right, .cast)).type_id;
                var kept: mem.SmallVector(model.Operator, 2) = .{};
                for (state.operators.constItems()) |operator| {
                    if (!(std.mem.eql(u8, operator.text, sig.op.text) and
                        std.mem.eql(u8, operator.left_id, left_id) and
                        std.mem.eql(u8, operator.right_id, right_id)))
                    {
                        try kept.append(alloc, operator);
                    }
                }
                state.operators = kept;
                syncCtx(ctx, state);
            }
        },
        .publication => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                var kept: mem.SmallVector(model.Publication, 2) = .{};
                for (state.publications.constItems()) |publication| {
                    if (!std.mem.eql(u8, publication.key, key)) {
                        try kept.append(alloc, publication);
                    }
                }
                state.publications = kept;
                syncCtx(ctx, state);
            }
        },
        .subscription => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                var kept: mem.SmallVector(model.Subscription, 2) = .{};
                for (state.subscriptions.constItems()) |subscription| {
                    if (!std.mem.eql(u8, subscription.key, key)) {
                        try kept.append(alloc, subscription);
                    }
                }
                state.subscriptions = kept;
                syncCtx(ctx, state);
            }
        },
        .foreign_data_wrapper => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                if (cascade) {
                    // Servers on the wrapper follow,
                    // with their own dependents.
                    var kept_servers: mem.SmallVector(model.ForeignServer, 2) = .{};
                    for (state.foreign_servers.constItems()) |server| {
                        if (std.mem.eql(u8, server.fdw_key, key)) {
                            try removeServerDependents(alloc, state, server.key);
                        } else {
                            try kept_servers.append(alloc, server);
                        }
                    }
                    state.foreign_servers = kept_servers;
                }
                var kept: mem.SmallVector(model.ForeignDataWrapper, 2) = .{};
                for (state.foreign_data_wrappers.constItems()) |fdw| {
                    if (!std.mem.eql(u8, fdw.key, key)) {
                        try kept.append(alloc, fdw);
                    }
                }
                state.foreign_data_wrappers = kept;
                syncCtx(ctx, state);
            }
        },
        .server => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                if (cascade) {
                    try removeServerDependents(alloc, state, key);
                }
                var kept: mem.SmallVector(model.ForeignServer, 2) = .{};
                for (state.foreign_servers.constItems()) |server| {
                    if (!std.mem.eql(u8, server.key, key)) {
                        try kept.append(alloc, server);
                    }
                }
                state.foreign_servers = kept;
                syncCtx(ctx, state);
            }
        },
        .access_method => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                if (cascade) {
                    var kept_tables: mem.SmallVector(Table, 4) = .{};
                    for (state.tables.constItems()) |table| {
                        if (!std.mem.eql(u8, table.access_method_key, key)) {
                            try kept_tables.append(alloc, table);
                        }
                    }
                    state.tables = kept_tables;
                    var kept_indexes: mem.SmallVector(model.Index, 2) = .{};
                    for (state.indexes.constItems()) |idx| {
                        if (!std.mem.eql(u8, idx.method, key)) {
                            try kept_indexes.append(alloc, idx);
                        }
                    }
                    state.indexes = kept_indexes;
                    var kept_opclasses: mem.SmallVector(model.OperatorClass, 2) = .{};
                    for (state.opclasses.constItems()) |opclass| {
                        if (!std.mem.eql(u8, opclass.method_key, key)) {
                            try kept_opclasses.append(alloc, opclass);
                        }
                    }
                    state.opclasses = kept_opclasses;
                }
                var kept: mem.SmallVector(model.AccessMethod, 2) = .{};
                for (state.access_methods.constItems()) |method| {
                    if (!std.mem.eql(u8, method.key, key)) {
                        try kept.append(alloc, method);
                    }
                }
                state.access_methods = kept;
                syncCtx(ctx, state);
            }
        },
        .language => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                if (cascade) {
                    var kept_functions: mem.SmallVector(model.UserFunction, 2) = .{};
                    for (state.functions.constItems()) |function| {
                        if (!std.mem.eql(u8, function.language_key, key)) {
                            try kept_functions.append(alloc, function);
                        }
                    }
                    state.functions = kept_functions;
                }
                var kept: mem.SmallVector(model.Language, 2) = .{};
                for (state.languages.constItems()) |language| {
                    if (!std.mem.eql(u8, language.key, key)) {
                        try kept.append(alloc, language);
                    }
                }
                state.languages = kept;
                syncCtx(ctx, state);
            }
        },
        .tablespace => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                var kept: mem.SmallVector(model.Tablespace, 2) = .{};
                for (state.tablespaces.constItems()) |tablespace| {
                    if (!std.mem.eql(u8, tablespace.key, key)) {
                        try kept.append(alloc, tablespace);
                    }
                }
                state.tablespaces = kept;
                syncCtx(ctx, state);
            }
        },
        .collation => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                const schema_key: []const u8 = if (parts.len == 2)
                    ctx.relationSchemaKey(try ctx.nameKey(parts[0]))
                else
                    "";
                if (cascade) {
                    // Dependent columns drop with
                    // the collation.
                    for (state.tables.items()) |*table| {
                        var kept_columns: mem.SmallVector(model.Column, 4) = .{};
                        for (table.columns) |column| {
                            if (!(std.mem.eql(u8, column.collation, key) and
                                std.mem.eql(u8, column.collation_schema_key, schema_key)))
                            {
                                try kept_columns.append(alloc, column);
                            }
                        }
                        table.columns = try mem.finishSlice(alloc, model.Column, kept_columns.constItems());
                    }
                }
                var kept: mem.SmallVector(model.Collation, 2) = .{};
                for (state.collations.constItems()) |collation| {
                    if (!(std.mem.eql(u8, collation.key, key) and
                        std.mem.eql(u8, collation.schema_key, schema_key)))
                    {
                        try kept.append(alloc, collation);
                    }
                }
                state.collations = kept;
                syncCtx(ctx, state);
            }
        },
        .conversion => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                const schema_key: []const u8 = if (parts.len == 2)
                    ctx.relationSchemaKey(try ctx.nameKey(parts[0]))
                else
                    "";
                var kept: mem.SmallVector(model.Conversion, 2) = .{};
                for (state.conversions.constItems()) |conversion| {
                    if (!(std.mem.eql(u8, conversion.key, key) and
                        std.mem.eql(u8, conversion.schema_key, schema_key)))
                    {
                        try kept.append(alloc, conversion);
                    }
                }
                state.conversions = kept;
                syncCtx(ctx, state);
            }
        },
        .event_trigger => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                var kept: mem.SmallVector(model.EventTrigger, 2) = .{};
                for (state.event_triggers.constItems()) |trigger| {
                    if (!std.mem.eql(u8, trigger.key, key)) {
                        try kept.append(alloc, trigger);
                    }
                }
                state.event_triggers = kept;
                syncCtx(ctx, state);
            }
        },
        .event => {},
        .statistics => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                const schema_key: []const u8 = if (parts.len == 2)
                    ctx.relationSchemaKey(try ctx.nameKey(parts[0]))
                else
                    "";
                var kept: mem.SmallVector(model.Statistics, 2) = .{};
                for (state.statistics.constItems()) |statistics| {
                    if (!(std.mem.eql(u8, statistics.key, key) and
                        std.mem.eql(u8, statistics.schema_key, schema_key)))
                    {
                        try kept.append(alloc, statistics);
                    }
                }
                state.statistics = kept;
                syncCtx(ctx, state);
            }
        },
        .database => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                var kept: mem.SmallVector(model.Database, 2) = .{};
                for (state.databases.constItems()) |database| {
                    if (!std.mem.eql(u8, database.key, key)) {
                        try kept.append(alloc, database);
                    }
                }
                state.databases = kept;
                syncCtx(ctx, state);
            }
        },
        .text_search_configuration, .text_search_dictionary, .text_search_parser, .text_search_template => {
            const kind: model.TextSearchObject.Kind = switch (drop.kind) {
                .text_search_configuration => .configuration,
                .text_search_dictionary => .dictionary,
                .text_search_parser => .parser,
                else => .template,
            };
            for (drop.names.constItems()) |qn| {
                const ref = (try ctx.resolveTextSearch(kind, qn)) orelse continue;
                if (cascade) {
                    // Dependent configurations and
                    // dictionaries drop with their
                    // parser or template; mappings
                    // naming a dropped dictionary
                    // drop from their configuration.
                    const identity = try std.fmt.allocPrint(alloc, "{s}.{s}", .{ ref.schema_key, ref.key });
                    var kept: mem.SmallVector(model.TextSearchObject, 2) = .{};
                    for (state.text_search.constItems()) |object| {
                        const bound_dependent =
                            (object.kind == .configuration and kind == .parser and
                                std.mem.eql(u8, object.bound_key, ref.key) and
                                std.mem.eql(u8, object.bound_schema_key, ref.schema_key)) or
                            (object.kind == .dictionary and kind == .template and
                                std.mem.eql(u8, object.bound_key, ref.key) and
                                std.mem.eql(u8, object.bound_schema_key, ref.schema_key));
                        if (bound_dependent) continue;
                        var kept_object = object;
                        if (object.kind == .configuration and kind == .dictionary) {
                            var mappings: mem.SmallVector(model.TextSearchObject.Mapping, 2) = .{};
                            for (object.mappings) |mapping| {
                                var dictionaries: mem.SmallVector([]const u8, 2) = .{};
                                for (mapping.dictionaries) |dict| {
                                    if (!std.mem.eql(u8, dict, identity)) {
                                        try dictionaries.append(alloc, dict);
                                    }
                                }
                                if (dictionaries.len > 0) {
                                    try mappings.append(alloc, .{
                                        .token = mapping.token,
                                        .dictionaries = try mem.finishSlice(alloc, []const u8, dictionaries.constItems()),
                                    });
                                }
                            }
                            kept_object.mappings = try mem.finishSlice(alloc, model.TextSearchObject.Mapping, mappings.constItems());
                        }
                        try kept.append(alloc, kept_object);
                    }
                    state.text_search = kept;
                    syncCtx(ctx, state);
                }
                var kept: mem.SmallVector(model.TextSearchObject, 2) = .{};
                for (state.text_search.constItems()) |object| {
                    if (!(object.kind == kind and
                        std.mem.eql(u8, object.key, ref.key) and
                        std.mem.eql(u8, object.schema_key, ref.schema_key)))
                    {
                        try kept.append(alloc, object);
                    }
                }
                state.text_search = kept;
                syncCtx(ctx, state);
            }
        },
        .transform => {
            if (drop.transform) |transform| {
                const type_diags_before = ctx.diags.len;
                const type_id = (try ctx.typeNameInfo(transform.type_name, .cast)).type_id;
                if (drop.if_exists) ctx.diags.len = type_diags_before;
                const language_key = try ctx.nameKey(transform.language);
                var kept: mem.SmallVector(model.Transform, 2) = .{};
                for (state.transforms.constItems()) |existing| {
                    if (!(std.mem.eql(u8, existing.type_id, type_id) and
                        std.mem.eql(u8, existing.language_key, language_key)))
                    {
                        try kept.append(alloc, existing);
                    }
                }
                state.transforms = kept;
                syncCtx(ctx, state);
            }
        },
        .aggregate => {
            for (drop.aggregates.constItems()) |sig| {
                const parts = sig.name.parts.constItems();
                const key = try ctx.nameKey(parts[parts.len - 1]);
                var kept: mem.SmallVector(model.Aggregate, 2) = .{};
                for (state.aggregates.constItems()) |aggregate| {
                    if (!std.mem.eql(u8, aggregate.key, key)) {
                        try kept.append(alloc, aggregate);
                    }
                }
                state.aggregates = kept;
                syncCtx(ctx, state);
            }
        },
    }
}

/// Remove the modeled dependents of a foreign
/// server under CASCADE: user mappings,
/// subscriptions bound to it, and foreign
/// tables on it.
fn removeServerDependents(
    alloc: std.mem.Allocator,
    state: *DeriveState,
    server_key: []const u8,
) DeriveError!void {
    var kept_mappings: mem.SmallVector(model.UserMapping, 2) = .{};
    for (state.user_mappings.constItems()) |mapping| {
        if (!std.mem.eql(u8, mapping.server_key, server_key)) {
            try kept_mappings.append(alloc, mapping);
        }
    }
    state.user_mappings = kept_mappings;
    var kept_subscriptions: mem.SmallVector(model.Subscription, 2) = .{};
    for (state.subscriptions.constItems()) |subscription| {
        if (!std.mem.eql(u8, subscription.server_key, server_key)) {
            try kept_subscriptions.append(alloc, subscription);
        }
    }
    state.subscriptions = kept_subscriptions;
    var kept_tables: mem.SmallVector(Table, 4) = .{};
    for (state.tables.constItems()) |table| {
        if (!(table.is_foreign and
            std.mem.eql(u8, table.foreign_server_key, server_key)))
        {
            try kept_tables.append(alloc, table);
        }
    }
    state.tables = kept_tables;
}

/// Remove one table or view, its indexes,
/// triggers, and owned sequences. With CASCADE,
/// dependent views and partitions follow,
/// transitively.
fn removeTableCascade(
    alloc: std.mem.Allocator,
    state: *DeriveState,
    key: []const u8,
    schema_key: []const u8,
    temp: bool,
    cascade: bool,
) DeriveError!void {
    var removed: mem.SmallVector(model.Identity, 4) = .{};
    try removed.append(alloc, .{ .table = key, .column = "", .schema = schema_key });
    var changed = true;
    while (changed) {
        changed = false;
        var kept: mem.SmallVector(Table, 4) = .{};
        for (state.tables.constItems()) |table| {
            var drop_it = false;
            for (removed.constItems()) |identity| {
                if (std.mem.eql(u8, table.key, identity.table) and
                    std.mem.eql(u8, table.schema_key, identity.schema) and
                    table.temp == temp) drop_it = true;
                if (cascade) {
                    if (std.mem.eql(u8, table.partition_parent_key, identity.table) and
                        std.mem.eql(u8, table.partition_parent_schema_key, identity.schema)) drop_it = true;
                    for (table.view_refs) |ref| {
                        if (std.mem.eql(u8, ref.table, identity.table) and
                            std.mem.eql(u8, ref.schema, identity.schema)) drop_it = true;
                    }
                }
            }
            if (drop_it) {
                var known = false;
                for (removed.constItems()) |identity| {
                    if (std.mem.eql(u8, identity.table, table.key) and
                        std.mem.eql(u8, identity.schema, table.schema_key)) known = true;
                }
                if (!known) {
                    try removed.append(alloc, .{ .table = table.key, .column = "", .schema = table.schema_key });
                    changed = true;
                }
            } else {
                try kept.append(alloc, table);
            }
        }
        state.tables = kept;
        if (!cascade) break;
    }
    var kept_indexes: mem.SmallVector(model.Index, 2) = .{};
    for (state.indexes.constItems()) |idx| {
        var drop_it = false;
        for (removed.constItems()) |identity| {
            if (std.mem.eql(u8, idx.table_key, identity.table) and
                std.mem.eql(u8, idx.schema_key, identity.schema)) drop_it = true;
        }
        if (!drop_it) try kept_indexes.append(alloc, idx);
    }
    state.indexes = kept_indexes;
    var kept_triggers: mem.SmallVector(model.Trigger, 2) = .{};
    for (state.triggers.constItems()) |trg| {
        var drop_it = false;
        for (removed.constItems()) |identity| {
            if (std.mem.eql(u8, trg.table_key, identity.table) and
                std.mem.eql(u8, trg.table_schema_key, identity.schema)) drop_it = true;
        }
        if (!drop_it) try kept_triggers.append(alloc, trg);
    }
    state.triggers = kept_triggers;
    var kept_sequences: mem.SmallVector(model.Sequence, 2) = .{};
    for (state.sequences.constItems()) |seq| {
        var drop_it = false;
        for (removed.constItems()) |identity| {
            if (std.mem.eql(u8, seq.owned_by_table_key, identity.table) and
                std.mem.eql(u8, seq.owned_by_table_schema_key, identity.schema)) drop_it = true;
        }
        if (!drop_it) try kept_sequences.append(alloc, seq);
    }
    state.sequences = kept_sequences;
    var kept_statistics: mem.SmallVector(model.Statistics, 2) = .{};
    for (state.statistics.constItems()) |statistics| {
        var drop_it = false;
        for (removed.constItems()) |identity| {
            if (std.mem.eql(u8, statistics.table_key, identity.table) and
                std.mem.eql(u8, statistics.table_schema_key, identity.schema)) drop_it = true;
        }
        if (!drop_it) try kept_statistics.append(alloc, statistics);
    }
    state.statistics = kept_statistics;
    var kept_text_search: mem.SmallVector(model.TextSearchObject, 2) = .{};
    for (state.text_search.constItems()) |object| {
        if (!std.mem.eql(u8, object.schema_key, schema_key)) try kept_text_search.append(alloc, object);
    }
    state.text_search = kept_text_search;
    for (state.publications.items()) |*publication| {
        var kept_members: mem.SmallVector(model.Publication.TableMember, 2) = .{};
        for (publication.tables) |member| {
            var drop_it = false;
            for (removed.constItems()) |identity| {
                if (std.mem.eql(u8, member.table_key, identity.table) and
                    std.mem.eql(u8, member.schema_key, identity.schema)) drop_it = true;
            }
            if (!drop_it) try kept_members.append(alloc, member);
        }
        publication.tables = try mem.finishSlice(
            alloc,
            model.Publication.TableMember,
            kept_members.constItems(),
        );
        var kept_except: mem.SmallVector(model.Identity, 1) = .{};
        for (publication.except_tables) |identity| {
            var drop_it = false;
            for (removed.constItems()) |removed_identity| {
                if (std.mem.eql(u8, identity.table, removed_identity.table) and
                    std.mem.eql(u8, identity.schema, removed_identity.schema)) drop_it = true;
            }
            if (!drop_it) try kept_except.append(alloc, identity);
        }
        publication.except_tables = try mem.finishSlice(
            alloc,
            model.Identity,
            kept_except.constItems(),
        );
    }
}

/// Remove one type or domain. With CASCADE,
/// dependent columns, domains, composite
/// attributes, and function signatures follow.
fn removeTypeCascade(
    alloc: std.mem.Allocator,
    state: *DeriveState,
    schema_key: []const u8,
    key: []const u8,
    cascade: bool,
) DeriveError!void {
    var removed: mem.SmallVector(model.Identity, 4) = .{};
    try removed.append(alloc, .{ .table = key, .column = "", .schema = schema_key });
    if (cascade) {
        var changed = true;
        while (changed) {
            changed = false;
            for (state.types.constItems()) |ty| {
                var known = false;
                for (removed.constItems()) |identity| {
                    if (std.mem.eql(u8, identity.table, ty.key) and
                        std.mem.eql(u8, identity.schema, ty.schema_key)) known = true;
                }
                if (known) continue;
                var depends = false;
                for (removed.constItems()) |identity| {
                    const prefix = try std.fmt.allocPrint(alloc, "{s}.{s}", .{ identity.schema, identity.table });
                    if (std.mem.eql(u8, ty.base_type_id, prefix) or
                        std.mem.startsWith(u8, ty.base_type_id, prefix)) depends = true;
                }
                if (depends) {
                    try removed.append(alloc, .{ .table = ty.key, .column = "", .schema = ty.schema_key });
                    changed = true;
                }
            }
        }
        for (state.tables.items()) |*table| {
            var kept_columns: mem.SmallVector(Column, 8) = .{};
            for (table.columns) |column| {
                var drop_it = false;
                for (removed.constItems()) |identity| {
                    if (std.mem.eql(u8, column.type_key, identity.table) and
                        std.mem.eql(u8, column.type_schema_key, identity.schema)) drop_it = true;
                }
                if (!drop_it) try kept_columns.append(alloc, column);
            }
            table.columns = try mem.finishSlice(alloc, Column, kept_columns.constItems());
        }
        var kept_functions: mem.SmallVector(model.UserFunction, 2) = .{};
        for (state.functions.constItems()) |function| {
            var drop_it = false;
            for (removed.constItems()) |identity| {
                const prefix = try std.fmt.allocPrint(alloc, "{s}.{s}", .{ identity.schema, identity.table });
                if (std.mem.startsWith(u8, function.return_type_id, prefix)) drop_it = true;
                for (function.params) |param| {
                    if (std.mem.startsWith(u8, param.type_id, prefix)) drop_it = true;
                }
            }
            if (!drop_it) try kept_functions.append(alloc, function);
        }
        state.functions = kept_functions;
    }
    var kept_types: mem.SmallVector(model.UserType, 2) = .{};
    for (state.types.constItems()) |ty| {
        var drop_it = false;
        for (removed.constItems()) |identity| {
            if (std.mem.eql(u8, ty.key, identity.table) and
                std.mem.eql(u8, ty.schema_key, identity.schema)) drop_it = true;
        }
        if (!drop_it) {
            var kept = ty;
            if (cascade and ty.attrs.len > 0) {
                var kept_attrs: mem.SmallVector(Column, 4) = .{};
                for (ty.attrs) |attr| {
                    var drop_attr = false;
                    for (removed.constItems()) |identity| {
                        if (std.mem.eql(u8, attr.type_key, identity.table) and
                            std.mem.eql(u8, attr.type_schema_key, identity.schema)) drop_attr = true;
                    }
                    if (!drop_attr) try kept_attrs.append(alloc, attr);
                }
                kept.attrs = try mem.finishSlice(alloc, Column, kept_attrs.constItems());
            }
            try kept_types.append(alloc, kept);
        }
    }
    state.types = kept_types;
}

/// Remove every modeled object in one schema,
/// plus views elsewhere that depend on them.
fn removeSchemaContents(alloc: std.mem.Allocator, state: *DeriveState, schema_key: []const u8) DeriveError!void {
    var removed_tables: mem.SmallVector(model.Identity, 4) = .{};
    for (state.tables.constItems()) |table| {
        if (!table.temp and std.mem.eql(u8, table.schema_key, schema_key)) {
            try removed_tables.append(alloc, .{ .table = table.key, .column = "", .schema = schema_key });
        }
    }
    for (removed_tables.constItems()) |identity| {
        try removeTableCascade(alloc, state, identity.table, identity.schema, false, true);
    }
    var kept_sequences: mem.SmallVector(model.Sequence, 2) = .{};
    for (state.sequences.constItems()) |seq| {
        if (seq.temp or !std.mem.eql(u8, seq.schema_key, schema_key)) try kept_sequences.append(alloc, seq);
    }
    state.sequences = kept_sequences;
    var kept_types: mem.SmallVector(model.UserType, 2) = .{};
    for (state.types.constItems()) |ty| {
        if (!std.mem.eql(u8, ty.schema_key, schema_key)) try kept_types.append(alloc, ty);
    }
    state.types = kept_types;
    var kept_functions: mem.SmallVector(model.UserFunction, 2) = .{};
    for (state.functions.constItems()) |function| {
        if (!std.mem.eql(u8, function.schema_key, schema_key)) try kept_functions.append(alloc, function);
    }
    state.functions = kept_functions;
    var kept_opclasses: mem.SmallVector(model.OperatorClass, 2) = .{};
    for (state.opclasses.constItems()) |oc| {
        if (!std.mem.eql(u8, oc.schema_key, schema_key)) try kept_opclasses.append(alloc, oc);
    }
    state.opclasses = kept_opclasses;
    var kept_indexes: mem.SmallVector(model.Index, 2) = .{};
    for (state.indexes.constItems()) |idx| {
        if (!std.mem.eql(u8, idx.schema_key, schema_key)) try kept_indexes.append(alloc, idx);
    }
    state.indexes = kept_indexes;
    var kept_extensions: mem.SmallVector(model.Extension, 2) = .{};
    for (state.extensions.constItems()) |extension| {
        if (!std.mem.eql(u8, extension.schema_key, schema_key)) try kept_extensions.append(alloc, extension);
    }
    state.extensions = kept_extensions;
    var kept_collations: mem.SmallVector(model.Collation, 2) = .{};
    for (state.collations.constItems()) |collation| {
        if (!std.mem.eql(u8, collation.schema_key, schema_key)) try kept_collations.append(alloc, collation);
    }
    state.collations = kept_collations;
    var kept_conversions: mem.SmallVector(model.Conversion, 2) = .{};
    for (state.conversions.constItems()) |conversion| {
        if (!std.mem.eql(u8, conversion.schema_key, schema_key)) try kept_conversions.append(alloc, conversion);
    }
    state.conversions = kept_conversions;
    var kept_statistics: mem.SmallVector(model.Statistics, 2) = .{};
    for (state.statistics.constItems()) |statistics| {
        if (!std.mem.eql(u8, statistics.schema_key, schema_key)) try kept_statistics.append(alloc, statistics);
    }
    state.statistics = kept_statistics;
    for (state.publications.items()) |*publication| {
        var kept_schemas: mem.SmallVector([]const u8, 2) = .{};
        for (publication.schemas) |schema| {
            if (!std.mem.eql(u8, schema, schema_key)) {
                try kept_schemas.append(alloc, schema);
            }
        }
        publication.schemas = try mem.finishSlice(
            alloc,
            []const u8,
            kept_schemas.constItems(),
        );
    }
}

/// Derive one ALTER TABLE statement: apply it and
/// remap dependent indexes, triggers, and refs.
fn deriveAlter(alloc: std.mem.Allocator, ctx: anytype, state: *DeriveState, stmt: *const ast.Statement) DeriveError!void {
    switch (stmt.kind) {
        .alter_table, .alter_foreign_table => |*alter| {
            const parts = alter.name.parts.constItems();
            const key = try ctx.nameKey(parts[parts.len - 1]);
            const old_table = if (parts.len == 2)
                ctx.findTableInSchema(key, try ctx.nameKey(parts[0]))
            else
                ctx.findTable(key);
            const old_schema_key = if (old_table) |t| t.schema_key else "";
            const old_temp = if (old_table) |t| t.temp else false;
            const diags_before = ctx.diags.len;
            if (try ctx.applyAlterForm(alter, stmt.kind == .alter_foreign_table)) |mutated| {
                if (ctx.diags.len == diags_before) {
                    for (alter.actions.constItems()) |action| {
                        switch (action) {
                            .attach_partition => |attach| {
                                const cparts = attach.name.parts.constItems();
                                const ckey = try ctx.nameKey(cparts[cparts.len - 1]);
                                for (state.tables.items()) |*t| {
                                    if (std.mem.eql(u8, t.key, ckey)) {
                                        t.partition_parent_key = mutated.key;
                                        t.partition_parent_schema_key = mutated.schema_key;
                                    }
                                }
                            },
                            .detach_partition => |detach| {
                                const cparts = detach.name.parts.constItems();
                                const ckey = try ctx.nameKey(cparts[cparts.len - 1]);
                                for (state.tables.items()) |*t| {
                                    if (std.mem.eql(u8, t.key, ckey)) {
                                        t.partition_parent_key = "";
                                        t.partition_parent_schema_key = "";
                                    }
                                }
                            },
                            else => {},
                        }
                    }
                }
                for (state.tables.items()) |*t| {
                    if (!std.mem.eql(u8, t.key, key) or t.temp != old_temp or
                        !std.mem.eql(u8, t.schema_key, old_schema_key)) continue;
                    // Remap renamed columns and the
                    // table key in modeled indexes and
                    // state.triggers.
                    const old_cols = t.columns;
                    t.* = mutated;
                    if (!std.mem.eql(u8, mutated.key, key)) {
                        const old_prefix = try std.fmt.allocPrint(alloc, "C{d}:{s}", .{ key.len, key });
                        const new_prefix = try std.fmt.allocPrint(alloc, "C{d}:{s}", .{ mutated.key.len, mutated.key });
                        for (state.indexes.items()) |*idx| {
                            if (std.mem.eql(u8, idx.table_key, key) and
                                std.mem.eql(u8, idx.schema_key, old_schema_key))
                            {
                                idx.table_key = mutated.key;
                                idx.schema_key = mutated.schema_key;
                                idx.where_key = try replaceAll(alloc, idx.where_key, old_prefix, new_prefix);
                                var keys: mem.SmallVector([]const u8, 4) = .{};
                                for (idx.expr_keys) |ek| {
                                    try keys.append(alloc, try replaceAll(alloc, ek, old_prefix, new_prefix));
                                }
                                idx.expr_keys = try mem.finishSlice(alloc, []const u8, keys.constItems());
                            }
                        }
                        for (state.triggers.items()) |*trg| {
                            if (std.mem.eql(u8, trg.table_key, key) and
                                std.mem.eql(u8, trg.table_schema_key, old_schema_key))
                            {
                                trg.table_key = mutated.key;
                                trg.table_schema_key = mutated.schema_key;
                            }
                        }
                    }
                    if (!std.mem.eql(u8, mutated.schema_key, old_schema_key)) {
                        for (state.indexes.items()) |*idx| {
                            if (std.mem.eql(u8, idx.table_key, mutated.key) and
                                std.mem.eql(u8, idx.schema_key, old_schema_key))
                            {
                                idx.schema_key = mutated.schema_key;
                            }
                        }
                        for (state.triggers.items()) |*trg| {
                            if (std.mem.eql(u8, trg.table_key, mutated.key) and
                                std.mem.eql(u8, trg.table_schema_key, old_schema_key))
                            {
                                trg.table_schema_key = mutated.schema_key;
                            }
                        }
                        for (state.sequences.items()) |*seq| {
                            if (std.mem.eql(u8, seq.owned_by_table_key, mutated.key) and
                                std.mem.eql(u8, seq.owned_by_table_schema_key, old_schema_key))
                            {
                                seq.schema_key = mutated.schema_key;
                                seq.owned_by_table_schema_key = mutated.schema_key;
                            }
                        }
                    }
                    // Owned sequences follow table and
                    // column renames; dropped columns
                    // remove their owned sequences.
                    for (state.sequences.items()) |*seq| {
                        if (std.mem.eql(u8, seq.owned_by_table_key, key) and
                            std.mem.eql(u8, seq.owned_by_table_schema_key, old_schema_key))
                        {
                            seq.owned_by_table_key = mutated.key;
                            seq.owned_by_table_schema_key = mutated.schema_key;
                            if (old_cols.len == mutated.columns.len) {
                                for (old_cols, mutated.columns) |old_c, new_c| {
                                    if (std.mem.eql(u8, seq.owned_by_column_key, old_c.key)) {
                                        seq.owned_by_column_key = new_c.key;
                                    }
                                }
                            }
                        }
                    }
                    if (ctx.diags.len == diags_before) {
                        var kept_seqs: mem.SmallVector(model.Sequence, 2) = .{};
                        for (state.sequences.constItems()) |seq| {
                            var drop_seq = false;
                            if (std.mem.eql(u8, seq.owned_by_table_key, mutated.key) and
                                std.mem.eql(u8, seq.owned_by_table_schema_key, mutated.schema_key) and
                                seq.owned_by_column_key.len > 0)
                            {
                                var present = false;
                                for (mutated.columns) |c| {
                                    if (std.mem.eql(u8, c.key, seq.owned_by_column_key)) present = true;
                                }
                                if (!present) drop_seq = true;
                            }
                            if (!drop_seq) try kept_seqs.append(alloc, seq);
                        }
                        state.sequences = kept_seqs;
                        // Added serial/identity columns
                        // register implicit sequences.
                        try registerImplicitSequences(alloc, ctx, state, mutated);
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
                            const old_identity: model.Identity = .{ .table = key, .column = old_c.key, .schema = old_schema_key };
                            const new_identity: model.Identity = .{ .table = mutated.key, .column = new_c.key, .schema = mutated.schema_key };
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

/// Point the checker context at the current
/// derivation state.
fn syncCtx(ctx: anytype, state: *DeriveState) void {
    ctx.tables = state.tables.constItems();
    ctx.indexes = state.indexes.constItems();
    ctx.triggers = state.triggers.constItems();
    ctx.functions = state.functions.constItems();
    ctx.sequences = state.sequences.constItems();
    ctx.types = state.types.constItems();
    ctx.schemas = state.schemas.constItems();
    ctx.extensions = state.extensions.constItems();
    ctx.opclasses = state.opclasses.constItems();
    ctx.roles = state.roles.constItems();
    ctx.policies = state.policies.constItems();
    ctx.rules = state.rules.constItems();
    ctx.casts = state.casts.constItems();
    ctx.operators = state.operators.constItems();
    ctx.aggregates = state.aggregates.constItems();
    ctx.prepared = state.prepared.constItems();
    ctx.cursors = state.cursors.constItems();
    ctx.publications = state.publications.constItems();
    ctx.subscriptions = state.subscriptions.constItems();
    ctx.foreign_data_wrappers = state.foreign_data_wrappers.constItems();
    ctx.foreign_servers = state.foreign_servers.constItems();
    ctx.user_mappings = state.user_mappings.constItems();
    ctx.access_methods = state.access_methods.constItems();
    ctx.languages = state.languages.constItems();
    ctx.tablespaces = state.tablespaces.constItems();
    ctx.collations = state.collations.constItems();
    ctx.conversions = state.conversions.constItems();
    ctx.databases = state.databases.constItems();
    ctx.event_triggers = state.event_triggers.constItems();
    ctx.statistics = state.statistics.constItems();
    ctx.text_search = state.text_search.constItems();
    ctx.transforms = state.transforms.constItems();
}

fn stateRelationTaken(state: *DeriveState, key: []const u8, schema_key: []const u8, temp: bool) bool {
    for (state.tables.constItems()) |table| {
        if (!std.mem.eql(u8, table.key, key)) continue;
        if (temp) {
            if (table.temp) return true;
        } else if (!table.temp and std.mem.eql(u8, table.schema_key, schema_key)) return true;
    }
    for (state.indexes.constItems()) |idx| {
        if (std.mem.eql(u8, idx.key, key) and std.mem.eql(u8, idx.schema_key, schema_key)) return true;
    }
    for (state.sequences.constItems()) |seq| {
        if (!std.mem.eql(u8, seq.key, key)) continue;
        if (temp) {
            if (seq.temp) return true;
        } else if (!seq.temp and std.mem.eql(u8, seq.schema_key, schema_key)) return true;
    }
    for (state.types.constItems()) |ty| {
        if (std.mem.eql(u8, ty.key, key) and std.mem.eql(u8, ty.schema_key, schema_key)) return true;
    }
    return false;
}

/// Register the sequences serial and identity
/// columns create implicitly, owned by their
/// column. PostgreSQL names each one
/// `{table}_{column}_seq`, truncating to the
/// identifier limit and suffixing on collision.
fn registerImplicitSequences(alloc: std.mem.Allocator, ctx: anytype, state: *DeriveState, table: Table) DeriveError!void {
    if (ctx.dialect.object_namespace != .postgres) return;
    for (table.columns) |column| {
        const serial = std.mem.eql(u8, column.declared, "serial") or
            std.mem.eql(u8, column.declared, "smallserial") or
            std.mem.eql(u8, column.declared, "bigserial") or
            std.mem.eql(u8, column.declared, "serial2") or
            std.mem.eql(u8, column.declared, "serial4") or
            std.mem.eql(u8, column.declared, "serial8");
        const identity = column.generated_kind == .identity_always or
            column.generated_kind == .identity_by_default;
        if (!serial and !identity) continue;
        var already = false;
        for (state.sequences.constItems()) |seq| {
            if (std.mem.eql(u8, seq.owned_by_table_key, table.key) and
                std.mem.eql(u8, seq.owned_by_table_schema_key, table.schema_key) and
                std.mem.eql(u8, seq.owned_by_column_key, column.key)) already = true;
        }
        if (already) continue;
        const base = try std.fmt.allocPrint(alloc, "{s}_{s}_seq", .{ table.key, column.key });
        var name = base[0..@min(base.len, 63)];
        var suffix: usize = 1;
        while (stateRelationTaken(state, name, table.schema_key, table.temp)) {
            const tail = try std.fmt.allocPrint(alloc, "{d}", .{suffix});
            const keep = @min(base.len, 63 - tail.len);
            name = try std.fmt.allocPrint(alloc, "{s}{s}", .{ base[0..keep], tail });
            suffix += 1;
        }
        try state.sequences.append(alloc, .{
            .name = name,
            .key = name,
            .schema_key = table.schema_key,
            .temp = table.temp,
            .owned_by_table_key = table.key,
            .owned_by_table_schema_key = table.schema_key,
            .owned_by_column_key = column.key,
        });
    }
}

/// Derive one CREATE of a PostgreSQL object kind
/// beyond relations.
fn deriveCreateObject(alloc: std.mem.Allocator, ctx: anytype, state: *DeriveState, stmt: *const ast.Statement) DeriveError!void {
    const diags_before = ctx.diags.len;
    switch (stmt.kind) {
        .create_function => |cf| {
            if (try ctx.checkCreateFunction(cf)) |outcome| {
                if (ctx.diags.len != diags_before) return;
                if (outcome.replaces) |index| {
                    state.functions.items()[index] = outcome.record;
                } else {
                    try state.functions.append(alloc, outcome.record);
                }
            }
        },
        .create_type => |ct| {
            if (try ctx.checkCreateType(ct)) |outcome| {
                if (ctx.diags.len != diags_before) return;
                if (outcome.replaces) |index| {
                    state.types.items()[index] = outcome.record;
                } else {
                    try state.types.append(alloc, outcome.record);
                }
            }
        },
        .create_domain => |cd| {
            if (try ctx.checkCreateDomain(cd)) |outcome| {
                if (ctx.diags.len != diags_before) return;
                if (outcome.replaces) |index| {
                    state.types.items()[index] = outcome.record;
                } else {
                    try state.types.append(alloc, outcome.record);
                }
            }
        },
        .create_sequence => |cs| {
            if (try ctx.checkCreateSequence(cs)) |record| {
                if (ctx.diags.len == diags_before) try state.sequences.append(alloc, record);
            }
        },
        .create_extension => |ce| {
            if (try ctx.checkCreateExtension(ce)) |record| {
                if (ctx.diags.len != diags_before) return;
                try state.extensions.append(alloc, record);
                if (std.mem.eql(u8, record.key, "vector")) {
                    try state.types.append(alloc, .{
                        .name = "vector",
                        .key = "vector",
                        .schema_key = record.schema_key,
                        .kind = .extension,
                        .class = .other,
                        .type_params = true,
                        .storage = 'x',
                    });
                }
            }
        },
        .create_operator_class => |coc| {
            if (try ctx.checkCreateOperatorClass(coc)) |record| {
                if (ctx.diags.len == diags_before) try state.opclasses.append(alloc, record);
            }
        },
        .create_operator_family => |cof| {
            if (try ctx.checkCreateOperatorFamily(cof)) |record| {
                if (ctx.diags.len == diags_before) try state.opclasses.append(alloc, record);
            }
        },
        .create_schema => |cs| {
            const record = try ctx.checkCreateSchema(cs);
            if (ctx.diags.len != diags_before) return;
            var schema_key: []const u8 = "";
            if (record) |schema| {
                try state.schemas.append(alloc, schema);
                schema_key = schema.key;
            } else {
                // IF NOT EXISTS on an existing schema:
                // embedded elements still derive into
                // that schema.
                const name = cs.name orelse cs.authorization orelse return;
                const key = try ctx.nameKey(name);
                schema_key = ctx.relationSchemaKey(key);
            }
            const saved_default = ctx.default_schema_key;
            ctx.default_schema_key = schema_key;
            defer ctx.default_schema_key = saved_default;
            for (cs.elements) |*element| {
                syncCtx(ctx, state);
                switch (element.kind) {
                    .create_table, .create_view, .create_virtual_table => try deriveCreateRelation(alloc, ctx, state, element),
                    .create_index, .create_trigger => try deriveCreateIndexTrigger(alloc, ctx, state, element),
                    .create_sequence => try deriveCreateObject(alloc, ctx, state, element),
                    .grant => |grant| try ctx.checkGrant(grant),
                    else => try ctx.noteUnchecked(element.span, "CREATE SCHEMA element"),
                }
            }
        },
        .create_cast => |cc| {
            if (try ctx.checkCreateCast(cc)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.casts.append(alloc, record);
                }
            }
        },
        .create_operator => |co| {
            if (try ctx.checkCreateOperator(co)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.operators.append(alloc, record);
                }
            }
        },
        .create_aggregate => |ca| {
            if (try ctx.checkCreateAggregate(ca)) |record| {
                if (ctx.diags.len == diags_before) {
                    var kept: mem.SmallVector(model.Aggregate, 2) = .{};
                    for (state.aggregates.constItems()) |existing| {
                        if (!(std.mem.eql(u8, existing.key, record.key) and
                            std.mem.eql(u8, existing.schema_key, record.schema_key)))
                        {
                            try kept.append(alloc, existing);
                        }
                    }
                    state.aggregates = kept;
                    try state.aggregates.append(alloc, record);
                    // The aggregate is callable like a
                    // function.
                    var params: mem.SmallVector(model.FunctionParam, 2) = .{};
                    for (ca.args.direct.constItems()) |arg| {
                        const info = try ctx.typeNameInfo(arg.type_name, .cast);
                        try params.append(alloc, .{
                            .class = info.class,
                            .type_id = info.type_id,
                        });
                    }
                    for (ca.args.ordered.constItems()) |arg| {
                        const info = try ctx.typeNameInfo(arg.type_name, .cast);
                        try params.append(alloc, .{
                            .class = info.class,
                            .type_id = info.type_id,
                        });
                    }
                    const return_class: model.TypeClass = if (ca.options.stype) |stype|
                        (try ctx.typeNameInfo(stype, .cast)).class
                    else
                        .any;
                    var kept_functions: mem.SmallVector(model.UserFunction, 2) = .{};
                    for (state.functions.constItems()) |existing| {
                        if (!(existing.aggregate and
                            std.mem.eql(u8, existing.key, record.key) and
                            std.mem.eql(u8, existing.schema_key, record.schema_key)))
                        {
                            try kept_functions.append(alloc, existing);
                        }
                    }
                    state.functions = kept_functions;
                    try state.functions.append(alloc, .{
                        .name = record.name,
                        .key = record.key,
                        .schema_key = record.schema_key,
                        .params = try mem.finishSlice(alloc, model.FunctionParam, params.constItems()),
                        .return_class = return_class,
                        .aggregate = true,
                    });
                }
            }
        },
        .create_rule => |cr| {
            if (try ctx.checkCreateRule(cr)) |record| {
                if (ctx.diags.len == diags_before) {
                    var kept: mem.SmallVector(model.Rule, 2) = .{};
                    for (state.rules.constItems()) |existing| {
                        if (!(std.mem.eql(u8, existing.key, record.key) and
                            std.mem.eql(u8, existing.table_key, record.table_key)))
                        {
                            try kept.append(alloc, existing);
                        }
                    }
                    state.rules = kept;
                    try state.rules.append(alloc, record);
                }
            }
        },
        .create_policy => |cp| {
            if (try ctx.checkCreatePolicy(cp)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.policies.append(alloc, record);
                }
            }
        },
        .create_role => |cr| {
            if (try ctx.checkCreateRole(cr)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.roles.append(alloc, record);
                }
            }
        },
        .create_publication => |cp| {
            if (try ctx.checkCreatePublication(cp)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.publications.append(alloc, record);
                }
            }
        },
        .create_subscription => |cs| {
            if (try ctx.checkCreateSubscription(cs)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.subscriptions.append(alloc, record);
                }
            }
        },
        .create_foreign_data_wrapper => |v| {
            if (try ctx.checkCreateForeignDataWrapper(v)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.foreign_data_wrappers.append(alloc, record);
                }
            }
        },
        .create_server => |v| {
            if (try ctx.checkCreateServer(v)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.foreign_servers.append(alloc, record);
                }
            }
        },
        .create_user_mapping => |v| {
            if (try ctx.checkCreateUserMapping(v)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.user_mappings.append(alloc, record);
                }
            }
        },
        .create_access_method => |v| {
            if (try ctx.checkCreateAccessMethod(v)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.access_methods.append(alloc, record);
                }
            }
        },
        .create_language => |v| {
            if (try ctx.checkCreateLanguage(v)) |record| {
                if (ctx.diags.len == diags_before) {
                    var kept: mem.SmallVector(model.Language, 2) = .{};
                    for (state.languages.constItems()) |existing| {
                        if (!std.mem.eql(u8, existing.key, record.key)) {
                            try kept.append(alloc, existing);
                        }
                    }
                    state.languages = kept;
                    try state.languages.append(alloc, record);
                }
            }
        },
        .create_tablespace => |v| {
            if (try ctx.checkCreateTablespace(v)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.tablespaces.append(alloc, record);
                }
            }
        },
        .create_collation => |v| {
            if (try ctx.checkCreateCollation(v)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.collations.append(alloc, record);
                }
            }
        },
        .create_conversion => |v| {
            if (try ctx.checkCreateConversion(v)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.conversions.append(alloc, record);
                }
            }
        },
        .create_database => |v| {
            if (try ctx.checkCreateDatabase(v)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.databases.append(alloc, record);
                }
            }
        },
        .create_event_trigger => |v| {
            if (try ctx.checkCreateEventTrigger(v)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.event_triggers.append(alloc, record);
                }
            }
        },
        .create_statistics => |v| {
            if (try ctx.checkCreateStatistics(v)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.statistics.append(alloc, record);
                }
            }
        },
        .create_text_search => |v| {
            if (try ctx.checkCreateTextSearch(v)) |record| {
                if (ctx.diags.len == diags_before) {
                    try state.text_search.append(alloc, record);
                }
            }
        },
        .create_transform => |v| {
            if (try ctx.checkCreateTransform(v)) |record| {
                if (ctx.diags.len == diags_before) {
                    var kept: mem.SmallVector(model.Transform, 2) = .{};
                    for (state.transforms.constItems()) |existing| {
                        if (!(std.mem.eql(u8, existing.type_id, record.type_id) and
                            std.mem.eql(u8, existing.language_key, record.language_key)))
                        {
                            try kept.append(alloc, existing);
                        }
                    }
                    state.transforms = kept;
                    try state.transforms.append(alloc, record);
                }
            }
        },
        else => unreachable,
    }
}

/// Derive one ALTER of a PostgreSQL object kind
/// beyond tables: replace the mutated record,
/// and follow renames and schema moves into
/// dependent modeled objects.
fn deriveAlterObject(alloc: std.mem.Allocator, ctx: anytype, state: *DeriveState, stmt: *const ast.Statement) DeriveError!void {
    const diags_before = ctx.diags.len;
    switch (stmt.kind) {
        .alter_index => |ai| {
            if (try ctx.alterIndex(ai)) |outcome| {
                if (ctx.diags.len == diags_before) state.indexes.items()[outcome.index] = outcome.value;
            }
        },
        .alter_sequence => |as| {
            if (try ctx.alterSequence(as)) |outcome| {
                if (ctx.diags.len == diags_before) state.sequences.items()[outcome.index] = outcome.value;
            }
        },
        .alter_type => |at| {
            if (try ctx.alterType(at)) |outcome| {
                if (ctx.diags.len == diags_before) {
                    const old = state.types.items()[outcome.index];
                    state.types.items()[outcome.index] = outcome.value;
                    followTypeRename(state, old, outcome.value);
                }
            }
        },
        .alter_domain => |ad| {
            if (try ctx.alterDomain(ad)) |outcome| {
                if (ctx.diags.len == diags_before) {
                    const old = state.types.items()[outcome.index];
                    state.types.items()[outcome.index] = outcome.value;
                    followTypeRename(state, old, outcome.value);
                }
            }
        },
        .alter_function => |af| {
            if (try ctx.alterFunction(af)) |outcome| {
                if (ctx.diags.len == diags_before) {
                    const old = state.functions.items()[outcome.index];
                    state.functions.items()[outcome.index] = outcome.value;
                    followFunctionRename(alloc, state, old, outcome.value);
                }
            }
        },
        .alter_materialized_view => |amv| {
            if (try ctx.checkAlterMaterializedView(amv)) |index| {
                if (ctx.diags.len == diags_before) {
                    switch (amv.action) {
                        .rename_column => |rename| {
                            const from_key = try ctx.nameKey(rename.from);
                            for (@constCast(state.tables.items()[index].columns)) |*column| {
                                if (std.mem.eql(u8, column.key, from_key)) {
                                    column.name = ctx.nameText(rename.to);
                                    column.key = try ctx.nameKey(rename.to);
                                }
                            }
                        },
                        .rename_to => |new_name| {
                            state.tables.items()[index].name = ctx.nameText(new_name);
                            state.tables.items()[index].key = try ctx.nameKey(new_name);
                        },
                        .set_schema => |schema| {
                            state.tables.items()[index].schema_key =
                                ctx.relationSchemaKey(try ctx.nameKey(schema));
                        },
                        else => {},
                    }
                }
            }
        },
        .alter_operator => |ao| {
            try ctx.checkAlterOperator(ao);
        },
        .alter_aggregate => |aa| {
            const index = try ctx.checkAlterAggregate(aa);
            if (ctx.diags.len == diags_before) {
                if (index) |i| {
                    switch (aa.action) {
                        .rename_to => |new_name| {
                            state.aggregates.items()[i].name = ctx.nameText(new_name);
                            state.aggregates.items()[i].key = try ctx.nameKey(new_name);
                        },
                        .set_schema => |schema| {
                            state.aggregates.items()[i].schema_key =
                                ctx.relationSchemaKey(try ctx.nameKey(schema));
                        },
                        .owner_to => {},
                    }
                }
            }
        },
        .alter_rule => |ar| {
            if (try ctx.checkAlterRule(ar)) |index| {
                if (ctx.diags.len == diags_before) {
                    state.rules.items()[index].name = ctx.nameText(ar.rename_to);
                    state.rules.items()[index].key = try ctx.nameKey(ar.rename_to);
                }
            }
        },
        .alter_policy => |ap| {
            if (try ctx.checkAlterPolicy(ap)) |index| {
                if (ctx.diags.len == diags_before and ap.action == .rename_to) {
                    state.policies.items()[index].name = ctx.nameText(ap.action.rename_to);
                    state.policies.items()[index].key = try ctx.nameKey(ap.action.rename_to);
                }
            }
        },
        .alter_role => |ar| {
            const index = try ctx.checkAlterRole(ar);
            if (ctx.diags.len == diags_before) {
                if (index) |i| {
                    switch (ar.action) {
                        .options => |options| {
                            if (options.options.login) |login| {
                                state.roles.items()[i].login = login;
                            }
                            if (options.options.superuser) |superuser| {
                                state.roles.items()[i].superuser = superuser;
                            }
                        },
                        .rename_to => |new_name| {
                            state.roles.items()[i].name = ctx.nameText(new_name);
                            state.roles.items()[i].key = try ctx.nameKey(new_name);
                        },
                        else => {},
                    }
                }
            }
        },
        .alter_publication => |ap| {
            if (try ctx.alterPublication(ap)) |outcome| {
                if (ctx.diags.len == diags_before) state.publications.items()[outcome.index] = outcome.value;
            }
        },
        .alter_subscription => |as| {
            if (try ctx.alterSubscription(as)) |outcome| {
                if (ctx.diags.len == diags_before) state.subscriptions.items()[outcome.index] = outcome.value;
            }
        },
        .alter_foreign_data_wrapper => |v| {
            if (try ctx.alterForeignDataWrapper(v)) |outcome| {
                if (ctx.diags.len == diags_before) {
                    const old_key = state.foreign_data_wrappers.items()[outcome.index].key;
                    state.foreign_data_wrappers.items()[outcome.index] = outcome.value;
                    if (!std.mem.eql(u8, old_key, outcome.value.key)) {
                        for (state.foreign_servers.items()) |*server| {
                            if (std.mem.eql(u8, server.fdw_key, old_key)) {
                                server.fdw_key = outcome.value.key;
                            }
                        }
                    }
                }
            }
        },
        .alter_server => |v| {
            if (try ctx.alterServer(v)) |outcome| {
                if (ctx.diags.len == diags_before) {
                    const old_key = state.foreign_servers.items()[outcome.index].key;
                    state.foreign_servers.items()[outcome.index] = outcome.value;
                    if (!std.mem.eql(u8, old_key, outcome.value.key)) {
                        for (state.user_mappings.items()) |*mapping| {
                            if (std.mem.eql(u8, mapping.server_key, old_key)) {
                                mapping.server_key = outcome.value.key;
                            }
                        }
                        for (state.subscriptions.items()) |*subscription| {
                            if (std.mem.eql(u8, subscription.server_key, old_key)) {
                                subscription.server_key = outcome.value.key;
                            }
                        }
                        for (state.tables.items()) |*table| {
                            if (table.is_foreign and
                                std.mem.eql(u8, table.foreign_server_key, old_key))
                            {
                                table.foreign_server_key = outcome.value.key;
                            }
                        }
                    }
                }
            }
        },
        .alter_user_mapping => |v| {
            if (try ctx.alterUserMapping(v)) |outcome| {
                if (ctx.diags.len == diags_before) state.user_mappings.items()[outcome.index] = outcome.value;
            }
        },
        .alter_language => |v| {
            if (try ctx.alterLanguage(v)) |outcome| {
                if (ctx.diags.len == diags_before) {
                    const old_key = state.languages.items()[outcome.index].key;
                    state.languages.items()[outcome.index] = outcome.value;
                    if (!std.mem.eql(u8, old_key, outcome.value.key)) {
                        for (state.functions.items()) |*function| {
                            if (std.mem.eql(u8, function.language_key, old_key)) {
                                function.language_key = outcome.value.key;
                            }
                        }
                    }
                }
            }
        },
        .alter_tablespace => |v| {
            if (try ctx.alterTablespace(v)) |outcome| {
                if (ctx.diags.len == diags_before) state.tablespaces.items()[outcome.index] = outcome.value;
            }
        },
        .alter_collation => |v| {
            if (try ctx.alterCollation(v)) |outcome| {
                if (ctx.diags.len == diags_before) {
                    const old = state.collations.items()[outcome.index];
                    state.collations.items()[outcome.index] = outcome.value;
                    // Column collations follow a
                    // rename or schema move.
                    for (state.tables.items()) |*table| {
                        for (@constCast(table.columns)) |*column| {
                            if (std.mem.eql(u8, column.collation, old.key) and
                                std.mem.eql(u8, column.collation_schema_key, old.schema_key))
                            {
                                column.collation = outcome.value.key;
                                column.collation_schema_key = outcome.value.schema_key;
                            }
                        }
                    }
                }
            }
        },
        .alter_conversion => |v| {
            if (try ctx.alterConversion(v)) |outcome| {
                if (ctx.diags.len == diags_before) state.conversions.items()[outcome.index] = outcome.value;
            }
        },
        .alter_database => |v| {
            if (try ctx.alterDatabase(v)) |outcome| {
                if (ctx.diags.len == diags_before) state.databases.items()[outcome.index] = outcome.value;
            }
        },
        .alter_system => |v| {
            try ctx.checkAlterSystem(v);
        },
        .alter_event_trigger => |v| {
            if (try ctx.alterEventTrigger(v)) |outcome| {
                if (ctx.diags.len == diags_before) state.event_triggers.items()[outcome.index] = outcome.value;
            }
        },
        .alter_statistics => |v| {
            if (try ctx.alterStatistics(v)) |outcome| {
                if (ctx.diags.len == diags_before) state.statistics.items()[outcome.index] = outcome.value;
            }
        },
        .alter_extension => |v| {
            if (try ctx.alterExtension(v)) |outcome| {
                if (ctx.diags.len == diags_before) state.extensions.items()[outcome.index] = outcome.value;
            }
        },
        .alter_operator_class => |v| {
            if (try ctx.alterOperatorClass(v)) |outcome| {
                if (ctx.diags.len == diags_before) state.opclasses.items()[outcome.index] = outcome.value;
            }
        },
        .alter_view => |v| {
            if (try ctx.checkAlterView(v)) |index| {
                if (ctx.diags.len == diags_before) {
                    var table = &state.tables.items()[index];
                    switch (v.action) {
                        .rename_to => |name| {
                            table.name = ctx.nameText(name);
                            table.key = try ctx.nameKey(name);
                        },
                        .owner_to => |name| {
                            table.owner_key = try ctx.nameKey(name);
                        },
                        .set_schema => |name| {
                            table.schema_key = ctx.relationSchemaKey(try ctx.nameKey(name));
                        },
                        .set_storage_params => |params| {
                            for (params.constItems()) |param| {
                                const param_key = try ctx.nameKey(param.name.parts.constItems()[param.name.parts.len - 1]);
                                if (std.mem.eql(u8, param_key, "check_option")) {
                                    table.check_option = true;
                                }
                            }
                        },
                        .reset_storage_params => |names| {
                            for (names.constItems()) |name| {
                                const param_key = try ctx.nameKey(name.parts.constItems()[name.parts.len - 1]);
                                if (std.mem.eql(u8, param_key, "check_option")) {
                                    table.check_option = false;
                                }
                            }
                        },
                        .alter_column => |alter_column| {
                            const column_key = try ctx.nameKey(alter_column.column);
                            for (@constCast(table.columns)) |*column| {
                                if (std.mem.eql(u8, column.key, column_key)) {
                                    column.has_default = alter_column.set_default != null;
                                }
                            }
                        },
                        .rename_column => |rename| {
                            const from_key = try ctx.nameKey(rename.from);
                            for (@constCast(table.columns)) |*column| {
                                if (std.mem.eql(u8, column.key, from_key)) {
                                    column.name = ctx.nameText(rename.to);
                                    column.key = try ctx.nameKey(rename.to);
                                }
                            }
                        },
                    }
                }
            }
        },
        .alter_trigger => |v| {
            if (try ctx.checkAlterTrigger(v)) |index| {
                if (ctx.diags.len == diags_before) {
                    switch (v.action) {
                        .rename_to => |name| {
                            state.triggers.items()[index].name = ctx.nameText(name);
                            state.triggers.items()[index].key = try ctx.nameKey(name);
                        },
                        else => {},
                    }
                }
            }
        },
        .alter_text_search => |v| {
            if (try ctx.alterTextSearch(v)) |outcome| {
                if (ctx.diags.len == diags_before) {
                    const old = state.text_search.items()[outcome.index];
                    state.text_search.items()[outcome.index] = outcome.value;
                    // Bound identities and mapping
                    // dictionaries follow a rename
                    // or schema move.
                    if (!std.mem.eql(u8, old.key, outcome.value.key) or
                        !std.mem.eql(u8, old.schema_key, outcome.value.schema_key))
                    {
                        const old_identity = try std.fmt.allocPrint(alloc, "{s}.{s}", .{ old.schema_key, old.key });
                        const new_identity = try std.fmt.allocPrint(alloc, "{s}.{s}", .{ outcome.value.schema_key, outcome.value.key });
                        for (state.text_search.items()) |*object| {
                            if (std.mem.eql(u8, object.bound_key, old.key) and
                                std.mem.eql(u8, object.bound_schema_key, old.schema_key))
                            {
                                object.bound_key = outcome.value.key;
                                object.bound_schema_key = outcome.value.schema_key;
                            }
                            for (@constCast(object.mappings)) |*mapping| {
                                for (@constCast(mapping.dictionaries)) |*dict| {
                                    if (std.mem.eql(u8, dict.*, old_identity)) {
                                        dict.* = new_identity;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        },
        .alter_schema => |v| {
            if (try ctx.alterSchema(v)) |outcome| {
                if (ctx.diags.len == diags_before) {
                    const old_key = state.schemas.items()[outcome.index].key;
                    state.schemas.items()[outcome.index] = outcome.value;
                    if (!std.mem.eql(u8, old_key, outcome.value.key)) {
                        followSchemaRename(alloc, state, old_key, outcome.value.key);
                    }
                }
            }
        },
        else => unreachable,
    }
}

/// A renamed or moved type keeps its dependent
/// columns, domains, and signatures pointing at
/// it, as PostgreSQL tracks identity, not names.
fn followTypeRename(state: *DeriveState, old: model.UserType, new: model.UserType) void {
    if (std.mem.eql(u8, old.key, new.key) and std.mem.eql(u8, old.schema_key, new.schema_key)) return;
    for (state.tables.items()) |*table| {
        for (@constCast(table.columns)) |*column| {
            if (std.mem.eql(u8, column.type_key, old.key) and
                std.mem.eql(u8, column.type_schema_key, old.schema_key))
            {
                column.type_key = new.key;
                column.type_schema_key = new.schema_key;
            }
        }
    }
    for (state.types.items()) |*ty| {
        for (@constCast(ty.attrs)) |*attr| {
            if (std.mem.eql(u8, attr.type_key, old.key) and
                std.mem.eql(u8, attr.type_schema_key, old.schema_key))
            {
                attr.type_key = new.key;
                attr.type_schema_key = new.schema_key;
            }
        }
    }
}

fn followFunctionRename(alloc: std.mem.Allocator, state: *DeriveState, old: model.UserFunction, new: model.UserFunction) void {
    if (std.mem.eql(u8, old.key, new.key) and std.mem.eql(u8, old.schema_key, new.schema_key)) return;
    const old_id = std.fmt.allocPrint(alloc, "{s}.{s}", .{ old.schema_key, old.key }) catch return;
    const new_id = std.fmt.allocPrint(alloc, "{s}.{s}", .{ new.schema_key, new.key }) catch return;
    for (state.tables.items()) |*table| {
        for (@constCast(table.view_function_keys)) |*used| {
            if (std.mem.eql(u8, used.*, old_id)) used.* = new_id;
        }
    }
}

const ParsedAll = parse_with.ParsedOwned;

fn parseAll(alloc: std.mem.Allocator, source: []const u8, mode: parse_dialect.Mode, out_diag: *errors.Diagnostic) !ParsedAll {
    return parse_with.parseOwned(alloc, source, mode, out_diag);
}

/// The SELECT INTO target of a query body, if
/// any: the first select core carries it.
fn selectIntoTarget(body: *const ast.QueryBody) ?ast.SelectCore.IntoTarget {
    return switch (body.kind) {
        .select => |core| core.into,
        .set_op => |set_op| selectIntoTarget(set_op.left),
        .paren => |query| selectIntoTarget(query.body),
        .values => null,
    };
}

/// Derive a SELECT INTO statement: validate the
/// query and target, then register the created
/// table. Other query statements are not DDL and
/// are reported unchecked.
fn deriveSelectInto(alloc: std.mem.Allocator, ctx: anytype, state: *DeriveState, stmt: *const ast.Statement) DeriveError!void {
    const query = stmt.kind.query;
    const into = selectIntoTarget(query.body) orelse {
        try ctx.noteUnchecked(stmt.span, "non-DDL statement ignored during derivation");
        return;
    };
    const diags_before = ctx.diags.len;
    const outcome = try ctx.checkQuery(query, null);
    if (ctx.diags.len != diags_before) return;
    const parts = into.name.parts.constItems();
    const key = try ctx.nameKey(parts[parts.len - 1]);
    var schema_key: []const u8 = ctx.default_schema_key;
    if (parts.len == 2) {
        schema_key = ctx.relationSchemaKey(try ctx.nameKey(parts[0]));
    }
    var columns: mem.SmallVector(model.Column, 8) = .{};
    for (outcome.cols) |rc| {
        try columns.append(alloc, .{
            .name = rc.name,
            .key = try ctx.rawKey(rc.name),
            .class = rc.class,
            .nullable = rc.nullable,
            .element_class = rc.element_class,
            .type_key = rc.type_key,
            .type_schema_key = rc.type_schema_key,
        });
    }
    try state.tables.append(alloc, .{
        .name = ctx.nameText(parts[parts.len - 1]),
        .key = key,
        .columns = try mem.finishSlice(alloc, model.Column, columns.constItems()),
        .temp = into.temp,
        .schema_key = schema_key,
    });
}

/// The owner match key of a REASSIGN or DROP
/// OWNED role specification. The session-role
/// specifications name the current owner.
fn ownedRoleKey(ctx: anytype, grantee: *const ast.Grant.Grantee) DeriveError![]const u8 {
    return switch (grantee.kind) {
        .role => |name| try ctx.nameKey(name),
        else => "",
    };
}

fn reassignOwned(state: *DeriveState, from_key: []const u8, to_key: []const u8) void {
    inline for (.{ "tables", "functions", "sequences", "types", "schemas", "extensions", "opclasses", "aggregates", "publications", "subscriptions", "foreign_data_wrappers", "foreign_servers", "languages", "tablespaces", "collations", "conversions", "databases", "event_triggers", "statistics", "text_search" }) |field| {
        for (@field(state, field).items()) |*item| {
            if (std.mem.eql(u8, item.owner_key, from_key)) {
                item.owner_key = to_key;
            }
        }
    }
}

fn dropOwned(alloc: std.mem.Allocator, state: *DeriveState, key: []const u8, cascade: bool) DeriveError!void {
    if (key.len == 0) return;
    // User mappings for the role are owned by it.
    {
        var kept: mem.SmallVector(model.UserMapping, 2) = .{};
        for (state.user_mappings.constItems()) |mapping| {
            if (!std.mem.eql(u8, mapping.role_key, key)) {
                try kept.append(alloc, mapping);
            }
        }
        state.user_mappings = kept;
    }
    if (cascade) {
        // Dependents of owned foreign data
        // wrappers and servers drop with them.
        for (state.foreign_data_wrappers.constItems()) |fdw| {
            if (!std.mem.eql(u8, fdw.owner_key, key)) continue;
            for (state.foreign_servers.constItems()) |server| {
                if (std.mem.eql(u8, server.fdw_key, fdw.key)) {
                    try removeServerDependents(alloc, state, server.key);
                }
            }
            var kept: mem.SmallVector(model.ForeignServer, 2) = .{};
            for (state.foreign_servers.constItems()) |server| {
                if (!std.mem.eql(u8, server.fdw_key, fdw.key)) {
                    try kept.append(alloc, server);
                }
            }
            state.foreign_servers = kept;
        }
        for (state.foreign_servers.constItems()) |server| {
            if (std.mem.eql(u8, server.owner_key, key)) {
                try removeServerDependents(alloc, state, server.key);
            }
        }
    }
    inline for (.{ "tables", "functions", "sequences", "types", "schemas", "extensions", "opclasses", "aggregates", "publications", "subscriptions", "foreign_data_wrappers", "foreign_servers", "languages", "collations", "conversions", "event_triggers", "statistics", "text_search" }) |field| {
        const vector = &@field(state, field);
        var kept: @TypeOf(vector.*) = .{};
        for (vector.constItems()) |item| {
            if (!std.mem.eql(u8, item.owner_key, key) or key.len == 0) {
                try kept.append(alloc, item);
            }
        }
        vector.* = kept;
    }
}

/// A renamed schema carries its modeled
/// objects with it: every schema key naming
/// the old schema follows.
fn followSchemaRename(
    alloc: std.mem.Allocator,
    state: *DeriveState,
    old_key: []const u8,
    new_key: []const u8,
) void {
    _ = alloc;
    inline for (.{
        "tables",     "indexes",     "functions",  "sequences",
        "types",      "extensions",  "opclasses",  "aggregates",
        "collations", "conversions", "statistics", "text_search",
    }) |field| {
        for (@field(state, field).items()) |*item| {
            if (std.mem.eql(u8, item.schema_key, old_key)) {
                item.schema_key = new_key;
            }
        }
    }
    for (state.tables.items()) |*table| {
        if (std.mem.eql(u8, table.partition_parent_schema_key, old_key)) {
            table.partition_parent_schema_key = new_key;
        }
        for (@constCast(table.columns)) |*column| {
            if (std.mem.eql(u8, column.type_schema_key, old_key)) {
                column.type_schema_key = new_key;
            }
            if (std.mem.eql(u8, column.collation_schema_key, old_key)) {
                column.collation_schema_key = new_key;
            }
        }
    }
    for (state.triggers.items()) |*trigger| {
        if (std.mem.eql(u8, trigger.table_schema_key, old_key)) {
            trigger.table_schema_key = new_key;
        }
    }
    for (state.policies.items()) |*policy| {
        if (std.mem.eql(u8, policy.table_schema_key, old_key)) {
            policy.table_schema_key = new_key;
        }
    }
    for (state.rules.items()) |*rule| {
        if (std.mem.eql(u8, rule.table_schema_key, old_key)) {
            rule.table_schema_key = new_key;
        }
    }
    for (state.statistics.items()) |*statistics| {
        if (std.mem.eql(u8, statistics.table_schema_key, old_key)) {
            statistics.table_schema_key = new_key;
        }
    }
    for (state.event_triggers.items()) |*trigger| {
        if (std.mem.eql(u8, trigger.function_schema_key, old_key)) {
            trigger.function_schema_key = new_key;
        }
    }
    for (state.sequences.items()) |*sequence| {
        if (std.mem.eql(u8, sequence.owned_by_table_schema_key, old_key)) {
            sequence.owned_by_table_schema_key = new_key;
        }
    }
}
