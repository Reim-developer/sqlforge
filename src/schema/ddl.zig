//! Data definition validation and schema derivation from DDL
//! //! statements, shared by the checker and the deriver.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const dialect_mod = @import("dialect.zig");
const context_mod = @import("context.zig");
const machine_mod = @import("machine.zig");
const textscan = @import("textscan.zig");
const Dialect = model.Dialect;
const builtins_mod = @import("builtins.zig");
const pg_catalog = @import("pg_catalog.zig");
const tableSpan = context_mod.tableSpan;
const DdlExprRules = context_mod.DdlExprRules;

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const TypeClass = model.TypeClass;
const Table = model.Table;
const Column = model.Column;
const Diagnostic = model.Diagnostic;
const ResultColumn = model.ResultColumn;
const Expr = ast.Expr;
const Statement = ast.Statement;

const ColInfo = context_mod.ColInfo;
const Scope = context_mod.Scope;
const ExprInfo = context_mod.ExprInfo;
const CheckError = context_mod.CheckError;

pub fn checkDdlExpr(self: anytype, expr: *const Expr, scope: *Scope, rules: DdlExprRules) CheckError!ExprInfo {
    const before = self.diags.len;
    const info = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false, .allow_set_returning = false });
    if (info.has_subquery) {
        try self.fail(expr.span, .constraint_violation, "", "subquery not allowed in {s}", .{rules.what});
    }
    if (!rules.allow_column_refs) {
        // A column reference here is a constraint
        // violation; resolution failures against the
        // table scope would only add noise, so drop
        // unknown-column diagnostics from this expr
        // and report the violation once.
        var saw_ref = info.refs.len > 0;
        var kept: SmallVector(Diagnostic, 4) = .{};
        var dropped: SmallVector(Span, 4) = .{};
        for (self.diags.constItems()[before..]) |d| {
            if (d.kind == .unknown_column) {
                saw_ref = true;
                try dropped.append(self.alloc, d.span);
            } else {
                try kept.append(self.alloc, d);
            }
        }
        if (saw_ref) {
            self.diags.len = before;
            for (kept.constItems()) |d| try self.diags.append(self.alloc, d);
            // Resolution records for dropped diagnostics
            // drop with them, so the log stays in
            // agreement with the reported diagnostics.
            self.rewriteResolutionLog(dropped.constItems());
            try self.fail(expr.span, .constraint_violation, "", "column reference not allowed in {s}", .{rules.what});
        }
    }
    return info;
}

/// Reject non-deterministic function calls and
/// CURRENT_* literals in an expression SQLite requires
/// to be deterministic (generated columns, partial
/// index predicates). Determinism is a prepare-time
/// rejection in SQLite, unlike affinity typing.
pub fn checkDeterministic(self: anytype, expr: *const Expr, what: []const u8) CheckError!void {
    // PostgreSQL requires immutable expressions in
    // generated columns and index expressions and
    // predicates; stable functions (now()) reject as
    // well as volatile ones (random()).
    const immutable_mode = self.dialect.determinism_mode == .immutable;
    const CtxT = @TypeOf(self.*);
    const Visitor = struct {
        ctx: *CtxT,
        what: []const u8,
        immutable_mode: bool,

        pub const Error = CheckError;

        pub fn visit(
            comptime T: type,
            comptime P: type,
            comptime U: type,
            v: *@This(),
            node: *const T,
            parent: ?*const P,
            comptime field: ?[]const u8,
            comptime variant: ?[]const u8,
        ) Error!ast.walk.WalkAction {
            _ = U;
            _ = parent;
            _ = field;
            _ = variant;
            if (T != Expr) return .descend;
            switch (node.kind) {
                .literal => |lit| {
                    switch (lit) {
                        .current_date, .current_time, .current_timestamp => {
                            try v.ctx.fail(node.span, .constraint_violation, "", "non-deterministic functions prohibited in {s}", .{v.what});
                        },
                        else => {},
                    }
                },
                .function_call => |call| {
                    const parts = call.name.parts.constItems();
                    const name = v.ctx.nameText(parts[parts.len - 1]);
                    // Determinism comes from the builtin
                    // table (builtins.zig): one source,
                    // consulted for every call. Unknown
                    // functions are rejected elsewhere
                    // as unknown, never guessed here.
                    const nondet = if (v.immutable_mode) blk: {
                        const lower = try std.ascii.allocLowerString(v.ctx.alloc, name);
                        if (std.mem.eql(u8, lower, "coalesce") or std.mem.eql(u8, lower, "greatest") or
                            std.mem.eql(u8, lower, "least") or std.mem.eql(u8, lower, "nullif")) break :blk false;
                        const cands = pg_catalog.lookupFunctions(lower);
                        if (cands.len == 0) break :blk false;
                        for (cands) |cand| {
                            if (cand.volatility == .immutable) break :blk false;
                        }
                        break :blk true;
                    } else if (builtins_mod.lookupBuiltinFolded(name, v.ctx.dialect)) |b| !b.deterministic else false;
                    // Date/time functions are deterministic
                    // for this rule in SQLite (date('now')
                    // is accepted in generated columns);
                    // only the CURRENT_* literals and
                    // nondeterministic builtins are
                    // prohibited.
                    if (nondet) {
                        try v.ctx.fail(node.span, .constraint_violation, name, "non-deterministic functions prohibited in {s}", .{v.what});
                    }
                },
                else => {},
            }
            return .descend;
        }
    };
    var visitor = Visitor{ .ctx = self, .what = what, .immutable_mode = immutable_mode };
    try ast.walk.walkCtx(expr, &visitor);
}

pub fn scopeFromColumns(self: anytype, table_name: []const u8, table_key: []const u8, columns: []const Column) CheckError!*Scope {
    var cols: SmallVector(ColInfo, 8) = .{};
    for (columns) |c| {
        try cols.append(self.alloc, .{
            .name = c.name,
            .key = c.key,
            .class = c.class,
            .nullable = c.nullable,
            .generated = c.generated,
            .primary_key = c.primary_key,
            .has_default = c.has_default,
            .generated_kind = c.generated_kind,
            .updatable = c.updatable,
            .declared = c.declared,
            .element_class = c.element_class,
        });
    }
    const scope = try self.newScope(null);
    try scope.bindings.append(self.alloc, self.makeBinding(table_key, table_name, try self.finish(ColInfo, 8, &cols), null));
    return scope;
}

fn fkTypeCompat(local: Column, target: Column) bool {
    if (local.type_key.len > 0 and std.mem.eql(u8, local.type_key, target.type_key) and
        std.mem.eql(u8, local.type_schema_key, target.type_schema_key)) return true;
    if (local.class == .any or target.class == .any) return true;
    if (local.class == target.class) {
        if (local.class == .array) {
            return local.element_class == target.element_class or
                local.element_class == .any or target.element_class == .any;
        }
        if (local.class == .other) {
            return std.mem.eql(u8, local.declared, target.declared);
        }
        return true;
    }
    // Money references numeric-family keys and the
    // reverse, matching assignment castability.
    if ((local.class == .money and target.class.isNumericFamily()) or
        (target.class == .money and local.class.isNumericFamily())) return true;
    return false;
}

fn keySetEql(a: []const []const u8, b: []const []const u8) bool {
    if (a.len != b.len) return false;
    for (a) |x| {
        var found = false;
        for (b) |y| {
            if (std.mem.eql(u8, x, y)) found = true;
        }
        if (!found) return false;
    }
    return true;
}

/// Validate a foreign key. SQLite defers target
/// validation to DML execution, so a missing target
/// is unchecked there. PostgreSQL validates at
/// CREATE: the target must exist, be a table, carry
/// a primary-key or unique constraint over exactly
/// the referenced columns, and the local column
/// types must be comparable with the target types.
pub fn validateForeignKey(self: anytype, fk: ast.ForeignKey, local: []const Column, span: Span, self_table: ?*const Table) CheckError!void {
    const immediate = self.dialect.fk_validation == .immediate;
    if (immediate) {
        // A SET NULL or SET DEFAULT column list is
        // admitted only for ON DELETE, and each
        // named column must be part of the key.
        if (fk.on_update) |action| {
            if (action.columns.len > 0) {
                try self.fail(span, .constraint_violation, "", "a column list with SET NULL or SET DEFAULT is only supported for ON DELETE actions", .{});
            }
        }
        if (fk.on_delete) |action| {
            for (action.columns.constItems()) |col_name| {
                const ckey = try self.nameKey(col_name);
                var part = false;
                for (local) |lc| {
                    if (std.mem.eql(u8, lc.key, ckey)) part = true;
                }
                if (!part) {
                    try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "column referenced in ON DELETE SET action must be part of foreign key: {s}", .{self.nameText(col_name)});
                }
            }
        }
    }
    const local_count = local.len;
    const parts = fk.table.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    const display = try self.qualifiedText(fk.table);
    if (immediate and fk.match != null and fk.match.? == .partial) {
        try self.fail(span, .constraint_violation, display, "MATCH PARTIAL is not implemented", .{});
    }
    var target: ?*const Table = null;
    if (parts.len == 2) {
        const schema_key = try self.nameKey(parts[0]);
        if (self.dialect.isCatalogSchema(schema_key)) {
            if (immediate) try self.fail(span, .constraint_violation, display, "referenced relation is not a table: {s}", .{display});
            return;
        }
        if (!self.knownSchema(schema_key)) {
            if (immediate) {
                try self.fail(span, .unknown_schema, display, "schema does not exist: {s}", .{self.nameText(parts[0])});
            } else {
                try self.noteUnchecked(span, "foreign key target table");
            }
            return;
        }
        target = self.findTableInSchema(key, schema_key);
    } else {
        target = self.findTable(key);
    }
    if (target == null and self_table != null and std.mem.eql(u8, self_table.?.key, key) and
        (parts.len == 1 or std.mem.eql(u8, self_table.?.schema_key, self.relationSchemaKey(try self.nameKey(parts[0])))))
    {
        target = self_table;
    }
    if (target == null) {
        if (immediate) {
            try self.fail(span, .unknown_table, display, "no such table: {s}", .{display});
            try self.recordResolution(fk.table.span, .table, .unresolved, "", "", 0);
        } else {
            try self.noteUnchecked(span, "foreign key target table");
            try self.recordResolution(fk.table.span, .table, .unchecked, "", "", 0);
        }
        return;
    }
    const t = target.?;
    try self.recordResolution(fk.table.span, .table, .resolved, t.name, "", 0);
    if (immediate and (t.is_view or t.virtual)) {
        try self.fail(span, .constraint_violation, display, "referenced relation is not a table: {s}", .{display});
        return;
    }
    // Referenced columns: the explicit list, or the
    // target primary key.
    var ref_cols: SmallVector(Column, 4) = .{};
    var ref_keys: SmallVector([]const u8, 4) = .{};
    if (fk.columns.len > 0) {
        if (fk.columns.len != local_count) {
            try self.fail(span, .arity_mismatch, display, "foreign key has {d} local columns but references {d}", .{ local_count, fk.columns.len });
        }
        for (fk.columns.constItems()) |col_name| {
            const ckey = try self.nameKey(col_name);
            if (t.column(ckey)) |col| {
                try self.recordResolution(col_name.span, .column, .resolved, t.name, col.name, 0);
                try ref_cols.append(self.alloc, col.*);
                try ref_keys.append(self.alloc, ckey);
            } else if (immediate) {
                try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                try self.recordResolution(col_name.span, .column, .unresolved, t.name, "", 0);
            } else {
                try self.noteUnchecked(col_name.span, "foreign key target column");
                try self.recordResolution(col_name.span, .column, .unchecked, t.name, "", 0);
            }
        }
    } else {
        for (t.columns) |c| {
            if (c.primary_key) {
                try ref_cols.append(self.alloc, c);
                try ref_keys.append(self.alloc, c.key);
            }
        }
        if (ref_cols.len != local_count) {
            if (immediate) {
                try self.fail(span, .arity_mismatch, display, "foreign key has {d} local columns but the target primary key has {d}", .{ local_count, ref_cols.len });
            } else {
                try self.noteUnchecked(span, "foreign key primary-key arity");
            }
        }
    }
    if (!immediate) return;
    // The referenced set must carry a primary-key or
    // unique constraint (or a non-partial unique
    // index over plain columns).
    var pk_keys: SmallVector([]const u8, 4) = .{};
    for (t.columns) |c| {
        if (c.primary_key) try pk_keys.append(self.alloc, c.key);
    }
    var unique_ok = pk_keys.len > 0 and keySetEql(pk_keys.constItems(), ref_keys.constItems());
    if (!unique_ok) {
        for (t.uniques) |set| {
            if (keySetEql(set, ref_keys.constItems())) unique_ok = true;
        }
    }
    if (!unique_ok) {
        for (self.indexes) |idx| {
            if (!idx.unique or idx.where_text.len > 0) continue;
            if (!std.mem.eql(u8, idx.table_key, t.key) or
                !std.mem.eql(u8, idx.schema_key, t.schema_key)) continue;
            var plain = idx.columns.len > 0;
            for (idx.columns) |c| {
                if (c.len == 0) plain = false;
            }
            if (plain and keySetEql(idx.columns, ref_keys.constItems())) unique_ok = true;
        }
    }
    if (!unique_ok and ref_keys.len == fk.columns.len) {
        try self.fail(span, .constraint_violation, display, "no unique constraint matching given keys for referenced table: {s}", .{display});
    }
    const n = @min(local.len, ref_cols.len);
    for (local[0..n], ref_cols.constItems()[0..n]) |lc, rc| {
        if (!fkTypeCompat(lc, rc)) {
            try self.fail(span, .type_mismatch, display, "foreign key constraint cannot be implemented: {s} and {s} are of incompatible types", .{ lc.name, rc.name });
        }
    }
}

/// The resolved target of a CREATE TABLE, VIEW, or
/// VIRTUAL TABLE: display name, match key, and temp
/// namespace, after the shared prologue (schema
/// qualification, temp-name qualification, duplicate
/// detection) has passed. Null when the prologue
/// already reported the failure.
const CreateTarget = struct {
    display: []const u8,
    key: []const u8,
    temp_ns: bool,
    /// Normalized schema key; empty for the main
    /// schema and for temporary relations.
    schema_key: []const u8 = "",
};

fn resolveCreateTarget(
    self: anytype,
    name: ast.QualifiedName,
    stmt_span: Span,
    temp: bool,
    if_not_exists: bool,
    exists_note: []const u8,
    duplicate_message: []const u8,
) CheckError!?CreateTarget {
    const parts = name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    var qualified_temp = false;
    var target_schema_key: []const u8 = self.default_schema_key;
    if (parts.len == 2) {
        const schema_key = try self.nameKey(parts[0]);
        if (self.dialect.isCatalogSchema(schema_key)) {
            try self.fail(name.span, .constraint_violation, display, "permission denied for schema: {s}", .{self.nameText(parts[0])});
            try self.recordResolution(parts[0].span, .schema, .resolved, self.nameText(parts[0]), "", 0);
            return null;
        }
        if (!self.knownSchema(schema_key)) {
            try self.fail(name.span, .unknown_schema, display, "no such schema: {s}", .{self.nameText(parts[0])});
            try self.recordResolution(parts[0].span, .schema, .unresolved, "", "", 0);
            return null;
        }
        qualified_temp = std.mem.eql(u8, schema_key, self.dialect.temp_schema);
        target_schema_key = self.relationSchemaKey(schema_key);
        try self.recordResolution(parts[0].span, .schema, .resolved, self.nameText(parts[0]), "", 0);
    } else if (parts.len >= 3) {
        try self.noteUnchecked(name.span, "three-part table name");
        try self.recordResolution(parts[0].span, .schema, .unchecked, "", "", 0);
    }
    if (temp and parts.len == 2 and !qualified_temp) {
        // SQLite requires an unqualified temp name;
        // PostgreSQL accepts pg_temp qualification
        // and rejects a non-temporary schema.
        if (self.dialect.object_namespace == .postgres) {
            try self.fail(name.span, .constraint_violation, display, "cannot create temporary relation in non-temporary schema", .{});
        } else {
            try self.fail(name.span, .constraint_violation, display, "temporary table name must be unqualified", .{});
        }
        return null;
    }
    if (temp and parts.len == 2 and qualified_temp and self.dialect.object_namespace != .postgres) {
        try self.fail(name.span, .constraint_violation, display, "temporary table name must be unqualified", .{});
        return null;
    }
    const temp_ns = temp or qualified_temp;
    if (temp_ns) target_schema_key = "";
    const collides = if (self.dialect.object_namespace == .postgres)
        self.relationNameTaken(key, if (temp_ns) self.dialect.temp_schema else target_schema_key)
    else
        self.findTableIn(key, temp_ns) != null;
    if (collides) {
        if (if_not_exists) {
            try self.noteUnchecked(stmt_span, exists_note);
            return null;
        }
        try self.fail(name.span, .duplicate_table, display, "{s}", .{duplicate_message});
        return null;
    }
    return .{ .display = display, .key = key, .temp_ns = temp_ns, .schema_key = target_schema_key };
}

pub fn deriveCreateTable(self: anytype, ct: *const ast.CreateTable) CheckError!?Table {
    return deriveCreateTableForm(self, ct, false);
}

