//! Name resolution: tables, scopes, bindings, and
//! column lookup against the modeled schema.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const dialect_mod = @import("dialect.zig");
const context_mod = @import("context.zig");

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const TypeClass = model.TypeClass;
const Dialect = model.Dialect;
const Table = model.Table;
const Column = model.Column;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

const ColInfo = context_mod.ColInfo;
const Binding = context_mod.Binding;
const CteBinding = context_mod.CteBinding;
const Scope = context_mod.Scope;
const Resolved = context_mod.Resolved;
const ExprInfo = context_mod.ExprInfo;
const AliasMode = context_mod.AliasMode;
const AliasEntry = context_mod.AliasEntry;
const CheckError = context_mod.CheckError;
const findBinding = context_mod.findBinding;
const findCte = context_mod.findCte;
const bindingCol = context_mod.bindingCol;
const aliasInfo = context_mod.aliasInfo;

// -- tables ----------------------------------------------------

pub fn findTable(self: anytype, key: []const u8) ?*const Table {
    // Temp relations shadow main relations.
    var main_match: ?*const Table = null;
    for (self.tables) |*t| {
        if (!std.mem.eql(u8, t.key, key)) continue;
        if (t.temp) return t;
        main_match = t;
    }
    return main_match;
}

/// Find a table by match key within one schema
/// namespace: `temp` selects the temp namespace,
/// otherwise the main namespace.
pub fn findTableIn(self: anytype, key: []const u8, temp: bool) ?*const Table {
    for (self.tables) |*t| {
        if (t.temp == temp and std.mem.eql(u8, t.key, key)) return t;
    }
    return null;
}

/// Find a modeled index by match key.
pub fn findIndex(self: anytype, key: []const u8) ?*const model.Index {
    return context_mod.findByKey(model.Index, self.indexes, key);
}

/// Find a modeled trigger by match key.
pub fn findTrigger(self: anytype, key: []const u8) ?*const model.Trigger {
    return context_mod.findByKey(model.Trigger, self.triggers, key);
}

/// Resolve a table reference to a schema table,
/// recording a diagnostic when it does not exist.
/// CTE shadowing is handled by the caller.
pub fn resolveTable(self: anytype, qn: QualifiedName) CheckError!?*const Table {
    const parts = qn.parts.constItems();
    const display = try self.qualifiedText(qn);
    var qualifier_temp: ?bool = null;
    if (parts.len == 2) {
        const schema_key = try self.nameKey(parts[0]);
        if (self.dialect.catalog_schemas_unchecked and self.dialect.isCatalogSchema(schema_key)) {
            // Catalog relations are not modeled: bind
            // with unknown columns and say so.
            try self.noteUnchecked(qn.span, "catalog relation");
            try self.recordResolution(qn.span, .table, .unchecked, "", "", 0);
            return try self.create(Table, .{
                .name = self.nameText(parts[1]),
                .key = try self.nameKey(parts[1]),
                .columns = &.{},
                .unknown_columns = true,
            });
        }
        if (!self.dialect.isKnownSchema(schema_key)) {
            try self.failRes(qn.span, qn.span, .unknown_schema, display, .table, .unresolved, "", "", "no such schema: {s}", .{self.nameText(parts[0])});
            return null;
        }
        qualifier_temp = std.mem.eql(u8, schema_key, self.dialect.temp_schema);
    } else if (parts.len >= 3) {
        try self.noteUnchecked(qn.span, "three-part table name");
    }
    const key = try self.nameKey(parts[parts.len - 1]);
    const found = if (qualifier_temp) |temp| self.findTableIn(key, temp) else self.findTable(key);
    const table = found orelse {
        try self.failRes(qn.span, qn.span, .unknown_table, display, .table, .unresolved, "", "", "no such table: {s}", .{display});
        return null;
    };
    try self.recordResolution(qn.span, .table, .resolved, table.name, "", 0);
    if (table.view_error) {
        // The CREATE VIEW was accepted; SQLite reports
        // the body error when the view is used. Report
        // the root diagnostic the body failed with.
        if (table.view_error_diag) |root| {
            // The use-site diagnostic is a constraint
            // violation carrying the root body error;
            // the root kind stays on the table for
            // callers that need it.
            try self.fail(qn.span, .constraint_violation, root.name, "error in view {s}: {s}", .{ table.name, root.message });
        } else {
            try self.fail(qn.span, .constraint_violation, table.name, "error in view {s}: view body does not resolve", .{table.name});
        }
    }
    return table;
}

// -- scopes and bindings --------------------------------------

pub fn newScope(self: anytype, parent: ?*Scope) CheckError!*Scope {
    return self.create(Scope, .{ .parent = parent });
}

