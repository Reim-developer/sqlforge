//! Identifier extraction: role-tagged name occurrences
//! over parsed statements.
//!
//! The syntactic layer (`walkNames`, `allNames`,
//! `columnRefs`, `tableRefs`) classifies every
//! identifier occurrence by its syntactic role and
//! reports spans that slice the source exactly. It
//! needs no schema and claims no resolution: every
//! occurrence carries state `syntactic` (or
//! `definition` for names that introduce a binding).
//!
//! The resolved layer (`analyze`) runs the schema
//! checker with its resolution log attached and merges
//! the recorded resolutions into the occurrences, so
//! each reference carries the checker's own verdict:
//! `resolved` with the identity it resolved to,
//! `unresolved`, `ambiguous`, or `unchecked` when the
//! checker deliberately does not validate the
//! construct. There is one resolution implementation:
//! the checker's.
//!
//! Ownership: collect helpers allocate the returned
//! slice with the caller's allocator. `Ref.name` and
//! target displays borrow from the parse interner and
//! the schema, which must outlive the slice.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const schema_mod = @import("schema");
const interner_mod = @import("interner");

const extract = @import("extract.zig");
const resolve_mod = @import("resolve.zig");

pub const Span = span_mod.Span;
pub const Name = ast.Name;
pub const SmallVector = mem.SmallVector;

/// The syntactic role of one identifier occurrence.
pub const Role = enum {
    /// A reference to a table, view, or CTE by name:
    /// FROM items, DML targets, index and trigger
    /// targets, foreign-key targets, DROP/ANALYZE/
    /// REINDEX names, `IN (table)`, qualified stars.
    table_reference,
    /// A name that creates a table, view, or virtual
    /// table, a SELECT INTO target, or an ALTER
    /// RENAME TO target.
    table_definition,
    /// A column reference in an expression or a
    /// column list that names existing columns:
    /// indexed columns, INCLUDE lists, foreign-key
    /// columns, USING columns, trigger UPDATE OF
    /// columns, ALTER column references.
    column_reference,
    /// A column written by a statement: INSERT column
    /// lists and SET assignment targets.
    column_target,
    /// A name that defines a column: CREATE TABLE
    /// column definitions, ADD COLUMN, CTE and view
    /// column-name lists, table-alias column lists,
    /// ALTER RENAME COLUMN targets.
    column_definition,
    /// A select-item or table alias that introduces a
    /// binding name.
    alias_definition,
    /// A common table expression name.
    cte_definition,
    /// A function or procedure name in a call.
    function_reference,
    /// A named function argument (`name => value`).
    named_argument,
    /// A window name in an OVER specification.
    window_reference,
    /// A WINDOW clause definition name.
    window_definition,
    /// An index name being created.
    index_definition,
    /// An index name being referenced (DROP INDEX,
    /// INDEXED BY).
    index_reference,
    /// A trigger name being created.
    trigger_definition,
    /// A trigger name being referenced (DROP TRIGGER).
    trigger_reference,
    /// A constraint name being defined.
    constraint_definition,
    /// A constraint name being referenced (ON CONFLICT
    /// targets, DROP CONSTRAINT).
    constraint_reference,
    /// A type name (CAST, column types, typed literals).
    type_name,
    /// A collation name (COLLATE, indexed columns).
    collation_reference,
    /// An EXTRACT field name.
    extract_field,
    /// A composite field access name (`base.field`).
    field_reference,
    /// A named parameter (`:name`, `@name`, `$name`).
    parameter,
    /// A schema name being referenced: PRAGMA and
    /// VACUUM qualifiers, and the schema part of a
    /// qualified definition name (`CREATE TABLE
    /// s.t`), which the checker validates separately
    /// from the definition itself.
    schema_reference,
    /// A schema name being defined (ATTACH ... AS).
    schema_definition,
    /// A PRAGMA name.
    pragma_name,
    /// A virtual-table module name.
    module_name,
    /// An index access method name (USING method).
    index_method,
    /// An operator class name on an indexed column.
    opclass_reference,
    /// A tablespace name.
    tablespace_name,
    /// An EXPLAIN option name.
    explain_option,
    /// A transaction name (BEGIN/COMMIT/ROLLBACK).
    transaction_name,
    /// A SAVEPOINT name being defined.
    savepoint_definition,
    prepared_definition,
    prepared_reference,
    privilege_name,
    database_name,
    foreign_data_wrapper_name,
    foreign_server_name,
    publication_name,
    subscription_name,
    conversion_name,
    statistics_name,
    text_search_name,
    rule_definition,
    policy_definition,
    policy_reference,
    role_definition,
    notify_channel,
    cursor_definition,
    /// A SAVEPOINT name being referenced (RELEASE,
    /// ROLLBACK TO).
    savepoint_reference,
    /// A table access method name (USING method).
    access_method,
    /// A TABLESAMPLE method name.
    tablesample_method,
    /// A sequence name (SEQUENCE NAME, OWNED BY).
    sequence_name,
    /// A storage parameter name in WITH (...).
    storage_parameter,
    /// A partition strategy name (PARTITION BY name).
    partition_strategy,
    /// A function or procedure name being defined.
    function_definition,
    /// A function argument name being defined.
    parameter_definition,
    /// A procedural language name (LANGUAGE).
    language_name,
    /// A configuration parameter name (a SET
    /// clause of a function definition).
    configuration_parameter,
    /// A type or domain name being defined.
    type_definition,
    /// A sequence name being defined.
    sequence_definition,
    /// An extension name.
    extension_name,
    /// An operator class or family name being
    /// defined.
    operator_class_definition,
    /// An operator class or family name being
    /// referenced.
    operator_class_reference,
    /// A role name (AUTHORIZATION).
    role_reference,
    /// A rule name (ENABLE RULE).
    rule_reference,
    /// A cursor name (WHERE CURRENT OF).
    cursor_reference,

    /// True for roles that introduce a binding.
    pub fn isDefinition(role: Role) bool {
        return switch (role) {
            .table_definition,
            .column_definition,
            .alias_definition,
            .cte_definition,
            .window_definition,
            .index_definition,
            .trigger_definition,
            .constraint_definition,
            .schema_definition,
            .savepoint_definition,
            .function_definition,
            .parameter_definition,
            .type_definition,
            .sequence_definition,
            .operator_class_definition,
            .cursor_definition,
            => true,
            else => false,
        };
    }
};