/// Derive a CREATE TABLE or CREATE FOREIGN
/// TABLE relation. The foreign form admits
/// column OPTIONS and rejects the constraint
/// kinds PostgreSQL does not support on
/// foreign tables.
pub fn deriveCreateTableForm(self: anytype, ct: *const ast.CreateTable, foreign: bool) CheckError!?Table {
    const dup_msg = try std.fmt.allocPrint(self.alloc, "table already exists: {s}", .{self.nameText(ct.name.parts.constItems()[ct.name.parts.len - 1])});
    const target = (try resolveCreateTarget(self, ct.name, ct.span, ct.temp, ct.if_not_exists, "CREATE TABLE IF NOT EXISTS on an existing table", dup_msg)) orelse return null;
    const display = target.display;
    const key = target.key;
    const temp_ns = target.temp_ns;
    if (ct.as_query) |query| {
        try validateCreateTableOptions(self, ct, display);
        return try deriveCreateTableAs(self, ct, query, target);
    }
    if (ct.as_execute) |execute_stmt| {
        try validateCreateTableOptions(self, ct, display);
        return try deriveCreateTableAsExecute(self, ct, execute_stmt, target);
    }
    if (ct.of_type) |of_type| {
        try validateCreateTableOptions(self, ct, display);
        return try deriveOfType(self, ct, of_type, target);
    }

    if (self.dialect.max_table_columns) |cap| {
        if (ct.columns.len > cap) {
            try self.fail(ct.name.span, .too_many_columns, display, "too many columns on {s}", .{display});
            return null;
        }
    }
    try validateCreateTableOptions(self, ct, display);
    try validateForeignTableForm(self, ct, display, foreign);
    if (ct.partition_of) |po| {
        var table = (try derivePartitionOf(self, ct, po, target)) orelse return null;
        if (foreign) {
            table.is_foreign = true;
        }
        return table;
    }
    var columns: SmallVector(Column, 8) = .{};
    // INHERITS parents contribute their columns first;
    // a redeclared column of the same type merges.
    for (ct.inherits.constItems()) |parent_name| {
        const parent = try self.resolveTable(parent_name) orelse continue;
        if (parent.is_view or parent.virtual) {
            try self.fail(parent_name.span, .constraint_violation, parent.name, "inherited relation is not a table: {s}", .{parent.name});
            continue;
        }
        for (parent.columns) |pc| {
            var exists = false;
            for (columns.constItems()) |c| {
                if (std.mem.eql(u8, c.key, pc.key)) exists = true;
            }
            if (!exists) {
                var inherited = pc;
                inherited.primary_key = false;
                try columns.append(self.alloc, inherited);
            }
        }
        if (parent.checks.len > 0) {
            try self.noteUnchecked(ct.span, "inherited check constraints");
        }
    }
    const pk_defined = try createTablePass1(self, ct, display, &columns);
    var provisional: Table = .{
        .name = display,
        .key = key,
        .columns = columns.constItems(),
        .without_rowid = ct.without_rowid,
        .strict = ct.strict,
        .temp = temp_ns,
        .schema_key = target.schema_key,
    };
    try applyPkNullability(self, ct, display, &columns, pk_defined, &provisional);
    provisional.columns = columns.constItems();
    var uniques: SmallVector([]const []const u8, 2) = .{};
    var checks: SmallVector([]const u8, 2) = .{};
    var fk_refs: SmallVector(model.Identity, 2) = .{};
    try collectCreateTableDeps(self, ct, &provisional, &uniques, &checks, &fk_refs);
    provisional.uniques = uniques.constItems();
    try createTablePass2(self, ct, display, key, &columns, &provisional, &uniques);
    provisional.columns = columns.constItems();
    provisional.uniques = uniques.constItems();
    // Partitioning specification.
    var partitioned = false;
    var strategy: model.PartitionStrategy = .none;
    var partition_key_cols: []const []const u8 = &.{};
    if (ct.partition_by) |spec| {
        partitioned = true;
        strategy = switch (spec.strategy) {
            .range => .range,
            .list => .list,
            .hash => .hash,
            .other => |n| blk: {
                try self.fail(spec.span, .constraint_violation, self.nameText(n), "unrecognized partitioning strategy: {s}", .{self.nameText(n)});
                break :blk .none;
            },
        };
        var key_cols: SmallVector([]const u8, 4) = .{};
        const scope = try self.scopeFromColumns(display, key, columns.constItems());
        for (spec.keys.constItems()) |indexed| {
            try self.checkIndexedColumn(indexed, scope);
            switch (indexed.kind) {
                .column => |n| try key_cols.append(self.alloc, try self.nameKey(n)),
                .expr => try self.noteUnchecked(indexed.span, "partition key expression"),
            }
        }
        partition_key_cols = try self.finish([]const u8, 4, &key_cols);
        // A unique constraint on a partitioned table
        // must include every partitioning column.
        if (partition_key_cols.len > 0) {
            var pk_keys: SmallVector([]const u8, 4) = .{};
            for (columns.constItems()) |c| {
                if (c.primary_key) try pk_keys.append(self.alloc, c.key);
            }
            if (pk_keys.len > 0) {
                try checkPartitionUnique(self, ct.span, display, pk_keys.constItems(), partition_key_cols);
            }
            for (uniques.constItems()) |set| {
                try checkPartitionUnique(self, ct.span, display, set, partition_key_cols);
            }
        }
    }
    const constraints = try collectConstraints(self, ct, display, key, columns.constItems());
    // Generated columns must not form a reference
    // loop (SQLite rejects the CREATE). PostgreSQL
    // rejects generated references earlier, in
    // validateColumnDefExprs.
    if (self.dialect.generated_rules == .sqlite) {
        try self.checkGeneratedLoops(columns.constItems(), ct.span);
    }
    return .{
        .name = display,
        .key = key,
        .columns = try self.finish(Column, 8, &columns),
        .without_rowid = ct.without_rowid,
        .strict = ct.strict,
        .uniques = try self.finish([]const []const u8, 2, &uniques),
        .temp = temp_ns,
        .checks = try self.finish([]const u8, 2, &checks),
        .fk_refs = try self.finish(model.Identity, 2, &fk_refs),
        .constraints = constraints,
        .schema_key = target.schema_key,
        .partitioned = partitioned,
        .partition_strategy = strategy,
        .partition_key_cols = partition_key_cols,
        .is_foreign = foreign,
        .access_method_key = if (ct.access_method) |am| try self.nameKey(am) else "",
        .tablespace_key = if (ct.tablespace) |ts| try self.nameKey(ts) else "",
    };
}

/// Validate the foreign-table form rules: column
/// OPTIONS belong to foreign tables, and
/// primary key, unique, foreign key, and
/// exclusion constraints are not supported on
/// them, as PostgreSQL decides at CREATE.
fn validateForeignTableForm(self: anytype, ct: *const ast.CreateTable, display: []const u8, foreign: bool) CheckError!void {
    for (ct.columns.constItems()) |*def| {
        if (def.foreign_options_present and !foreign) {
            try self.fail(def.name.span, .constraint_violation, display, "relation is not a foreign table: {s}", .{display});
        }
        if (foreign) {
            _ = try self.checkForeignOptionsCreate(def.foreign_options.constItems());
            for (def.constraints.constItems()) |constraint| {
                switch (constraint.kind) {
                    .primary_key => try self.fail(constraint.span, .constraint_violation, display, "primary key constraints are not supported on foreign tables", .{}),
                    .unique => try self.fail(constraint.span, .constraint_violation, display, "unique constraints are not supported on foreign tables", .{}),
                    .references => try self.fail(constraint.span, .constraint_violation, display, "foreign key constraints are not supported on foreign tables", .{}),
                    else => {},
                }
            }
        }
    }
    if (foreign) {
        for (ct.constraints.constItems()) |constraint| {
            switch (constraint.kind) {
                .primary_key => try self.fail(constraint.span, .constraint_violation, display, "primary key constraints are not supported on foreign tables", .{}),
                .unique => try self.fail(constraint.span, .constraint_violation, display, "unique constraints are not supported on foreign tables", .{}),
                .foreign_key => try self.fail(constraint.span, .constraint_violation, display, "foreign key constraints are not supported on foreign tables", .{}),
                .exclude => try self.fail(constraint.span, .constraint_violation, display, "exclusion constraints are not supported on foreign tables", .{}),
                else => {},
            }
        }
        if (ct.partition_of) |po| {
            for (po.constraints.constItems()) |constraint| {
                switch (constraint.kind) {
                    .primary_key, .unique, .foreign_key, .exclude => try self.fail(constraint.span, .constraint_violation, display, "constraint is not supported on foreign tables", .{}),
                    else => {},
                }
            }
        }
    }
}

/// Validate the index options of a PRIMARY KEY,
/// UNIQUE, or EXCLUDE constraint: the storage
/// parameter names PostgreSQL admits on the
/// constraint index and the tablespace name.
pub fn validateIndexOptions(self: anytype, params: anytype, tablespace: ?ast.Name) CheckError!void {
    if (self.dialect.object_namespace != .postgres) return;
    const known_params = [_][]const u8{ "fillfactor", "deduplicate_items" };
    for (params.constItems()) |param| {
        const name = try std.ascii.allocLowerString(self.alloc, try self.qualifiedText(param.name));
        var known = false;
        for (known_params) |k| {
            if (std.mem.eql(u8, name, k)) known = true;
        }
        if (!known) {
            try self.fail(param.span, .constraint_violation, name, "unrecognized parameter: {s}", .{name});
        }
    }
    if (tablespace) |ts| {
        try self.checkTablespaceName(ts);
    }
}

/// Validate CREATE TABLE options PostgreSQL decides
/// at CREATE: access method, storage parameters,
/// and tablespace names must exist in the modeled
/// catalog scope.
fn validateCreateTableOptions(self: anytype, ct: *const ast.CreateTable, display: []const u8) CheckError!void {
    if (self.dialect.collation_mode == .mysql_catalog) {
        var charset: ?[]const u8 = null;
        for (ct.mysql_options) |opt| {
            const oname = self.nameText(opt.name);
            if (std.ascii.eqlIgnoreCase(oname, "charset") or
                std.ascii.eqlIgnoreCase(oname, "character set") or
                std.ascii.eqlIgnoreCase(oname, "default charset") or
                std.ascii.eqlIgnoreCase(oname, "default character set"))
            {
                if (opt.value == .name) {
                    charset = self.nameText(opt.value.name);
                    try self.validateMysqlCharset(opt.span, charset.?);
                }
            }
        }
        for (ct.mysql_options) |opt| {
            const oname = self.nameText(opt.name);
            if (std.ascii.eqlIgnoreCase(oname, "collate") or
                std.ascii.eqlIgnoreCase(oname, "default collate"))
            {
                if (opt.value == .name)
                    try self.validateMysqlCollation(opt.span, self.nameText(opt.value.name), charset);
            }
        }
        return;
    }
    if (self.dialect.object_namespace != .postgres) return;
    if (ct.access_method) |am| {
        const name = try self.nameKey(am);
        const kind = self.accessMethodKind(name);
        if (kind == null) {
            try self.fail(am.span, .constraint_violation, self.nameText(am), "access method does not exist: {s}", .{self.nameText(am)});
        } else if (kind.? != .table) {
            try self.fail(am.span, .constraint_violation, self.nameText(am), "access method is not of type TABLE: {s}", .{self.nameText(am)});
        }
    }
    const known_params = [_][]const u8{
        "fillfactor",                          "autovacuum_enabled",                    "autovacuum_vacuum_threshold",
        "autovacuum_vacuum_scale_factor",      "autovacuum_analyze_threshold",          "autovacuum_analyze_scale_factor",
        "autovacuum_vacuum_cost_delay",        "autovacuum_vacuum_cost_limit",          "autovacuum_freeze_min_age",
        "autovacuum_freeze_max_age",           "autovacuum_freeze_table_age",           "autovacuum_multixact_freeze_min_age",
        "autovacuum_multixact_freeze_max_age", "autovacuum_multixact_freeze_table_age", "log_autovacuum_min_duration",
        "user_catalog_table",                  "parallel_workers",                      "toast_tuple_target",
        "toast.fillfactor",                    "toast.autovacuum_enabled",
    };
    for (ct.storage_params.constItems()) |param| {
        const name = try std.ascii.allocLowerString(self.alloc, try self.qualifiedText(param.name));
        var known = false;
        for (known_params) |k| {
            if (std.mem.eql(u8, name, k)) known = true;
        }
        if (!known) {
            try self.fail(param.span, .constraint_violation, name, "unrecognized parameter: {s}", .{name});
        }
    }
    if (ct.tablespace) |ts| {
        try self.checkTablespaceName(ts);
        const name = try self.nameKey(ts);
        if (std.mem.eql(u8, name, "pg_global")) {
            try self.fail(ts.span, .constraint_violation, self.nameText(ts), "only shared relations can be placed in pg_global tablespace", .{});
        }
    }
    if (ct.on_commit != null and !ct.temp) {
        try self.noteUnchecked(ct.span, "ON COMMIT on a non-temporary table");
    }
    _ = display;
}

fn checkPartitionUnique(self: anytype, span: Span, display: []const u8, set: []const []const u8, partition_cols: []const []const u8) CheckError!void {
    for (partition_cols) |pc| {
        var found = false;
        for (set) |c| {
            if (std.mem.eql(u8, c, pc)) found = true;
        }
        if (!found) {
            try self.fail(span, .constraint_violation, display, "unique constraint on partitioned table must include all partitioning columns", .{});
            return;
        }
    }
}

/// Validate a partition bound against the parent
/// strategy and key column types.
pub fn validatePartitionBound(self: anytype, parent: *const Table, bound: ast.PartitionBound, span: Span) CheckError!void {
    const scope = try self.scopeFromColumns(parent.name, parent.key, parent.columns);
    const check_value = struct {
        fn run(ctx: anytype, sc: *Scope, par: *const Table, expr: *const Expr, key_index: usize) CheckError!void {
            const info = try ctx.checkDdlExpr(expr, sc, .{ .allow_column_refs = false, .what = "partition bound" });
            if (key_index < par.partition_key_cols.len) {
                if (par.column(par.partition_key_cols[key_index])) |col| {
                    try ctx.checkAssignable(expr.span, &.{
                        .name = col.name,
                        .key = col.key,
                        .class = col.class,
                        .nullable = col.nullable,
                        .element_class = col.element_class,
                    }, info, false);
                }
            }
        }
    }.run;
    switch (bound) {
        .default => {},
        .in_ => |values| {
            if (parent.partition_strategy != .list) {
                try self.fail(span, .constraint_violation, parent.name, "invalid bound specification for partition", .{});
                return;
            }
            for (values.constItems()) |v| {
                if (v.kind == .row) {
                    for (v.kind.row.constItems(), 0..) |elem, i| {
                        try check_value(self, scope, parent, elem, i);
                    }
                } else {
                    try check_value(self, scope, parent, v, 0);
                }
            }
        },
        .range => |r| {
            if (parent.partition_strategy != .range) {
                try self.fail(span, .constraint_violation, parent.name, "invalid bound specification for partition", .{});
                return;
            }
            if (parent.partition_key_cols.len > 0 and
                (r.from.len != parent.partition_key_cols.len or r.to.len != parent.partition_key_cols.len))
            {
                try self.fail(span, .arity_mismatch, parent.name, "partition bound arity does not match partitioning columns", .{});
            }
            for (r.from.constItems(), 0..) |item, i| {
                if (item == .expr) try check_value(self, scope, parent, item.expr, i);
            }
            for (r.to.constItems(), 0..) |item, i| {
                if (item == .expr) try check_value(self, scope, parent, item.expr, i);
            }
        },
        .hash => |h| {
            if (parent.partition_strategy != .hash) {
                try self.fail(span, .constraint_violation, parent.name, "invalid bound specification for partition", .{});
                return;
            }
            if (h.modulus <= 0 or h.remainder < 0 or h.remainder >= h.modulus) {
                try self.fail(span, .constraint_violation, parent.name, "invalid hash partition bound", .{});
            }
        },
    }
}

fn derivePartitionOf(self: anytype, ct: *const ast.CreateTable, po: *const ast.PartitionOf, target: CreateTarget) CheckError!?Table {
    _ = ct;
    const parent = try self.resolveTable(po.parent) orelse return null;
    if (!parent.partitioned) {
        try self.fail(po.parent.span, .constraint_violation, parent.name, "table is not partitioned: {s}", .{parent.name});
        return null;
    }
    try validatePartitionBound(self, parent, po.bound, po.span);
    for (po.columns.constItems()) |pc| {
        const ckey = try self.nameKey(pc.name);
        if (parent.column(ckey) == null) {
            try self.fail(pc.name.span, .unknown_column, self.nameText(pc.name), "no such column: {s}", .{self.nameText(pc.name)});
        }
        if (pc.constraints.len > 0) {
            try self.noteUnchecked(pc.span, "partition column constraints");
        }
    }
    var uniques: SmallVector([]const []const u8, 2) = .{};
    var checks: SmallVector([]const u8, 2) = .{};
    const scope = try self.scopeFromColumns(parent.name, parent.key, parent.columns);
    for (po.constraints.constItems()) |constraint| {
        switch (constraint.kind) {
            .unique, .primary_key => |k| {
                var set: SmallVector([]const u8, 4) = .{};
                for (k.columns.constItems()) |indexed| {
                    try self.checkIndexedColumn(indexed, scope);
                    if (indexed.kind == .column) {
                        try set.append(self.alloc, try self.nameKey(indexed.kind.column));
                    }
                }
                if (set.len > 0) try uniques.append(self.alloc, try self.finish([]const u8, 4, &set));
            },
            .check => |chk| {
                const info = try self.checkDdlExpr(chk.expr, scope, .{ .allow_column_refs = true, .what = "CHECK constraint" });
                try self.checkBooleanOperand(chk.expr.span, info, "CHECK");
                try checks.append(self.alloc, chk.expr.span.slice(self.source));
            },
            .foreign_key => |fkc| {
                var local: SmallVector(Column, 4) = .{};
                for (fkc.columns.constItems()) |col_name| {
                    const ckey = try self.nameKey(col_name);
                    if (parent.column(ckey)) |col| try local.append(self.alloc, col.*);
                }
                try self.validateForeignKey(fkc.fk, local.constItems(), constraint.span, parent);
            },
            .exclude => try self.noteUnchecked(constraint.span, "EXCLUDE constraint"),
            .index => |def| {
                var set: SmallVector([]const u8, 4) = .{};
                for (def.columns.constItems()) |indexed| {
                    try self.checkIndexedColumn(indexed, scope);
                    if (indexed.kind == .column) try set.append(self.alloc, try self.nameKey(indexed.kind.column));
                }
                if (def.kind == .unique and set.len > 0) try uniques.append(self.alloc, try self.finish([]const u8, 4, &set));
            },
            .not_null => |col_name| {
                if (parent.column(try self.nameKey(col_name)) == null) {
                    try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                }
            },
            .empty => {},
        }
    }
    var columns: SmallVector(Column, 8) = .{};
    for (parent.columns) |c| try columns.append(self.alloc, c);
    return .{
        .name = target.display,
        .key = target.key,
        .columns = try self.finish(Column, 8, &columns),
        .uniques = try self.finish([]const []const u8, 2, &uniques),
        .temp = target.temp_ns,
        .checks = try self.finish([]const u8, 2, &checks),
        .partition_parent_key = parent.key,
        .partition_parent_schema_key = parent.schema_key,
        .schema_key = target.schema_key,
    };
}