fn isInsertExcludedModule(module: ?[]const u8) bool {
    const m = module orelse return false;
    return std.ascii.eqlIgnoreCase(m, "fts3") or std.ascii.eqlIgnoreCase(m, "fts4") or
        std.ascii.eqlIgnoreCase(m, "fts5") or std.ascii.eqlIgnoreCase(m, "dbstat");
}

/// Column infos for checked result columns: names
/// keyed by raw match key, classes and nullability
/// carried over.
pub fn colInfosFrom(self: anytype, cols: []const model.ResultColumn) CheckError![]const ColInfo {
    var col_infos: SmallVector(ColInfo, 8) = .{};
    for (cols) |rc| {
        try col_infos.append(self.alloc, .{
            .name = rc.name,
            .key = try self.rawKey(rc.name),
            .class = rc.class,
            .nullable = rc.nullable,
            .element_class = rc.element_class,
            .type_key = rc.type_key,
            .type_schema_key = rc.type_schema_key,
        });
    }
    return self.finish(ColInfo, 8, &col_infos);
}

pub fn tableCols(self: anytype, table: *const Table) CheckError![]const ColInfo {
    var cols: SmallVector(ColInfo, 8) = .{};
    for (table.columns) |c| {
        try cols.append(self.alloc, .{
            .name = c.name,
            .key = c.key,
            .class = c.class,
            .nullable = c.nullable,
            .generated = c.generated,
            .generated_kind = c.generated_kind,
            .updatable = c.updatable,
            .declared = c.declared,
            .element_class = c.element_class,
            .primary_key = c.primary_key,
            .has_default = c.has_default,
            .type_key = c.type_key,
            .type_schema_key = c.type_schema_key,
            .aux = c.hidden,
            .insert_excluded = c.hidden and isInsertExcludedModule(table.module),
        });
    }
    return self.finish(ColInfo, 8, &cols);
}

pub fn makeBinding(self: anytype, key: []const u8, display: []const u8, cols: []const ColInfo, table: ?*const Table) Binding {
    const id = self.next_binding_id;
    self.next_binding_id += 1;
    return .{
        .id = id,
        .key = key,
        .display = display,
        .cols = cols,
        .table = table,
        // Columns are unknown for virtual tables whose
        // module is not modeled and for views whose
        // body columns could not be determined.
        .unknown_columns = if (table) |t| t.unknown_columns or (t.virtual and t.columns.len == 0) else false,
    };
}

/// A scope holding one binding for `table`, for DDL
/// expression validation and DML targets.
pub fn tableScope(self: anytype, table: *const Table, key: []const u8, display: []const u8) CheckError!*Scope {
    const scope = try self.newScope(null);
    const cols = try self.tableCols(table);
    try scope.bindings.append(self.alloc, self.makeBinding(key, display, cols, table));
    return scope;
}

pub const Lookup = union(enum) {
    found: Resolved,
    ambiguous,
    unknown_binding,
    not_found,
};

/// Append a column identity for a resolved
/// reference when a collector is active (view-body
/// dependency collection for ALTER DROP COLUMN).
pub fn collectRef(self: anytype, scope: *Scope, r: Resolved) CheckError!void {
    const collector = self.ref_collector orelse return;
    var cur: ?*Scope = scope;
    while (cur) |s| : (cur = s.parent) {
        for (s.bindings.items()) |*b| {
            if (b.id != r.binding_id) continue;
            const table = b.table orelse return;
            if (r.col_index >= b.cols.len) return;
            try collector.append(self.alloc, .{ .table = table.key, .column = b.cols[r.col_index].key });
            return;
        }
    }
}

pub fn lookupUnqualified(self: anytype, scope: *Scope, key: []const u8) CheckError!Lookup {
    var cur: ?*Scope = scope;
    while (cur) |s| : (cur = s.parent) {
        var found: ?Resolved = null;
        var ambiguous = false;
        var saw_unknown = false;
        for (s.bindings.items()) |*b| {
            if (b.unknown_columns) {
                saw_unknown = true;
                continue;
            }
            for (b.cols, 0..) |c, ci| {
                if (c.hidden) continue;
                if (!std.mem.eql(u8, c.key, key)) continue;
                if (found != null) ambiguous = true;
                found = bindingCol(b, ci);
            }
            if (found == null and self.dialect.rowid_columns) {
                if (self.rowidCol(b, key)) |r| found = r;
            }
            if (found == null and self.dialect.pg_system_columns) {
                if (self.systemCol(b, key)) |r| found = r;
            }
        }
        if (ambiguous) return .ambiguous;
        if (found) |r| return .{ .found = r };
        if (saw_unknown) return .unknown_binding;
    }
    return .not_found;
}

