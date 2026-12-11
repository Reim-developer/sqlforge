//! Name resolution: tables, scopes, bindings, and
//! column lookup against the modeled schema.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const check = @import("check.zig");

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const TypeClass = model.TypeClass;
const Dialect = model.Dialect;
const Table = model.Table;
const Column = model.Column;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

const ColInfo = check.ColInfo;
const Binding = check.Binding;
const CteBinding = check.CteBinding;
const Scope = check.Scope;
const Resolved = check.Resolved;
const ExprInfo = check.ExprInfo;
const AliasMode = check.AliasMode;
const AliasEntry = check.AliasEntry;
const CheckError = check.CheckError;
const findBinding = check.findBinding;
const findCte = check.findCte;
const bindingCol = check.bindingCol;
const aliasInfo = check.aliasInfo;

// -- tables ----------------------------------------------------

pub fn findTable(self: anytype, key: []const u8) ?*const Table {
    for (self.tables) |*t| {
        if (std.mem.eql(u8, t.key, key)) return t;
    }
    return null;
}

/// Resolve a table reference to a schema table,
/// recording a diagnostic when it does not exist.
/// CTE shadowing is handled by the caller.
pub fn resolveTable(self: anytype, qn: QualifiedName) CheckError!?*const Table {
    const parts = qn.parts.constItems();
    const display = try self.qualifiedText(qn);
    if (parts.len == 2) {
        const schema_key = try self.nameKey(parts[0]);
        if (!self.dialect.isKnownSchema(schema_key)) {
            try self.fail(qn.span, .unknown_schema, display, "no such schema: {s}", .{self.nameText(parts[0])});
            try self.recordResolution(qn.span, .table, .unresolved, "", "", 0);
            return null;
        }
    } else if (parts.len >= 3) {
        try self.noteUnchecked(qn.span, "three-part table name");
    }
    const key = try self.nameKey(parts[parts.len - 1]);
    const table = self.findTable(key) orelse {
        try self.fail(qn.span, .unknown_table, display, "no such table: {s}", .{display});
        try self.recordResolution(qn.span, .table, .unresolved, "", "", 0);
        return null;
    };
    try self.recordResolution(qn.span, .table, .resolved, table.name, "", 0);
    return table;
}

// -- scopes and bindings --------------------------------------

pub fn newScope(self: anytype, parent: ?*Scope) CheckError!*Scope {
    return self.create(Scope, .{ .parent = parent });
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
            .primary_key = c.primary_key,
            .has_default = c.has_default,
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
        // A virtual table's columns are defined by
        // its module and are not modeled, so column
        // references against it are unchecked.
        .unknown_columns = if (table) |t| t.virtual else false,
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
                try self.recordResolution(qn.span, .column, .resolved, r.binding_display, r.display, r.binding_id);
                var info: ExprInfo = .{
                    .class = r.class,
                    .nullable = r.nullable,
                    .col_ref = r,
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
                try self.fail(qn.span, .unknown_column, display, "no such column: {s}", .{display});
                try self.recordResolution(qn.span, .column, .unresolved, "", "", 0);
                return null;
            },
        }
    }
    // Qualified: binding.column (schema.binding.column
    // resolves by its last two parts).
    if (parts.len >= 3) {
        const schema_key = try self.nameKey(parts[parts.len - 3]);
        if (!self.dialect.isKnownSchema(schema_key)) {
            try self.noteUnchecked(qn.span, "three-part name with unmodeled schema qualifier");
        }
    }
    const binding_key = try self.nameKey(parts[parts.len - 2]);
    const col_key = try self.nameKey(parts[parts.len - 1]);
    const binding = findBinding(scope, binding_key) orelse {
        try self.fail(qn.span, .unknown_column, display, "no such column: {s}", .{display});
        try self.recordResolution(qn.span, .column, .unresolved, "", "", 0);
        return null;
    };
    if (binding.unknown_columns) {
        try self.noteUnchecked(qn.span, "column reference into a relation with unknown columns");
        try self.recordResolution(qn.span, .column, .unchecked, binding.display, "", binding.id);
        return .{ .class = .any, .nullable = true };
    }
    for (binding.cols, 0..) |c, ci| {
        if (std.mem.eql(u8, c.key, col_key)) {
            const r = bindingCol(binding, ci);
            try self.recordResolution(qn.span, .column, .resolved, r.binding_display, r.display, r.binding_id);
            var info: ExprInfo = .{
                .class = r.class,
                .nullable = r.nullable,
                .col_ref = r,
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