/// Collect named constraints with PostgreSQL
/// auto-generated names, for ON CONFLICT ON
/// CONSTRAINT and DROP CONSTRAINT. SQLite keeps no
/// constraint registry.
fn collectConstraints(self: anytype, ct: *const ast.CreateTable, display: []const u8, key: []const u8, columns: []const Column) CheckError![]const model.Constraint {
    if (self.dialect.object_namespace != .postgres) return &.{};
    var out: SmallVector(model.Constraint, 4) = .{};
    const add = struct {
        fn run(ctx: anytype, list: *SmallVector(model.Constraint, 4), name: []const u8, kind: model.ConstraintKind, cols: []const []const u8, deferrable: bool, span: Span) CheckError!void {
            const ckey = try ctx.rawKey(name);
            for (list.constItems()) |existing| {
                if (std.mem.eql(u8, existing.key, ckey)) {
                    try ctx.fail(span, .duplicate_object, name, "constraint already exists: {s}", .{name});
                    return;
                }
            }
            if ((kind == .primary_key or kind == .unique) and
                (ctx.findTable(ckey) != null or ctx.findIndex(ckey) != null))
            {
                try ctx.fail(span, .duplicate_object, name, "relation already exists: {s}", .{name});
                return;
            }
            try list.append(ctx.alloc, .{
                .name = name,
                .key = ckey,
                .kind = kind,
                .columns = cols,
                .deferrable = deferrable,
            });
        }
    }.run;
    for (ct.columns.constItems()) |def| {
        const col_key = try self.nameKey(def.name);
        var deferrable = false;
        for (def.constraints.constItems()) |constraint| {
            if (constraint.kind == .deferrable and !constraint.kind.deferrable.not_deferrable) {
                deferrable = true;
            }
        }
        for (def.constraints.constItems()) |constraint| {
            const explicit: ?[]const u8 = if (constraint.name) |n| self.nameText(n) else null;
            const cols = try mem.finishSlice(self.alloc, []const u8, &.{col_key});
            switch (constraint.kind) {
                .primary_key => try add(self, &out, explicit orelse try std.fmt.allocPrint(self.alloc, "{s}_pkey", .{key}), .primary_key, cols, deferrable, constraint.span),
                .unique => try add(self, &out, explicit orelse try std.fmt.allocPrint(self.alloc, "{s}_{s}_key", .{ key, col_key }), .unique, cols, deferrable, constraint.span),
                .check => |chk| {
                    try add(self, &out, explicit orelse try std.fmt.allocPrint(self.alloc, "{s}_{s}_check", .{ key, col_key }), .check, cols, false, constraint.span);
                    if (chk.enforced == false and out.len > 0) {
                        out.items()[out.len - 1].enforced = false;
                    }
                },
                .not_null => try add(self, &out, explicit orelse try std.fmt.allocPrint(self.alloc, "{s}_{s}_not_null", .{ key, col_key }), .not_null, cols, false, constraint.span),
                .references => try add(self, &out, explicit orelse try std.fmt.allocPrint(self.alloc, "{s}_{s}_fkey", .{ key, col_key }), .foreign_key, cols, deferrable, constraint.span),
                else => {},
            }
        }
    }
    for (ct.constraints.constItems()) |constraint| {
        const explicit: ?[]const u8 = if (constraint.name) |n| self.nameText(n) else null;
        switch (constraint.kind) {
            .primary_key => |k| {
                if (self.dialect.max_index_columns) |cap| {
                    if (k.columns.len + k.include.len > cap)
                        try self.fail(constraint.span, .too_many_columns, display, "cannot use more than {d} columns in an index", .{cap});
                }
                var cols: SmallVector([]const u8, 4) = .{};
                for (k.columns.constItems()) |indexed| {
                    if (indexed.kind == .column) try cols.append(self.alloc, try self.nameKey(indexed.kind.column));
                }
                try add(self, &out, explicit orelse try std.fmt.allocPrint(self.alloc, "{s}_pkey", .{key}), .primary_key, try self.finish([]const u8, 4, &cols), false, constraint.span);
            },
            .unique => |k| {
                if (self.dialect.max_index_columns) |cap| {
                    if (k.columns.len + k.include.len > cap)
                        try self.fail(constraint.span, .too_many_columns, display, "cannot use more than {d} columns in an index", .{cap});
                }
                var cols: SmallVector([]const u8, 4) = .{};
                var suffix: SmallVector(u8, 32) = .{};
                for (k.columns.constItems()) |indexed| {
                    if (indexed.kind == .column) {
                        const ckey = try self.nameKey(indexed.kind.column);
                        try cols.append(self.alloc, ckey);
                        try suffix.append(self.alloc, '_');
                        for (ckey) |ch| try suffix.append(self.alloc, ch);
                    }
                }
                const auto = try std.fmt.allocPrint(self.alloc, "{s}{s}_key", .{ key, try self.finish(u8, 32, &suffix) });
                try add(self, &out, explicit orelse auto, .unique, try self.finish([]const u8, 4, &cols), false, constraint.span);
            },
            .check => {
                try add(self, &out, explicit orelse try std.fmt.allocPrint(self.alloc, "{s}_check", .{key}), .check, &.{}, false, constraint.span);
                if (constraint.enforced == false and out.len > 0) {
                    out.items()[out.len - 1].enforced = false;
                }
            },
            .not_null => |col_name| {
                const ckey = try self.nameKey(col_name);
                const cols = try mem.finishSlice(self.alloc, []const u8, &.{ckey});
                try add(self, &out, explicit orelse try std.fmt.allocPrint(self.alloc, "{s}_{s}_not_null", .{ key, ckey }), .not_null, cols, false, constraint.span);
            },
            .foreign_key => |fkc| {
                var cols: SmallVector([]const u8, 4) = .{};
                for (fkc.columns.constItems()) |col_name| {
                    try cols.append(self.alloc, try self.nameKey(col_name));
                }
                const first = if (cols.len > 0) cols.constItems()[0] else "";
                try add(self, &out, explicit orelse try std.fmt.allocPrint(self.alloc, "{s}_{s}_fkey", .{ key, first }), .foreign_key, try self.finish([]const u8, 4, &cols), false, constraint.span);
            },
            .exclude => try self.noteUnchecked(constraint.span, "EXCLUDE constraint"),
            .index => {},
            .empty => {},
        }
    }
    _ = columns;
    return self.finish(model.Constraint, 4, &out);
}

/// Simple bounds of a predicate, for partial-index
/// inference implication.
pub const PredicateBounds = struct {
    bounds: []const model.PredicateBound,
    complete: bool,
};

pub fn extractPredicateBounds(self: anytype, expr: *const Expr, table: *const Table) CheckError!PredicateBounds {
    var bounds: SmallVector(model.PredicateBound, 4) = .{};
    var complete = true;
    try extractBoundsInto(self, expr, table, &bounds, &complete);
    return .{ .bounds = try self.finish(model.PredicateBound, 4, &bounds), .complete = complete };
}

fn boundConstant(self: anytype, expr: *const Expr) CheckError!?[]const u8 {
    switch (expr.kind) {
        .literal => |lit| return switch (lit) {
            .number => |n| n,
            .string => |str| str,
            else => null,
        },
        .unary => |u| {
            if (u.op == .neg and u.expr.kind == .literal and u.expr.kind.literal == .number) {
                return try std.fmt.allocPrint(self.alloc, "-{s}", .{u.expr.kind.literal.number});
            }
            if (u.op == .pos and u.expr.kind == .literal and u.expr.kind.literal == .number) {
                return u.expr.kind.literal.number;
            }
            return null;
        },
        else => return null,
    }
}

fn extractBoundsInto(self: anytype, expr: *const Expr, table: *const Table, bounds: *SmallVector(model.PredicateBound, 4), complete: *bool) CheckError!void {
    switch (expr.kind) {
        .binary => |b| {
            if (b.op == .and_) {
                try extractBoundsInto(self, b.left, table, bounds, complete);
                try extractBoundsInto(self, b.right, table, bounds, complete);
                return;
            }
            const op: ?model.PredicateBoundOp = switch (b.op) {
                .lt => .lt,
                .le => .le,
                .gt => .gt,
                .ge => .ge,
                .eq => .eq,
                else => null,
            };
            if (op == null) {
                complete.* = false;
                return;
            }
            const flip = struct {
                fn f(o: model.PredicateBoundOp) model.PredicateBoundOp {
                    return switch (o) {
                        .lt => .gt,
                        .le => .ge,
                        .gt => .lt,
                        .ge => .le,
                        .eq => .eq,
                        .is_not_null => .is_not_null,
                    };
                }
            }.f;
            if (b.left.kind == .column and (try boundConstant(self, b.right)) != null) {
                const ckey = try self.nameKey(b.left.kind.column.last());
                if (table.column(ckey) != null) {
                    try bounds.append(self.alloc, .{ .column_key = ckey, .op = op.?, .value = (try boundConstant(self, b.right)).? });
                    return;
                }
            }
            if (b.right.kind == .column and (try boundConstant(self, b.left)) != null) {
                const ckey = try self.nameKey(b.right.kind.column.last());
                if (table.column(ckey) != null) {
                    try bounds.append(self.alloc, .{ .column_key = ckey, .op = flip(op.?), .value = (try boundConstant(self, b.left)).? });
                    return;
                }
            }
            complete.* = false;
        },
        .is_null => |n| {
            if (n.negated and n.expr.kind == .column) {
                const ckey = try self.nameKey(n.expr.kind.column.last());
                if (table.column(ckey) != null) {
                    try bounds.append(self.alloc, .{ .column_key = ckey, .op = .is_not_null });
                    return;
                }
            }
            complete.* = false;
        },
        else => complete.* = false,
    }
}

/// SELECT INTO target validation: the created
/// relation must not exist, its schema must be
/// modeled, and result column names must be unique.
/// PostgreSQL decides target existence at planning;
/// the checker mirrors that verdict.
pub fn validateSelectInto(self: anytype, into: ast.SelectCore.IntoTarget, cols: []const ResultColumn) CheckError!void {
    const parts = into.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    var temp_ns = into.temp;
    var target_schema_key: []const u8 = self.default_schema_key;
    if (parts.len == 2) {
        const schema_key = try self.nameKey(parts[0]);
        if (self.dialect.isCatalogSchema(schema_key)) {
            try self.fail(into.span, .constraint_violation, display, "permission denied for schema: {s}", .{self.nameText(parts[0])});
            return;
        }
        if (!self.knownSchema(schema_key)) {
            try self.fail(into.span, .unknown_schema, display, "schema does not exist: {s}", .{self.nameText(parts[0])});
            return;
        }
        const qualified_temp = std.mem.eql(u8, schema_key, self.dialect.temp_schema);
        if (into.temp and !qualified_temp) {
            try self.fail(into.span, .constraint_violation, display, "cannot create temporary relation in non-temporary schema", .{});
            return;
        }
        temp_ns = into.temp or qualified_temp;
        target_schema_key = self.relationSchemaKey(schema_key);
    }
    const collides = if (self.dialect.object_namespace == .postgres)
        self.relationNameTaken(key, if (temp_ns) self.dialect.temp_schema else target_schema_key)
    else
        self.findTableIn(key, temp_ns) != null or (!temp_ns and self.findIndex(key) != null);
    if (collides) {
        try self.fail(into.span, .duplicate_table, display, "relation already exists: {s}", .{display});
    }
    _ = cols;
}

/// CREATE TABLE AS: derive the table shape from
/// the query's result columns.
/// Derive CREATE TABLE AS EXECUTE: the prepared
/// statement's result columns name the table
/// columns, as in the AS query form.
fn deriveCreateTableAsExecute(self: anytype, ct: *const ast.CreateTable, execute_stmt: *const ast.ExecuteStmt, target: CreateTarget) CheckError!?Table {
    const result_columns = try self.checkExecute(execute_stmt);
    var columns: SmallVector(Column, 8) = .{};
    if (ct.as_columns.len > 0 and ct.as_columns.len != result_columns.len) {
        try self.fail(ct.span, .arity_mismatch, target.display, "column name list has {d} names for {d} columns", .{ ct.as_columns.len, result_columns.len });
    }
    for (result_columns, 0..) |rc, i| {
        var name = rc.name;
        var ckey = try self.rawKey(rc.name);
        if (i < ct.as_columns.len) {
            name = self.nameText(ct.as_columns.constItems()[i]);
            ckey = try self.nameKey(ct.as_columns.constItems()[i]);
        }
        for (columns.constItems()) |c| {
            if (std.mem.eql(u8, c.key, ckey)) {
                try self.fail(ct.span, .duplicate_column, name, "duplicate column name: {s}", .{name});
            }
        }
        try columns.append(self.alloc, .{
            .name = name,
            .key = ckey,
            .class = rc.class,
            .nullable = rc.nullable,
            .element_class = rc.element_class,
            .type_key = rc.type_key,
            .type_schema_key = rc.type_schema_key,
        });
    }
    if (result_columns.len == 0) {
        try self.noteUnchecked(ct.span, "CREATE TABLE AS EXECUTE columns");
    }
    return .{
        .name = target.display,
        .key = target.key,
        .columns = try self.finish(Column, 8, &columns),
        .temp = target.temp_ns,
        .schema_key = target.schema_key,
        .unknown_columns = result_columns.len == 0,
    };
}

/// Derive a typed table: the composite type's
/// attributes are the columns; element column
/// names must name attributes, and table
/// constraints check against them.
fn deriveOfType(self: anytype, ct: *const ast.CreateTable, of_type: *const ast.OfType, target: CreateTarget) CheckError!?Table {
    const parts = of_type.type_name.parts.constItems();
    const type_key = try self.nameKey(parts[parts.len - 1]);
    const schema_key = if (parts.len == 2)
        try self.nameKey(parts[0])
    else
        "";
    const user_type = self.findTypeIn(type_key, schema_key, parts.len == 1) orelse {
        try self.fail(of_type.type_name.span, .unknown_type, self.nameText(parts[parts.len - 1]), "type does not exist: {s}", .{self.nameText(parts[parts.len - 1])});
        try self.recordResolution(of_type.type_name.span, .type_name, .unresolved, "", "", 0);
        return null;
    };
    try self.recordResolution(of_type.type_name.span, .type_name, .resolved, user_type.name, "", 0);
    if (user_type.kind != .composite) {
        try self.fail(of_type.type_name.span, .constraint_violation, user_type.name, "type is not a composite type: {s}", .{user_type.name});
        return null;
    }
    var columns: SmallVector(Column, 8) = .{};
    for (user_type.attrs) |attr| {
        try columns.append(self.alloc, attr);
    }
    for (of_type.columns.constItems()) |pc| {
        const ckey = try self.nameKey(pc.name);
        var found: ?usize = null;
        for (columns.constItems(), 0..) |c, i| {
            if (std.mem.eql(u8, c.key, ckey)) found = i;
        }
        const index = found orelse {
            try self.fail(pc.name.span, .unknown_column, self.nameText(pc.name), "no such column: {s}", .{self.nameText(pc.name)});
            continue;
        };
        for (pc.constraints.constItems()) |constraint| {
            switch (constraint.kind) {
                .not_null => columns.items()[index].nullable = false,
                .null_ => columns.items()[index].nullable = true,
                .default => columns.items()[index].has_default = true,
                .generated => |generated| switch (generated) {
                    .identity_always => {
                        columns.items()[index].generated = true;
                        columns.items()[index].generated_kind = .identity_always;
                        columns.items()[index].updatable = false;
                        columns.items()[index].nullable = false;
                    },
                    .identity_by_default => {
                        columns.items()[index].generated = true;
                        columns.items()[index].generated_kind = .identity_by_default;
                    },
                    else => try self.noteUnchecked(pc.span, "typed table column constraint"),
                },
                .primary_key => {
                    columns.items()[index].primary_key = true;
                    columns.items()[index].nullable = false;
                },
                else => try self.noteUnchecked(pc.span, "typed table column constraint"),
            }
        }
    }
    var uniques: SmallVector([]const []const u8, 2) = .{};
    const scope = try self.scopeFromColumns(target.display, target.key, columns.constItems());
    for (of_type.constraints.constItems()) |constraint| {
        switch (constraint.kind) {
            .unique, .primary_key => |k| {
                var set: SmallVector([]const u8, 4) = .{};
                for (k.columns.constItems()) |indexed| {
                    try self.checkIndexedColumn(indexed, scope);
                    if (indexed.kind == .column) {
                        try set.append(self.alloc, try self.nameKey(indexed.kind.column));
                    }
                }
                if (set.len > 0) try uniques.append(self.alloc, try self.finish([]const u8, 4, &set));
            },
            .check => |chk| {
                const info = try self.checkExpr(chk.expr, scope, .{ .allow_agg = false, .allow_window = false, .allow_set_returning = false });
                try self.checkBooleanOperand(chk.expr.span, info, "CHECK");
            },
            else => try self.noteUnchecked(constraint.span, "typed table constraint"),
        }
    }
    _ = ct;
    return .{
        .name = target.display,
        .key = target.key,
        .columns = try self.finish(Column, 8, &columns),
        .temp = target.temp_ns,
        .schema_key = target.schema_key,
        .uniques = try self.finish([]const []const u8, 2, &uniques),
    };
}