pub fn rowidCol(self: anytype, binding: *const Binding, key: []const u8) ?Resolved {
    _ = self;
    const table = binding.table orelse return null;
    if (table.without_rowid or table.is_view) return null;
    if (!std.mem.eql(u8, key, "rowid") and !std.mem.eql(u8, key, "_rowid_") and
        !std.mem.eql(u8, key, "oid")) return null;
    // An INTEGER PRIMARY KEY column is a rowid alias:
    // rowid resolves to that column.
    if (table.hasIntegerPrimaryKey()) {
        for (binding.cols, 0..) |c, ci| {
            if (c.primary_key and c.class == .integer) {
                return bindingCol(binding, ci);
            }
        }
    }
    return .{
        .binding_id = binding.id,
        .col_index = std.math.maxInt(usize),
        .class = .integer,
        .nullable = false,
        .generated = false,
        .primary_key = false,
        .display = "rowid",
        .binding_display = binding.display,
    };
}

/// A PostgreSQL system column (ctid, xmin, xmax, cmin,
/// cmax, tableoid) of a table binding. System columns
/// do not exist on views or subqueries and are not in
/// star expansion.
pub fn systemCol(self: anytype, binding: *const Binding, key: []const u8) ?Resolved {
    _ = self;
    const table = binding.table orelse return null;
    if (table.is_view) return null;
    const class: TypeClass = if (std.mem.eql(u8, key, "ctid"))
        .other
    else if (std.mem.eql(u8, key, "xmin") or std.mem.eql(u8, key, "xmax") or
        std.mem.eql(u8, key, "cmin") or std.mem.eql(u8, key, "cmax") or
        std.mem.eql(u8, key, "tableoid"))
        .integer
    else
        return null;
    return .{
        .binding_id = binding.id,
        .col_index = std.math.maxInt(usize),
        .class = class,
        .nullable = false,
        .generated = false,
        .primary_key = false,
        .display = key,
        .binding_display = binding.display,
    };
}

pub fn findAlias(self: anytype, key: []const u8) ?AliasEntry {
    for (self.aliases) |a| {
        if (std.mem.eql(u8, a.key, key)) return a;
    }
    return null;
}