/// The resolution state of one occurrence.
pub const State = enum {
    /// Syntactic extraction only; no schema verdict.
    syntactic,
    /// The occurrence introduces a binding.
    definition,
    /// The checker resolved the name; `target` holds
    /// the identity it resolved to.
    resolved,
    /// The checker found no such name.
    unresolved,
    /// The checker found the name ambiguous.
    ambiguous,
    /// The checker deliberately does not validate
    /// this construct (reported, never silently
    /// passed), or never examined it (for example
    /// names inside trigger bodies).
    unchecked,
};

/// The identity a resolved occurrence resolved to.
/// Displays borrow from the schema or the parse
/// interner.
pub const Target = struct {
    kind: enum { column, table, cte, alias, function, collation, type_name, extract_field, schema, index, trigger },
    /// Binding display: table name, alias, or function
    /// name, by kind.
    binding_display: []const u8 = "",
    /// Column display for column targets.
    column_display: []const u8 = "",
    /// Checker binding identity for column targets;
    /// equal ids denote the same FROM binding.
    binding_id: u32 = 0,
};

/// One identifier occurrence.
pub const Ref = struct {
    role: Role,
    /// The principal name: the final component of a
    /// qualified name.
    name: Name,
    /// The full occurrence span. For qualified names
    /// this is the whole dotted name; it slices the
    /// source to the exact written text.
    span: Span,
    /// The qualifier component of a qualified name
    /// (the binding or schema part), when present.
    qualifier: ?Name = null,
    state: State = .syntactic,
    /// Resolution identity; set when state is
    /// `resolved`.
    target: ?Target = null,
};