fn deriveCreateTableAs(self: anytype, ct: *const ast.CreateTable, query: *const ast.Query, target: CreateTarget) CheckError!?Table {
    const display = target.display;
    const key = target.key;
    const temp_ns = target.temp_ns;
    const outcome = try self.checkQuery(query, null);
    var columns: SmallVector(Column, 8) = .{};
    const pg_naming = self.dialect.relation_column_naming == .postgres;
    if (ct.as_columns.len > 0 and ct.as_columns.len != outcome.cols.len) {
        try self.fail(ct.span, .arity_mismatch, display, "column name list has {d} names for {d} columns", .{ ct.as_columns.len, outcome.cols.len });
    }
    for (outcome.cols, 0..) |rc, i| {
        var name = rc.name;
        var ckey = try self.rawKey(rc.name);
        if (i < ct.as_columns.len) {
            name = self.nameText(ct.as_columns.constItems()[i]);
            ckey = try self.nameKey(ct.as_columns.constItems()[i]);
            for (columns.constItems()) |c| {
                if (std.mem.eql(u8, c.key, ckey)) {
                    try self.fail(ct.span, .duplicate_column, name, "duplicate column name: {s}", .{name});
                }
            }
        } else if (pg_naming) {
            for (columns.constItems()) |c| {
                if (std.mem.eql(u8, c.key, ckey)) {
                    try self.fail(ct.span, .duplicate_column, name, "column name repeated: {s}", .{name});
                }
            }
        } else {
            // SQLite renames duplicate result
            // columns of a CTAS with :1, :2, ...
            // suffixes.
            var suffix: usize = 1;
            while (true) {
                var dup = false;
                for (columns.constItems()) |c| {
                    if (std.mem.eql(u8, c.key, ckey)) dup = true;
                }
                if (!dup) break;
                name = try std.fmt.allocPrint(self.alloc, "{s}:{d}", .{ rc.name, suffix });
                ckey = try self.rawKey(name);
                suffix += 1;
            }
        }
        try columns.append(self.alloc, .{
            .name = name,
            .key = ckey,
            .class = rc.class,
            .nullable = rc.nullable,
            .element_class = rc.element_class,
            .type_key = rc.type_key,
            .type_schema_key = rc.type_schema_key,
        });
    }
    return .{
        .name = display,
        .key = key,
        .columns = try self.finish(Column, 8, &columns),
        .without_rowid = ct.without_rowid,
        .strict = ct.strict,
        .temp = temp_ns,
        .schema_key = target.schema_key,
    };
}

/// Pass 1: column names, types, and simple
/// constraint flags, then table primary keys so
/// pass 2 sees final PK flags. Returns whether a
/// primary key is defined.
fn createTablePass1(self: anytype, ct: *const ast.CreateTable, display: []const u8, columns: *SmallVector(Column, 8)) CheckError!bool {
    var pk_defined = false;
    // Pass 1: names, types, simple constraint flags.
    for (ct.columns.constItems()) |def| {
        // A redeclared inherited column of the same
        // type merges into the inherited column; a
        // different type is a conflict.
        if (ct.inherits.len > 0) {
            const def_key = try self.nameKey(def.name);
            var inherited_index: ?usize = null;
            for (columns.constItems(), 0..) |c, i| {
                if (std.mem.eql(u8, c.key, def_key)) inherited_index = i;
            }
            if (inherited_index) |idx| {
                var probe: SmallVector(Column, 8) = .{};
                const col = try self.columnFromDefPass1(def, ct.strict, &probe);
                const existing = columns.constItems()[idx];
                if (col.class != existing.class or
                    (col.declared.len > 0 and existing.declared.len > 0 and
                        !std.mem.eql(u8, col.declared, existing.declared) and
                        col.class == .other))
                {
                    try self.fail(def.span, .type_mismatch, col.name, "column has a type conflict: {s}", .{col.name});
                }
                if (col.primary_key) {
                    if (pk_defined) {
                        try self.fail(def.span, .constraint_violation, col.name, "table has more than one primary key", .{});
                    }
                    pk_defined = true;
                    columns.items()[idx].primary_key = true;
                }
                if (!col.nullable) columns.items()[idx].nullable = false;
                if (col.has_default) columns.items()[idx].has_default = true;
                continue;
            }
        }
        const col = try self.columnFromDefPass1(def, ct.strict, columns);
        if (col.primary_key) {
            if (pk_defined) {
                try self.fail(def.span, .constraint_violation, col.name, "table has more than one primary key", .{});
            }
            pk_defined = true;
        }
        try columns.append(self.alloc, col);
    }
    // Table constraints: primary keys first so pass 2
    // sees final PK flags.
    for (ct.constraints.constItems()) |constraint| {
        switch (constraint.kind) {
            .primary_key => |k| {
                if (pk_defined) {
                    try self.fail(constraint.span, .constraint_violation, display, "table has more than one primary key", .{});
                }
                pk_defined = true;
                for (k.columns.constItems()) |indexed| {
                    switch (indexed.kind) {
                        .column => |name| {
                            const ckey = try self.nameKey(name);
                            var found = false;
                            for (columns.items()) |*c| {
                                if (std.mem.eql(u8, c.key, ckey)) {
                                    c.primary_key = true;
                                    found = true;
                                }
                            }
                            if (!found) {
                                try self.fail(name.span, .unknown_column, self.nameText(name), "no such column: {s}", .{self.nameText(name)});
                                try self.recordResolution(name.span, .column, .unresolved, display, "", 0);
                            } else {
                                try self.recordResolution(name.span, .column, .resolved, display, self.nameText(name), 0);
                            }
                        },
                        .expr => |e| {
                            try self.fail(e.span, .constraint_violation, display, "expression in primary key", .{});
                        },
                    }
                }
            },
            .not_null => |col_name| {
                const ckey = try self.nameKey(col_name);
                var found = false;
                for (columns.items()) |*c| {
                    if (std.mem.eql(u8, c.key, ckey)) {
                        c.nullable = false;
                        found = true;
                    }
                }
                if (!found) {
                    try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                }
            },
            else => {},
        }
    }
    return pk_defined;
}

/// PK nullability and table-shape requirements
/// that follow from the primary key.
fn applyPkNullability(self: anytype, ct: *const ast.CreateTable, display: []const u8, columns: *SmallVector(Column, 8), pk_defined: bool, provisional: *const Table) CheckError!void {
    // PK nullability.
    for (columns.items()) |*c| {
        if (!c.primary_key) continue;
        if (self.dialect.primary_key_implies_not_null or ct.strict or ct.without_rowid) {
            c.nullable = false;
        } else if (provisional.hasIntegerPrimaryKey() and c.class == .integer) {
            c.nullable = false;
        }
    }
    if (ct.without_rowid and !pk_defined) {
        try self.fail(ct.span, .constraint_violation, display, "PRIMARY KEY missing on WITHOUT ROWID table: {s}", .{display});
    }
    if (self.dialect.stored_column_required and columns.len > 0) {
        var has_stored_column = false;
        for (columns.constItems()) |c| {
            if (!c.generated) has_stored_column = true;
        }
        if (!has_stored_column) {
            try self.fail(ct.span, .constraint_violation, display, "table must have at least one non-generated column: {s}", .{display});
        }
    }
}

/// Dependency records: unique sets from column
/// constraints, CHECK texts, and foreign-key
/// target references for ALTER DROP COLUMN.
fn collectCreateTableDeps(self: anytype, ct: *const ast.CreateTable, provisional: *const Table, uniques: *SmallVector([]const []const u8, 2), checks: *SmallVector([]const u8, 2), fk_refs: *SmallVector(model.Identity, 2)) CheckError!void {
    // Unique sets for UPSERT conflict-target
    // validation: column UNIQUE constraints first.
    for (ct.columns.constItems()) |def| {
        for (def.constraints.constItems()) |constraint| {
            if (constraint.kind == .unique) {
                const set = try mem.finishSlice(self.alloc, []const u8, &.{try self.nameKey(def.name)});
                try uniques.append(self.alloc, set);
            }
        }
    }
    // Dependency records for ALTER DROP COLUMN:
    // CHECK texts and foreign-key target references.
    for (ct.columns.constItems()) |def| {
        for (def.constraints.constItems()) |constraint| {
            switch (constraint.kind) {
                .check => |chk| try checks.append(self.alloc, chk.expr.span.slice(self.source)),
                .references => |fk| try self.collectFkRefs(fk_refs, fk, provisional),
                else => {},
            }
        }
    }
    for (ct.constraints.constItems()) |constraint| {
        switch (constraint.kind) {
            .check => |chk| try checks.append(self.alloc, chk.expr.span.slice(self.source)),
            .foreign_key => |fkc| try self.collectFkRefs(fk_refs, fkc.fk, provisional),
            else => {},
        }
    }
}

/// Pass 2: expression-bearing constraints
/// (column expressions, UNIQUE, CHECK, and
/// foreign keys) against the pass-1 shape.
fn createTablePass2(self: anytype, ct: *const ast.CreateTable, display: []const u8, key: []const u8, columns: *SmallVector(Column, 8), provisional: *Table, uniques: *SmallVector([]const []const u8, 2)) CheckError!void {
    // Pass 2: expression-bearing constraints.
    const scope = try self.scopeFromColumns(display, key, columns.constItems());
    for (ct.columns.constItems(), 0..) |def, ci| {
        try self.validateColumnDefExprs(def, ci, columns.items(), scope, provisional);
    }
    for (ct.constraints.constItems()) |constraint| {
        switch (constraint.kind) {
            .primary_key => |k| try self.validateIndexOptions(k.storage_params, k.tablespace),
            .empty => {},
            .exclude => |ex| {
                try self.validateIndexOptions(ex.storage_params, ex.tablespace);
                for (ex.elements.constItems()) |element| {
                    try self.checkIndexedColumn(element.column, scope);
                }
                try self.noteUnchecked(constraint.span, "EXCLUDE constraint");
            },
            .unique => |k| {
                try self.validateIndexOptions(k.storage_params, k.tablespace);
                var set: SmallVector([]const u8, 4) = .{};
                var all_columns = true;
                for (k.columns.constItems()) |indexed| {
                    if (indexed.kind == .expr) {
                        try self.fail(indexed.span, .constraint_violation, display, "expressions prohibited in PRIMARY KEY and UNIQUE constraints", .{});
                    }
                    try self.checkIndexedColumn(indexed, scope);
                    switch (indexed.kind) {
                        .column => |name| try set.append(self.alloc, try self.nameKey(name)),
                        .expr => all_columns = false,
                    }
                }
                if (all_columns and set.len > 0) {
                    try uniques.append(self.alloc, try self.finish([]const u8, 4, &set));
                }
            },
            .check => |chk| {
                const info = try self.checkDdlExpr(chk.expr, scope, .{ .allow_column_refs = true, .what = "CHECK constraint" });
                try self.checkBooleanOperand(chk.expr.span, info, "CHECK");
            },
            .foreign_key => |fkc| {
                for (fkc.columns.constItems()) |col_name| {
                    const ckey = try self.nameKey(col_name);
                    var found = false;
                    for (columns.constItems()) |c| {
                        if (std.mem.eql(u8, c.key, ckey)) found = true;
                    }
                    if (!found) {
                        try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                        try self.recordResolution(col_name.span, .column, .unresolved, display, "", 0);
                    } else {
                        try self.recordResolution(col_name.span, .column, .resolved, display, self.nameText(col_name), 0);
                    }
                }
                var local: SmallVector(Column, 4) = .{};
                for (fkc.columns.constItems()) |col_name| {
                    const ckey = try self.nameKey(col_name);
                    for (columns.constItems()) |c| {
                        if (std.mem.eql(u8, c.key, ckey)) try local.append(self.alloc, c);
                    }
                }
                provisional.uniques = uniques.constItems();
                try self.validateForeignKey(fkc.fk, local.constItems(), constraint.span, provisional);
            },
            .not_null => {},
            .index => |def| {
                for (def.columns.constItems()) |indexed| try self.checkIndexedColumn(indexed, scope);
                if (def.kind == .unique) {
                    var set: SmallVector([]const u8, 4) = .{};
                    var all_columns = true;
                    for (def.columns.constItems()) |indexed| switch (indexed.kind) {
                        .column => |name| try set.append(self.alloc, try self.nameKey(name)),
                        .expr => all_columns = false,
                    };
                    if (all_columns and set.len > 0) try uniques.append(self.alloc, try self.finish([]const u8, 4, &set));
                }
            },
        }
    }
}

pub fn columnFromDefPass1(self: anytype, def: ast.ColumnDef, strict_table: bool, existing: *SmallVector(Column, 8)) CheckError!Column {
    const display = self.nameText(def.name);
    const key = try self.nameKey(def.name);
    for (existing.constItems()) |c| {
        if (std.mem.eql(u8, c.key, key)) {
            try self.fail(def.name.span, .duplicate_column, display, "duplicate column name: {s}", .{display});
        }
    }
    var declared: []const u8 = "";
    var class: TypeClass = .any;
    var element_class: TypeClass = .any;
    var type_key: []const u8 = "";
    var type_schema_key: []const u8 = "";
    var domain_not_null = false;
    var domain_default = false;
    if (def.type_name) |ty| {
        const ti = try self.typeNameInfo(ty, .column);
        declared = ti.declared;
        class = ti.class;
        element_class = ti.element_class;
        type_key = ti.type_key;
        type_schema_key = ti.type_schema_key;
        domain_not_null = ti.not_null;
        domain_default = ti.has_default;
        if (strict_table and self.dialect.strict_table_rules) {
            const ok = std.mem.eql(u8, declared, "int") or
                std.mem.eql(u8, declared, "integer") or
                std.mem.eql(u8, declared, "real") or
                std.mem.eql(u8, declared, "text") or
                std.mem.eql(u8, declared, "blob") or
                std.mem.eql(u8, declared, "any");
            if (!ok) {
                try self.fail(ty.span, .constraint_violation, declared, "unknown datatype for STRICT table: {s}", .{declared});
            }
        }
    } else if (strict_table and self.dialect.strict_table_rules) {
        try self.fail(def.name.span, .constraint_violation, display, "missing datatype: {s}", .{display});
    } else if (self.dialect.column_type_required) {
        try self.fail(def.name.span, .unknown_type, display, "column has no type: {s}", .{display});
    }
    const is_serial = std.mem.eql(u8, declared, "serial") or
        std.mem.eql(u8, declared, "smallserial") or
        std.mem.eql(u8, declared, "bigserial") or
        std.mem.eql(u8, declared, "serial4") or
        std.mem.eql(u8, declared, "serial8") or
        std.mem.eql(u8, declared, "serial2");
    var col: Column = .{
        .name = display,
        .key = key,
        .declared = declared,
        .class = class,
        .element_class = element_class,
        .type_key = type_key,
        .type_schema_key = type_schema_key,
        .foreign_options = try self.checkForeignOptionsCreate(def.foreign_options.constItems()),
    };
    if (domain_not_null) col.nullable = false;
    if (domain_default) col.has_default = true;
    if (is_serial and self.dialect.column_type_required) {
        // Serial implies a sequence default and
        // NOT NULL.
        col.has_default = true;
        col.nullable = false;
    }
    var default_count: usize = 0;
    var saw_null = false;
    var saw_not_null = false;
    var saw_identity = false;
    for (def.constraints.constItems()) |constraint| {
        switch (constraint.kind) {
            .default => default_count += 1,
            .null_ => saw_null = true,
            .not_null => saw_not_null = true,
            .generated => |g| {
                if (g == .identity_always or g == .identity_by_default) saw_identity = true;
            },
            else => {},
        }
    }
    if (self.dialect.column_type_required) {
        if (default_count > 1 or (is_serial and default_count > 0)) {
            try self.fail(def.span, .constraint_violation, display, "multiple default values specified for column: {s}", .{display});
        }
        if (saw_null and saw_not_null) {
            try self.fail(def.span, .constraint_violation, display, "conflicting NULL/NOT NULL declarations for column: {s}", .{display});
        }
        if (saw_identity and (default_count > 0 or is_serial)) {
            try self.fail(def.span, .constraint_violation, display, "both default and identity specified for column: {s}", .{display});
        }
        if (saw_identity) {
            const ok_type = std.mem.eql(u8, declared, "smallint") or
                std.mem.eql(u8, declared, "integer") or
                std.mem.eql(u8, declared, "bigint") or
                std.mem.eql(u8, declared, "int2") or
                std.mem.eql(u8, declared, "int4") or
                std.mem.eql(u8, declared, "int8") or
                std.mem.eql(u8, declared, "int");
            if (!ok_type) {
                try self.fail(def.span, .constraint_violation, display, "identity column type must be smallint, integer, or bigint: {s}", .{display});
            }
        }
    }
    for (def.constraints.constItems()) |constraint| {
        switch (constraint.kind) {
            .primary_key => |pk| {
                col.primary_key = true;
                if (pk.autoincrement and class != .integer) {
                    try self.fail(constraint.span, .constraint_violation, display, "AUTOINCREMENT requires INTEGER PRIMARY KEY: {s}", .{display});
                }
            },
            .not_null => col.nullable = false,
            .null_ => {
                if (!is_serial and !saw_identity) col.nullable = true;
            },
            .unique, .empty => {},
            .check => {},
            .default => col.has_default = true,
            .references => {},
            .collate => |cname| {
                if (self.dialect.collation_mode == .mysql_catalog) {
                    var charset: ?[]const u8 = null;
                    for (def.constraints.constItems()) |other| {
                        if (other.kind == .character_set)
                            charset = self.nameText(other.kind.character_set);
                    }
                    try self.validateMysqlCollation(constraint.span, self.nameText(cname.name), charset);
                    col.collation = self.nameText(cname.name);
                } else if (self.dialect.collation_mode == .pg_catalog_immediate) {
                    try self.validateCollationImmediate(constraint.span, cname);
                    col.collation = try self.nameKey(cname.name);
                    col.collation_schema_key = if (cname.schema) |s| try self.nameKey(s) else "";
                    try self.recordResolution(cname.name.span, .collation, .resolved, self.nameText(cname.name), "", 0);
                } else {
                    col.collation = self.nameText(cname.name);
                    const text = self.nameText(cname.name);
                    const known = std.ascii.eqlIgnoreCase(text, "binary") or
                        std.ascii.eqlIgnoreCase(text, "nocase") or
                        std.ascii.eqlIgnoreCase(text, "rtrim");
                    if (!known) {
                        try self.fail(constraint.span, .unknown_collation, text, "no such collation sequence: {s}", .{text});
                        try self.recordResolution(cname.name.span, .collation, .unresolved, "", "", 0);
                    } else {
                        try self.recordResolution(cname.name.span, .collation, .resolved, text, "", 0);
                    }
                }
            },
            .generated => |g| {
                col.generated = true;
                switch (g) {
                    .identity_always => {
                        col.generated_kind = .identity_always;
                        col.has_default = true;
                        col.nullable = false;
                    },
                    .identity_by_default => {
                        col.generated_kind = .identity_by_default;
                        col.has_default = true;
                        col.nullable = false;
                    },
                    .stored => |e| {
                        col.generated_kind = .stored;
                        col.generated_expr = e.span.slice(self.source);
                        col.generated_stored = true;
                    },
                    .virtual => |e| {
                        col.generated_kind = .virtual;
                        col.generated_expr = e.span.slice(self.source);
                    },
                }
            },
            .deferrable => {},
            .auto_increment => {
                col.has_default = true;
                col.nullable = false;
            },
            .character_set => |cs| {
                try self.validateMysqlCharset(constraint.span, self.nameText(cs));
            },
            .comment, .visibility, .srid, .key, .unique_key => {},
            .on_update => {},
        }
    }
    return col;
}