/// Resolve a column reference. Returns null (after
/// recording a diagnostic) when resolution fails.
pub fn resolveColumn(self: anytype, scope: *Scope, qn: QualifiedName, alias_mode: AliasMode) CheckError!?ExprInfo {
    const parts = qn.parts.constItems();
    const display = try self.qualifiedText(qn);
    if (parts.len == 1) {
        const key = try self.nameKey(parts[0]);
        if (alias_mode == .first) {
            if (self.findAlias(key)) |entry| {
                try self.recordResolution(qn.span, .alias, .resolved, "", self.nameText(parts[0]), 0);
                return aliasInfo(entry);
            }
        }
        switch (try self.lookupUnqualified(scope, key)) {
            .found => |r| {
                try self.collectRef(scope, r);
                try self.recordResolution(qn.span, .column, .resolved, r.binding_display, r.display, r.binding_id);
                var info: ExprInfo = .{
                    .class = r.class,
                    .nullable = r.nullable,
                    .col_ref = r,
                    .element_class = r.element_class,
                    .declared = r.declared,
                    .type_key = r.type_key,
                    .type_schema_key = r.type_schema_key,
                };
                try info.refs.append(self.alloc, .{ .resolved = r, .in_agg = false });
                return info;
            },
            .ambiguous => {
                try self.fail(qn.span, .ambiguous_column, display, "ambiguous column name: {s}", .{display});
                try self.recordResolution(qn.span, .column, .ambiguous, "", "", 0);
                return null;
            },
            .unknown_binding => {
                try self.noteUnchecked(qn.span, "column reference into a relation with unknown columns");
                try self.recordResolution(qn.span, .column, .unchecked, "", "", 0);
                return .{ .class = .any, .nullable = true };
            },
            .not_found => {
                if (alias_mode == .fallback) {
                    if (self.findAlias(key)) |entry| {
                        try self.recordResolution(qn.span, .alias, .resolved, "", self.nameText(parts[0]), 0);
                        return aliasInfo(entry);
                    }
                }
                // SQLite's double-quoted string literal
                // fallback: a double-quoted name matching
                // no column is read as a string literal.
                if (self.dialect.double_quoted_string_fallback and parts[0].span.start < self.source.len and self.source[parts[0].span.start] == '"') {
                    try self.noteUnchecked(qn.span, "double-quoted string literal");
                    try self.recordResolution(qn.span, .column, .unchecked, "", "", 0);
                    return .{
                        .class = .text,
                        .nullable = false,
                        .literal = .{ .class = .text, .is_string = true, .text = self.nameText(parts[0]) },
                    };
                }
                try self.fail(qn.span, .unknown_column, display, "no such column: {s}", .{display});
                try self.recordResolution(qn.span, .column, .unresolved, "", "", 0);
                return null;
            },
        }
    }
    // Qualified: binding.column (schema.binding.column
    // resolves by its last two parts).
    var schema_temp: ?bool = null;
    if (parts.len >= 3) {
        const schema_key = try self.nameKey(parts[parts.len - 3]);
        if (!self.dialect.isKnownSchema(schema_key)) {
            try self.noteUnchecked(qn.span, "three-part name with unmodeled schema qualifier");
        } else {
            schema_temp = std.mem.eql(u8, schema_key, self.dialect.temp_schema);
        }
    }
    const binding_key = try self.nameKey(parts[parts.len - 2]);
    const col_key = try self.nameKey(parts[parts.len - 1]);
    // Two bindings with the same name in the nearest
    // scope level make a qualified reference ambiguous,
    // as in SQLite.
    {
        var cur: ?*Scope = scope;
        while (cur) |s| : (cur = s.parent) {
            var matches: usize = 0;
            for (s.bindings.items()) |*b| {
                if (std.mem.eql(u8, b.key, binding_key)) matches += 1;
            }
            if (matches > 1) {
                try self.fail(qn.span, .ambiguous_column, display, "ambiguous column name: {s}", .{display});
                try self.recordResolution(qn.span, .column, .ambiguous, "", "", 0);
                return null;
            }
            if (matches == 1) break;
        }
    }
    const binding = findBinding(scope, binding_key) orelse {
        try self.fail(qn.span, .unknown_column, display, "no such column: {s}", .{display});
        try self.recordResolution(qn.span, .column, .unresolved, "", "", 0);
        return null;
    };
    if (schema_temp) |want_temp| {
        const binding_temp = if (binding.table) |t| t.temp else false;
        if (binding_temp != want_temp) {
            try self.fail(qn.span, .unknown_column, display, "no such column: {s}", .{display});
            try self.recordResolution(qn.span, .column, .unresolved, "", "", 0);
            return null;
        }
    }
    if (binding.unknown_columns) {
        try self.noteUnchecked(qn.span, "column reference into a relation with unknown columns");
        try self.recordResolution(qn.span, .column, .unchecked, binding.display, "", binding.id);
        return .{ .class = .any, .nullable = true };
    }
    for (binding.cols, 0..) |c, ci| {
        if (std.mem.eql(u8, c.key, col_key)) {
            const r = bindingCol(binding, ci);
            try self.collectRef(scope, r);
            try self.recordResolution(qn.span, .column, .resolved, r.binding_display, r.display, r.binding_id);
            var info: ExprInfo = .{
                .class = r.class,
                .nullable = r.nullable,
                .col_ref = r,
                .element_class = r.element_class,
                .declared = r.declared,
                .type_key = r.type_key,
                .type_schema_key = r.type_schema_key,
            };
            try info.refs.append(self.alloc, .{ .resolved = r, .in_agg = false });
            return info;
        }
    }
    if (self.dialect.pg_system_columns) {
        if (self.systemCol(binding, col_key)) |r| {
            try self.recordResolution(qn.span, .column, .resolved, r.binding_display, r.display, r.binding_id);
            var info: ExprInfo = .{
                .class = r.class,
                .nullable = r.nullable,
                .col_ref = r,
                .element_class = r.element_class,
                .declared = r.declared,
                .type_key = r.type_key,
                .type_schema_key = r.type_schema_key,
            };
            try info.refs.append(self.alloc, .{ .resolved = r, .in_agg = false });
            return info;
        }
    }
    if (self.dialect.rowid_columns) {
        if (self.rowidCol(binding, col_key)) |r| {
            try self.recordResolution(qn.span, .column, .resolved, r.binding_display, r.display, r.binding_id);
            var info: ExprInfo = .{
                .class = r.class,
                .nullable = r.nullable,
                .col_ref = r,
                .element_class = r.element_class,
                .declared = r.declared,
                .type_key = r.type_key,
                .type_schema_key = r.type_schema_key,
            };
            try info.refs.append(self.alloc, .{ .resolved = r, .in_agg = false });
            return info;
        }
    }
    try self.fail(qn.span, .unknown_column, display, "no such column: {s}", .{display});
    try self.recordResolution(qn.span, .column, .unresolved, binding.display, "", binding.id);
    return null;
}

// -- type compatibility ----------------------------------------