/// Visit every identifier occurrence in `stmt` in
/// AST traversal order. The visitor may fail with
/// `error.OutOfMemory`, which aborts the walk. The
/// collect helpers below return occurrences in
/// source order.
pub fn walkNames(
    stmt: *const ast.Statement,
    ctx: anytype,
    comptime visit: fn (@TypeOf(ctx), Ref) error{OutOfMemory}!void,
) error{OutOfMemory}!void {
    return extract.walkStatement(stmt, ctx, visit);
}

/// Collect every identifier occurrence in `stmt`.
/// The caller owns the returned slice.
pub fn allNames(
    alloc: std.mem.Allocator,
    stmt: *const ast.Statement,
) error{OutOfMemory}![]Ref {
    return collect(alloc, stmt, null);
}

/// Collect column occurrences: `column_reference`
/// and `column_target` roles.
pub fn columnRefs(
    alloc: std.mem.Allocator,
    stmt: *const ast.Statement,
) error{OutOfMemory}![]Ref {
    return collect(alloc, stmt, .columns);
}

/// Collect table references (`table_reference` role).
pub fn tableRefs(
    alloc: std.mem.Allocator,
    stmt: *const ast.Statement,
) error{OutOfMemory}![]Ref {
    return collect(alloc, stmt, .tables);
}

const Filter = enum { columns, tables };

fn collect(
    alloc: std.mem.Allocator,
    stmt: *const ast.Statement,
    filter: ?Filter,
) error{OutOfMemory}![]Ref {
    const Ctx = struct {
        alloc: std.mem.Allocator,
        filter: ?Filter,
        out: SmallVector(Ref, 8) = .{},

        fn visit(self: *@This(), ref: Ref) error{OutOfMemory}!void {
            if (self.filter) |f| {
                const keep = switch (f) {
                    .columns => ref.role == .column_reference or ref.role == .column_target,
                    .tables => ref.role == .table_reference,
                };
                if (!keep) return;
            }
            try self.out.append(self.alloc, ref);
        }
    };
    var ctx: Ctx = .{ .alloc = alloc, .filter = filter };
    errdefer ctx.out.deinit(alloc);
    try walkNames(stmt, &ctx, Ctx.visit);
    // Traversal order becomes source order: a stable
    // sort by span start keeps the schema part of a
    // qualified definition ahead of the definition
    // occurrence it shares a start with.
    std.sort.block(Ref, ctx.out.items(), {}, struct {
        fn lessThan(_: void, a: Ref, b: Ref) bool {
            return a.span.start < b.span.start;
        }
    }.lessThan);
    const out = try mem.finishSlice(alloc, Ref, ctx.out.constItems());
    ctx.out.deinit(alloc);
    return out;
}

/// The result of resolved extraction: occurrences with
/// checker resolution states, plus the checker report
/// they were derived from. The report owns an arena;
/// call `deinit`.
pub const Analysis = struct {
    refs: []Ref,
    report: schema_mod.Report,
    alloc: std.mem.Allocator,

    pub fn deinit(self: *Analysis) void {
        self.alloc.free(self.refs);
        self.report.deinit();
    }
};

/// Extract occurrences and resolve them against
/// `schema` with the schema checker's own resolution
/// core. The statement's names resolve through
/// `interner`; spans index into `source`. References
/// the checker never examined (for example names
/// inside trigger bodies) carry state `unchecked`.
pub fn analyze(
    alloc: std.mem.Allocator,
    schema: *const schema_mod.Schema,
    interner: *const interner_mod.Interner,
    source: []const u8,
    stmt: *const ast.Statement,
    options: schema_mod.Options,
) schema_mod.checker.CheckError!Analysis {
    return resolve_mod.analyze(alloc, schema, interner, source, stmt, options);
}

test {
    _ = extract;
    _ = resolve_mod;
}