pub fn validateColumnDefExprs(self: anytype, def: ast.ColumnDef, col_index_in: usize, columns: []Column, scope: *Scope, self_table: *const Table) CheckError!void {
    // The column index is by key: inherited columns
    // shift definition order.
    var col_index = col_index_in;
    const def_key = try self.nameKey(def.name);
    for (columns, 0..) |c, i| {
        if (std.mem.eql(u8, c.key, def_key)) col_index = i;
    }
    const col_info: ColInfo = if (col_index < columns.len) .{
        .name = columns[col_index].name,
        .key = columns[col_index].key,
        .class = columns[col_index].class,
        .nullable = columns[col_index].nullable,
        .element_class = columns[col_index].element_class,
    } else .{ .name = self.nameText(def.name), .key = def_key, .class = .any, .nullable = true };
    for (def.constraints.constItems()) |constraint| {
        switch (constraint.kind) {
            .check => |chk| {
                const info = try self.checkDdlExpr(chk.expr, scope, .{ .allow_column_refs = true, .what = "CHECK constraint" });
                try self.checkBooleanOperand(chk.expr.span, info, "CHECK");
            },
            .primary_key => |pk| try self.validateIndexOptions(pk.storage_params, pk.tablespace),
            .unique => |uq| try self.validateIndexOptions(uq.storage_params, uq.tablespace),
            .default => |e| {
                const info = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = false, .what = "DEFAULT" });
                if (self.dialect.default_type_checked) {
                    try self.checkAssignable(e.span, &col_info, info, false);
                }
            },
            .references => |fk| {
                const local: []const Column = if (col_index < columns.len)
                    columns[col_index..][0..1]
                else
                    &.{};
                try self.validateForeignKey(fk, local, constraint.span, self_table);
            },
            .generated => |g| {
                const gen_expr: ?*const Expr = switch (g) {
                    .stored => |e| e,
                    .virtual => |e| e,
                    .identity_always, .identity_by_default => null,
                };
                if (gen_expr) |e| {
                    const info = try self.checkDdlExpr(e, scope, .{ .allow_column_refs = true, .what = "generated column" });
                    try self.checkDeterministic(e, "generated columns");
                    if (self.dialect.generated_rules == .postgres) {
                        for (info.refs.constItems()) |r| {
                            const ref_index = r.resolved.col_index;
                            if (ref_index < columns.len and
                                (ref_index == col_index or columns[ref_index].generated_kind != .none))
                            {
                                try self.fail(e.span, .constraint_violation, columns[col_index].name, "generated column cannot reference another generated column: {s}", .{columns[col_index].name});
                                break;
                            }
                        }
                        if (def.type_name != null) {
                            try self.checkAssignable(e.span, &col_info, info, false);
                        }
                    }
                    if (def.type_name == null) {
                        columns[col_index].class = info.class;
                    }
                }
            },
            else => {},
        }
    }
}

/// Record column identities for a foreign
/// key's target columns (explicit, or the target's
/// primary key when omitted).
pub fn collectFkRefs(self: anytype, out: *SmallVector(model.Identity, 2), fk: ast.ForeignKey, self_table: *const Table) CheckError!void {
    const parts = fk.table.parts.constItems();
    const tkey = try self.nameKey(parts[parts.len - 1]);
    const target = if (parts.len == 2)
        self.findTableInSchema(tkey, try self.nameKey(parts[0]))
    else if (std.mem.eql(u8, tkey, self_table.key))
        self_table
    else
        self.findTable(tkey);
    const schema_key = if (target) |t| t.schema_key else if (parts.len == 2)
        self.relationSchemaKey(try self.nameKey(parts[0]))
    else
        "";
    if (fk.columns.len > 0) {
        for (fk.columns.constItems()) |col_name| {
            const ckey = try self.nameKey(col_name);
            try out.append(self.alloc, .{ .table = tkey, .column = ckey, .schema = schema_key });
        }
    } else if (target) |t| {
        for (t.columns) |c| {
            if (c.primary_key) {
                try out.append(self.alloc, .{ .table = tkey, .column = c.key, .schema = schema_key });
            }
        }
    }
}

/// Fail when generated columns reference each other
/// in a cycle. Edges come from identifier tokens in
/// the generated expressions (function names and
/// string literals excluded).
pub fn checkGeneratedLoops(self: anytype, columns: []const Column, span: Span) CheckError!void {
    // CREATE rejects loops made only of VIRTUAL
    // generated columns; loops through a STORED
    // column defer to INSERT/UPDATE prepare.
    if (try generatedLoopName(self.alloc, self.dialect, columns, true)) |name| {
        try self.fail(span, .generated_column_loop, name, "generated column loop on \"{s}\"", .{name});
    }
}

/// INSERT/UPDATE prepare rejects any generated
/// column loop in the target table.
pub fn checkGeneratedWriteLoops(self: anytype, table: *const Table, span: Span) CheckError!void {
    if (try generatedLoopName(self.alloc, self.dialect, table.columns, false)) |name| {
        try self.fail(span, .generated_column_loop, name, "generated column loop on \"{s}\"", .{name});
    }
}

fn generatedLoopName(alloc: std.mem.Allocator, dialect: Dialect, columns: []const Column, virtual_only: bool) CheckError!?[]const u8 {
    // state: 0 unvisited, 1 in stack, 2 done.
    var state: SmallVector(u8, 8) = .{};
    for (columns) |_| try state.append(alloc, 0);
    for (columns, 0..) |c, i| {
        if (!c.generated or state.constItems()[i] != 0) continue;
        if (virtual_only and c.generated_stored) continue;
        if (try generatedCycle(alloc, dialect, columns, state.items(), i, virtual_only)) {
            return c.name;
        }
    }
    return null;
}

fn generatedCycle(alloc: std.mem.Allocator, dialect: Dialect, columns: []const Column, state: []u8, index: usize, virtual_only: bool) CheckError!bool {
    state[index] = 1;
    const expr_text = columns[index].generated_expr;
    var edges: SmallVector([]const u8, 4) = .{};
    try collectIdentifierKeys(alloc, dialect, expr_text, &edges);
    for (edges.constItems()) |key| {
        for (columns, 0..) |other, j| {
            if (!other.generated or !std.mem.eql(u8, other.key, key)) continue;
            if (virtual_only and other.generated_stored) continue;
            if (state[j] == 1) return true;
            if (state[j] == 0 and try generatedCycle(alloc, dialect, columns, state, j, virtual_only)) return true;
        }
    }
    state[index] = 2;
    return false;
}

/// Collect identifier match keys from SQL text via
/// the shared lexer scanner, skipping function
/// names (identifiers followed by an open
/// parenthesis). String literals and comments never
/// contribute; quoted identifiers contribute their
/// decoded names.
fn collectIdentifierKeys(alloc: std.mem.Allocator, dialect: Dialect, text: []const u8, out: *SmallVector([]const u8, 4)) CheckError!void {
    for (try textscan.scanIdents(alloc, dialect, text)) |ident| {
        if (ident.followed_by_paren) continue;
        try out.append(alloc, try dialect.nameKeyAlloc(alloc, ident.text, ident.quoted));
    }
}

/// PostgreSQL auto-updatable view analysis: a view
/// over one base relation, with no DISTINCT, GROUP
/// BY, HAVING, LIMIT, set operation, or aggregate,
/// window, or subquery select items, accepts DML.
/// Expression columns are individually
/// non-updatable; the rest remain writable. Returns
/// one flag per result column, empty when the view
/// is not updatable at all.
/// True when a view select item contains an aggregate,
/// window, or subquery expression, which makes the
/// whole view non-updatable in PostgreSQL (unlike a
/// plain expression column, which is only itself
/// non-updatable).
fn viewItemBlocksUpdatable(self: anytype, expr: *const Expr) CheckError!bool {
    const Visitor = struct {
        ctx: @TypeOf(self),
        blocked: bool = false,
        pub const Error = CheckError;
        pub fn visit(
            comptime T: type,
            comptime P: type,
            comptime U: type,
            v: *@This(),
            node: *const T,
            parent: ?*const P,
            comptime field: ?[]const u8,
            comptime variant: ?[]const u8,
        ) Error!ast.walk.WalkAction {
            _ = U;
            _ = parent;
            _ = field;
            _ = variant;
            if (T != Expr) return .descend;
            switch (node.kind) {
                .subquery, .exists => v.blocked = true,
                .in_ => |in_expr| {
                    if (in_expr.source == .query) v.blocked = true;
                },
                .function_call => |call| {
                    if (call.over != null or call.within_group != null) v.blocked = true;
                    const parts = call.name.parts.constItems();
                    const lower = try std.ascii.allocLowerString(v.ctx.alloc, v.ctx.nameText(parts[parts.len - 1]));
                    for (pg_catalog.lookupFunctions(lower)) |cand| {
                        if (cand.kind == .aggregate or cand.kind == .ordered_set or cand.kind == .hypothetical or cand.kind == .window) {
                            v.blocked = true;
                        }
                    }
                },
                else => {},
            }
            return .descend;
        }
    };
    var visitor = Visitor{ .ctx = self };
    try ast.walk.walkCtx(expr, &visitor);
    return visitor.blocked;
}

fn viewUpdatableFlags(self: anytype, query: *const ast.Query, col_count: usize) CheckError![]const bool {
    if (self.dialect.object_namespace != .postgres) return &.{};
    if (query.with != null or query.limit != null) return &.{};
    if (query.body.kind != .select) return &.{};
    const core = query.body.kind.select;
    if (core.distinct != .all or core.group_by.len > 0 or core.having != null or core.into != null) return &.{};
    if (core.from.len != 1) return &.{};
    const from = core.from.constItems()[0];
    if (from.kind != .table) return &.{};
    const tref = from.kind.table;
    const parts = tref.name.parts.constItems();
    const tkey = try self.nameKey(parts[parts.len - 1]);
    const base = (if (parts.len == 2)
        self.findTableInSchema(tkey, self.relationSchemaKey(try self.nameKey(parts[0])))
    else
        self.findTable(tkey)) orelse return &.{};
    if (base.virtual) return &.{};
    if (base.is_view and !base.view_updatable) return &.{};
    var flags: SmallVector(bool, 8) = .{};
    for (core.items.constItems()) |item| {
        switch (item.kind) {
            .star, .qualified_star => {
                for (base.columns) |bc| {
                    if (!bc.hidden) try flags.append(self.alloc, bc.updatable);
                }
            },
            .expr => |ae| {
                if (try viewItemBlocksUpdatable(self, ae.expr)) return &.{};
                if (ae.expr.kind == .column) {
                    const ckey = try self.nameKey(ae.expr.kind.column.last());
                    const bc = base.column(ckey);
                    try flags.append(self.alloc, if (bc) |c| c.updatable else false);
                } else {
                    try flags.append(self.alloc, false);
                }
            },
        }
    }
    if (flags.len != col_count) {
        // Shape mismatch (for example a star over a
        // relation whose columns changed): stay
        // conservative.
        var out: SmallVector(bool, 8) = .{};
        for (0..col_count) |i| {
            try out.append(self.alloc, i < flags.len and flags.constItems()[i]);
        }
        return self.finish(bool, 8, &out);
    }
    return self.finish(bool, 8, &flags);
}

/// The written text of a storage parameter value:
/// a literal, a bare word, or a signed number.
/// Null for any other expression shape, which
/// PostgreSQL rejects as an invalid option value.
fn storageParamValueText(self: anytype, value: ?*const Expr) CheckError!?[]const u8 {
    const expr = value orelse return null;
    switch (expr.kind) {
        .literal => |lit| switch (lit) {
            .true_ => return "true",
            .false_ => return "false",
            .number, .string => |text| return text,
            else => return null,
        },
        .column => |col| {
            if (col.parts.len != 1) return null;
            return self.nameText(col.parts.constItems()[0]);
        },
        .unary => |u| {
            if (u.op == .neg and u.expr.kind == .literal and
                u.expr.kind.literal == .number)
            {
                return try std.fmt.allocPrint(self.alloc, "-{s}", .{u.expr.kind.literal.number});
            }
            return null;
        },
        else => return null,
    }
}

/// True when the text is a PostgreSQL Boolean
/// option value: true, false, yes, no, on, off,
/// their prefixes, t, f, y, n, 1, or 0.
fn isBoolOptionText(text: []const u8) bool {
    const values = [_][]const u8{
        "t", "tr", "tru", "true", "f",  "fa", "fal", "fals", "false",
        "y", "ye", "yes", "n",    "no", "on", "off", "1",    "0",
    };
    for (values) |v| {
        if (std.ascii.eqlIgnoreCase(text, v)) return true;
    }
    return false;
}

/// Validate the WITH (...) options of CREATE VIEW
/// against the PostgreSQL view options:
/// security_barrier and security_invoker take
/// Boolean values, check_option takes local or
/// cascaded, and any other name, a repeated
/// option, or a check_option also spelled as the
/// trailing WITH CHECK OPTION clause rejects.
/// Returns true when a check_option option was
/// written, so the auto-updatable rule applies to
/// it as it does to the trailing clause.
pub fn validateViewOptions(self: anytype, cv: *const ast.CreateView, display: []const u8) CheckError!bool {
    const has_check_option = try validateViewStorageParams(self, cv.storage_params.constItems());
    if (has_check_option and cv.check_option != null) {
        try self.fail(cv.span, .constraint_violation, display, "parameter specified more than once: check_option", .{});
    }
    return has_check_option;
}

/// Validate view storage parameters (CREATE
/// VIEW WITH (...) and ALTER VIEW SET (...)).
/// Returns true when a check_option parameter
/// was written.
pub fn validateViewStorageParams(self: anytype, params: []const ast.StorageParam) CheckError!bool {
    if (self.dialect.object_namespace != .postgres) return false;
    var seen: SmallVector([]const u8, 2) = .{};
    var has_check_option = false;
    for (params) |param| {
        const name = try std.ascii.allocLowerString(self.alloc, try self.qualifiedText(param.name));
        for (seen.constItems()) |prev| {
            if (std.mem.eql(u8, prev, name)) {
                try self.fail(param.span, .constraint_violation, name, "parameter specified more than once: {s}", .{name});
            }
        }
        try seen.append(self.alloc, name);
        const is_bool = std.mem.eql(u8, name, "security_barrier") or
            std.mem.eql(u8, name, "security_invoker");
        if (!is_bool and !std.mem.eql(u8, name, "check_option")) {
            try self.fail(param.span, .constraint_violation, name, "unrecognized parameter: {s}", .{name});
            continue;
        }
        // A bare Boolean option means true; a bare
        // check_option is the invalid value true.
        const text = (try storageParamValueText(self, param.value)) orelse
            if (param.value == null) "true" else "";
        if (is_bool) {
            if (!isBoolOptionText(text)) {
                try self.fail(param.span, .constraint_violation, name, "invalid value for boolean option: {s}", .{name});
            }
        } else {
            has_check_option = true;
            if (!std.ascii.eqlIgnoreCase(text, "local") and
                !std.ascii.eqlIgnoreCase(text, "cascaded"))
            {
                try self.fail(param.span, .constraint_violation, name, "invalid value for enum option: {s}", .{name});
            }
        }
    }
    return has_check_option;
}

pub fn deriveCreateView(self: anytype, cv: *const ast.CreateView) CheckError!?Table {
    const dup_msg = try std.fmt.allocPrint(self.alloc, "relation already exists: {s}", .{self.nameText(cv.name.parts.constItems()[cv.name.parts.len - 1])});
    const target = (try resolveCreateTarget(self, cv.name, cv.span, cv.temp, cv.if_not_exists, "CREATE VIEW IF NOT EXISTS on an existing relation", dup_msg)) orelse return null;
    const display = target.display;
    const key = target.key;
    const temp_ns = target.temp_ns;
    const option_check = try validateViewOptions(self, cv, display);
    // SQLite defers view-body validation to use: the
    // CREATE succeeds even when the body does not
    // resolve, and the error surfaces when the view is
    // queried. The body is still checked here to learn
    // its columns, but its diagnostics are suppressed
    // and remembered as `view_error`. Strict dialects
    // validate view bodies at CREATE and keep the
    // diagnostics.
    const defer_body = self.dialect.view_body_validation == .deferred;
    const diags_before = self.diags.len;
    const log_before = if (self.resolution_log) |log| log.len else 0;
    var refs: SmallVector(model.Identity, 8) = .{};
    var function_refs: SmallVector([]const u8, 4) = .{};
    const saved_collector = self.ref_collector;
    const saved_function_collector = self.function_ref_collector;
    self.ref_collector = &refs;
    self.function_ref_collector = &function_refs;
    // A recursive view body references the view
    // itself under its column name list.
    var self_scope: ?*Scope = null;
    if (cv.recursive) {
        const scope = try self.newScope(null);
        var cols: SmallVector(ColInfo, 8) = .{};
        for (cv.columns.constItems()) |col| {
            try cols.append(self.alloc, .{
                .name = self.nameText(col),
                .key = try self.nameKey(col),
                .class = .any,
                .nullable = true,
            });
        }
        try scope.ctes.append(self.alloc, .{
            .key = key,
            .display = display,
            .cols = try self.finish(ColInfo, 8, &cols),
        });
        self_scope = scope;
    }
    const outcome = try self.checkQuery(cv.query, self_scope);
    self.ref_collector = saved_collector;
    self.function_ref_collector = saved_function_collector;
    var view_error = false;
    var view_error_diag: ?Diagnostic = null;
    if (defer_body and self.diags.len > diags_before) {
        view_error = true;
        // Keep the root diagnostic: a use of the view
        // reports the actual body error.
        view_error_diag = self.diags.constItems()[diags_before];
        self.diags.len = diags_before;
        if (self.resolution_log) |log| {
            for (log.items()[log_before..]) |*entry| {
                if (entry.state == .unresolved or entry.state == .ambiguous) {
                    entry.state = .unchecked;
                }
            }
        }
    }
    const pg_naming = self.dialect.relation_column_naming == .postgres;
    if (pg_naming and cv.columns.len > outcome.cols.len) {
        try self.fail(cv.span, .arity_mismatch, display, "view column list has {d} names for {d} columns", .{ cv.columns.len, outcome.cols.len });
    }
    if (cv.recursive and cv.columns.len != outcome.cols.len) {
        try self.fail(cv.span, .arity_mismatch, display, "recursive view column list has {d} names for {d} columns", .{ cv.columns.len, outcome.cols.len });
    }
    var columns: SmallVector(Column, 8) = .{};
    const col_count = if (pg_naming) outcome.cols.len else if (cv.columns.len > 0) cv.columns.len else outcome.cols.len;
    const updatable_flags = try viewUpdatableFlags(self, cv.query, outcome.cols.len);
    if (cv.check_option != null or option_check) {
        var any_updatable = false;
        for (updatable_flags) |flag| {
            if (flag) any_updatable = true;
        }
        if (!any_updatable) {
            try self.fail(cv.span, .constraint_violation, display, "WITH CHECK OPTION is supported only on automatically updatable views", .{});
        }
    }
    var i: usize = 0;
    while (i < col_count) : (i += 1) {
        var name: []const u8 = undefined;
        var ckey: []const u8 = undefined;
        var class: TypeClass = .any;
        var nullable = true;
        var element_class: TypeClass = .any;
        if (i < outcome.cols.len) {
            class = outcome.cols[i].class;
            nullable = outcome.cols[i].nullable;
            element_class = outcome.cols[i].element_class;
        }
        if (i < cv.columns.len) {
            name = self.nameText(cv.columns.constItems()[i]);
            ckey = try self.nameKey(cv.columns.constItems()[i]);
        } else {
            name = outcome.cols[i].name;
            ckey = try self.rawKey(name);
        }
        if (pg_naming) {
            for (columns.constItems()) |c| {
                if (std.mem.eql(u8, c.key, ckey)) {
                    try self.fail(cv.span, .duplicate_column, name, "duplicate column name: {s}", .{name});
                }
            }
        } else {
            // SQLite renames duplicate view columns
            // with :1, :2, ... suffixes.
            var suffix: usize = 1;
            const base_name = name;
            while (true) {
                var dup = false;
                for (columns.constItems()) |c| {
                    if (std.mem.eql(u8, c.key, ckey)) dup = true;
                }
                if (!dup) break;
                name = try std.fmt.allocPrint(self.alloc, "{s}:{d}", .{ base_name, suffix });
                ckey = try self.rawKey(name);
                suffix += 1;
            }
        }
        try columns.append(self.alloc, .{
            .name = name,
            .key = ckey,
            .class = class,
            .nullable = nullable,
            .element_class = element_class,
            .type_key = if (i < outcome.cols.len) outcome.cols[i].type_key else "",
            .type_schema_key = if (i < outcome.cols.len) outcome.cols[i].type_schema_key else "",
            .updatable = if (i < updatable_flags.len) updatable_flags[i] else false,
        });
    }
    return .{
        .name = display,
        .key = key,
        .columns = try self.finish(Column, 8, &columns),
        .is_view = true,
        .view_updatable = updatable_flags.len > 0,
        .check_option = cv.check_option != null or option_check,
        .unknown_columns = col_count == 0,
        .view_error = view_error,
        .view_error_diag = view_error_diag,
        .temp = temp_ns,
        .schema_key = target.schema_key,
        .view_refs = try self.finish(model.Identity, 8, &refs),
        .view_function_keys = try self.finish([]const u8, 4, &function_refs),
    };
}

/// Derive the table shape of a CREATE VIRTUAL TABLE. The
/// columns are defined by the module and cannot be derived
/// from the statement in general, so the table registers
/// with no modeled columns and `virtual` set; column
/// references against it resolve as unchecked.
pub fn deriveCreateVirtualTable(self: anytype, vt: *const ast.CreateVirtualTable) CheckError!?Table {
    const dup_msg = try std.fmt.allocPrint(self.alloc, "relation already exists: {s}", .{self.nameText(vt.name.parts.constItems()[vt.name.parts.len - 1])});
    const target = (try resolveCreateTarget(self, vt.name, vt.span, false, vt.if_not_exists, "CREATE VIRTUAL TABLE IF NOT EXISTS on an existing relation", dup_msg)) orelse return null;
    const display = target.display;
    const key = target.key;
    const temp_ns = target.temp_ns;
    const module_name = self.nameText(vt.module);
    // The module namespace is closed, like the
    // function namespace: an unknown module is a
    // prepare-time rejection ("no such module"), not
    // an unchecked construct.
    if (!isKnownModule(module_name)) {
        try self.fail(vt.module.span, .constraint_violation, module_name, "no such module: {s}", .{module_name});
        return null;
    }
    const columns = try self.virtualTableColumns(vt, display);
    if (columns.len == 0) {
        try self.noteUnchecked(vt.span, "virtual table columns are defined by the module");
    }
    return .{
        .name = display,
        .key = key,
        .columns = columns,
        .virtual = true,
        .module = module_name,
        .temp = temp_ns,
        .read_only = std.ascii.eqlIgnoreCase(module_name, "dbstat"),
    };
}

/// The virtual-table modules of a default SQLite
/// build. The namespace is closed: anything else is
/// "no such module" at prepare time.
fn isKnownModule(module_name: []const u8) bool {
    const known = [_][]const u8{ "fts3", "fts4", "fts5", "fts5vocab", "rtree", "rtree_i32", "dbstat" };
    for (known) |k| {
        if (std.ascii.eqlIgnoreCase(module_name, k)) return true;
    }
    return false;
}

/// Trim whitespace and one layer of SQL quoting from
/// a raw module-argument value.
fn trimModuleValue(value: []const u8) []const u8 {
    var v = std.mem.trim(u8, value, " \t\r\n");
    if (v.len >= 2 and ((v[0] == '\'' and v[v.len - 1] == '\'') or (v[0] == '"' and v[v.len - 1] == '"'))) {
        v = v[1 .. v.len - 1];
    }
    return v;
}

/// Validate an FTS5 tokenize= value: a tokenizer name
/// (porter may wrap unicode61/ascii) plus tokenizer
/// options. Returns the offending word on failure.
fn fts5TokenizerError(value: []const u8) ?[]const u8 {
    var words: SmallVector([]const u8, 8) = .{};
    var it = std.mem.tokenizeAny(u8, value, " \t");
    while (it.next()) |w| words.append(std.heap.page_allocator, w) catch return value;
    defer words.deinit(std.heap.page_allocator);
    if (words.len == 0) return value;
    var i: usize = 0;
    const first = words.constItems()[0];
    if (std.ascii.eqlIgnoreCase(first, "porter")) {
        i = 1;
        if (words.len == 1) return null;
    }
    if (i >= words.len) return value;
    const tok = words.constItems()[i];
    const base_ok = std.ascii.eqlIgnoreCase(tok, "unicode61") or
        std.ascii.eqlIgnoreCase(tok, "ascii") or
        std.ascii.eqlIgnoreCase(tok, "trigram");
    if (!base_ok) return tok;
    if (std.ascii.eqlIgnoreCase(tok, "unicode61")) {
        var j = i + 1;
        while (j < words.len) : (j += 2) {
            const opt = words.constItems()[j];
            const ok = std.ascii.eqlIgnoreCase(opt, "remove_diacritics") or
                std.ascii.eqlIgnoreCase(opt, "categories") or
                std.ascii.eqlIgnoreCase(opt, "tokenchars") or
                std.ascii.eqlIgnoreCase(opt, "separators");
            if (!ok) return opt;
            if (j + 1 >= words.len) return opt;
        }
    }
    return null;
}

/// Derive the modeled columns of a virtual table from
/// its module arguments, validating the arguments
/// against the module's documented grammar: FTS
/// duplicate columns and unknown options, RTREE
/// arity and auxiliary-column placement, the dbstat
/// schema argument, and the fts5vocab argument pair.
/// Every rejection mirrors the SQLite constructor's
/// prepare-time verdict.
pub fn virtualTableColumns(self: anytype, vt: *const ast.CreateVirtualTable, table_display: []const u8) CheckError![]const Column {
    const module_name = self.nameText(vt.module);
    const is_fts5 = std.ascii.eqlIgnoreCase(module_name, "fts5");
    const is_rtree = std.ascii.eqlIgnoreCase(module_name, "rtree");
    const is_rtree_i32 = std.ascii.eqlIgnoreCase(module_name, "rtree_i32");
    const is_dbstat = std.ascii.eqlIgnoreCase(module_name, "dbstat");
    const is_vocab = std.ascii.eqlIgnoreCase(module_name, "fts5vocab");
    var columns: SmallVector(Column, 8) = .{};
    if (is_dbstat) {
        if (vt.args.len > 0) {
            const schema_name = trimModuleValue(vt.args.constItems()[0].text);
            const schema_key = try self.rawKey(schema_name);
            if (!self.dialect.isKnownSchema(schema_key)) {
                try self.fail(vt.span, .constraint_violation, schema_name, "no such database: {s}", .{schema_name});
                return &.{};
            }
        }
        const dbstat_cols = [_]struct { name: []const u8, class: TypeClass, hidden: bool }{
            .{ .name = "name", .class = .text, .hidden = false },
            .{ .name = "path", .class = .text, .hidden = false },
            .{ .name = "pageno", .class = .integer, .hidden = false },
            .{ .name = "pagetype", .class = .text, .hidden = false },
            .{ .name = "ncell", .class = .integer, .hidden = false },
            .{ .name = "payload", .class = .integer, .hidden = false },
            .{ .name = "unused", .class = .integer, .hidden = false },
            .{ .name = "mx_payload", .class = .integer, .hidden = false },
            .{ .name = "pgoffset", .class = .integer, .hidden = false },
            .{ .name = "pgsize", .class = .integer, .hidden = false },
            .{ .name = "schema", .class = .text, .hidden = true },
        };
        for (dbstat_cols) |c| {
            try columns.append(self.alloc, .{
                .name = c.name,
                .key = try self.rawKey(c.name),
                .class = c.class,
                .hidden = c.hidden,
            });
        }
        return self.finish(Column, 8, &columns);
    }
    if (is_vocab) {
        if (vt.args.len != 2) {
            try self.fail(vt.span, .constraint_violation, module_name, "wrong number of vtable arguments", .{});
            return &.{};
        }
        const vocab_type = trimModuleValue(vt.args.constItems()[1].text);
        const vocab_cols: []const struct { name: []const u8, class: TypeClass } = if (std.ascii.eqlIgnoreCase(vocab_type, "row"))
            &.{ .{ .name = "term", .class = .text }, .{ .name = "doc", .class = .integer }, .{ .name = "cnt", .class = .integer } }
        else if (std.ascii.eqlIgnoreCase(vocab_type, "instance"))
            &.{ .{ .name = "term", .class = .text }, .{ .name = "doc", .class = .integer }, .{ .name = "col", .class = .text }, .{ .name = "offset", .class = .integer } }
        else {
            try self.fail(vt.span, .constraint_violation, vocab_type, "fts5vocab: unknown table type: '{s}'", .{vocab_type});
            return &.{};
        };
        for (vocab_cols) |c| {
            try columns.append(self.alloc, .{
                .name = c.name,
                .key = try self.rawKey(c.name),
                .class = c.class,
            });
        }
        return self.finish(Column, 8, &columns);
    }
    if (is_rtree or is_rtree_i32) {
        var non_aux: usize = 0;
        var saw_aux = false;
        for (vt.args.constItems()) |arg| {
            const parsed = parseModuleArg(arg.text) orelse continue;
            var col_name = parsed.name;
            const aux = col_name.len > 0 and col_name[0] == '+';
            if (aux) {
                col_name = col_name[1..];
                saw_aux = true;
            } else {
                if (saw_aux) {
                    try self.fail(vt.span, .constraint_violation, col_name, "auxiliary rtree columns must be last", .{});
                    return &.{};
                }
                non_aux += 1;
            }
            if (col_name.len == 0) continue;
            const key = try self.rawKey(col_name);
            for (columns.constItems()) |c| {
                if (std.mem.eql(u8, c.key, key)) {
                    try self.fail(vt.span, .duplicate_column, col_name, "duplicate column name: {s}", .{col_name});
                    return &.{};
                }
            }
            const class: TypeClass = if (aux)
                .any
            else if (is_rtree_i32 or non_aux == 1)
                .integer
            else
                .real;
            try columns.append(self.alloc, .{
                .name = col_name,
                .key = key,
                .class = class,
            });
        }
        if (non_aux < 3) {
            try self.fail(vt.span, .constraint_violation, module_name, "too few columns for an rtree table", .{});
            return &.{};
        }
        if (non_aux > 11 or non_aux % 2 == 0) {
            try self.fail(vt.span, .constraint_violation, module_name, "wrong number of columns for an rtree table", .{});
            return &.{};
        }
        return self.finish(Column, 8, &columns);
    }
    // FTS5 and FTS3/4: column arguments and options.
    var notindexed: SmallVector([]const u8, 4) = .{};
    for (vt.args.constItems()) |arg| {
        const parsed = parseModuleArg(arg.text) orelse continue;
        if (parsed.is_option) {
            const value = trimModuleValue(parsed.value);
            if (is_fts5) {
                if (std.ascii.eqlIgnoreCase(parsed.name, "tokenize")) {
                    if (fts5TokenizerError(value)) |bad| {
                        try self.fail(vt.span, .constraint_violation, bad, "no such tokenizer: {s}", .{bad});
                        return &.{};
                    }
                } else if (std.ascii.eqlIgnoreCase(parsed.name, "prefix")) {
                    var it = std.mem.tokenizeAny(u8, value, " \t");
                    var any = false;
                    var bad = false;
                    while (it.next()) |w| {
                        any = true;
                        _ = std.fmt.parseInt(u32, w, 10) catch {
                            bad = true;
                        };
                    }
                    if (!any or bad) {
                        try self.fail(vt.span, .constraint_violation, value, "malformed prefix=... directive", .{});
                        return &.{};
                    }
                } else if (std.ascii.eqlIgnoreCase(parsed.name, "detail")) {
                    const ok = std.ascii.eqlIgnoreCase(value, "full") or std.ascii.eqlIgnoreCase(value, "column") or std.ascii.eqlIgnoreCase(value, "none");
                    if (!ok) {
                        try self.fail(vt.span, .constraint_violation, value, "malformed detail=... directive", .{});
                        return &.{};
                    }
                } else if (std.ascii.eqlIgnoreCase(parsed.name, "columnsize")) {
                    if (!std.mem.eql(u8, value, "0") and !std.mem.eql(u8, value, "1")) {
                        try self.fail(vt.span, .constraint_violation, value, "malformed columnsize=... directive", .{});
                        return &.{};
                    }
                } else if (std.ascii.eqlIgnoreCase(parsed.name, "content") or std.ascii.eqlIgnoreCase(parsed.name, "content_rowid")) {
                    // Any value is accepted at prepare time.
                } else {
                    try self.fail(vt.span, .constraint_violation, parsed.name, "unrecognized option: \"{s}\"", .{parsed.name});
                    return &.{};
                }
            } else {
                const known_options = [_][]const u8{ "tokenize", "prefix", "content", "matchinfo", "order", "compress", "uncompress", "notindexed", "languageid" };
                var known = false;
                for (known_options) |k| {
                    if (std.ascii.eqlIgnoreCase(parsed.name, k)) known = true;
                }
                if (!known) {
                    try self.fail(vt.span, .constraint_violation, parsed.name, "unrecognized parameter: {s}", .{parsed.name});
                    return &.{};
                }
                if (std.ascii.eqlIgnoreCase(parsed.name, "tokenize")) {
                    var it = std.mem.tokenizeAny(u8, value, " \t");
                    const first = it.next() orelse "";
                    const ok = std.ascii.eqlIgnoreCase(first, "simple") or std.ascii.eqlIgnoreCase(first, "porter") or std.ascii.eqlIgnoreCase(first, "icu");
                    if (!ok) {
                        try self.fail(vt.span, .constraint_violation, first, "unknown tokenizer: {s}", .{first});
                        return &.{};
                    }
                }
                if (std.ascii.eqlIgnoreCase(parsed.name, "notindexed")) {
                    try notindexed.append(self.alloc, value);
                }
            }
            continue;
        }
        const col_name = parsed.name;
        if (col_name.len == 0) continue;
        const key = try self.rawKey(col_name);
        if (is_fts5 and std.mem.eql(u8, key, "rank")) {
            try self.fail(vt.span, .constraint_violation, col_name, "reserved fts5 column name: rank", .{});
            return &.{};
        }
        if (is_fts5 and std.mem.eql(u8, key, try self.rawKey(table_display))) {
            try self.fail(vt.span, .duplicate_column, col_name, "duplicate column name: {s}", .{col_name});
            return &.{};
        }
        for (columns.constItems()) |c| {
            if (std.mem.eql(u8, c.key, key)) {
                try self.fail(vt.span, .duplicate_column, col_name, "duplicate column name: {s}", .{col_name});
                return &.{};
            }
        }
        try columns.append(self.alloc, .{
            .name = col_name,
            .key = key,
            .class = .text,
        });
    }
    if (columns.len == 0) {
        try self.fail(vt.span, .constraint_violation, module_name, "vtable constructor failed: {s}", .{table_display});
        return &.{};
    }
    for (notindexed.constItems()) |col_name| {
        const key = try self.rawKey(col_name);
        var found = false;
        for (columns.constItems()) |c| {
            if (std.mem.eql(u8, c.key, key)) found = true;
        }
        if (!found) {
            try self.fail(vt.span, .constraint_violation, col_name, "no such column: {s}", .{col_name});
            return &.{};
        }
    }
    // The table-name column and the rank/docid
    // columns are hidden: selectable by name,
    // absent from star expansion.
    try columns.append(self.alloc, .{
        .name = table_display,
        .key = try self.rawKey(table_display),
        .class = .any,
        .hidden = true,
    });
    if (is_fts5) {
        try columns.append(self.alloc, .{
            .name = "rank",
            .key = try self.rawKey("rank"),
            .class = .real,
            .hidden = true,
        });
    } else {
        try columns.append(self.alloc, .{
            .name = "docid",
            .key = try self.rawKey("docid"),
            .class = .integer,
            .hidden = true,
        });
    }
    return self.finish(Column, 8, &columns);
}

const ModuleArg = struct {
    name: []const u8,
    is_option: bool,
    value: []const u8 = "",
};

/// Split one raw module argument into its leading
/// identifier and, for `name=value` options, the
/// value. Returns null for arguments without a
/// leading identifier.
fn parseModuleArg(text: []const u8) ?ModuleArg {
    var i: usize = 0;
    while (i < text.len and (text[i] == ' ' or text[i] == '\t' or text[i] == '\r' or text[i] == '\n')) i += 1;
    if (i >= text.len) return null;
    var name: []const u8 = undefined;
    if (text[i] == '"' or text[i] == '`') {
        const quote = text[i];
        const start = i + 1;
        var j = start;
        while (j < text.len and text[j] != quote) j += 1;
        if (j >= text.len) return null;
        name = text[start..j];
        i = j + 1;
    } else if (text[i] == '[') {
        const start = i + 1;
        var j = start;
        while (j < text.len and text[j] != ']') j += 1;
        if (j >= text.len) return null;
        name = text[start..j];
        i = j + 1;
    } else {
        const start = i;
        if (text[i] == '+') i += 1;
        while (i < text.len and (std.ascii.isAlphanumeric(text[i]) or text[i] == '_' or text[i] == '$' or text[i] >= 0x80)) i += 1;
        if (i == start) return null;
        name = text[start..i];
    }
    var j = i;
    while (j < text.len and (text[j] == ' ' or text[j] == '\t')) j += 1;
    if (j < text.len and text[j] == '=') {
        return .{ .name = name, .is_option = true, .value = text[j + 1 ..] };
    }
    return .{ .name = name, .is_option = false };
}

/// Operator-class existence in the modeled scope:
/// the common btree classes. An unknown class for
/// the method rejects at CREATE in PostgreSQL.
fn validateOpclass(self: anytype, indexed: ast.IndexedColumn, oc: ast.QualifiedName, oc_name: []const u8, method_name: []const u8, table: *const Table, scope: *Scope) CheckError!void {
    _ = scope;
    const known = [_][]const u8{
        "text_ops",    "text_pattern_ops",   "varchar_ops",     "varchar_pattern_ops",
        "bpchar_ops",  "bpchar_pattern_ops", "name_ops",        "int2_ops",
        "int4_ops",    "int8_ops",           "float4_ops",      "float8_ops",
        "numeric_ops", "bool_ops",           "date_ops",        "time_ops",
        "timetz_ops",  "timestamp_ops",      "timestamptz_ops", "interval_ops",
        "uuid_ops",    "bytea_ops",          "jsonb_ops",       "jsonb_path_ops",
        "array_ops",   "money_ops",          "oid_ops",         "char_ops",
    };
    const method_key = if (method_name.len > 0) method_name else "btree";
    const oc_parts = oc.parts.constItems();
    const oc_key = try self.nameKey(oc_parts[oc_parts.len - 1]);
    var ok = false;
    if (oc_parts.len == 1) {
        if (self.findOperatorClass(oc_key, "", method_key, false) != null or
            (self.default_schema_key.len > 0 and
                self.findOperatorClass(oc_key, self.default_schema_key, method_key, false) != null))
        {
            ok = true;
        }
        if (self.findAccessMethod(method_key) == null) {
            for (known) |k| {
                if (std.mem.eql(u8, oc_name, k)) ok = true;
            }
        }
    } else {
        const schema_key = try self.nameKey(oc_parts[oc_parts.len - 2]);
        if (std.mem.eql(u8, schema_key, "pg_catalog")) {
            for (known) |k| {
                if (std.mem.eql(u8, oc_name, k)) ok = true;
            }
        } else if (self.knownSchema(schema_key)) {
            ok = self.findOperatorClass(oc_key, self.relationSchemaKey(schema_key), method_key, false) != null;
        }
    }
    if (!ok) {
        try self.fail(indexed.span, .constraint_violation, oc_name, "operator class does not exist for access method {s}: {s}", .{ if (method_name.len > 0) method_name else "btree", oc_name });
    }
    _ = table;
}

pub fn checkCreateIndex(self: anytype, ci: *const ast.CreateIndex) CheckError!?model.Index {
    // PostgreSQL caps an index at 32 columns,
    // INCLUDE columns counted (INDEX_MAX_KEYS).
    if (self.dialect.max_index_columns) |cap| {
        if (ci.columns.len + ci.include.len > cap) {
            try self.fail(ci.span, .too_many_columns, "", "cannot use more than {d} columns in an index", .{cap});
            return null;
        }
    }
    // Index names share the schema namespace with
    // tables, views, and triggers in SQLite. In
    // PostgreSQL the index lives in its table's
    // schema and shares that schema's relation
    // namespace, so the table resolves first.
    var index_name: []const u8 = "";
    var index_key: []const u8 = "";
    const pg = self.dialect.object_namespace == .postgres;
    const pg_table: ?*const Table = if (pg) try self.resolveTable(ci.table) else null;
    if (pg and pg_table == null) return null;
    if (ci.name) |qn| {
        const parts = qn.parts.constItems();
        index_name = self.nameText(parts[parts.len - 1]);
        index_key = try self.nameKey(parts[parts.len - 1]);
        const collides = if (pg)
            self.relationNameTaken(index_key, if (pg_table.?.temp) self.dialect.temp_schema else pg_table.?.schema_key)
        else
            self.findIndex(index_key) != null or
                self.findTable(index_key) != null or
                (self.dialect.object_namespace == .shared and self.findTrigger(index_key) != null);
        if (collides) {
            if (ci.if_not_exists) {
                try self.noteUnchecked(ci.span, "CREATE INDEX IF NOT EXISTS on an existing name");
                try self.recordResolution(qn.span, .index, .resolved, index_name, "", 0);
                return null;
            }
            if (!pg and self.findTable(index_key) != null) {
                try self.fail(qn.span, .duplicate_table, index_name, "there is already a table named {s}", .{index_name});
            } else if (self.findIndex(index_key) != null) {
                try self.fail(qn.span, .duplicate_object, index_name, "index {s} already exists", .{index_name});
            } else if (pg) {
                try self.fail(qn.span, .duplicate_table, index_name, "relation already exists: {s}", .{index_name});
            } else {
                try self.fail(qn.span, .duplicate_object, index_name, "there is already a trigger named {s}", .{index_name});
            }
            try self.recordResolution(qn.span, .index, .unresolved, "", "", 0);
            return null;
        }
        try self.recordResolution(qn.span, .index, .resolved, index_name, "", 0);
    }
    const table = pg_table orelse try self.resolveTable(ci.table) orelse return null;
    if (table.is_sequence or table.read_only) {
        try self.fail(ci.span, .constraint_violation, table.name, "cannot create index on relation: {s}", .{table.name});
        return null;
    }
    if (table.is_view) {
        try self.fail(ci.span, .constraint_violation, table.name, "cannot create index on view: {s}", .{table.name});
        return null;
    }
    if (table.virtual) {
        try self.fail(ci.span, .constraint_violation, table.name, "virtual tables may not be indexed: {s}", .{table.name});
        return null;
    }
    if (table.is_foreign) {
        try self.fail(ci.span, .constraint_violation, table.name, "cannot create index on foreign table: {s}", .{table.name});
        return null;
    }
    var method_name: []const u8 = "";
    if (ci.method) |method| {
        method_name = try std.ascii.allocLowerString(self.alloc, self.nameText(method));
        if (self.dialect.object_namespace == .postgres) {
            const kind = self.accessMethodKind(method_name);
            if (kind == null) {
                try self.fail(method.span, .constraint_violation, method_name, "access method does not exist: {s}", .{method_name});
            } else if (kind.? != .index) {
                try self.fail(method.span, .constraint_violation, method_name, "access method is not of type INDEX: {s}", .{method_name});
            }
        } else {
            try self.noteUnchecked(ci.span, "index method");
        }
    }
    if (ci.tablespace) |ts| {
        if (self.dialect.object_namespace == .postgres) {
            try self.checkTablespaceName(ts);
        }
    }
    const scope = try self.tableScope(table, table.key, table.name);
    var index_columns: SmallVector([]const u8, 4) = .{};
    var expr_texts: SmallVector([]const u8, 4) = .{};
    var expr_keys: SmallVector([]const u8, 4) = .{};
    var collates: SmallVector([]const u8, 4) = .{};
    var opclasses: SmallVector([]const u8, 4) = .{};
    var all_columns = true;
    for (ci.columns.constItems()) |indexed| {
        try self.checkIndexedColumn(indexed, scope);
        try collates.append(self.alloc, if (indexed.collate) |c| try self.nameKey(c.name) else "");
        if (indexed.opclass) |oc| {
            const oc_parts = oc.parts.constItems();
            const oc_name = try std.ascii.allocLowerString(self.alloc, self.nameText(oc_parts[oc_parts.len - 1]));
            try opclasses.append(self.alloc, oc_name);
            if (self.dialect.object_namespace == .postgres) {
                try validateOpclass(self, indexed, oc, oc_name, method_name, table, scope);
            }
        } else {
            try opclasses.append(self.alloc, "");
            if (self.dialect.object_namespace == .postgres and
                method_name.len > 0 and
                self.findAccessMethod(method_name) != null)
            {
                // A user access method has a
                // default operator class only
                // where one was created DEFAULT
                // for it.
                var has_default = false;
                for (self.opclasses) |opclass| {
                    if (opclass.is_default and !opclass.family and
                        std.mem.eql(u8, opclass.method_key, method_name))
                    {
                        has_default = true;
                    }
                }
                if (!has_default) {
                    try self.fail(indexed.span, .constraint_violation, method_name, "data type has no default operator class for access method {s}", .{method_name});
                }
            }
            if (self.dialect.object_namespace == .postgres and std.mem.eql(u8, method_name, "gin")) {
                // gin has no default operator class for
                // plain scalar columns in the modeled
                // scope.
                if (indexed.kind == .column) {
                    const ckey = try self.nameKey(indexed.kind.column);
                    if (table.column(ckey)) |col| {
                        if (col.class != .array and col.class != .json and col.class != .other) {
                            try self.fail(indexed.span, .constraint_violation, col.name, "data type has no default operator class for access method gin: {s}", .{col.name});
                        }
                    }
                }
            }
        }
        switch (indexed.kind) {
            .column => |name| {
                try index_columns.append(self.alloc, try self.nameKey(name));
                try expr_texts.append(self.alloc, "");
                try expr_keys.append(self.alloc, "");
            },
            .expr => |e| {
                all_columns = false;
                try index_columns.append(self.alloc, "");
                try expr_texts.append(self.alloc, e.span.slice(self.source));
                if (e.kind == .collate) {
                    collates.items()[collates.len - 1] = self.nameText(e.kind.collate.name.name);
                } else {
                    collates.items()[collates.len - 1] = try self.effectiveExprCollation(e, table);
                }
                const inner = if (e.kind == .collate) e.kind.collate.expr else e;
                const key = try self.encodePredicate(inner, table, table.key);
                try expr_keys.append(self.alloc, key orelse "");
            },
        }
    }
    for (ci.include.constItems()) |col_name| {
        const key = try self.nameKey(col_name);
        if (table.column(key)) |col| {
            try self.recordResolution(col_name.span, .column, .resolved, table.name, col.name, 0);
        } else {
            try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
            try self.recordResolution(col_name.span, .column, .unresolved, table.name, "", 0);
        }
    }
    if (ci.where) |where| {
        const info = try self.checkDdlExpr(where, scope, .{ .allow_column_refs = true, .what = "index predicate" });
        try self.checkBooleanOperand(where.span, info, "index predicate");
        try self.checkDeterministic(where, "partial index WHERE clauses");
    }
    const where_key: ?[]const u8 = if (ci.where) |where|
        try self.encodePredicate(where, table, table.key)
    else
        null;
    if (ci.unique and table.partitioned and table.partition_key_cols.len > 0 and all_columns) {
        try checkPartitionUnique(self, ci.span, table.name, index_columns.constItems(), table.partition_key_cols);
    }
    const bounds = if (ci.where) |where|
        try extractPredicateBounds(self, where, table)
    else
        PredicateBounds{ .bounds = &.{}, .complete = false };
    if (index_name.len == 0 and self.dialect.object_namespace == .postgres) {
        // Auto-generated index name: table_column_idx.
        var suffix: SmallVector(u8, 32) = .{};
        for (index_columns.constItems()) |c| {
            if (c.len == 0) continue;
            try suffix.append(self.alloc, '_');
            for (c) |ch| try suffix.append(self.alloc, ch);
        }
        const base_name = try std.fmt.allocPrint(self.alloc, "{s}{s}_idx", .{ table.key, try self.finish(u8, 32, &suffix) });
        index_name = base_name;
        index_key = try self.rawKey(index_name);
        var counter: usize = 1;
        while (self.relationNameTaken(index_key, if (table.temp) self.dialect.temp_schema else table.schema_key)) {
            index_name = try std.fmt.allocPrint(self.alloc, "{s}{d}", .{ base_name, counter });
            index_key = try self.rawKey(index_name);
            counter += 1;
        }
    }
    return .{
        .name = index_name,
        .key = index_key,
        .schema_key = table.schema_key,
        .table_key = table.key,
        .unique = ci.unique,
        .columns = try self.finish([]const u8, 4, &index_columns),
        .expr_texts = try self.finish([]const u8, 4, &expr_texts),
        .expr_keys = try self.finish([]const u8, 4, &expr_keys),
        .collates = try self.finish([]const u8, 4, &collates),
        .opclasses = try self.finish([]const u8, 4, &opclasses),
        .method = method_name,
        .tablespace_key = if (ci.tablespace) |ts| try self.nameKey(ts) else "",
        .predicate_bounds = bounds.bounds,
        .predicate_bounds_complete = bounds.complete,
        .where_text = if (ci.where) |where| try self.normalizePredicateText(where.span.slice(self.source)) else "",
        .where_key = where_key orelse "",
        .where_unknown = ci.where != null and where_key == null,
    };
}

/// The effective collation of an index expression:
/// the first explicit COLLATE in left-to-right
/// order, a bare column's declared collation, or
/// BINARY. CAST resets collation to BINARY.
/// through, as sqlite3ExprCollSeq does.
pub fn effectiveExprCollation(self: anytype, expr: *const Expr, table: *const Table) CheckError![]const u8 {
    var stack: SmallVector(*const Expr, 16) = .{};
    try stack.append(self.alloc, expr);
    while (stack.len > 0) {
        const e = stack.items()[stack.len - 1];
        stack.len -= 1;
        switch (e.kind) {
            .collate => |c| return self.nameText(c.name.name),
            .column => |qn| {
                const key = try self.nameKey(qn.last());
                if (table.column(key)) |col| {
                    if (col.collation.len > 0) return col.collation;
                }
                return "binary";
            },
            // CAST resets collation: sqlite3ExprCollSeq
            // gives a CAST result no collation sequence,
            // so the effective collation is BINARY.
            .cast => return "binary",
            .binary => |b| {
                try stack.append(self.alloc, b.right);
                try stack.append(self.alloc, b.left);
            },
            .unary => |u| try stack.append(self.alloc, u.expr),
            .is_null => |n| try stack.append(self.alloc, n.expr),
            .is_truth => |t| try stack.append(self.alloc, t.expr),
            .is_distinct_from => |d| {
                try stack.append(self.alloc, d.right);
                try stack.append(self.alloc, d.left);
            },
            .between => |b| {
                try stack.append(self.alloc, b.high);
                try stack.append(self.alloc, b.low);
                try stack.append(self.alloc, b.expr);
            },
            .in_ => |in_| try stack.append(self.alloc, in_.expr),
            .like => |l| {
                try stack.append(self.alloc, l.pattern);
                try stack.append(self.alloc, l.expr);
            },
            .case_ => |c| {
                if (c.else_) |else_| try stack.append(self.alloc, else_);
                var i = c.whens.len;
                while (i > 0) {
                    i -= 1;
                    const when = c.whens.constItems()[i];
                    try stack.append(self.alloc, when.result);
                    try stack.append(self.alloc, when.condition);
                }
                if (c.operand) |operand| try stack.append(self.alloc, operand);
            },
            .function_call => |call| {
                var i = call.args.len;
                while (i > 0) {
                    i -= 1;
                    switch (call.args.constItems()[i]) {
                        .expr => |arg| try stack.append(self.alloc, arg),
                        .named => |named| try stack.append(self.alloc, named.value),
                        .variadic => |arg| try stack.append(self.alloc, arg),
                    }
                }
            },
            else => return "binary",
        }
    }
    return "binary";
}

/// Normalize a predicate's source text for storage
/// via the shared lexer scanner (see
/// textscan.normalize).
pub fn normalizePredicateText(self: anytype, text: []const u8) CheckError![]const u8 {
    return textscan.normalize(self.alloc, self.dialect, text);
}

pub fn checkCreateTrigger(self: anytype, ct: *const ast.CreateTrigger) CheckError!void {
    if (ct.temp and ct.name.parts.len == 2) {
        try self.fail(ct.name.span, .constraint_violation, "", "temporary table name must be unqualified", .{});
        return;
    }
    // SQLite accepts a trigger with no name; the
    // parser then leaves name.parts empty. There is
    // no name to collide or resolve, so only the
    // table and body checks below apply.
    if (ct.name.parts.len > 0) {
        const parts = ct.name.parts.constItems();
        const tname = self.nameText(parts[parts.len - 1]);
        const tkey = try self.nameKey(parts[parts.len - 1]);
        const collides = if (self.dialect.object_namespace == .postgres)
            false
        else
            self.findTrigger(tkey) != null or
                self.findTable(tkey) != null or
                self.findIndex(tkey) != null;
        if (collides) {
            if (ct.if_not_exists) {
                try self.noteUnchecked(ct.span, "CREATE TRIGGER IF NOT EXISTS on an existing name");
                try self.recordResolution(ct.name.span, .trigger, .resolved, tname, "", 0);
                return;
            }
            if (self.findTrigger(tkey) != null) {
                try self.fail(ct.name.span, .duplicate_object, tname, "trigger {s} already exists", .{tname});
            } else if (self.findTable(tkey) != null) {
                try self.fail(ct.name.span, .duplicate_table, tname, "there is already a table named {s}", .{tname});
            } else {
                try self.fail(ct.name.span, .duplicate_object, tname, "there is already an index named {s}", .{tname});
            }
            try self.recordResolution(ct.name.span, .trigger, .unresolved, "", "", 0);
            return;
        }
        try self.recordResolution(ct.name.span, .trigger, .resolved, tname, "", 0);
    }
    const table = try self.resolveTable(ct.table) orelse return;
    if (self.dialect.object_namespace == .postgres and ct.name.parts.len > 0) {
        // Trigger names are unique per table in
        // PostgreSQL, not across the schema.
        const parts = ct.name.parts.constItems();
        const tkey = try self.nameKey(parts[parts.len - 1]);
        for (self.triggers) |existing| {
            if (std.mem.eql(u8, existing.key, tkey) and std.mem.eql(u8, existing.table_key, table.key) and
                std.mem.eql(u8, existing.table_schema_key, table.schema_key))
            {
                if (!ct.if_not_exists) {
                    try self.fail(ct.name.span, .duplicate_object, self.nameText(parts[parts.len - 1]), "trigger {s} already exists", .{self.nameText(parts[parts.len - 1])});
                }
                return;
            }
        }
    }
    if (table.virtual) {
        try self.fail(ct.span, .constraint_violation, table.name, "cannot create triggers on virtual tables: {s}", .{table.name});
        return;
    }
    if (table.is_view and ct.timing != .instead_of) {
        const timing_name: []const u8 = switch (ct.timing) {
            .before => "BEFORE",
            .after => "AFTER",
            .instead_of => "INSTEAD OF",
        };
        try self.fail(ct.span, .constraint_violation, table.name, "cannot create {s} trigger on view: {s}", .{ timing_name, table.name });
        return;
    }
    if (!table.is_view and ct.timing == .instead_of) {
        try self.fail(ct.span, .constraint_violation, table.name, "cannot create INSTEAD OF trigger on table: {s}", .{table.name});
        return;
    }
    // REFERENCING transition tables: ROW naming is
    // parsed and rejected semantically; OLD TABLE
    // requires a DELETE or UPDATE event, NEW TABLE
    // an INSERT or UPDATE event; each may be named
    // once, under distinct names.
    {
        var has_insert = false;
        var has_update = false;
        var has_delete = false;
        var has_truncate = false;
        for (ct.events.constItems()) |event| {
            switch (event) {
                .insert => has_insert = true,
                .update => has_update = true,
                .delete => has_delete = true,
                .truncate => has_truncate = true,
            }
        }
        if (has_truncate and self.dialect.object_namespace == .postgres) {
            if (ct.for_each != null and ct.for_each.? == .row) {
                try self.fail(ct.span, .constraint_violation, table.name, "TRUNCATE FOR EACH ROW triggers are not supported", .{});
            }
            if (ct.referencing.len > 0) {
                try self.fail(ct.span, .constraint_violation, table.name, "TRUNCATE triggers with transition tables are not supported", .{});
            }
            if (table.is_view) {
                try self.fail(ct.span, .constraint_violation, table.name, "views cannot have TRUNCATE triggers: {s}", .{table.name});
            }
        }
        var seen_old = false;
        var seen_new = false;
        for (ct.referencing.constItems(), 0..) |ref, i| {
            if (ref.row) {
                try self.fail(ref.span, .constraint_violation, self.nameText(ref.name), "ROW variable naming in the REFERENCING clause is not supported", .{});
                continue;
            }
            if (ref.old) {
                if (seen_old) {
                    try self.fail(ref.span, .constraint_violation, self.nameText(ref.name), "OLD TABLE cannot be specified multiple times", .{});
                }
                seen_old = true;
                if (!has_delete and !has_update) {
                    try self.fail(ref.span, .constraint_violation, self.nameText(ref.name), "OLD TABLE can only be specified for a DELETE or UPDATE trigger", .{});
                }
            } else {
                if (seen_new) {
                    try self.fail(ref.span, .constraint_violation, self.nameText(ref.name), "NEW TABLE cannot be specified multiple times", .{});
                }
                seen_new = true;
                if (!has_insert and !has_update) {
                    try self.fail(ref.span, .constraint_violation, self.nameText(ref.name), "NEW TABLE can only be specified for an INSERT or UPDATE trigger", .{});
                }
            }
            for (ct.referencing.constItems()[0..i]) |earlier| {
                if (!earlier.row and earlier.old != ref.old and
                    std.ascii.eqlIgnoreCase(self.nameText(earlier.name), self.nameText(ref.name)))
                {
                    try self.fail(ref.span, .constraint_violation, self.nameText(ref.name), "OLD TABLE name and NEW TABLE name cannot be the same", .{});
                }
            }
        }
    }
    // SQLite defers UPDATE OF column validation and
    // WHEN expression resolution to trigger execution.
    // PostgreSQL validates both at CREATE.
    for (ct.events.constItems()) |event| {
        switch (event) {
            .update => |cols| {
                for (cols.constItems()) |col_name| {
                    const key = try self.nameKey(col_name);
                    if (table.column(key)) |col| {
                        try self.recordResolution(col_name.span, .column, .resolved, table.name, col.name, 0);
                    } else if (self.dialect.trigger_update_of_validation) {
                        try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "no such column: {s}", .{self.nameText(col_name)});
                        try self.recordResolution(col_name.span, .column, .unresolved, table.name, "", 0);
                    } else {
                        try self.noteUnchecked(col_name.span, "trigger UPDATE OF column");
                        try self.recordResolution(col_name.span, .column, .unchecked, table.name, "", 0);
                    }
                }
            },
            else => {},
        }
    }
    if (ct.when) |when| {
        if (self.dialect.trigger_when_validation) {
            const scope = try self.newScope(null);
            const cols = try self.tableCols(table);
            try scope.bindings.append(self.alloc, self.makeBinding("old", "OLD", cols, table));
            try scope.bindings.append(self.alloc, self.makeBinding("new", "NEW", cols, table));
            const info = try self.checkExpr(when, scope, .{ .allow_agg = false, .allow_window = false, .allow_set_returning = false });
            try self.checkBooleanOperand(when.span, info, "WHEN");
        } else {
            try self.noteUnchecked(ct.span, "trigger WHEN");
        }
    }
    switch (ct.body) {
        .statements => try self.noteUnchecked(ct.span, "trigger body"),
        .execute => |exec| {
            if (self.dialect.function_catalog == .pg_catalog) {
                const eparts = exec.name.parts.constItems();
                const ename = self.nameText(eparts[eparts.len - 1]);
                const lower = try std.ascii.allocLowerString(self.alloc, ename);
                var qualifier_catalog = true;
                var qualifier_schema: ?[]const u8 = null;
                if (eparts.len > 1) {
                    const schema_key = try self.nameKey(eparts[eparts.len - 2]);
                    if (!std.mem.eql(u8, schema_key, "pg_catalog")) {
                        qualifier_catalog = false;
                        qualifier_schema = schema_key;
                    }
                }
                // User trigger functions: no identity
                // arguments, declared return trigger.
                var user_found = false;
                var user_trigger = false;
                const ekey = try self.nameKey(eparts[eparts.len - 1]);
                for (self.functions) |f| {
                    if (!std.mem.eql(u8, f.key, ekey)) continue;
                    if (qualifier_schema) |qs| {
                        if (!std.mem.eql(u8, f.schema_key, self.relationSchemaKey(qs))) continue;
                    } else if (eparts.len > 1) {
                        continue;
                    } else if (f.schema_key.len != 0 and !std.mem.eql(u8, f.schema_key, self.default_schema_key)) {
                        continue;
                    }
                    const id_params = try self.identityParams(f.params);
                    if (id_params.len != 0) continue;
                    user_found = true;
                    if (std.mem.eql(u8, f.return_declared, "trigger")) user_trigger = true;
                }
                if (user_found) {
                    if (!user_trigger) {
                        try self.fail(exec.name.span, .type_mismatch, ename, "function {s} must return type trigger", .{ename});
                    }
                } else if (!qualifier_catalog) {
                    if (qualifier_schema != null and !self.knownSchema(qualifier_schema.?)) {
                        try self.fail(exec.name.span, .unknown_schema, ename, "schema does not exist: {s}", .{ename});
                    } else {
                        try self.fail(exec.name.span, .unknown_function, ename, "function does not exist: {s}", .{ename});
                    }
                } else {
                    // Catalog scope: the procedure must
                    // exist and return trigger (modeled
                    // as the other class).
                    var found = false;
                    var returns_trigger = false;
                    for (pg_catalog.lookupFunctions(lower)) |cand| {
                        if (cand.arg_classes.len == 0 and cand.variadic_element == null) {
                            found = true;
                            if (cand.ret_class == .other) returns_trigger = true;
                        }
                    }
                    // Case-sensitive catalog names keep
                    // their spelling in the table.
                    if (!found) {
                        for (pg_catalog.lookupFunctions(ename)) |cand| {
                            if (cand.arg_classes.len == 0 and cand.variadic_element == null) {
                                found = true;
                                if (cand.ret_class == .other) returns_trigger = true;
                            }
                        }
                    }
                    if (!found) {
                        try self.fail(exec.name.span, .unknown_function, ename, "function does not exist: {s}", .{ename});
                    } else if (!returns_trigger) {
                        try self.fail(exec.name.span, .type_mismatch, ename, "function {s} must return type trigger", .{ename});
                    }
                }
            } else {
                try self.noteUnchecked(ct.span, "trigger procedure");
            }
        },
    }
}

pub fn checkDrop(self: anytype, drop: *const ast.Drop) CheckError!void {
    switch (drop.kind) {
        .table, .view, .foreign_table => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = try self.qualifiedText(qn);
                const found = if (parts.len == 2) blk: {
                    const schema_key = try self.nameKey(parts[0]);
                    if (!self.knownSchema(schema_key) and !self.dialect.isCatalogSchema(schema_key)) {
                        if (!drop.if_exists) {
                            try self.fail(qn.span, .unknown_schema, self.nameText(parts[0]), "schema does not exist: {s}", .{self.nameText(parts[0])});
                        }
                        break :blk null;
                    }
                    break :blk self.findTableInSchema(key, schema_key);
                } else self.findTable(key);
                const table = found orelse {
                    if (!drop.if_exists) {
                        try self.fail(qn.span, .unknown_table, display, "no such table: {s}", .{display});
                        try self.recordResolution(qn.span, .table, .unresolved, "", "", 0);
                    } else {
                        try self.recordResolution(qn.span, .table, .unchecked, "", "", 0);
                    }
                    continue;
                };
                try self.recordResolution(qn.span, .table, .resolved, table.name, "", 0);
                if (drop.kind == .table and table.is_view) {
                    try self.fail(qn.span, .constraint_violation, display, "cannot DROP TABLE a view (use DROP VIEW): {s}", .{display});
                }
                if (drop.kind == .view and !table.is_view) {
                    try self.fail(qn.span, .constraint_violation, display, "cannot DROP VIEW a table (use DROP TABLE): {s}", .{display});
                }
                if (table.is_materialized_view) {
                    try self.fail(qn.span, .constraint_violation, display, "cannot drop materialized view with this command (use DROP MATERIALIZED VIEW): {s}", .{display});
                }
                if (drop.kind == .table and table.is_foreign) {
                    try self.fail(qn.span, .constraint_violation, display, "cannot DROP TABLE a foreign table (use DROP FOREIGN TABLE): {s}", .{display});
                }
                if (drop.kind == .foreign_table and !table.is_foreign) {
                    try self.fail(qn.span, .constraint_violation, display, "cannot DROP FOREIGN TABLE a non-foreign relation: {s}", .{display});
                }
                if (drop.kind == .view and table.is_foreign) {
                    try self.fail(qn.span, .constraint_violation, display, "cannot DROP VIEW a foreign table: {s}", .{display});
                }
                if (self.dialect.drop_dependent_reject and drop.behavior != .cascade) {
                    for (self.tables) |other| {
                        if (std.mem.eql(u8, other.key, table.key) and other.temp == table.temp) continue;
                        var depends = false;
                        for (other.view_refs) |ref| {
                            if (std.mem.eql(u8, ref.table, table.key) and
                                std.mem.eql(u8, ref.schema, table.schema_key)) depends = true;
                        }
                        for (other.fk_refs) |ref| {
                            if (std.mem.eql(u8, ref.table, table.key) and
                                std.mem.eql(u8, ref.schema, table.schema_key)) depends = true;
                        }
                        if (std.mem.eql(u8, other.partition_parent_key, table.key) and
                            std.mem.eql(u8, other.partition_parent_schema_key, table.schema_key)) depends = true;
                        if (depends) {
                            try self.fail(qn.span, .constraint_violation, display, "cannot drop {s} because other objects depend on it", .{display});
                            break;
                        }
                    }
                }
            }
            // Modeled dependents are removed by
            // derivation; unmodeled dependent kinds
            // remain an unchecked boundary only when
            // a view body or foreign key was not
            // collected, which derivation records.
        },
        .index => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = try self.qualifiedText(qn);
                const found_index = if (parts.len == 2) blk: {
                    const schema_key = try self.nameKey(parts[0]);
                    if (!self.knownSchema(schema_key) and !self.dialect.isCatalogSchema(schema_key)) {
                        if (!drop.if_exists) {
                            try self.fail(qn.span, .unknown_schema, self.nameText(parts[0]), "schema does not exist: {s}", .{self.nameText(parts[0])});
                        }
                        break :blk null;
                    }
                    break :blk self.findIndexInSchema(key, schema_key);
                } else self.findIndex(key);
                if (found_index) |idx| {
                    try self.recordResolution(qn.span, .index, .resolved, idx.name, "", 0);
                } else if (!drop.if_exists) {
                    try self.fail(qn.span, .unknown_index, display, "no such index: {s}", .{display});
                    try self.recordResolution(qn.span, .index, .unresolved, "", "", 0);
                } else {
                    try self.recordResolution(qn.span, .index, .unchecked, "", "", 0);
                }
            }
        },
        .trigger => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = try self.qualifiedText(qn);
                var found_trigger = self.findTrigger(key);
                if (found_trigger != null and drop.on_table != null and
                    self.dialect.object_namespace == .postgres)
                {
                    const on_parts = drop.on_table.?.parts.constItems();
                    const on_key = try self.nameKey(on_parts[on_parts.len - 1]);
                    if (!std.mem.eql(u8, found_trigger.?.table_key, on_key)) {
                        found_trigger = null;
                    } else if (on_parts.len == 2) {
                        const on_schema = try self.nameKey(on_parts[0]);
                        if (!std.mem.eql(u8, found_trigger.?.table_schema_key, self.relationSchemaKey(on_schema))) {
                            found_trigger = null;
                        }
                    }
                }
                if (found_trigger) |trg| {
                    try self.recordResolution(qn.span, .trigger, .resolved, trg.name, "", 0);
                } else if (!drop.if_exists) {
                    try self.fail(qn.span, .unknown_trigger, display, "no such trigger: {s}", .{display});
                    try self.recordResolution(qn.span, .trigger, .unresolved, "", "", 0);
                } else {
                    try self.recordResolution(qn.span, .trigger, .unchecked, "", "", 0);
                }
            }
        },
        .function,
        .procedure,
        .type,
        .domain,
        .schema,
        .sequence,
        .extension,
        .operator_class,
        .operator_family,
        .cast,
        .operator,
        .aggregate,
        .materialized_view,
        .rule,
        .policy,
        .role,
        .user,
        .group,
        .publication,
        .subscription,
        .foreign_data_wrapper,
        .server,
        .access_method,
        .language,
        .tablespace,
        .collation,
        .conversion,
        .database,
        .event_trigger,
        .event,
        .statistics,
        .routine,
        .text_search_configuration,
        .text_search_dictionary,
        .text_search_parser,
        .text_search_template,
        .transform,
        => {
            _ = try self.checkDropObject(drop);
        },
    }
}

pub fn tableResultColumns(self: anytype, table: Table) CheckError![]const ResultColumn {
    var out: SmallVector(ResultColumn, 8) = .{};
    for (table.columns) |c| {
        try out.append(self.alloc, .{ .name = c.name, .class = c.class, .nullable = c.nullable, .element_class = c.element_class });
    }
    return self.finish(ResultColumn, 8, &out);
}

pub fn checkIndexedColumn(self: anytype, indexed: ast.IndexedColumn, scope: *Scope) CheckError!void {
    switch (indexed.kind) {
        .column => |name| {
            const key = try self.nameKey(name);
            switch (try self.lookupUnqualified(scope, key)) {
                .found => |r| try self.recordResolution(name.span, .column, .resolved, r.binding_display, r.display, r.binding_id),
                .ambiguous => {
                    try self.fail(name.span, .ambiguous_column, self.nameText(name), "ambiguous column name: {s}", .{self.nameText(name)});
                    try self.recordResolution(name.span, .column, .ambiguous, "", "", 0);
                },
                .unknown_binding, .not_found => {
                    try self.fail(name.span, .unknown_column, self.nameText(name), "no such column: {s}", .{self.nameText(name)});
                    try self.recordResolution(name.span, .column, .unresolved, "", "", 0);
                },
            }
        },
        .expr => |e| {
            const info = try self.checkExpr(e, scope, .{ .allow_agg = false, .allow_window = false });
            try self.validateCollationUse(info);
            // Index expressions must be deterministic
            // and subquery-free (SQLite rejects both at
            // prepare time).
            if (info.has_subquery) {
                try self.fail(e.span, .constraint_violation, "", "subqueries prohibited in index expressions", .{});
            }
            try self.checkDeterministic(e, "index expressions");
        },
    }
    if (indexed.collate) |cname| {
        const text = self.nameText(cname.name);
        if (self.dialect.collation_mode == .pg_catalog_immediate) {
            try self.validateCollationImmediate(cname.name.span, cname);
            try self.recordResolution(cname.name.span, .collation, .resolved, text, "", 0);
        } else {
            const known = std.ascii.eqlIgnoreCase(text, "binary") or
                std.ascii.eqlIgnoreCase(text, "nocase") or
                std.ascii.eqlIgnoreCase(text, "rtrim");
            if (!known) {
                try self.fail(cname.name.span, .unknown_collation, text, "no such collation sequence: {s}", .{text});
                try self.recordResolution(cname.name.span, .collation, .unresolved, "", "", 0);
            } else {
                try self.recordResolution(cname.name.span, .collation, .resolved, text, "", 0);
            }
        }
    }
    if (indexed.opclass != null and self.dialect.object_namespace != .postgres) {
        try self.noteUnchecked(indexed.span, "operator class");
    }
}
