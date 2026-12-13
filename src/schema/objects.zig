//! PostgreSQL object kinds beyond relations:
//! schemas, sequences, user types, domains,
//! extensions, and operator classes. Derivation
//! registers them in the model; the checker
//! resolves names against them. Every verdict
//! here mirrors PostgreSQL 19.0 at the stage the
//! statement is decided (CREATE, ALTER, and DROP
//! validate against the catalogs when executed).

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const pg_catalog = @import("pg_catalog.zig");

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const TypeClass = model.TypeClass;
const CheckError = context_mod.CheckError;
const ExprInfo = context_mod.ExprInfo;

/// The result of an ALTER that mutates one
/// modeled object: which record, and its new
/// shape. Derivation replaces the record; the
/// checker discards it.
pub fn AlterOutcome(comptime T: type) type {
    return struct { index: usize, value: T };
}

/// True when an object's schema matches a search:
/// `want` is the normalized schema key (empty
/// for the main schema, `pg_temp` for temporary
/// objects). An unqualified search also matches
/// temporary objects and the default schema.
fn schemaMatches(self: anytype, object_schema: []const u8, want: []const u8, unqualified: bool) bool {
    if (unqualified) {
        if (std.mem.eql(u8, object_schema, self.dialect.temp_schema)) return true;
        if (self.default_schema_key.len > 0 and
            std.mem.eql(u8, object_schema, self.default_schema_key)) return true;
        return object_schema.len == 0;
    }
    return std.mem.eql(u8, object_schema, want);
}

/// Priority of a schema match in an unqualified
/// search: temporary first, then the default
/// schema, then the main schema. Lower wins.
fn schemaPriority(self: anytype, object_schema: []const u8) usize {
    if (std.mem.eql(u8, object_schema, self.dialect.temp_schema)) return 0;
    if (self.default_schema_key.len > 0 and
        std.mem.eql(u8, object_schema, self.default_schema_key)) return 1;
    return 2;
}

pub fn findSequenceIn(self: anytype, key: []const u8, want: []const u8, unqualified: bool) ?*const model.Sequence {
    var best: ?*const model.Sequence = null;
    var best_priority: usize = 99;
    for (self.sequences) |*seq| {
        if (!std.mem.eql(u8, seq.key, key)) continue;
        const schema_key = if (seq.temp) self.dialect.temp_schema else seq.schema_key;
        if (!schemaMatches(self, schema_key, want, unqualified)) continue;
        const priority = if (unqualified) schemaPriority(self, schema_key) else 0;
        if (priority < best_priority) {
            best = seq;
            best_priority = priority;
        }
    }
    return best;
}

pub fn findTypeIn(self: anytype, key: []const u8, want: []const u8, unqualified: bool) ?*const model.UserType {
    var best: ?*const model.UserType = null;
    var best_priority: usize = 99;
    for (self.types) |*ty| {
        if (!std.mem.eql(u8, ty.key, key)) continue;
        if (!schemaMatches(self, ty.schema_key, want, unqualified)) continue;
        const priority = if (unqualified) schemaPriority(self, ty.schema_key) else 0;
        if (priority < best_priority) {
            best = ty;
            best_priority = priority;
        }
    }
    return best;
}

pub fn findSchema(self: anytype, key: []const u8) ?*const model.UserSchema {
    for (self.schemas) |*s| {
        if (std.mem.eql(u8, s.key, key)) return s;
    }
    return null;
}

pub fn findExtension(self: anytype, key: []const u8) ?*const model.Extension {
    for (self.extensions) |*e| {
        if (std.mem.eql(u8, e.key, key)) return e;
    }
    return null;
}

/// Resolve the schema a qualified object name
/// targets, recording diagnostics. The result is
/// the normalized schema key: empty for the main
/// schema, the temp schema key for temporary
/// objects, or a user schema key. An unqualified
/// name targets the default schema. Null means a
/// diagnostic was recorded.
pub fn objectSchemaKey(self: anytype, qn: ast.QualifiedName) CheckError!?[]const u8 {
    const parts = qn.parts.constItems();
    if (parts.len == 1) return self.default_schema_key;
    if (parts.len > 2) {
        try self.noteUnchecked(qn.span, "three-part object name");
        return self.default_schema_key;
    }
    const schema_key = try self.nameKey(parts[0]);
    if (self.dialect.isCatalogSchema(schema_key)) {
        try self.fail(qn.span, .constraint_violation, self.nameText(parts[0]), "permission denied for schema: {s}", .{self.nameText(parts[0])});
        try self.recordResolution(parts[0].span, .schema, .resolved, self.nameText(parts[0]), "", 0);
        return null;
    }
    if (!self.knownSchema(schema_key)) {
        try self.fail(qn.span, .unknown_schema, self.nameText(parts[0]), "schema does not exist: {s}", .{self.nameText(parts[0])});
        try self.recordResolution(parts[0].span, .schema, .unresolved, "", "", 0);
        return null;
    }
    try self.recordResolution(parts[0].span, .schema, .resolved, self.nameText(parts[0]), "", 0);
    return self.relationSchemaKey(schema_key);
}

/// True when a relation name is taken in one
/// schema: tables, views, indexes, and sequences
/// share the relation namespace, and a type of
/// the same name also conflicts, because every
/// relation carries an associated type.
pub fn relationNameTaken(self: anytype, key: []const u8, schema_key: []const u8) bool {
    const temp = std.mem.eql(u8, schema_key, self.dialect.temp_schema);
    for (self.tables) |*t| {
        if (!std.mem.eql(u8, t.key, key)) continue;
        if (temp) {
            if (t.temp) return true;
        } else if (!t.temp and std.mem.eql(u8, t.schema_key, schema_key)) return true;
    }
    for (self.indexes) |*idx| {
        if (std.mem.eql(u8, idx.key, key) and
            std.mem.eql(u8, idx.schema_key, schema_key)) return true;
    }
    if (self.findSequenceIn(key, schema_key, false) != null) return true;
    if (self.findTypeIn(key, schema_key, false) != null) return true;
    return false;
}

/// True when a type name is taken in one schema:
/// user types, and the row types of tables,
/// views, and sequences.
pub fn typeNameTaken(self: anytype, key: []const u8, schema_key: []const u8) bool {
    if (self.findTypeIn(key, schema_key, false) != null) return true;
    const temp = std.mem.eql(u8, schema_key, self.dialect.temp_schema);
    for (self.tables) |*t| {
        if (!std.mem.eql(u8, t.key, key)) continue;
        if (temp) {
            if (t.temp) return true;
        } else if (!t.temp and std.mem.eql(u8, t.schema_key, schema_key)) return true;
    }
    if (self.findSequenceIn(key, schema_key, false) != null) return true;
    return false;
}

/// Canonical type identity of a declared type
/// text for signature matching.
pub fn canonicalTypeId(self: anytype, declared: []const u8) CheckError![]const u8 {
    const aliases = [_]struct { from: []const u8, to: []const u8 }{
        .{ .from = "int", .to = "int4" },
        .{ .from = "integer", .to = "int4" },
        .{ .from = "serial", .to = "int4" },
        .{ .from = "serial4", .to = "int4" },
        .{ .from = "bigint", .to = "int8" },
        .{ .from = "bigserial", .to = "int8" },
        .{ .from = "serial8", .to = "int8" },
        .{ .from = "smallint", .to = "int2" },
        .{ .from = "smallserial", .to = "int2" },
        .{ .from = "serial2", .to = "int2" },
        .{ .from = "boolean", .to = "bool" },
        .{ .from = "character varying", .to = "varchar" },
        .{ .from = "character", .to = "bpchar" },
        .{ .from = "char", .to = "bpchar" },
        .{ .from = "double precision", .to = "float8" },
        .{ .from = "real", .to = "float4" },
        .{ .from = "decimal", .to = "numeric" },
        .{ .from = "time with time zone", .to = "timetz" },
        .{ .from = "time without time zone", .to = "time" },
        .{ .from = "timestamp with time zone", .to = "timestamptz" },
        .{ .from = "timestamp without time zone", .to = "timestamp" },
        .{ .from = "bit varying", .to = "varbit" },
    };
    for (aliases) |alias| {
        if (std.mem.eql(u8, declared, alias.from)) return alias.to;
    }
    _ = self;
    return declared;
}

/// True when a role name is modeled. The modeled
/// database has the bootstrap superuser only;
/// other roles reject as PostgreSQL rejects an
/// unknown role.
/// A role PostgreSQL knows: modeled by CREATE
/// ROLE in the schema, or one of the predefined
/// roles every installation carries.
pub fn roleKnown(self: anytype, key: []const u8) bool {
    // The role specifications CURRENT_USER,
    // SESSION_USER, and CURRENT_ROLE name the
    // connecting role in every role position
    // PostgreSQL admits them.
    if (std.mem.eql(u8, key, "current_user") or
        std.mem.eql(u8, key, "session_user") or
        std.mem.eql(u8, key, "current_role")) return true;
    for (self.roles) |role| {
        if (std.mem.eql(u8, role.key, key)) return true;
    }
    return pg_catalog.containsName(&pg_catalog.roles, key);
}

pub fn checkRole(self: anytype, name: ast.Name) CheckError!bool {
    const key = try self.nameKey(name);
    if (self.roleKnown(key)) return true;
    try self.fail(name.span, .constraint_violation, self.nameText(name), "role does not exist: {s}", .{self.nameText(name)});
    return false;
}

// -- CREATE SCHEMA ------------------------------------

/// Validate CREATE SCHEMA and return the schema
/// record, or null when it already exists under
/// IF NOT EXISTS or a diagnostic was recorded.
/// Embedded elements are derived by the caller.
pub fn checkCreateSchema(self: anytype, cs: *const ast.CreateSchema) CheckError!?model.UserSchema {
    const name = cs.name orelse blk: {
        // AUTHORIZATION-only form: the schema
        // takes the role name.
        const auth = cs.authorization orelse {
            try self.noteUnchecked(cs.span, "CREATE SCHEMA");
            return null;
        };
        break :blk auth;
    };
    if (cs.authorization) |auth| {
        if (!try self.checkRole(auth)) return null;
    }
    const key = try self.nameKey(name);
    const display = self.nameText(name);
    if (std.mem.startsWith(u8, key, "pg_")) {
        try self.fail(name.span, .constraint_violation, display, "unacceptable schema name: {s}", .{display});
        return null;
    }
    if (self.knownSchema(key) or self.dialect.isCatalogSchema(key)) {
        if (cs.if_not_exists) {
            try self.noteUnchecked(cs.span, "CREATE SCHEMA IF NOT EXISTS on an existing schema");
            try self.recordResolution(name.span, .schema, .resolved, display, "", 0);
            return null;
        }
        try self.fail(name.span, .duplicate_object, display, "schema already exists: {s}", .{display});
        try self.recordResolution(name.span, .schema, .unresolved, "", "", 0);
        return null;
    }
    try self.recordResolution(name.span, .schema, .resolved, display, "", 0);
    return .{ .name = display, .key = key };
}

// -- sequences ----------------------------------------

const SeqBounds = struct { min: i128, max: i128 };

fn sequenceTypeBounds(declared: []const u8) ?SeqBounds {
    if (std.mem.eql(u8, declared, "smallint") or std.mem.eql(u8, declared, "int2"))
        return .{ .min = -32768, .max = 32767 };
    if (std.mem.eql(u8, declared, "integer") or std.mem.eql(u8, declared, "int") or
        std.mem.eql(u8, declared, "int4"))
        return .{ .min = -2147483648, .max = 2147483647 };
    if (std.mem.eql(u8, declared, "bigint") or std.mem.eql(u8, declared, "int8"))
        return .{ .min = -9223372036854775808, .max = 9223372036854775807 };
    return null;
}

/// Validate sequence options against the data
/// type bounds, as PostgreSQL does at CREATE and
/// ALTER. Returns false after a diagnostic.
pub fn validateSequenceOptions(
    self: anytype,
    span: Span,
    declared: []const u8,
    options: ast.SequenceOptions,
) CheckError!bool {
    const bounds = sequenceTypeBounds(declared) orelse {
        try self.fail(span, .constraint_violation, declared, "sequence type must be smallint, integer, or bigint", .{});
        return false;
    };
    const increment: i128 = options.increment orelse 1;
    if (increment == 0) {
        try self.fail(span, .constraint_violation, "", "INCREMENT must not be zero", .{});
        return false;
    }
    if (options.cache) |cache| {
        if (cache < 1) {
            try self.fail(span, .constraint_violation, "", "CACHE must be greater than zero", .{});
            return false;
        }
    }
    const ascending = increment > 0;
    var min_value: i128 = if (ascending) 1 else bounds.min;
    var max_value: i128 = if (ascending) bounds.max else -1;
    if (options.min_value) |mv| {
        if (mv) |v| min_value = v;
    }
    if (options.max_value) |mv| {
        if (mv) |v| max_value = v;
    }
    if (min_value < bounds.min or min_value > bounds.max) {
        try self.fail(span, .constraint_violation, "", "MINVALUE is out of range for sequence data type {s}", .{declared});
        return false;
    }
    if (max_value < bounds.min or max_value > bounds.max) {
        try self.fail(span, .constraint_violation, "", "MAXVALUE is out of range for sequence data type {s}", .{declared});
        return false;
    }
    if (min_value >= max_value) {
        try self.fail(span, .constraint_violation, "", "MINVALUE must be less than MAXVALUE", .{});
        return false;
    }
    const start: i128 = options.start orelse if (ascending) min_value else max_value;
    if (start < min_value) {
        try self.fail(span, .constraint_violation, "", "START value cannot be less than MINVALUE", .{});
        return false;
    }
    if (start > max_value) {
        try self.fail(span, .constraint_violation, "", "START value cannot be greater than MAXVALUE", .{});
        return false;
    }
    if (options.restart) |restart| {
        if (restart) |v| {
            if (v < bounds.min or v > bounds.max) {
                try self.fail(span, .constraint_violation, "", "RESTART value is out of range for sequence data type {s}", .{declared});
                return false;
            }
        }
    }
    return true;
}

/// The OWNED BY target fields of a sequence.
pub const OwnedBy = struct {
    table_key: []const u8 = "",
    table_schema_key: []const u8 = "",
    column_key: []const u8 = "",
};

/// Validate an OWNED BY clause: the table and
/// column must exist. Returns null after a
/// diagnostic; an absent or NONE clause returns
/// empty fields.
pub fn validateOwnedBy(self: anytype, owned_by: ?ast.SequenceOptions.OwnedBy) CheckError!?OwnedBy {
    const clause = owned_by orelse return OwnedBy{};
    switch (clause) {
        .none => return OwnedBy{},
        .column => |qn| {
            const parts = qn.parts.constItems();
            if (parts.len < 2 or parts.len > 3) {
                try self.noteUnchecked(qn.span, "sequence OWNED BY");
                return OwnedBy{};
            }
            const column_key = try self.nameKey(parts[parts.len - 1]);
            const table_key = try self.nameKey(parts[parts.len - 2]);
            var table: ?*const model.Table = null;
            var table_schema_key: []const u8 = self.default_schema_key;
            if (parts.len == 3) {
                const schema_key = try self.nameKey(parts[0]);
                if (!self.knownSchema(schema_key)) {
                    try self.fail(qn.span, .unknown_schema, self.nameText(parts[0]), "schema does not exist: {s}", .{self.nameText(parts[0])});
                    return null;
                }
                table_schema_key = self.relationSchemaKey(schema_key);
                table = self.findTableInSchema(table_key, schema_key);
            } else {
                table = self.findTable(table_key);
                if (table) |t| table_schema_key = t.schema_key;
            }
            const found = table orelse {
                try self.fail(qn.span, .unknown_table, self.nameText(parts[parts.len - 2]), "relation does not exist: {s}", .{self.nameText(parts[parts.len - 2])});
                return null;
            };
            if (found.column(column_key) == null) {
                try self.fail(qn.span, .unknown_column, self.nameText(parts[parts.len - 1]), "column of relation does not exist: {s}", .{self.nameText(parts[parts.len - 1])});
                return null;
            }
            return .{
                .table_key = table_key,
                .table_schema_key = table_schema_key,
                .column_key = column_key,
            };
        },
    }
}

/// Validate CREATE SEQUENCE and return its
/// record, or null under IF NOT EXISTS on an
/// existing relation or after a diagnostic.
pub fn checkCreateSequence(self: anytype, cs: *const ast.CreateSequence) CheckError!?model.Sequence {
    const parts = cs.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    var schema_key = (try self.objectSchemaKey(cs.name)) orelse return null;
    if (cs.temp) {
        if (parts.len == 2 and !std.mem.eql(u8, schema_key, self.dialect.temp_schema)) {
            try self.fail(cs.name.span, .constraint_violation, display, "cannot create temporary relation in non-temporary schema", .{});
            return null;
        }
        schema_key = self.dialect.temp_schema;
    }
    if (self.relationNameTaken(key, schema_key)) {
        if (cs.if_not_exists) {
            try self.noteUnchecked(cs.span, "CREATE SEQUENCE IF NOT EXISTS on an existing relation");
            return null;
        }
        try self.fail(cs.name.span, .duplicate_table, display, "relation already exists: {s}", .{display});
        return null;
    }
    var declared: []const u8 = "bigint";
    if (cs.data_type) |ty| {
        declared = try self.typeNameText(ty);
        if (sequenceTypeBounds(declared) == null) {
            // An unknown type name is its own
            // verdict; a known non-integer type is
            // the sequence-type verdict.
            if (self.dialect.class_of_declared(declared) == null and
                pg_catalog.lookupType(declared) == null and
                self.findTypeIn(declared, "", true) == null)
            {
                try self.fail(ty.span, .unknown_type, declared, "type does not exist: {s}", .{declared});
            } else {
                try self.fail(ty.span, .constraint_violation, declared, "sequence type must be smallint, integer, or bigint", .{});
            }
            return null;
        }
    }
    if (!try self.validateSequenceOptions(cs.span, declared, cs.options)) return null;
    const owned = (try self.validateOwnedBy(cs.options.owned_by)) orelse return null;
    if (cs.options.sequence_name != null) {
        try self.noteUnchecked(cs.span, "sequence SEQUENCE NAME option");
    }
    try self.recordResolution(cs.name.span, .table, .resolved, display, "", 0);
    return .{
        .name = display,
        .key = key,
        .schema_key = if (cs.temp) "" else schema_key,
        .temp = cs.temp or std.mem.eql(u8, schema_key, self.dialect.temp_schema),
        .owned_by_table_key = owned.table_key,
        .owned_by_table_schema_key = owned.table_schema_key,
        .owned_by_column_key = owned.column_key,
    };
}

// -- types and domains --------------------------------

/// The result of CREATE TYPE or CREATE DOMAIN:
/// the record, and the shell-type record it
/// completes, when one exists. Derivation
/// replaces that record; the checker discards it.
pub const CreateTypeOutcome = struct {
    record: model.UserType,
    replaces: ?usize = null,
};

/// The index of the type with this key in exactly
/// this schema, when one exists.
fn findTypeIndexExact(self: anytype, key: []const u8, schema_key: []const u8) ?usize {
    for (self.types, 0..) |*ty, i| {
        if (std.mem.eql(u8, ty.key, key) and
            std.mem.eql(u8, ty.schema_key, schema_key)) return i;
    }
    return null;
}

/// Validate CREATE TYPE and return its record. A
/// shell type of the same name is completed by
/// every form but the shell form itself; the
/// base-type form requires that shell.
pub fn checkCreateType(self: anytype, ct: *const ast.CreateType) CheckError!?CreateTypeOutcome {
    const parts = ct.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    const schema_key = (try self.objectSchemaKey(ct.name)) orelse return null;
    const existing_index = findTypeIndexExact(self, key, schema_key);
    const completing = if (existing_index) |i|
        self.types[i].kind == .shell and ct.kind != .shell
    else
        false;
    if (!completing and (self.typeNameTaken(key, schema_key) or
        self.findIndexInSchema(key, schema_key) != null))
    {
        try self.fail(ct.name.span, .duplicate_object, display, "type already exists: {s}", .{display});
        return null;
    }
    if (ct.kind == .base and existing_index == null) {
        try self.fail(ct.name.span, .unknown_type, display, "type does not exist: {s}", .{display});
        return null;
    }
    var record: model.UserType = .{
        .name = display,
        .key = key,
        .schema_key = schema_key,
        .kind = .shell,
        .internal_length = 4,
        .passed_by_value = true,
    };
    switch (ct.kind) {
        .shell => {},
        .composite => |attrs| {
            record.kind = .composite;
            record.internal_length = -1;
            record.passed_by_value = false;
            record.alignment = 'd';
            record.storage = 'x';
            var columns: SmallVector(model.Column, 4) = .{};
            for (attrs.constItems()) |attr| {
                const attr_key = try self.nameKey(attr.name);
                for (columns.constItems()) |existing| {
                    if (std.mem.eql(u8, existing.key, attr_key)) {
                        try self.fail(attr.span, .duplicate_column, self.nameText(attr.name), "column specified more than once: {s}", .{self.nameText(attr.name)});
                    }
                }
                const ti = try self.typeNameInfo(attr.type_name, .column);
                if (attr.collate) |collate| {
                    try self.validateCollationImmediate(collate.name.span, collate);
                }
                try columns.append(self.alloc, .{
                    .name = self.nameText(attr.name),
                    .key = attr_key,
                    .declared = ti.declared,
                    .class = ti.class,
                    .element_class = ti.element_class,
                    .type_key = ti.type_key,
                    .type_schema_key = ti.type_schema_key,
                });
            }
            record.attrs = try self.finish(model.Column, 4, &columns);
        },
        .enum_ => |labels| {
            record.kind = .enum_;
            var built: SmallVector([]const u8, 4) = .{};
            for (labels.constItems()) |label| {
                for (built.constItems()) |existing| {
                    if (std.mem.eql(u8, existing, label)) {
                        try self.fail(ct.span, .duplicate_object, label, "duplicate enum label: {s}", .{label});
                    }
                }
                try built.append(self.alloc, label);
            }
            record.labels = try self.finish([]const u8, 4, &built);
        },
        .range => |options| {
            record.kind = .range;
            record.internal_length = -1;
            record.passed_by_value = false;
            record.storage = 'x';
            const subtype = options.subtype orelse {
                try self.fail(ct.span, .constraint_violation, display, "range type requires a subtype", .{});
                return null;
            };
            const ti = try self.typeNameInfo(subtype, .column);
            record.base_declared = ti.declared;
            record.base_type_id = ti.type_id;
            record.alignment = ti.alignment;
            if (options.collation) |collate| {
                try self.validateCollationImmediate(collate.name.span, collate);
            }
            if (options.subtype_opclass != null or options.canonical != null or
                options.subtype_diff != null or options.multirange_type_name != null)
            {
                try self.noteUnchecked(ct.span, "range type options");
            }
        },
        .base => |options| {
            record.kind = .base;
            if (!try checkBaseTypeOptions(self, ct, options, &record)) {
                return null;
            }
        },
    }
    try self.recordResolution(ct.name.span, .type_name, .resolved, display, "", 0);
    return .{
        .record = record,
        .replaces = if (completing) existing_index else null,
    };
}

/// One function option of a base-type definition,
/// with the exact signature PostgreSQL requires.
const BaseFunctionSlot = enum {
    input,
    output,
    receive,
    send,
    typmod_in,
    typmod_out,
    analyze,
    subscript,

    fn optionName(slot: BaseFunctionSlot) []const u8 {
        return switch (slot) {
            .input => "INPUT",
            .output => "OUTPUT",
            .receive => "RECEIVE",
            .send => "SEND",
            .typmod_in => "TYPMOD_IN",
            .typmod_out => "TYPMOD_OUT",
            .analyze => "ANALYZE",
            .subscript => "SUBSCRIPT",
        };
    }
};

/// True when a modeled function has exactly the
/// argument identity and return type a base-type
/// option requires.
fn baseFunctionMatches(
    self: anytype,
    candidate: *const model.UserFunction,
    arg_ids: []const []const u8,
    return_id: []const u8,
) CheckError!bool {
    if (candidate.procedure or candidate.aggregate) return false;
    if (!std.mem.eql(u8, candidate.return_type_id, return_id)) return false;
    const identity = try self.identityParams(candidate.params);
    if (identity.len != arg_ids.len) return false;
    for (identity, arg_ids) |have, want| {
        if (!std.mem.eql(u8, have, want)) return false;
    }
    return true;
}

/// Validate one base-type function option: a
/// function of the exact signature must exist in
/// the schema the name targets, or in the catalog
/// for the options whose signature names no user
/// type. A catalog function can never satisfy
/// INPUT, OUTPUT, RECEIVE, or SEND, whose
/// signature names the type being defined.
fn checkBaseFunction(
    self: anytype,
    qn: ast.QualifiedName,
    slot: BaseFunctionSlot,
    base_type_id: []const u8,
) CheckError!bool {
    const parts = qn.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);

    // The exact signatures PostgreSQL looks up.
    // INPUT admits the three-argument form as
    // well as the one-argument form.
    const arg_options: []const []const []const u8 = switch (slot) {
        .input => &.{ &.{"cstring"}, &.{ "cstring", "oid", "int4" } },
        .output, .send => &.{&.{base_type_id}},
        .receive, .analyze, .subscript => &.{&.{"internal"}},
        .typmod_in => &.{&.{"cstring[]"}},
        .typmod_out => &.{&.{"int4"}},
    };
    const return_id: []const u8 = switch (slot) {
        .input, .receive => base_type_id,
        .output, .typmod_out => "cstring",
        .send => "bytea",
        .typmod_in => "int4",
        .analyze => "bool",
        .subscript => "internal",
    };

    // Which schemas the name searches: its own
    // schema when qualified, the main and default
    // schemas and then the catalog when not.
    var catalog = parts.len == 1;
    var want_schema: ?[]const u8 = null;
    if (parts.len == 2) {
        const qualifier = try self.nameKey(parts[0]);
        if (self.dialect.isCatalogSchema(qualifier)) {
            catalog = true;
        } else if (self.knownSchema(qualifier)) {
            want_schema = self.relationSchemaKey(qualifier);
        } else {
            // An unknown schema rejects as a missing
            // function, not a missing schema.
            try self.fail(qn.span, .unknown_function, display, "function does not exist: {s}", .{display});
            return false;
        }
    } else if (parts.len > 2) {
        try self.fail(qn.span, .unknown_function, display, "function does not exist: {s}", .{display});
        return false;
    }

    for (self.functions) |*candidate| {
        if (!std.mem.eql(u8, candidate.key, key)) continue;
        if (want_schema) |schema_key| {
            if (!std.mem.eql(u8, candidate.schema_key, schema_key)) continue;
        } else if (parts.len == 1) {
            const in_default = self.default_schema_key.len > 0 and
                std.mem.eql(u8, candidate.schema_key, self.default_schema_key);
            if (!in_default and candidate.schema_key.len != 0) continue;
        } else continue;
        for (arg_options) |arg_ids| {
            if (try baseFunctionMatches(self, candidate, arg_ids, return_id)) {
                try self.recordResolution(qn.span, .function, .resolved, display, "", 0);
                return true;
            }
        }
    }
    if (catalog) {
        const names: []const []const u8 = switch (slot) {
            .typmod_in => &pg_catalog.typmod_in_functions,
            .typmod_out => &pg_catalog.typmod_out_functions,
            .analyze => &pg_catalog.analyze_functions,
            .subscript => &pg_catalog.subscript_functions,
            .input, .output, .receive, .send => &.{},
        };
        if (pg_catalog.containsName(names, key)) {
            if (slot == .subscript and
                std.mem.eql(u8, key, "array_subscript_handler"))
            {
                try self.fail(qn.span, .constraint_violation, display, "user-defined types cannot use subscripting function {s}", .{display});
                return false;
            }
            try self.recordResolution(qn.span, .function, .resolved, display, "", 0);
            return true;
        }
    }
    try self.fail(qn.span, .unknown_function, display, "function does not exist for {s}: {s}", .{ slot.optionName(), display });
    try self.recordResolution(qn.span, .function, .unresolved, "", "", 0);
    return false;
}

/// Validate the options of a base-type definition
/// and fill its record. False means a diagnostic
/// was recorded. The verdicts mirror PostgreSQL
/// 19.0: option values, the referenced functions,
/// and the physical property combination are
/// decided here; the category, preferred,
/// delimiter, and default semantics beyond their
/// stored text, and the function implementations,
/// are properties of the installation and are
/// reported unchecked.
fn checkBaseTypeOptions(
    self: anytype,
    ct: *const ast.CreateType,
    options: *const ast.CreateType.BaseOptions,
    record: *model.UserType,
) CheckError!bool {
    // Physical properties start from the defaults,
    // take the LIKE type's values, and are then
    // overridden by each explicit option, in
    // whichever order the options were written.
    var length: i16 = -1;
    var by_value = false;
    var alignment: u8 = 'i';
    var storage: u8 = 'p';

    var explicit_alignment: ?u8 = null;
    if (options.alignment) |text| {
        explicit_alignment = if (std.ascii.eqlIgnoreCase(text, "char"))
            'c'
        else if (std.ascii.eqlIgnoreCase(text, "int2"))
            's'
        else if (std.ascii.eqlIgnoreCase(text, "int4"))
            'i'
        else if (std.ascii.eqlIgnoreCase(text, "double"))
            'd'
        else {
            try self.fail(ct.span, .constraint_violation, text, "alignment not recognized: {s}", .{text});
            return false;
        };
    }
    var explicit_storage: ?u8 = null;
    if (options.storage) |text| {
        explicit_storage = if (std.ascii.eqlIgnoreCase(text, "plain"))
            'p'
        else if (std.ascii.eqlIgnoreCase(text, "external"))
            'e'
        else if (std.ascii.eqlIgnoreCase(text, "extended"))
            'x'
        else if (std.ascii.eqlIgnoreCase(text, "main"))
            'm'
        else {
            try self.fail(ct.span, .constraint_violation, text, "storage not recognized: {s}", .{text});
            return false;
        };
    }
    if (options.category) |text| {
        if (text.len == 0 or text[0] == 0 or text[0] >= 0x80) {
            try self.fail(ct.span, .constraint_violation, text, "invalid type category: {s}", .{text});
            return false;
        }
    }
    if (options.like) |ty| {
        const ti = try self.typeNameInfo(ty, .base_option);
        if (!ti.known) return false;
        length = ti.internal_length;
        by_value = ti.passed_by_value;
        alignment = ti.alignment;
        storage = ti.storage;
    }
    if (options.element) |ty| {
        const ti = try self.typeNameInfo(ty, .base_option);
        if (!ti.known) return false;
        if (ti.pseudo) {
            try self.fail(ty.span, .constraint_violation, ti.declared, "array element type cannot be {s}", .{ti.declared});
            return false;
        }
        record.element_class = ti.class;
    }
    if (options.internal_length) |declared| {
        length = switch (declared) {
            .variable => -1,
            // PostgreSQL stores the length in a
            // 16-bit field; the written value
            // truncates before it is validated.
            .fixed => |n| @truncate(n),
        };
    }
    if (options.passed_by_value) |value| by_value = value;
    if (explicit_alignment) |value| alignment = value;
    if (explicit_storage) |value| storage = value;

    if (options.typmod_out != null and options.typmod_in == null) {
        try self.fail(ct.span, .constraint_violation, record.name, "type modifier output function is useless without a type modifier input function", .{});
        return false;
    }
    if (options.input == null) {
        try self.fail(ct.span, .constraint_violation, record.name, "type input function must be specified", .{});
        return false;
    }
    if (options.output == null) {
        try self.fail(ct.span, .constraint_violation, record.name, "type output function must be specified", .{});
        return false;
    }
    const base_type_id = try std.fmt.allocPrint(self.alloc, "{s}.{s}", .{ record.schema_key, record.key });
    const function_options = [_]struct {
        slot: BaseFunctionSlot,
        name: ?ast.QualifiedName,
    }{
        .{ .slot = .input, .name = options.input },
        .{ .slot = .output, .name = options.output },
        .{ .slot = .receive, .name = options.receive },
        .{ .slot = .send, .name = options.send },
        .{ .slot = .typmod_in, .name = options.typmod_in },
        .{ .slot = .typmod_out, .name = options.typmod_out },
        .{ .slot = .analyze, .name = options.analyze },
        .{ .slot = .subscript, .name = options.subscript },
    };
    for (function_options) |option| {
        if (option.name) |qn| {
            if (!try checkBaseFunction(self, qn, option.slot, base_type_id)) {
                return false;
            }
        }
    }
    if (options.element != null and options.subscript == null) {
        try self.fail(ct.span, .constraint_violation, record.name, "element type cannot be specified without a subscripting function", .{});
        return false;
    }

    // The physical property combination.
    if (length == 0 or length < -2) {
        try self.fail(ct.span, .constraint_violation, record.name, "invalid type internal size {d}", .{length});
        return false;
    }
    if (by_value) {
        const want: u8 = switch (length) {
            1 => 'c',
            2 => 's',
            4 => 'i',
            8 => 'd',
            else => {
                try self.fail(ct.span, .constraint_violation, record.name, "internal size {d} is invalid for passed-by-value type", .{length});
                return false;
            },
        };
        if (alignment != want) {
            try self.fail(ct.span, .constraint_violation, record.name, "alignment is invalid for passed-by-value type of size {d}", .{length});
            return false;
        }
    }
    if (length == -1 and alignment != 'i' and alignment != 'd') {
        try self.fail(ct.span, .constraint_violation, record.name, "alignment is invalid for variable-length type", .{});
        return false;
    }
    if (length == -2 and alignment != 'c') {
        try self.fail(ct.span, .constraint_violation, record.name, "alignment is invalid for variable-length type", .{});
        return false;
    }
    if (length != -1 and storage != 'p') {
        try self.fail(ct.span, .constraint_violation, record.name, "fixed-size types must have storage PLAIN", .{});
        return false;
    }

    record.internal_length = length;
    record.passed_by_value = by_value;
    record.alignment = alignment;
    record.storage = storage;
    record.has_default = options.default_value != null;
    record.type_params = options.typmod_in != null;
    record.collatable = options.collatable orelse false;
    try self.noteUnchecked(ct.span, "base type category, preferred, delimiter, and default semantics");
    return true;
}

/// Check one domain constraint expression with
/// VALUE bound to the base type.
fn checkDomainConstraintExpr(
    self: anytype,
    expr: *const ast.Expr,
    base: anytype,
) CheckError!void {
    const scope = try self.newScope(null);
    var cols: SmallVector(context_mod.ColInfo, 1) = .{};
    try cols.append(self.alloc, .{
        .name = "VALUE",
        .key = "value",
        .class = base.class,
        .nullable = true,
        .declared = base.declared,
        .element_class = base.element_class,
        .type_key = base.type_key,
        .type_schema_key = base.type_schema_key,
    });
    const finished = try self.finish(context_mod.ColInfo, 1, &cols);
    try scope.bindings.append(self.alloc, self.makeBinding("", "", finished, null));
    const info = try self.checkExpr(expr, scope, .{
        .allow_agg = false,
        .allow_window = false,
        .allow_set_returning = false,
    });
    try self.checkBooleanOperand(expr.span, info, "CHECK");
}

/// Validate CREATE DOMAIN and return its record.
/// A shell type of the same name is completed.
pub fn checkCreateDomain(self: anytype, cd: *const ast.CreateDomain) CheckError!?CreateTypeOutcome {
    const parts = cd.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    const schema_key = (try self.objectSchemaKey(cd.name)) orelse return null;
    const existing_index = findTypeIndexExact(self, key, schema_key);
    const completing = if (existing_index) |i|
        self.types[i].kind == .shell
    else
        false;
    if (!completing and (self.typeNameTaken(key, schema_key) or
        self.findIndexInSchema(key, schema_key) != null))
    {
        try self.fail(cd.name.span, .duplicate_object, display, "type already exists: {s}", .{display});
        return null;
    }
    const base = try self.typeNameInfo(cd.base, .column);
    var record: model.UserType = .{
        .name = display,
        .key = key,
        .schema_key = schema_key,
        .kind = .domain,
        .class = base.class,
        .element_class = base.element_class,
        .base_declared = base.declared,
        .base_type_id = base.type_id,
        .not_null = base.not_null,
        .has_default = base.has_default,
        .internal_length = base.internal_length,
        .passed_by_value = base.passed_by_value,
        .alignment = base.alignment,
        .storage = base.storage,
        .collatable = base.collatable,
    };
    var constraint_keys: SmallVector([]const u8, 2) = .{};
    for (cd.constraints.constItems()) |constraint| {
        if (constraint.name) |cname| {
            const ckey = try self.nameKey(cname);
            for (constraint_keys.constItems()) |existing| {
                if (std.mem.eql(u8, existing, ckey)) {
                    try self.fail(constraint.span, .duplicate_object, self.nameText(cname), "constraint already exists: {s}", .{self.nameText(cname)});
                }
            }
            try constraint_keys.append(self.alloc, ckey);
        }
        switch (constraint.kind) {
            .not_null => record.not_null = true,
            .null_ => record.not_null = false,
            .check => |chk| {
                if (chk.no_inherit) {
                    try self.fail(constraint.span, .constraint_violation, display, "check constraints for domains cannot be marked NO INHERIT", .{});
                }
                try checkDomainConstraintExpr(self, chk.expr, base);
            },
            .default => |expr| {
                record.has_default = true;
                const scope = try self.newScope(null);
                const info = try self.checkExpr(expr, scope, .{
                    .allow_agg = false,
                    .allow_window = false,
                    .allow_set_returning = false,
                });
                const target: context_mod.ColInfo = .{
                    .name = display,
                    .key = key,
                    .class = base.class,
                    .nullable = true,
                    .declared = base.declared,
                    .element_class = base.element_class,
                    .type_key = base.type_key,
                    .type_schema_key = base.type_schema_key,
                };
                try self.checkAssignable(constraint.span, &target, info, false);
            },
            .collate => |collate| {
                try self.validateCollationImmediate(collate.name.span, collate);
            },
            .deferrable => try self.noteUnchecked(constraint.span, "domain constraint deferrable"),
        }
    }
    record.constraint_keys = try self.finish([]const u8, 2, &constraint_keys);
    try self.recordResolution(cd.name.span, .type_name, .resolved, display, "", 0);
    return .{
        .record = record,
        .replaces = if (completing) existing_index else null,
    };
}

// -- extensions ---------------------------------------

/// Validate CREATE EXTENSION and return its
/// record. Whether the extension is available to
/// install, and any target-schema constraint its
/// control file imposes, are properties of the
/// server installation, not of the language: they
/// are reported unchecked, never guessed from a
/// hardcoded availability list. The decidable
/// verdicts are checked: a duplicate creation, and
/// a target schema that does not exist (rejected
/// whether or not the extension is available).
/// The `vector` type registration is the caller's
/// derivation step.
pub fn checkCreateExtension(self: anytype, ce: *const ast.CreateExtension) CheckError!?model.Extension {
    const display = self.nameText(ce.name);
    const key = try self.nameKey(ce.name);
    if (self.findExtension(key) != null) {
        if (ce.if_not_exists) {
            try self.noteUnchecked(ce.span, "CREATE EXTENSION IF NOT EXISTS on an installed extension");
            return null;
        }
        try self.fail(ce.name.span, .duplicate_object, display, "extension already exists: {s}", .{display});
        return null;
    }
    var schema_key: []const u8 = "";
    if (ce.schema) |schema_name| {
        const skey = try self.nameKey(schema_name);
        if (!self.knownSchema(skey) and !self.dialect.isCatalogSchema(skey)) {
            try self.fail(schema_name.span, .unknown_schema, self.nameText(schema_name), "schema does not exist: {s}", .{self.nameText(schema_name)});
            return null;
        }
        schema_key = self.relationSchemaKey(skey);
        try self.noteUnchecked(ce.span, "extension schema placement");
    }
    try self.noteUnchecked(ce.span, "extension availability");
    if (ce.version != null or ce.from_version != null) {
        try self.noteUnchecked(ce.span, "extension version");
    }
    return .{ .name = display, .key = key, .schema_key = schema_key };
}

// -- operator classes ---------------------------------

const access_methods = [_][]const u8{ "btree", "hash", "gin", "gist", "spgist", "brin" };

pub fn accessMethodKnown(self: anytype, key: []const u8) bool {
    if (self.accessMethodKind(key) != null) return true;
    for (access_methods) |method| {
        if (std.mem.eql(u8, method, key)) return true;
    }
    return false;
}

pub fn findOperatorClass(self: anytype, key: []const u8, schema_key: []const u8, method_key: []const u8, family: bool) ?*const model.OperatorClass {
    for (self.opclasses) |*oc| {
        if (std.mem.eql(u8, oc.key, key) and
            std.mem.eql(u8, oc.schema_key, schema_key) and
            std.mem.eql(u8, oc.method_key, method_key) and
            oc.family == family) return oc;
    }
    return null;
}

pub fn checkCreateOperatorClass(self: anytype, coc: *const ast.CreateOperatorClass) CheckError!?model.OperatorClass {
    const parts = coc.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    const schema_key = (try self.objectSchemaKey(coc.name)) orelse return null;
    const method_key = try self.nameKey(coc.method);
    if (!self.accessMethodKnown(method_key)) {
        try self.fail(coc.method.span, .constraint_violation, self.nameText(coc.method), "access method does not exist: {s}", .{self.nameText(coc.method)});
        return null;
    }
    _ = try self.typeNameInfo(coc.type_name, .column);
    if (self.findOperatorClass(key, schema_key, method_key, false) != null) {
        try self.fail(coc.name.span, .duplicate_object, display, "operator class already exists for access method {s}: {s}", .{ method_key, display });
        return null;
    }
    // Element operators and support functions are
    // catalog-scope surface; their existence is
    // reported unchecked rather than guessed.
    if (coc.elements.len > 0) {
        try self.noteUnchecked(coc.span, "operator class elements");
    }
    return .{ .name = display, .key = key, .schema_key = schema_key, .method_key = method_key, .is_default = coc.default };
}

pub fn checkCreateOperatorFamily(self: anytype, cof: *const ast.CreateOperatorFamily) CheckError!?model.OperatorClass {
    const parts = cof.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    const schema_key = (try self.objectSchemaKey(cof.name)) orelse return null;
    const method_key = try self.nameKey(cof.method);
    if (!self.accessMethodKnown(method_key)) {
        try self.fail(cof.method.span, .constraint_violation, self.nameText(cof.method), "access method does not exist: {s}", .{self.nameText(cof.method)});
        return null;
    }
    if (self.findOperatorClass(key, schema_key, method_key, true) != null) {
        try self.fail(cof.name.span, .duplicate_object, display, "operator family already exists for access method {s}: {s}", .{ method_key, display });
        return null;
    }
    return .{ .name = display, .key = key, .schema_key = schema_key, .method_key = method_key, .family = true };
}

// -- regclass literals --------------------------------

/// Validate a regclass string literal naming a
/// relation, as PostgreSQL constant-folds it at
/// prepare time. With `want_sequence`, the
/// relation must be a sequence (the nextval
/// family). The literal may be schema-qualified
/// and quoted per part.
pub fn checkRegclassLiteral(
    self: anytype,
    span: Span,
    text: []const u8,
    want_sequence: bool,
) CheckError!void {
    // Split on dots outside double quotes.
    var parts: SmallVector([]const u8, 2) = .{};
    var quoted: SmallVector(bool, 2) = .{};
    var i: usize = 0;
    while (i < text.len) {
        while (i < text.len and (text[i] == ' ' or text[i] == '\t')) i += 1;
        if (i >= text.len) break;
        if (text[i] == '"') {
            i += 1;
            const start = i;
            while (i < text.len and text[i] != '"') i += 1;
            try parts.append(self.alloc, text[start..i]);
            try quoted.append(self.alloc, true);
            if (i < text.len) i += 1;
        } else {
            const start = i;
            while (i < text.len and text[i] != '.') i += 1;
            const raw = std.mem.trim(u8, text[start..i], " \t");
            try parts.append(self.alloc, try std.ascii.allocLowerString(self.alloc, raw));
            try quoted.append(self.alloc, false);
        }
        while (i < text.len and (text[i] == ' ' or text[i] == '\t')) i += 1;
        if (i < text.len and text[i] == '.') {
            i += 1;
            continue;
        }
        break;
    }
    if (parts.len == 0 or parts.len > 2) {
        try self.fail(span, .unknown_table, text, "relation does not exist: {s}", .{text});
        return;
    }
    const name_key = parts.constItems()[parts.len - 1];
    var schema_key: []const u8 = "";
    var unqualified = true;
    if (parts.len == 2) {
        unqualified = false;
        const qualifier = parts.constItems()[0];
        if (self.dialect.isCatalogSchema(qualifier)) {
            // Whether the relation is a sequence is
            // settled at execution, not prepare.
            _ = want_sequence;
            if (pg_catalog.lookupRelation(qualifier, name_key)) return;
            try self.fail(span, .unknown_table, text, "relation does not exist: {s}", .{text});
            return;
        }
        if (!self.knownSchema(qualifier)) {
            try self.fail(span, .unknown_table, text, "relation does not exist: {s}", .{text});
            return;
        }
        schema_key = self.relationSchemaKey(qualifier);
    }
    if (unqualified and pg_catalog.lookupRelation("pg_catalog", name_key)) {
        return;
    }
    if (self.findSequenceIn(name_key, schema_key, unqualified) != null) return;
    const table = if (unqualified)
        self.findTable(name_key)
    else
        self.findTableInSchema(name_key, schema_key);
    if (table != null) {
        // Existence folds at prepare; sequence-ness
        // is an execution verdict.
        _ = want_sequence;
        return;
    }
    const idx = if (unqualified)
        self.findIndex(name_key)
    else
        self.findIndexInSchema(name_key, schema_key);
    if (idx != null) return;
    if (self.findTypeIn(name_key, schema_key, unqualified)) |ty| {
        if (ty.kind == .composite) return;
    }
    try self.fail(span, .unknown_table, text, "relation does not exist: {s}", .{text});
}

/// True when a string literal is a valid value
/// of the user type: enum labels decide, a
/// domain defers to its base, and other kinds
/// accept at class granularity.
pub fn userTypeLiteralValid(self: anytype, ty: *const model.UserType, text: []const u8) bool {
    switch (ty.kind) {
        .enum_ => {
            for (ty.labels) |label| {
                if (std.mem.eql(u8, label, text)) return true;
            }
            return false;
        },
        .domain => {
            if (ty.base_type_id.len > 0) {
                // A domain over a user type defers to
                // that type; the identity is
                // `schema.key` or a catalog name.
                if (std.mem.indexOfScalar(u8, ty.base_type_id, '.')) |dot| {
                    const schema_key = ty.base_type_id[0..dot];
                    const key = ty.base_type_id[dot + 1 ..];
                    if (self.findTypeIn(key, schema_key, false)) |base_ty| {
                        return self.userTypeLiteralValid(base_ty, text);
                    }
                }
            }
            return context_mod.literalValidForClass(ty.class, text, ty.element_class);
        },
        else => return true,
    }
}

/// The composite attributes of a user type or a
/// table row type, for field access.
pub fn compositeAttrs(self: anytype, type_key: []const u8, type_schema_key: []const u8) ?[]const model.Column {
    if (self.findTypeIn(type_key, type_schema_key, false)) |ty| {
        if (ty.kind == .composite) return ty.attrs;
        if (ty.kind == .domain) {
            if (std.mem.indexOfScalar(u8, ty.base_type_id, '.')) |dot| {
                return self.compositeAttrs(ty.base_type_id[dot + 1 ..], ty.base_type_id[0..dot]);
            }
        }
        return null;
    }
    if (self.findTableInSchema(type_key, type_schema_key)) |table| {
        return table.columns;
    }
    return null;
}

// -- ALTER SEQUENCE / TYPE / DOMAIN / INDEX -----------

fn findSequenceIndex(self: anytype, qn: ast.QualifiedName) CheckError!?usize {
    const parts = qn.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    const schema_key = (try self.objectSchemaKey(qn)) orelse return null;
    const seq = self.findSequenceIn(key, schema_key, parts.len == 1) orelse return null;
    for (self.sequences, 0..) |*candidate, i| {
        if (candidate == seq) return i;
    }
    return null;
}

fn findTypeIndex(self: anytype, qn: ast.QualifiedName) CheckError!?usize {
    const parts = qn.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    const schema_key = (try self.objectSchemaKey(qn)) orelse return null;
    const ty = self.findTypeIn(key, schema_key, parts.len == 1) orelse return null;
    for (self.types, 0..) |*candidate, i| {
        if (candidate == ty) return i;
    }
    return null;
}

/// Validate ALTER SEQUENCE and return the mutated
/// record. Null when IF EXISTS covers a missing
/// sequence or a diagnostic was recorded.
pub fn alterSequence(self: anytype, stmt: *const ast.AlterSequence) CheckError!?AlterOutcome(model.Sequence) {
    const index = (try findSequenceIndex(self, stmt.name)) orelse {
        if (!stmt.if_exists) {
            const display = try self.qualifiedText(stmt.name);
            try self.fail(stmt.name.span, .unknown_table, display, "relation does not exist: {s}", .{display});
        }
        return null;
    };
    var seq = self.sequences[index];
    switch (stmt.action) {
        .options => |options| {
            var declared: []const u8 = "bigint";
            if (options.data_type) |ty| {
                declared = try self.typeNameText(ty);
                if (sequenceTypeBounds(declared) == null) {
                    if (self.dialect.class_of_declared(declared) == null and
                        pg_catalog.lookupType(declared) == null)
                    {
                        try self.fail(ty.span, .unknown_type, declared, "type does not exist: {s}", .{declared});
                    } else {
                        try self.fail(ty.span, .constraint_violation, declared, "sequence type must be smallint, integer, or bigint", .{});
                    }
                    return null;
                }
            }
            if (!try self.validateSequenceOptions(stmt.span, declared, options.options)) return null;
            if (options.options.owned_by != null) {
                const owned = (try self.validateOwnedBy(options.options.owned_by)) orelse return null;
                seq.owned_by_table_key = owned.table_key;
                seq.owned_by_table_schema_key = owned.table_schema_key;
                seq.owned_by_column_key = owned.column_key;
            }
        },
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            const schema_key = if (seq.temp) self.dialect.temp_schema else seq.schema_key;
            if (!std.mem.eql(u8, new_key, seq.key) and
                self.relationNameTaken(new_key, schema_key))
            {
                try self.fail(new_name.span, .duplicate_table, self.nameText(new_name), "relation already exists: {s}", .{self.nameText(new_name)});
                return null;
            }
            seq.name = self.nameText(new_name);
            seq.key = new_key;
        },
        .owner_to => |role| {
            if (!try self.checkRole(role)) return null;
        },
        .set_schema => |schema_name| {
            const skey = try self.nameKey(schema_name);
            if (!self.knownSchema(skey)) {
                try self.fail(schema_name.span, .unknown_schema, self.nameText(schema_name), "schema does not exist: {s}", .{self.nameText(schema_name)});
                return null;
            }
            const target = self.relationSchemaKey(skey);
            if (seq.temp and !std.mem.eql(u8, skey, self.dialect.temp_schema)) {
                try self.fail(schema_name.span, .constraint_violation, seq.name, "cannot move temporary relation to non-temporary schema", .{});
                return null;
            }
            if (!std.mem.eql(u8, target, seq.schema_key) and
                self.relationNameTaken(seq.key, target))
            {
                try self.fail(schema_name.span, .duplicate_table, seq.name, "relation already exists in schema: {s}", .{seq.name});
                return null;
            }
            seq.schema_key = target;
            seq.temp = std.mem.eql(u8, skey, self.dialect.temp_schema);
        },
        .set_logged => try self.noteUnchecked(stmt.span, "ALTER SEQUENCE SET LOGGED"),
    }
    return .{ .index = index, .value = seq };
}

/// Validate ALTER TYPE and return the mutated
/// record.
pub fn alterType(self: anytype, stmt: *const ast.AlterType) CheckError!?AlterOutcome(model.UserType) {
    const index = (try findTypeIndex(self, stmt.name)) orelse {
        const display = try self.qualifiedText(stmt.name);
        try self.fail(stmt.name.span, .unknown_type, display, "type does not exist: {s}", .{display});
        return null;
    };
    var ty = self.types[index];
    switch (stmt.action) {
        .add_value => |add| {
            if (ty.kind != .enum_) {
                try self.fail(stmt.span, .constraint_violation, ty.name, "type is not an enum: {s}", .{ty.name});
                return null;
            }
            for (ty.labels) |label| {
                if (std.mem.eql(u8, label, add.value)) {
                    if (add.if_not_exists) {
                        return .{ .index = index, .value = ty };
                    }
                    try self.fail(stmt.span, .duplicate_object, add.value, "enum label already exists: {s}", .{add.value});
                    return null;
                }
            }
            if (add.position) |position| {
                var found = false;
                for (ty.labels) |label| {
                    if (std.mem.eql(u8, label, position.value)) found = true;
                }
                if (!found) {
                    try self.fail(stmt.span, .constraint_violation, position.value, "enum label does not exist: {s}", .{position.value});
                    return null;
                }
            }
            var labels: SmallVector([]const u8, 4) = .{};
            for (ty.labels) |label| try labels.append(self.alloc, label);
            try labels.append(self.alloc, add.value);
            ty.labels = try self.finish([]const u8, 4, &labels);
        },
        .rename_value => |rename| {
            if (ty.kind != .enum_) {
                try self.fail(stmt.span, .constraint_violation, ty.name, "type is not an enum: {s}", .{ty.name});
                return null;
            }
            var labels: SmallVector([]const u8, 4) = .{};
            var found = false;
            for (ty.labels) |label| {
                if (std.mem.eql(u8, label, rename.from)) {
                    found = true;
                    try labels.append(self.alloc, rename.to);
                } else if (std.mem.eql(u8, label, rename.to)) {
                    try self.fail(stmt.span, .duplicate_object, rename.to, "enum label already exists: {s}", .{rename.to});
                    return null;
                } else {
                    try labels.append(self.alloc, label);
                }
            }
            if (!found) {
                try self.fail(stmt.span, .constraint_violation, rename.from, "enum label does not exist: {s}", .{rename.from});
                return null;
            }
            ty.labels = try self.finish([]const u8, 4, &labels);
        },
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            if (!std.mem.eql(u8, new_key, ty.key) and
                (self.typeNameTaken(new_key, ty.schema_key) or
                    self.findIndexInSchema(new_key, ty.schema_key) != null))
            {
                try self.fail(new_name.span, .duplicate_object, self.nameText(new_name), "type already exists: {s}", .{self.nameText(new_name)});
                return null;
            }
            ty.name = self.nameText(new_name);
            ty.key = new_key;
        },
        .set_schema => |schema_name| {
            const skey = try self.nameKey(schema_name);
            if (!self.knownSchema(skey)) {
                try self.fail(schema_name.span, .unknown_schema, self.nameText(schema_name), "schema does not exist: {s}", .{self.nameText(schema_name)});
                return null;
            }
            const target = self.relationSchemaKey(skey);
            if (!std.mem.eql(u8, target, ty.schema_key) and
                self.typeNameTaken(ty.key, target))
            {
                try self.fail(schema_name.span, .duplicate_object, ty.name, "type already exists in schema: {s}", .{ty.name});
                return null;
            }
            ty.schema_key = target;
        },
        .owner_to => |role| {
            if (!try self.checkRole(role)) return null;
        },
        .rename_attribute => |rename| {
            if (ty.kind != .composite) {
                try self.fail(stmt.span, .constraint_violation, ty.name, "type is not composite: {s}", .{ty.name});
                return null;
            }
            const from_key = try self.nameKey(rename.from);
            const to_key = try self.nameKey(rename.to);
            var attrs: SmallVector(model.Column, 4) = .{};
            var found = false;
            for (ty.attrs) |attr| {
                var next = attr;
                if (std.mem.eql(u8, attr.key, from_key)) {
                    found = true;
                    next.name = self.nameText(rename.to);
                    next.key = to_key;
                } else if (std.mem.eql(u8, attr.key, to_key)) {
                    try self.fail(rename.to.span, .duplicate_column, self.nameText(rename.to), "column already exists: {s}", .{self.nameText(rename.to)});
                    return null;
                }
                try attrs.append(self.alloc, next);
            }
            if (!found) {
                try self.fail(rename.from.span, .unknown_column, self.nameText(rename.from), "column does not exist: {s}", .{self.nameText(rename.from)});
                return null;
            }
            ty.attrs = try self.finish(model.Column, 4, &attrs);
        },
        .attribute_actions => |actions| {
            if (ty.kind != .composite) {
                try self.fail(stmt.span, .constraint_violation, ty.name, "type is not composite: {s}", .{ty.name});
                return null;
            }
            var attrs: SmallVector(model.Column, 4) = .{};
            for (ty.attrs) |attr| try attrs.append(self.alloc, attr);
            for (actions.constItems()) |action| {
                switch (action) {
                    .add => |add| {
                        const attr_key = try self.nameKey(add.name);
                        var exists = false;
                        for (attrs.constItems()) |attr| {
                            if (std.mem.eql(u8, attr.key, attr_key)) exists = true;
                        }
                        if (exists) {
                            if (!add.if_not_exists) {
                                try self.fail(add.name.span, .duplicate_column, self.nameText(add.name), "column already exists: {s}", .{self.nameText(add.name)});
                                return null;
                            }
                            continue;
                        }
                        const ti = try self.typeNameInfo(add.type_name, .column);
                        if (add.collate) |collate| {
                            try self.validateCollationImmediate(collate.name.span, collate);
                        }
                        try attrs.append(self.alloc, .{
                            .name = self.nameText(add.name),
                            .key = attr_key,
                            .declared = ti.declared,
                            .class = ti.class,
                            .element_class = ti.element_class,
                            .type_key = ti.type_key,
                            .type_schema_key = ti.type_schema_key,
                        });
                    },
                    .alter => |alter| {
                        const attr_key = try self.nameKey(alter.name);
                        const ti = try self.typeNameInfo(alter.type_name, .column);
                        var found = false;
                        for (attrs.items()) |*attr| {
                            if (!std.mem.eql(u8, attr.key, attr_key)) continue;
                            found = true;
                            attr.declared = ti.declared;
                            attr.class = ti.class;
                            attr.element_class = ti.element_class;
                            attr.type_key = ti.type_key;
                            attr.type_schema_key = ti.type_schema_key;
                        }
                        if (!found) {
                            try self.fail(alter.name.span, .unknown_column, self.nameText(alter.name), "column does not exist: {s}", .{self.nameText(alter.name)});
                            return null;
                        }
                    },
                    .drop => |drop| {
                        const attr_key = try self.nameKey(drop.name);
                        var kept: SmallVector(model.Column, 4) = .{};
                        var found = false;
                        for (attrs.constItems()) |attr| {
                            if (std.mem.eql(u8, attr.key, attr_key)) {
                                found = true;
                            } else {
                                try kept.append(self.alloc, attr);
                            }
                        }
                        if (!found and !drop.if_exists) {
                            try self.fail(drop.name.span, .unknown_column, self.nameText(drop.name), "column does not exist: {s}", .{self.nameText(drop.name)});
                            return null;
                        }
                        attrs = kept;
                    },
                }
            }
            ty.attrs = try self.finish(model.Column, 4, &attrs);
        },
    }
    return .{ .index = index, .value = ty };
}

/// Validate ALTER DOMAIN and return the mutated
/// record.
pub fn alterDomain(self: anytype, stmt: *const ast.AlterDomain) CheckError!?AlterOutcome(model.UserType) {
    const index = (try findTypeIndex(self, stmt.name)) orelse {
        const display = try self.qualifiedText(stmt.name);
        try self.fail(stmt.name.span, .unknown_type, display, "type does not exist: {s}", .{display});
        return null;
    };
    var ty = self.types[index];
    if (ty.kind != .domain) {
        try self.fail(stmt.name.span, .constraint_violation, ty.name, "type is not a domain: {s}", .{ty.name});
        return null;
    }
    const base = .{
        .class = ty.class,
        .element_class = ty.element_class,
        .declared = ty.base_declared,
        .type_id = ty.base_type_id,
        .type_key = "",
        .type_schema_key = "",
    };
    switch (stmt.action) {
        .set_default => |expr| {
            const scope = try self.newScope(null);
            const info = try self.checkExpr(expr, scope, .{
                .allow_agg = false,
                .allow_window = false,
                .allow_set_returning = false,
            });
            const target: context_mod.ColInfo = .{
                .name = ty.name,
                .key = ty.key,
                .class = ty.class,
                .nullable = true,
                .declared = ty.base_declared,
                .element_class = ty.element_class,
            };
            try self.checkAssignable(stmt.span, &target, info, false);
            ty.has_default = true;
        },
        .drop_default => ty.has_default = false,
        .set_not_null => ty.not_null = true,
        .drop_not_null => ty.not_null = false,
        .add_constraint => |add| {
            if (add.constraint.name) |cname| {
                const ckey = try self.nameKey(cname);
                for (ty.constraint_keys) |existing| {
                    if (std.mem.eql(u8, existing, ckey)) {
                        try self.fail(cname.span, .duplicate_object, self.nameText(cname), "constraint already exists: {s}", .{self.nameText(cname)});
                        return null;
                    }
                }
                var keys: SmallVector([]const u8, 2) = .{};
                for (ty.constraint_keys) |existing| try keys.append(self.alloc, existing);
                try keys.append(self.alloc, ckey);
                ty.constraint_keys = try self.finish([]const u8, 2, &keys);
            }
            switch (add.constraint.kind) {
                .check => |chk| try checkDomainConstraintExpr(self, chk.expr, base),
                .not_null => ty.not_null = true,
                .null_ => ty.not_null = false,
                .default => ty.has_default = true,
                .collate => |collate| try self.validateCollationImmediate(collate.name.span, collate),
                .deferrable => try self.noteUnchecked(stmt.span, "domain constraint deferrable"),
            }
            if (add.not_valid) {
                try self.noteUnchecked(stmt.span, "domain constraint NOT VALID");
            }
        },
        .drop_constraint => |drop| {
            const ckey = try self.nameKey(drop.name);
            var keys: SmallVector([]const u8, 2) = .{};
            var found = false;
            for (ty.constraint_keys) |existing| {
                if (std.mem.eql(u8, existing, ckey)) {
                    found = true;
                } else {
                    try keys.append(self.alloc, existing);
                }
            }
            if (!found) {
                if (drop.if_exists) {
                    return .{ .index = index, .value = ty };
                }
                try self.fail(drop.name.span, .constraint_violation, self.nameText(drop.name), "constraint of domain does not exist: {s}", .{self.nameText(drop.name)});
                return null;
            }
            ty.constraint_keys = try self.finish([]const u8, 2, &keys);
        },
        .validate_constraint => |cname| {
            const ckey = try self.nameKey(cname);
            var found = false;
            for (ty.constraint_keys) |existing| {
                if (std.mem.eql(u8, existing, ckey)) found = true;
            }
            if (!found) {
                try self.fail(cname.span, .constraint_violation, self.nameText(cname), "constraint of domain does not exist: {s}", .{self.nameText(cname)});
                return null;
            }
        },
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            if (!std.mem.eql(u8, new_key, ty.key) and
                self.typeNameTaken(new_key, ty.schema_key))
            {
                try self.fail(new_name.span, .duplicate_object, self.nameText(new_name), "type already exists: {s}", .{self.nameText(new_name)});
                return null;
            }
            ty.name = self.nameText(new_name);
            ty.key = new_key;
        },
        .rename_constraint => |rename| {
            const from_key = try self.nameKey(rename.from);
            const to_key = try self.nameKey(rename.to);
            var keys: SmallVector([]const u8, 2) = .{};
            var found = false;
            for (ty.constraint_keys) |existing| {
                if (std.mem.eql(u8, existing, from_key)) {
                    found = true;
                    try keys.append(self.alloc, to_key);
                } else if (std.mem.eql(u8, existing, to_key)) {
                    try self.fail(rename.to.span, .duplicate_object, self.nameText(rename.to), "constraint already exists: {s}", .{self.nameText(rename.to)});
                    return null;
                } else {
                    try keys.append(self.alloc, existing);
                }
            }
            if (!found) {
                try self.fail(rename.from.span, .constraint_violation, self.nameText(rename.from), "constraint of domain does not exist: {s}", .{self.nameText(rename.from)});
                return null;
            }
            ty.constraint_keys = try self.finish([]const u8, 2, &keys);
        },
        .owner_to => |role| {
            if (!try self.checkRole(role)) return null;
        },
        .set_schema => |schema_name| {
            const skey = try self.nameKey(schema_name);
            if (!self.knownSchema(skey)) {
                try self.fail(schema_name.span, .unknown_schema, self.nameText(schema_name), "schema does not exist: {s}", .{self.nameText(schema_name)});
                return null;
            }
            const target = self.relationSchemaKey(skey);
            if (!std.mem.eql(u8, target, ty.schema_key) and
                self.typeNameTaken(ty.key, target))
            {
                try self.fail(schema_name.span, .duplicate_object, ty.name, "type already exists in schema: {s}", .{ty.name});
                return null;
            }
            ty.schema_key = target;
        },
    }
    return .{ .index = index, .value = ty };
}

/// Validate ALTER INDEX and return the mutated
/// record.
pub fn alterIndex(self: anytype, stmt: *const ast.AlterIndex) CheckError!?AlterOutcome(model.Index) {
    if (stmt.all_in_tablespace) |tablespace| {
        try self.checkTablespaceName(tablespace);
        try self.noteUnchecked(stmt.span, "ALTER INDEX ALL IN TABLESPACE");
        return null;
    }
    const qn = stmt.name orelse {
        try self.noteUnchecked(stmt.span, "ALTER INDEX");
        return null;
    };
    const parts = qn.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    var found: ?usize = null;
    if (parts.len == 2) {
        const schema_key = try self.nameKey(parts[0]);
        if (!self.knownSchema(schema_key) and !self.dialect.isCatalogSchema(schema_key)) {
            if (!stmt.if_exists) {
                try self.fail(qn.span, .unknown_schema, self.nameText(parts[0]), "schema does not exist: {s}", .{self.nameText(parts[0])});
            }
            return null;
        }
        if (self.findIndexInSchema(key, schema_key)) |idx| {
            for (self.indexes, 0..) |*candidate, i| {
                if (candidate == idx) found = i;
            }
        }
    } else if (self.findIndex(key)) |idx| {
        for (self.indexes, 0..) |*candidate, i| {
            if (candidate == idx) found = i;
        }
    }
    const index = found orelse {
        if (!stmt.if_exists) {
            const display = try self.qualifiedText(qn);
            try self.fail(qn.span, .unknown_index, display, "relation does not exist: {s}", .{display});
        }
        return null;
    };
    var idx = self.indexes[index];
    switch (stmt.action) {
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            if (!std.mem.eql(u8, new_key, idx.key) and
                self.relationNameTaken(new_key, idx.schema_key))
            {
                try self.fail(new_name.span, .duplicate_table, self.nameText(new_name), "relation already exists: {s}", .{self.nameText(new_name)});
                return null;
            }
            idx.name = self.nameText(new_name);
            idx.key = new_key;
        },
        .owner_to => |role| {
            if (!try self.checkRole(role)) return null;
        },
        .depends_on_extension => |dep| {
            const ekey = try self.nameKey(dep.name);
            if (self.findExtension(ekey) == null) {
                try self.fail(dep.name.span, .constraint_violation, self.nameText(dep.name), "extension does not exist: {s}", .{self.nameText(dep.name)});
                return null;
            }
        },
        .alter_column => |alter| {
            switch (alter.column) {
                .name => |col_name| {
                    const ckey = try self.nameKey(col_name);
                    var exists = false;
                    for (idx.columns) |column_key| {
                        if (std.mem.eql(u8, column_key, ckey)) exists = true;
                    }
                    if (!exists) {
                        // The column may be an index
                        // expression position; the
                        // owning table decides.
                        if (self.findTableInSchema(idx.table_key, idx.schema_key)) |table| {
                            if (table.column(ckey) != null) exists = true;
                        }
                    }
                    if (!exists) {
                        try self.fail(col_name.span, .unknown_column, self.nameText(col_name), "column does not exist: {s}", .{self.nameText(col_name)});
                        return null;
                    }
                },
                .number => {},
            }
            try self.noteUnchecked(stmt.span, "ALTER INDEX column options");
        },
        .set_tablespace => try self.noteUnchecked(stmt.span, "ALTER INDEX SET TABLESPACE"),
        .set_storage_params, .reset_storage_params => try self.noteUnchecked(stmt.span, "ALTER INDEX storage parameters"),
        .attach_partition => |partition| {
            _ = try self.resolveTable(partition);
        },
    }
    return .{ .index = index, .value = idx };
}

// -- DROP validation for modeled object kinds ---------

fn typeIdMatches(type_id: []const u8, schema_key: []const u8, key: []const u8) bool {
    const dot = std.mem.indexOfScalar(u8, type_id, '.') orelse return false;
    if (!std.mem.eql(u8, type_id[0..dot], schema_key)) return false;
    var rest = type_id[dot + 1 ..];
    while (std.mem.endsWith(u8, rest, "[]")) rest = rest[0 .. rest.len - 2];
    return std.mem.eql(u8, rest, key);
}

/// True when a modeled column, domain, composite
/// attribute, or function signature uses this type.
pub fn typeHasDependents(self: anytype, schema_key: []const u8, key: []const u8) bool {
    for (self.tables) |table| {
        for (table.columns) |column| {
            if (std.mem.eql(u8, column.type_key, key) and
                std.mem.eql(u8, column.type_schema_key, schema_key)) return true;
        }
    }
    for (self.types) |ty| {
        if (std.mem.eql(u8, ty.key, key) and std.mem.eql(u8, ty.schema_key, schema_key)) continue;
        if (typeIdMatches(ty.base_type_id, schema_key, key)) return true;
        for (ty.attrs) |attr| {
            if (std.mem.eql(u8, attr.type_key, key) and
                std.mem.eql(u8, attr.type_schema_key, schema_key)) return true;
        }
    }
    for (self.functions) |function| {
        if (typeIdMatches(function.return_type_id, schema_key, key)) return true;
        for (function.params) |param| {
            if (typeIdMatches(param.type_id, schema_key, key)) return true;
        }
        for (function.returns_table) |column| {
            if (std.mem.eql(u8, column.type_key, key) and
                std.mem.eql(u8, column.type_schema_key, schema_key)) return true;
        }
    }
    return false;
}

fn schemaHasObjects(self: anytype, schema_key: []const u8) bool {
    for (self.tables) |table| {
        if (!table.temp and std.mem.eql(u8, table.schema_key, schema_key)) return true;
    }
    for (self.indexes) |idx| {
        if (std.mem.eql(u8, idx.schema_key, schema_key)) return true;
    }
    for (self.sequences) |seq| {
        if (!seq.temp and std.mem.eql(u8, seq.schema_key, schema_key)) return true;
    }
    for (self.types) |ty| {
        if (std.mem.eql(u8, ty.schema_key, schema_key)) return true;
    }
    for (self.functions) |function| {
        if (std.mem.eql(u8, function.schema_key, schema_key)) return true;
    }
    for (self.opclasses) |oc| {
        if (std.mem.eql(u8, oc.schema_key, schema_key)) return true;
    }
    for (self.collations) |collation| {
        if (std.mem.eql(u8, collation.schema_key, schema_key)) return true;
    }
    for (self.conversions) |conversion| {
        if (std.mem.eql(u8, conversion.schema_key, schema_key)) return true;
    }
    for (self.statistics) |statistics| {
        if (std.mem.eql(u8, statistics.schema_key, schema_key)) return true;
    }
    return false;
}

/// Validate DROP for the modeled PostgreSQL object
/// kinds. Returns true when this module handled the
/// kind; cast, operator, and aggregate drops remain
/// unchecked in the caller.
pub fn checkDropObject(self: anytype, drop: *const ast.Drop) CheckError!bool {
    const cascade = drop.behavior == .cascade;
    switch (drop.kind) {
        .function, .procedure, .routine => {
            for (drop.signatures.constItems()) |signature| {
                const index = (try self.resolveFunctionSignature(
                    signature,
                    if (drop.kind == .routine) null else drop.kind == .procedure,
                    drop.if_exists,
                    drop.span,
                )) orelse continue;
                const function = self.functions[index];
                if (!cascade) {
                    const identity = try std.fmt.allocPrint(self.alloc, "{s}.{s}", .{ function.schema_key, function.key });
                    for (self.tables) |table| {
                        for (table.view_function_keys) |used| {
                            if (std.mem.eql(u8, used, identity)) {
                                try self.fail(drop.span, .constraint_violation, function.name, "cannot drop function {s} because other objects depend on it", .{function.name});
                            }
                        }
                    }
                    for (self.event_triggers) |trigger| {
                        if (std.mem.eql(u8, trigger.function_key, function.key) and
                            std.mem.eql(u8, trigger.function_schema_key, function.schema_key))
                        {
                            try self.fail(drop.span, .constraint_violation, function.name, "cannot drop function {s} because other objects depend on it", .{function.name});
                        }
                    }
                }
                try self.recordResolution(signature.name.span, .function, .resolved, function.name, "", 0);
            }
            return true;
        },
        .type, .domain => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const schema_key = (try self.objectSchemaKey(qn)) orelse continue;
                const ty = self.findTypeIn(key, schema_key, parts.len == 1) orelse {
                    if (!drop.if_exists) {
                        const display = try self.qualifiedText(qn);
                        try self.fail(qn.span, .unknown_type, display, "type does not exist: {s}", .{display});
                        try self.recordResolution(qn.span, .type_name, .unresolved, "", "", 0);
                    } else {
                        try self.recordResolution(qn.span, .type_name, .unchecked, "", "", 0);
                    }
                    continue;
                };
                if (drop.kind == .domain and ty.kind != .domain) {
                    try self.fail(qn.span, .constraint_violation, ty.name, "type is not a domain: {s}", .{ty.name});
                    continue;
                }
                if (!cascade and self.typeHasDependents(ty.schema_key, ty.key)) {
                    try self.fail(qn.span, .constraint_violation, ty.name, "cannot drop type {s} because other objects depend on it", .{ty.name});
                }
                try self.recordResolution(qn.span, .type_name, .resolved, ty.name, "", 0);
            }
            return true;
        },
        .sequence => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const schema_key = (try self.objectSchemaKey(qn)) orelse continue;
                const seq = self.findSequenceIn(key, schema_key, parts.len == 1) orelse {
                    if (!drop.if_exists) {
                        const display = try self.qualifiedText(qn);
                        try self.fail(qn.span, .unknown_table, display, "sequence does not exist: {s}", .{display});
                        try self.recordResolution(qn.span, .table, .unresolved, "", "", 0);
                    } else {
                        try self.recordResolution(qn.span, .table, .unchecked, "", "", 0);
                    }
                    continue;
                };
                try self.recordResolution(qn.span, .table, .resolved, seq.name, "", 0);
            }
            return true;
        },
        .schema => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = self.nameText(parts[parts.len - 1]);
                if (self.dialect.isCatalogSchema(key)) {
                    try self.fail(qn.span, .constraint_violation, display, "cannot drop schema {s} because the database system requires it", .{display});
                    continue;
                }
                const is_main = std.mem.eql(u8, key, self.dialect.main_schema);
                if (!is_main and self.findSchema(key) == null) {
                    if (!drop.if_exists) {
                        try self.fail(qn.span, .unknown_schema, display, "schema does not exist: {s}", .{display});
                        try self.recordResolution(qn.span, .schema, .unresolved, "", "", 0);
                    } else {
                        try self.recordResolution(qn.span, .schema, .unchecked, "", "", 0);
                    }
                    continue;
                }
                const schema_key = if (is_main) "" else key;
                if (!cascade and schemaHasObjects(self, schema_key)) {
                    try self.fail(qn.span, .constraint_violation, display, "cannot drop schema {s} because other objects depend on it", .{display});
                }
                try self.recordResolution(qn.span, .schema, .resolved, display, "", 0);
            }
            return true;
        },
        .extension => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = self.nameText(parts[parts.len - 1]);
                const extension = self.findExtension(key) orelse {
                    if (!drop.if_exists) {
                        try self.fail(qn.span, .constraint_violation, display, "extension does not exist: {s}", .{display});
                    }
                    continue;
                };
                if (!cascade) {
                    var dependent = false;
                    if (std.mem.eql(u8, key, "vector")) {
                        dependent = self.typeHasDependents(extension.schema_key, "vector");
                    } else if (std.mem.eql(u8, key, "plpgsql")) {
                        for (self.functions) |function| {
                            if (std.mem.eql(u8, function.language_key, "plpgsql")) dependent = true;
                        }
                    }
                    if (dependent) {
                        try self.fail(qn.span, .constraint_violation, display, "cannot drop extension {s} because other objects depend on it", .{display});
                    }
                }
            }
            return true;
        },
        .operator_class, .operator_family => {
            const family = drop.kind == .operator_family;
            const method_key = if (drop.method) |method| try self.nameKey(method) else "";
            if (drop.method != null and !self.accessMethodKnown(method_key)) {
                try self.fail(drop.span, .constraint_violation, method_key, "access method does not exist: {s}", .{method_key});
                return true;
            }
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const schema_key = (try self.objectSchemaKey(qn)) orelse continue;
                var found: ?*const model.OperatorClass = null;
                if (parts.len == 1) {
                    for (self.opclasses) |*oc| {
                        if (!std.mem.eql(u8, oc.key, key) or oc.family != family) continue;
                        if (method_key.len > 0 and !std.mem.eql(u8, oc.method_key, method_key)) continue;
                        if (oc.schema_key.len == 0 or
                            (self.default_schema_key.len > 0 and std.mem.eql(u8, oc.schema_key, self.default_schema_key)))
                        {
                            found = oc;
                        }
                    }
                } else {
                    found = self.findOperatorClass(key, schema_key, method_key, family);
                }
                if (found == null and !drop.if_exists) {
                    const display = try self.qualifiedText(qn);
                    try self.fail(qn.span, .constraint_violation, display, "operator {s} does not exist for access method {s}: {s}", .{
                        if (family) "family" else "class",
                        method_key,
                        display,
                    });
                }
            }
            return true;
        },
        .materialized_view => {
            for (drop.names.constItems()) |qn| {
                const table = try self.resolveTable(qn) orelse {
                    if (drop.if_exists) continue;
                    continue;
                };
                if (!table.is_materialized_view) {
                    const display = try self.qualifiedText(qn);
                    try self.fail(qn.span, .constraint_violation, display, "relation is not a materialized view: {s}", .{display});
                }
            }
            return true;
        },
        .rule, .policy => {
            const on_table = drop.on_table orelse return true;
            const table = try self.resolveTable(on_table) orelse return true;
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                var found = false;
                if (drop.kind == .rule) {
                    for (self.rules) |rule| {
                        if (std.mem.eql(u8, rule.key, key) and
                            std.mem.eql(u8, rule.table_key, table.key)) found = true;
                    }
                } else {
                    for (self.policies) |policy| {
                        if (std.mem.eql(u8, policy.key, key) and
                            std.mem.eql(u8, policy.table_key, table.key)) found = true;
                    }
                }
                if (!found and !drop.if_exists) {
                    const display = self.nameText(parts[parts.len - 1]);
                    try self.fail(qn.span, .constraint_violation, display, "{s} does not exist for relation: {s}", .{
                        @tagName(drop.kind),
                        display,
                    });
                }
            }
            return true;
        },
        .role, .user, .group => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = self.nameText(parts[parts.len - 1]);
                if (pg_catalog.containsName(&pg_catalog.roles, key)) {
                    try self.fail(qn.span, .constraint_violation, display, "cannot drop role {s} because the database system requires it", .{display});
                    continue;
                }
                if (!self.roleKnown(key) and !drop.if_exists) {
                    try self.fail(qn.span, .constraint_violation, display, "role does not exist: {s}", .{display});
                }
                var depends = false;
                for (self.user_mappings) |mapping| {
                    if (std.mem.eql(u8, mapping.role_key, key)) depends = true;
                }
                inline for (.{ "publications", "subscriptions", "foreign_data_wrappers", "foreign_servers", "tables", "languages", "tablespaces", "collations", "conversions", "databases", "event_triggers", "statistics", "text_search" }) |field| {
                    for (@field(self, field)) |item| {
                        if (std.mem.eql(u8, item.owner_key, key)) depends = true;
                    }
                }
                if (depends) {
                    try self.fail(qn.span, .constraint_violation, display, "role cannot be dropped because some objects depend on it: {s}", .{display});
                }
            }
            try self.noteUnchecked(drop.span, "role ownership");
            return true;
        },
        .cast => {
            if (drop.cast) |cast| {
                const source_id = (try self.typeNameInfo(cast.source, .cast)).type_id;
                const target_id = (try self.typeNameInfo(cast.target, .cast)).type_id;
                var found = pg_catalog.lookupCast(source_id, target_id);
                for (self.casts) |modeled| {
                    if (std.mem.eql(u8, modeled.source_id, source_id) and
                        std.mem.eql(u8, modeled.target_id, target_id)) found = true;
                }
                if (!found and !drop.if_exists) {
                    try self.fail(drop.span, .constraint_violation, source_id, "cast does not exist", .{});
                }
            }
            return true;
        },
        .operator => {
            for (drop.operators.constItems()) |sig| {
                const left_id: []const u8 = if (sig.left) |left|
                    (try self.typeNameInfo(left, .cast)).type_id
                else
                    "";
                const right_id = (try self.typeNameInfo(sig.right, .cast)).type_id;
                var found = pg_catalog.lookupOperator(sig.op.text, left_id, right_id);
                for (self.operators) |operator| {
                    if (std.mem.eql(u8, operator.text, sig.op.text) and
                        std.mem.eql(u8, operator.left_id, left_id) and
                        std.mem.eql(u8, operator.right_id, right_id)) found = true;
                }
                if (!found and !drop.if_exists) {
                    try self.fail(sig.op.span, .constraint_violation, sig.op.text, "operator does not exist: {s}", .{sig.op.text});
                }
            }
            return true;
        },
        .aggregate => {
            for (drop.aggregates.constItems()) |sig| {
                const parts = sig.name.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                var found = pg_catalog.lookupFunctions(key).len > 0;
                for (self.aggregates) |aggregate| {
                    if (std.mem.eql(u8, aggregate.key, key)) found = true;
                }
                if (!found and !drop.if_exists) {
                    const display = try self.qualifiedText(sig.name);
                    try self.fail(sig.name.span, .unknown_function, display, "aggregate does not exist: {s}", .{display});
                }
            }
            return true;
        },
        .foreign_data_wrapper, .server => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = self.nameText(parts[parts.len - 1]);
                const found = if (drop.kind == .foreign_data_wrapper)
                    self.findForeignDataWrapper(key) != null
                else
                    self.findForeignServer(key) != null;
                if (!found) {
                    if (!drop.if_exists) {
                        try self.fail(qn.span, .constraint_violation, display, "{s} does not exist: {s}", .{
                            if (drop.kind == .foreign_data_wrapper)
                                "foreign-data wrapper"
                            else
                                "server",
                            display,
                        });
                    }
                    continue;
                }
                if (drop.behavior != .cascade) {
                    const blocked = if (drop.kind == .foreign_data_wrapper)
                        self.fdwHasDependents(key)
                    else
                        self.serverHasDependents(key) or
                            self.serverHasForeignTables(key);
                    if (blocked) {
                        try self.fail(qn.span, .constraint_violation, display, "cannot drop {s} because other objects depend on it: {s}", .{
                            if (drop.kind == .foreign_data_wrapper)
                                "foreign-data wrapper"
                            else
                                "server",
                            display,
                        });
                    }
                }
            }
            return true;
        },
        .publication, .subscription => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = self.nameText(parts[parts.len - 1]);
                const found = if (drop.kind == .publication)
                    self.findPublication(key) != null
                else
                    self.findSubscription(key) != null;
                if (!found and !drop.if_exists) {
                    try self.fail(qn.span, .constraint_violation, display, "{s} does not exist: {s}", .{
                        @tagName(drop.kind),
                        display,
                    });
                }
            }
            return true;
        },
        .access_method => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = self.nameText(parts[parts.len - 1]);
                if (self.findAccessMethod(key) == null) {
                    if (self.accessMethodKind(key) != null) {
                        try self.fail(qn.span, .constraint_violation, display, "cannot drop access method {s} because it is required by the database system", .{display});
                    } else if (!drop.if_exists) {
                        try self.fail(qn.span, .constraint_violation, display, "access method does not exist: {s}", .{display});
                    }
                    continue;
                }
                if (!cascade) {
                    var dependent = false;
                    for (self.tables) |table| {
                        if (std.mem.eql(u8, table.access_method_key, key)) dependent = true;
                    }
                    for (self.indexes) |idx| {
                        if (std.mem.eql(u8, idx.method, key)) dependent = true;
                    }
                    for (self.opclasses) |opclass| {
                        if (std.mem.eql(u8, opclass.method_key, key)) dependent = true;
                    }
                    if (dependent) {
                        try self.fail(qn.span, .constraint_violation, display, "cannot drop access method {s} because other objects depend on it", .{display});
                    }
                }
            }
            return true;
        },
        .language => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = self.nameText(parts[parts.len - 1]);
                if (self.findLanguage(key) == null) {
                    if (self.languageKnown(key)) {
                        if (std.mem.eql(u8, key, "plpgsql") and
                            self.findExtension("plpgsql") != null)
                        {
                            try self.fail(qn.span, .constraint_violation, display, "cannot drop language {s} because extension plpgsql requires it", .{display});
                        } else {
                            try self.fail(qn.span, .constraint_violation, display, "cannot drop language {s} because it is required by the database system", .{display});
                        }
                    } else if (!drop.if_exists) {
                        try self.fail(qn.span, .constraint_violation, display, "language does not exist: {s}", .{display});
                    }
                    continue;
                }
                if (!cascade) {
                    for (self.functions) |function| {
                        if (std.mem.eql(u8, function.language_key, key)) {
                            try self.fail(qn.span, .constraint_violation, display, "cannot drop language {s} because other objects depend on it", .{display});
                            break;
                        }
                    }
                }
            }
            return true;
        },
        .tablespace => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = self.nameText(parts[parts.len - 1]);
                if (!self.tablespaceKnown(key)) {
                    if (!drop.if_exists) {
                        try self.fail(qn.span, .constraint_violation, display, "tablespace does not exist: {s}", .{display});
                    }
                    continue;
                }
                if (self.findTablespace(key) == null) {
                    // A built-in tablespace cannot
                    // be dropped; it is never
                    // empty of system relations.
                    try self.fail(qn.span, .constraint_violation, display, "tablespace {s} is not empty", .{display});
                    continue;
                }
                for (self.tables) |table| {
                    if (std.mem.eql(u8, table.tablespace_key, key)) {
                        try self.fail(qn.span, .constraint_violation, display, "tablespace {s} is not empty", .{display});
                        break;
                    }
                }
                for (self.indexes) |idx| {
                    if (std.mem.eql(u8, idx.tablespace_key, key)) {
                        try self.fail(qn.span, .constraint_violation, display, "tablespace {s} is not empty", .{display});
                        break;
                    }
                }
            }
            return true;
        },
        .collation => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const schema_key: []const u8 = if (parts.len == 2)
                    self.relationSchemaKey(try self.nameKey(parts[0]))
                else
                    "";
                const display = self.nameText(parts[parts.len - 1]);
                if (self.findCollation(schema_key, key) == null) {
                    const catalog = schema_key.len == 0 and
                        self.dialect.isKnownCollation(key);
                    if (catalog) {
                        try self.fail(qn.span, .constraint_violation, display, "cannot drop collation {s} because it is required by the database system", .{display});
                    } else if (!drop.if_exists) {
                        try self.fail(qn.span, .unknown_collation, display, "collation does not exist: {s}", .{display});
                    }
                    continue;
                }
                if (!cascade) {
                    var dependent = false;
                    for (self.tables) |table| {
                        for (table.columns) |column| {
                            if (std.mem.eql(u8, column.collation, key) and
                                std.mem.eql(u8, column.collation_schema_key, schema_key))
                            {
                                dependent = true;
                            }
                        }
                    }
                    if (dependent) {
                        try self.fail(qn.span, .constraint_violation, display, "cannot drop collation {s} because other objects depend on it", .{display});
                    }
                }
            }
            return true;
        },
        .conversion => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const schema_key: []const u8 = if (parts.len == 2)
                    self.relationSchemaKey(try self.nameKey(parts[0]))
                else
                    "";
                const display = self.nameText(parts[parts.len - 1]);
                if (self.findConversion(schema_key, key) == null and
                    !drop.if_exists)
                {
                    try self.fail(qn.span, .constraint_violation, display, "conversion does not exist: {s}", .{display});
                }
            }
            return true;
        },
        .database => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = self.nameText(parts[parts.len - 1]);
                if (!self.databaseKnown(key)) {
                    if (!drop.if_exists) {
                        try self.fail(qn.span, .constraint_violation, display, "database does not exist: {s}", .{display});
                    }
                    continue;
                }
                if (std.mem.eql(u8, key, "postgres")) {
                    try self.fail(qn.span, .constraint_violation, display, "cannot drop the currently open database: {s}", .{display});
                    continue;
                }
                const is_template = std.mem.eql(u8, key, "template0") or
                    std.mem.eql(u8, key, "template1") or
                    (self.findDatabase(key) != null and
                        self.findDatabase(key).?.is_template);
                if (is_template) {
                    try self.fail(qn.span, .constraint_violation, display, "cannot drop a template database: {s}", .{display});
                }
            }
            return true;
        },
        .event_trigger => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const display = self.nameText(parts[parts.len - 1]);
                if (self.findEventTrigger(key) == null and
                    !drop.if_exists)
                {
                    try self.fail(qn.span, .constraint_violation, display, "event trigger does not exist: {s}", .{display});
                }
            }
            return true;
        },
        .statistics => {
            for (drop.names.constItems()) |qn| {
                const parts = qn.parts.constItems();
                const key = try self.nameKey(parts[parts.len - 1]);
                const schema_key: []const u8 = if (parts.len == 2)
                    self.relationSchemaKey(try self.nameKey(parts[0]))
                else
                    "";
                const display = self.nameText(parts[parts.len - 1]);
                if (self.findStatistics(schema_key, key) == null and
                    !drop.if_exists)
                {
                    try self.fail(qn.span, .constraint_violation, display, "statistics object does not exist: {s}", .{display});
                }
            }
            return true;
        },
        .text_search_configuration, .text_search_dictionary, .text_search_parser, .text_search_template => {
            return self.checkDropTextSearch(drop);
        },
        .transform => {
            try self.checkDropTransform(drop);
            return true;
        },
        else => return false,
    }
}

// -- CREATE RULE / POLICY / ROLE ---------------------

/// Validate CREATE RULE and return its record.
pub fn checkCreateRule(
    self: anytype,
    stmt: *const ast.CreateRule,
) CheckError!?model.Rule {
    const table = try self.resolveTable(stmt.table) orelse return null;
    const key = try self.nameKey(stmt.name);
    const display = try self.qualifiedText(stmt.table);
    if (stmt.event == .select) {
        if (!table.is_view) {
            try self.fail(stmt.span, .constraint_violation, display, "relation cannot have ON SELECT rules: {s}", .{display});
            return null;
        }
        if (!stmt.instead or stmt.actions.len != 1 or
            stmt.actions.constItems()[0] != .statement or
            stmt.actions.constItems()[0].statement.kind != .query)
        {
            try self.fail(stmt.span, .constraint_violation, display, "ON SELECT rule must be DO INSTEAD with one SELECT action: {s}", .{display});
            return null;
        }
    }
    for (self.rules) |rule| {
        if (std.mem.eql(u8, rule.key, key) and
            std.mem.eql(u8, rule.table_key, table.key) and
            std.mem.eql(u8, rule.table_schema_key, table.schema_key))
        {
            if (!stmt.or_replace) {
                try self.fail(stmt.name.span, .duplicate_object, self.nameText(stmt.name), "rule already exists for relation: {s}", .{self.nameText(stmt.name)});
                return null;
            }
        }
    }
    const saved_rule_table = self.rule_table;
    self.rule_table = table;
    defer self.rule_table = saved_rule_table;
    if (stmt.where) |where| {
        const scope = try self.cteScope(null);
        const info = try self.checkExpr(where, scope, .{
            .allow_agg = false,
            .allow_window = false,
        });
        try self.checkBooleanOperand(where.span, info, "WHERE");
    }
    for (stmt.actions.constItems()) |action| {
        switch (action) {
            .notify => {},
            .statement => |inner| {
                switch (inner.kind) {
                    .query => |q| _ = try self.checkQuery(q, null),
                    .insert => |*ins| _ = try self.checkInsert(ins),
                    .update => |*upd| _ = try self.checkUpdate(upd),
                    .delete => |*del| _ = try self.checkDelete(del),
                    else => {},
                }
            },
        }
    }
    return .{
        .name = self.nameText(stmt.name),
        .key = key,
        .table_key = table.key,
        .table_schema_key = table.schema_key,
        .event = switch (stmt.event) {
            .select => .select,
            .insert => .insert,
            .update => .update,
            .delete => .delete,
        },
        .instead = stmt.instead,
    };
}

/// Validate ALTER RULE and return the renamed
/// record index.
pub fn checkAlterRule(
    self: anytype,
    stmt: *const ast.AlterRule,
) CheckError!?usize {
    const table = try self.resolveTable(stmt.table) orelse return null;
    const key = try self.nameKey(stmt.name);
    for (self.rules, 0..) |rule, i| {
        if (std.mem.eql(u8, rule.key, key) and
            std.mem.eql(u8, rule.table_key, table.key))
        {
            return i;
        }
    }
    try self.fail(stmt.name.span, .constraint_violation, self.nameText(stmt.name), "rule does not exist for relation: {s}", .{self.nameText(stmt.name)});
    return null;
}

/// Validate CREATE POLICY and return its record.
pub fn checkCreatePolicy(
    self: anytype,
    stmt: *const ast.CreatePolicy,
) CheckError!?model.Policy {
    const table = try self.resolveTable(stmt.table) orelse return null;
    const display = try self.qualifiedText(stmt.table);
    if (table.is_view or table.is_materialized_view or table.is_sequence or table.is_foreign) {
        try self.fail(stmt.table.span, .constraint_violation, display, "relation is not a table: {s}", .{display});
        return null;
    }
    const key = try self.nameKey(stmt.name);
    for (self.policies) |policy| {
        if (std.mem.eql(u8, policy.key, key) and
            std.mem.eql(u8, policy.table_key, table.key) and
            std.mem.eql(u8, policy.table_schema_key, table.schema_key))
        {
            try self.fail(stmt.name.span, .duplicate_object, self.nameText(stmt.name), "policy already exists for table: {s}", .{self.nameText(stmt.name)});
            return null;
        }
    }
    try checkPolicyClauses(self, stmt.command, stmt.roles, stmt.using, stmt.with_check, table, stmt.span);
    return .{
        .name = self.nameText(stmt.name),
        .key = key,
        .table_key = table.key,
        .table_schema_key = table.schema_key,
    };
}

/// Policy clause applicability and expression
/// validation, shared by CREATE and ALTER.
fn checkPolicyClauses(
    self: anytype,
    command: @FieldType(ast.CreatePolicy, "command"),
    roles: SmallVector(ast.Grant.Grantee, 2),
    using: ?*ast.Expr,
    with_check: ?*ast.Expr,
    table: *const model.Table,
    span: Span,
) CheckError!void {
    if (command == .insert and using != null) {
        try self.fail(span, .constraint_violation, "", "only WITH CHECK expression allowed for INSERT", .{});
    }
    if ((command == .select or command == .delete) and with_check != null) {
        try self.fail(span, .constraint_violation, "", "WITH CHECK expression not allowed for this command", .{});
    }
    for (roles.constItems()) |grantee| {
        switch (grantee.kind) {
            .role => |name| _ = try self.checkRole(name),
            .public, .current_role, .current_user, .session_user => {},
        }
    }
    const scope = try self.tableScope(table, table.key, table.name);
    if (using) |expr| {
        const info = try self.checkExpr(expr, scope, .{
            .allow_agg = false,
            .allow_window = false,
        });
        try self.checkBooleanOperand(expr.span, info, "policy expression");
    }
    if (with_check) |expr| {
        const info = try self.checkExpr(expr, scope, .{
            .allow_agg = false,
            .allow_window = false,
        });
        try self.checkBooleanOperand(expr.span, info, "policy expression");
    }
}

/// Validate ALTER POLICY and return the policy
/// record index.
pub fn checkAlterPolicy(
    self: anytype,
    stmt: *const ast.AlterPolicy,
) CheckError!?usize {
    const table = try self.resolveTable(stmt.table) orelse return null;
    const key = try self.nameKey(stmt.name);
    var index: ?usize = null;
    for (self.policies, 0..) |policy, i| {
        if (std.mem.eql(u8, policy.key, key) and
            std.mem.eql(u8, policy.table_key, table.key))
        {
            index = i;
        }
    }
    const found = index orelse {
        try self.fail(stmt.name.span, .constraint_violation, self.nameText(stmt.name), "policy does not exist for table: {s}", .{self.nameText(stmt.name)});
        return null;
    };
    switch (stmt.action) {
        .rename_to => {},
        .alter => |alter| {
            try checkPolicyClauses(self, .all, alter.roles, alter.using, alter.with_check, table, stmt.span);
        },
    }
    return found;
}

/// Validate role options: member, admin, and
/// in-role names must be known roles.
fn checkRoleOptions(self: anytype, options: *const ast.RoleOptions) CheckError!void {
    for (options.in_role.constItems()) |name| {
        _ = try self.checkRole(name);
    }
    for (options.role_members.constItems()) |name| {
        _ = try self.checkRole(name);
    }
    for (options.admin.constItems()) |name| {
        _ = try self.checkRole(name);
    }
}

/// Validate CREATE ROLE, USER, and GROUP and
/// return the role record.
pub fn checkCreateRole(
    self: anytype,
    stmt: *const ast.CreateRole,
) CheckError!?model.Role {
    const key = try self.nameKey(stmt.name);
    if (std.mem.eql(u8, key, "public") or
        std.mem.startsWith(u8, key, "pg_"))
    {
        try self.fail(stmt.name.span, .constraint_violation, self.nameText(stmt.name), "role name is reserved: {s}", .{self.nameText(stmt.name)});
        return null;
    }
    if (self.roleKnown(key)) {
        try self.fail(stmt.name.span, .duplicate_object, self.nameText(stmt.name), "role already exists: {s}", .{self.nameText(stmt.name)});
        return null;
    }
    try checkRoleOptions(self, &stmt.options);
    return .{
        .name = self.nameText(stmt.name),
        .key = key,
        .login = stmt.options.login orelse (stmt.kind == .user),
        .superuser = stmt.options.superuser orelse false,
    };
}

/// Validate ALTER ROLE, USER, and GROUP.
/// Returns the modeled role index when the
/// action mutates the record.
pub fn checkAlterRole(
    self: anytype,
    stmt: *const ast.AlterRole,
) CheckError!?usize {
    var index: ?usize = null;
    if (stmt.name) |name| {
        const key = try self.nameKey(name);
        if (std.mem.startsWith(u8, key, "pg_") and
            pg_catalog.containsName(&pg_catalog.roles, key))
        {
            try self.fail(name.span, .constraint_violation, self.nameText(name), "role name is reserved: {s}", .{self.nameText(name)});
            return null;
        }
        if (!self.roleKnown(key)) {
            try self.fail(name.span, .constraint_violation, self.nameText(name), "role does not exist: {s}", .{self.nameText(name)});
            return null;
        }
        for (self.roles, 0..) |role, i| {
            if (std.mem.eql(u8, role.key, key)) index = i;
        }
        if (stmt.action == .rename_to and
            std.mem.eql(u8, key, "postgres"))
        {
            try self.fail(name.span, .constraint_violation, self.nameText(name), "session user cannot be renamed", .{});
            return null;
        }
    }
    switch (stmt.action) {
        .options => |options| try checkRoleOptions(self, &options.options),
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            if (std.mem.eql(u8, new_key, "public") or
                std.mem.startsWith(u8, new_key, "pg_"))
            {
                try self.fail(new_name.span, .constraint_violation, self.nameText(new_name), "role name is reserved: {s}", .{self.nameText(new_name)});
            } else if (self.roleKnown(new_key)) {
                try self.fail(new_name.span, .duplicate_object, self.nameText(new_name), "role already exists: {s}", .{self.nameText(new_name)});
            }
        },
        .set_parameter => |set_parameter| {
            _ = try self.checkSettingChange(set_parameter.clause.name, .database);
            switch (set_parameter.clause.value) {
                .values => try self.noteUnchecked(stmt.span, "configuration parameter value"),
                .default_, .from_current => {},
            }
        },
        .reset_parameter => |reset_parameter| {
            if (reset_parameter.parameter) |parameter| {
                _ = try self.checkSettingName(parameter, false);
            }
        },
        .add_user, .drop_user => |users| {
            for (users.constItems()) |name| {
                _ = try self.checkRole(name);
            }
        },
    }
    return index;
}

// -- MATERIALIZED VIEW / CAST / OPERATOR / AGGREGATE --

/// Validate CREATE MATERIALIZED VIEW and return
/// its relation record.
pub fn checkCreateMaterializedView(
    self: anytype,
    stmt: *const ast.CreateMaterializedView,
) CheckError!?model.Table {
    if (stmt.unlogged) {
        const display = try self.qualifiedText(stmt.name);
        try self.fail(stmt.span, .constraint_violation, display, "materialized views cannot be unlogged: {s}", .{display});
        return null;
    }
    if (stmt.access_method) |method| {
        const key = try self.nameKey(method);
        if (!pg_catalog.containsName(&pg_catalog.access_methods, key)) {
            try self.fail(method.span, .constraint_violation, self.nameText(method), "access method does not exist: {s}", .{self.nameText(method)});
        }
    }
    if (stmt.tablespace != null) {
        try self.noteUnchecked(stmt.span, "tablespace");
    }
    const view: ast.CreateView = .{
        .span = stmt.span,
        .temp = false,
        .if_not_exists = stmt.if_not_exists,
        .name = stmt.name,
        .columns = stmt.columns,
        .query = stmt.query,
    };
    var table = (try self.deriveCreateView(&view)) orelse return null;
    table.is_view = false;
    table.is_materialized_view = true;
    table.view_updatable = false;
    return table;
}

/// Validate ALTER MATERIALIZED VIEW. Returns
/// the relation index when the action mutates
/// the record.
pub fn checkAlterMaterializedView(
    self: anytype,
    stmt: *const ast.AlterMaterializedView,
) CheckError!?usize {
    if (stmt.all_in_tablespace) |tablespace| {
        try self.checkTablespaceName(tablespace);
        for (stmt.owned_by.constItems()) |role| {
            _ = try self.checkRole(role);
        }
        switch (stmt.action) {
            .set_tablespace => |name| try self.checkTablespaceName(name),
            else => unreachable,
        }
        return null;
    }
    const parts = stmt.name.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    const table = if (parts.len == 2)
        self.findTableInSchema(key, try self.nameKey(parts[0]))
    else
        self.findTable(key);
    const found = table orelse {
        if (!stmt.if_exists) {
            const display = try self.qualifiedText(stmt.name);
            try self.fail(stmt.name.span, .unknown_table, display, "relation does not exist: {s}", .{display});
        }
        return null;
    };
    if (!found.is_materialized_view) {
        const display = try self.qualifiedText(stmt.name);
        try self.fail(stmt.name.span, .constraint_violation, display, "relation is not a materialized view: {s}", .{display});
        return null;
    }
    switch (stmt.action) {
        .rename_to => {},
        .set_schema => |name| {
            const schema_key = try self.nameKey(name);
            if (!self.knownSchema(schema_key)) {
                try self.fail(name.span, .unknown_schema, self.nameText(name), "schema does not exist: {s}", .{self.nameText(name)});
            }
        },
        .owner_to => |name| _ = try self.checkRole(name),
        .alter_column => |alter_column| {
            const column_key = try self.nameKey(alter_column.column);
            var found_column: ?*const model.Column = null;
            for (found.columns) |*column| {
                if (std.mem.eql(u8, column.key, column_key)) found_column = column;
            }
            if (found_column == null) {
                try self.fail(alter_column.column.span, .unknown_column, self.nameText(alter_column.column), "column does not exist: {s}", .{self.nameText(alter_column.column)});
            } else switch (alter_column.action) {
                .set_storage => |storage| {
                    const storage_key = try self.nameKey(storage);
                    const known = std.mem.eql(u8, storage_key, "plain") or
                        std.mem.eql(u8, storage_key, "external") or
                        std.mem.eql(u8, storage_key, "extended") or
                        std.mem.eql(u8, storage_key, "main");
                    if (!known) {
                        try self.fail(storage.span, .constraint_violation, self.nameText(storage), "invalid storage type: {s}", .{self.nameText(storage)});
                    } else if (!std.mem.eql(u8, storage_key, "plain")) {
                        // Fixed-size types admit only
                        // PLAIN storage.
                        switch (found_column.?.class) {
                            .integer, .real, .boolean => {
                                try self.fail(storage.span, .constraint_violation, self.nameText(storage), "column data type can only have storage PLAIN: {s}", .{self.nameText(alter_column.column)});
                            },
                            else => {},
                        }
                    }
                },
                else => {},
            }
        },
        .cluster_on => |name| {
            const index_key = try self.nameKey(name);
            var exists = false;
            for (self.indexes) |idx| {
                if (std.mem.eql(u8, idx.key, index_key) and
                    std.mem.eql(u8, idx.table_key, found.key))
                {
                    exists = true;
                }
            }
            if (!exists) {
                try self.fail(name.span, .unknown_index, self.nameText(name), "index does not exist for relation: {s}", .{self.nameText(name)});
            }
        },
        .set_without_cluster => {},
        .rename_column => |rename| {
            try checkRenameColumn(self, found, rename);
        },
        .set_access_method => |name| {
            const method_key = try self.nameKey(name);
            const kind = self.accessMethodKind(method_key);
            if (kind == null) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "access method does not exist: {s}", .{self.nameText(name)});
            } else if (kind.? != .index) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "access method is not of type INDEX: {s}", .{self.nameText(name)});
            }
        },
        .depends_on_extension, .no_depends_on_extension => |name| {
            const extension_key = try self.nameKey(name);
            if (self.findExtension(extension_key) == null) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "extension does not exist: {s}", .{self.nameText(name)});
            }
        },
        .set_tablespace => |name| try self.checkTablespaceName(name),
        .set_storage_params, .reset_storage_params => {
            try self.noteUnchecked(stmt.span, "storage parameters");
        },
    }
    for (self.tables, 0..) |candidate, i| {
        if (std.mem.eql(u8, candidate.key, found.key) and
            std.mem.eql(u8, candidate.schema_key, found.schema_key))
        {
            return i;
        }
    }
    return null;
}

/// Validate a RENAME COLUMN against a
/// relation record.
fn checkRenameColumn(
    self: anytype,
    table: *const model.Table,
    rename: ast.AlterMaterializedView.RenameColumn,
) CheckError!void {
    const from_key = try self.nameKey(rename.from);
    const to_key = try self.nameKey(rename.to);
    var found = false;
    for (table.columns) |column| {
        if (std.mem.eql(u8, column.key, from_key)) found = true;
        if (std.mem.eql(u8, column.key, to_key) and
            !std.mem.eql(u8, to_key, from_key))
        {
            try self.fail(rename.to.span, .duplicate_column, self.nameText(rename.to), "column already exists: {s}", .{self.nameText(rename.to)});
        }
    }
    if (!found) {
        try self.fail(rename.from.span, .unknown_column, self.nameText(rename.from), "column does not exist: {s}", .{self.nameText(rename.from)});
    }
}

/// Validate ALTER VIEW. Returns the relation
/// index when the action mutates the record.
pub fn checkAlterView(
    self: anytype,
    stmt: *const ast.AlterView,
) CheckError!?usize {
    const parts = stmt.name.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    const table = if (parts.len == 2)
        self.findTableInSchema(key, try self.nameKey(parts[0]))
    else
        self.findTable(key);
    const found = table orelse {
        if (!stmt.if_exists) {
            const display = try self.qualifiedText(stmt.name);
            try self.fail(stmt.name.span, .unknown_table, display, "relation does not exist: {s}", .{display});
        }
        return null;
    };
    if (!found.is_view or found.is_materialized_view) {
        const display = try self.qualifiedText(stmt.name);
        try self.fail(stmt.name.span, .constraint_violation, display, "relation is not a view: {s}", .{display});
        return null;
    }
    switch (stmt.action) {
        .rename_to => {},
        .set_schema => |name| {
            const schema_key = try self.nameKey(name);
            if (!self.knownSchema(schema_key)) {
                try self.fail(name.span, .unknown_schema, self.nameText(name), "schema does not exist: {s}", .{self.nameText(name)});
            }
        },
        .owner_to => |name| _ = try self.checkRole(name),
        .set_storage_params => |params| {
            const has_check_option = try self.validateViewStorageParams(params.constItems());
            if (has_check_option) {
                var any_updatable = false;
                for (found.columns) |column| {
                    if (column.updatable) any_updatable = true;
                }
                if (!any_updatable) {
                    const display = try self.qualifiedText(stmt.name);
                    try self.fail(stmt.span, .constraint_violation, display, "WITH CHECK OPTION is supported only on automatically updatable views: {s}", .{display});
                }
            }
        },
        .reset_storage_params => {
            // PostgreSQL accepts an unknown
            // parameter in RESET, as in ALTER
            // TABLESPACE RESET.
        },
        .alter_column => |alter_column| {
            const column_key = try self.nameKey(alter_column.column);
            var exists = false;
            for (found.columns) |column| {
                if (std.mem.eql(u8, column.key, column_key)) exists = true;
            }
            if (!exists) {
                try self.fail(alter_column.column.span, .unknown_column, self.nameText(alter_column.column), "column does not exist: {s}", .{self.nameText(alter_column.column)});
            }
            if (alter_column.set_default) |expr| {
                const scope = try self.tableScope(found, found.key, found.name);
                _ = try self.checkExpr(expr, scope, .{ .allow_agg = false, .allow_window = false });
            }
        },
        .rename_column => |rename| {
            try checkRenameColumn(self, found, rename);
        },
    }
    for (self.tables, 0..) |candidate, i| {
        if (std.mem.eql(u8, candidate.key, found.key) and
            std.mem.eql(u8, candidate.schema_key, found.schema_key) and
            candidate.temp == found.temp)
        {
            return i;
        }
    }
    return null;
}

/// Validate ALTER TRIGGER. Returns the
/// trigger index when the action mutates the
/// record.
pub fn checkAlterTrigger(
    self: anytype,
    stmt: *const ast.AlterTrigger,
) CheckError!?usize {
    const table = (try self.resolveTable(stmt.table)) orelse
        return null;
    const key = try self.nameKey(stmt.name);
    var index: ?usize = null;
    for (self.triggers, 0..) |trigger, i| {
        if (std.mem.eql(u8, trigger.key, key) and
            std.mem.eql(u8, trigger.table_key, table.key) and
            std.mem.eql(u8, trigger.table_schema_key, table.schema_key))
        {
            index = i;
        }
    }
    if (index == null) {
        try self.fail(stmt.name.span, .unknown_trigger, self.nameText(stmt.name), "trigger does not exist for relation: {s}", .{self.nameText(stmt.name)});
        return null;
    }
    switch (stmt.action) {
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            for (self.triggers) |trigger| {
                if (std.mem.eql(u8, trigger.key, new_key) and
                    !std.mem.eql(u8, new_key, key) and
                    std.mem.eql(u8, trigger.table_key, table.key) and
                    std.mem.eql(u8, trigger.table_schema_key, table.schema_key))
                {
                    try self.fail(new_name.span, .duplicate_object, self.nameText(new_name), "trigger already exists for relation: {s}", .{self.nameText(new_name)});
                }
            }
        },
        .depends_on_extension, .no_depends_on_extension => |name| {
            const extension_key = try self.nameKey(name);
            if (self.findExtension(extension_key) == null) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "extension does not exist: {s}", .{self.nameText(name)});
            }
        },
    }
    return index;
}

/// Validate REFRESH MATERIALIZED VIEW.
pub fn checkRefreshMaterializedView(
    self: anytype,
    stmt: *const ast.RefreshMaterializedView,
) CheckError!void {
    const table = try self.resolveTable(stmt.name) orelse return;
    if (!table.is_materialized_view) {
        const display = try self.qualifiedText(stmt.name);
        try self.fail(stmt.name.span, .constraint_violation, display, "relation is not a materialized view: {s}", .{display});
        return;
    }
    if (stmt.concurrently) {
        var has_unique = false;
        for (self.indexes) |idx| {
            if (idx.unique and std.mem.eql(u8, idx.table_key, table.key)) {
                has_unique = true;
            }
        }
        if (!has_unique) {
            try self.noteUnchecked(stmt.span, "concurrent refresh index");
        }
    }
}

/// A function name PostgreSQL knows: modeled or
/// catalog.
fn functionNameKnown(self: anytype, qn: ast.QualifiedName) CheckError!bool {
    const parts = qn.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    for (self.functions) |function| {
        if (std.mem.eql(u8, function.key, key)) return true;
    }
    if (parts.len == 1 or
        std.mem.eql(u8, try self.nameKey(parts[0]), "pg_catalog"))
    {
        return pg_catalog.lookupFunctions(key).len > 0;
    }
    return false;
}

fn checkFunctionName(self: anytype, qn: ast.QualifiedName) CheckError!void {
    if (!try functionNameKnown(self, qn)) {
        const display = try self.qualifiedText(qn);
        try self.fail(qn.span, .unknown_function, display, "function does not exist: {s}", .{display});
    }
}

/// Validate CREATE CAST and return its record.
pub fn checkCreateCast(
    self: anytype,
    stmt: *const ast.CreateCast,
) CheckError!?model.Cast {
    const source_id = (try self.typeNameInfo(stmt.source, .cast)).type_id;
    const target_id = (try self.typeNameInfo(stmt.target, .cast)).type_id;
    if (pg_catalog.lookupCast(source_id, target_id)) {
        try self.fail(stmt.span, .duplicate_object, source_id, "cast already exists", .{});
        return null;
    }
    for (self.casts) |modeled| {
        if (std.mem.eql(u8, modeled.source_id, source_id) and
            std.mem.eql(u8, modeled.target_id, target_id))
        {
            try self.fail(stmt.span, .duplicate_object, source_id, "cast already exists", .{});
            return null;
        }
    }
    switch (stmt.method) {
        .function => |sig| try checkFunctionName(self, sig.name),
        .inout => {},
        .without_function => {
            try self.noteUnchecked(stmt.span, "cast physical compatibility");
        },
    }
    return .{ .source_id = source_id, .target_id = target_id };
}

/// Validate CREATE OPERATOR and return its
/// record.
pub fn checkCreateOperator(
    self: anytype,
    stmt: *const ast.CreateOperator,
) CheckError!?model.Operator {
    if (stmt.function == null) {
        try self.fail(stmt.span, .constraint_violation, stmt.name.text, "operator function must be specified", .{});
        return null;
    }
    if (stmt.rightarg == null) {
        try self.fail(stmt.span, .constraint_violation, stmt.name.text, "right argument type must be specified", .{});
        return null;
    }
    try checkFunctionName(self, stmt.function.?);
    if (stmt.restrict) |restrict| try checkFunctionName(self, restrict);
    if (stmt.join) |join| try checkFunctionName(self, join);
    const left_id: []const u8 = if (stmt.leftarg) |leftarg|
        (try self.typeNameInfo(leftarg, .cast)).type_id
    else
        "";
    const right_id = (try self.typeNameInfo(stmt.rightarg.?, .cast)).type_id;
    const schema_key: []const u8 = if (stmt.name.schema) |schema|
        self.relationSchemaKey(try self.nameKey(schema))
    else
        self.default_schema_key;
    for (self.operators) |operator| {
        if (std.mem.eql(u8, operator.text, stmt.name.text) and
            std.mem.eql(u8, operator.left_id, left_id) and
            std.mem.eql(u8, operator.right_id, right_id) and
            std.mem.eql(u8, operator.schema_key, schema_key))
        {
            try self.fail(stmt.name.span, .duplicate_object, stmt.name.text, "operator already exists: {s}", .{stmt.name.text});
            return null;
        }
    }
    if (std.mem.eql(u8, schema_key, "pg_catalog") and
        pg_catalog.lookupOperator(stmt.name.text, left_id, right_id))
    {
        try self.fail(stmt.name.span, .duplicate_object, stmt.name.text, "operator already exists: {s}", .{stmt.name.text});
        return null;
    }
    return .{
        .schema_key = schema_key,
        .text = stmt.name.text,
        .left_id = left_id,
        .right_id = right_id,
    };
}

/// Validate ALTER OPERATOR.
pub fn checkAlterOperator(
    self: anytype,
    stmt: *const ast.AlterOperator,
) CheckError!void {
    const sig = stmt.signature;
    const left_id: []const u8 = if (sig.left) |left|
        (try self.typeNameInfo(left, .cast)).type_id
    else
        "";
    const right_id = (try self.typeNameInfo(sig.right, .cast)).type_id;
    var found = pg_catalog.lookupOperator(sig.op.text, left_id, right_id);
    for (self.operators) |operator| {
        if (std.mem.eql(u8, operator.text, sig.op.text) and
            std.mem.eql(u8, operator.left_id, left_id) and
            std.mem.eql(u8, operator.right_id, right_id)) found = true;
    }
    if (!found) {
        try self.fail(sig.op.span, .constraint_violation, sig.op.text, "operator does not exist: {s}", .{sig.op.text});
    }
    switch (stmt.action) {
        .owner_to => |name| _ = try self.checkRole(name),
        .set_schema => |name| {
            const schema_key = try self.nameKey(name);
            if (!self.knownSchema(schema_key)) {
                try self.fail(name.span, .unknown_schema, self.nameText(name), "schema does not exist: {s}", .{self.nameText(name)});
            }
        },
    }
}

/// Validate CREATE AGGREGATE and return its
/// record.
pub fn checkCreateAggregate(
    self: anytype,
    stmt: *const ast.CreateAggregate,
) CheckError!?model.Aggregate {
    const options = &stmt.options;
    if (options.sfunc == null) {
        try self.fail(stmt.span, .constraint_violation, "", "aggregate sfunc must be specified", .{});
        return null;
    }
    if (options.stype == null) {
        try self.fail(stmt.span, .constraint_violation, "", "aggregate stype must be specified", .{});
        return null;
    }
    if (options.hypothetical and !stmt.args.order_by_present) {
        try self.fail(stmt.span, .constraint_violation, "", "only ordered-set aggregates can be hypothetical", .{});
        return null;
    }
    for ([_]?ast.Name{ options.finalfunc_modify, options.mfinalfunc_modify }) |maybe| {
        if (maybe) |value| {
            const text = self.nameText(value);
            if (!std.ascii.eqlIgnoreCase(text, "read_only") and
                !std.ascii.eqlIgnoreCase(text, "shareable") and
                !std.ascii.eqlIgnoreCase(text, "read_write"))
            {
                try self.fail(value.span, .constraint_violation, text, "finalfunc_modify must be READ_ONLY, SHAREABLE, or READ_WRITE: {s}", .{text});
                return null;
            }
        }
    }
    if (options.parallel) |value| {
        const text = self.nameText(value);
        if (!std.ascii.eqlIgnoreCase(text, "safe") and
            !std.ascii.eqlIgnoreCase(text, "restricted") and
            !std.ascii.eqlIgnoreCase(text, "unsafe"))
        {
            try self.fail(value.span, .constraint_violation, text, "parallel must be SAFE, RESTRICTED, or UNSAFE: {s}", .{text});
            return null;
        }
    }
    if (options.msspace != null and options.mstype == null) {
        try self.fail(stmt.span, .constraint_violation, "", "aggregate msspace must not be specified without mstype", .{});
        return null;
    }
    try checkFunctionName(self, options.sfunc.?);
    const function_options = [_]?ast.QualifiedName{
        options.finalfunc,  options.combinefunc,
        options.serialfunc, options.deserialfunc,
        options.msfunc,     options.minvfunc,
        options.mfinalfunc,
    };
    for (function_options) |maybe| {
        if (maybe) |qn| try checkFunctionName(self, qn);
    }
    _ = try self.typeNameInfo(options.stype.?, .cast);
    if (options.mstype) |mstype| {
        _ = try self.typeNameInfo(mstype, .cast);
    }
    const parts = stmt.name.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    const schema_key: []const u8 = if (parts.len == 2)
        self.relationSchemaKey(try self.nameKey(parts[0]))
    else
        self.default_schema_key;
    var arg_ids: SmallVector([]const u8, 2) = .{};
    for (stmt.args.direct.constItems()) |arg| {
        const info = try self.typeNameInfo(arg.type_name, .cast);
        try arg_ids.append(self.alloc, info.type_id);
    }
    var ordered_ids: SmallVector([]const u8, 2) = .{};
    for (stmt.args.ordered.constItems()) |arg| {
        const info = try self.typeNameInfo(arg.type_name, .cast);
        try ordered_ids.append(self.alloc, info.type_id);
    }
    for (self.aggregates) |aggregate| {
        if (std.mem.eql(u8, aggregate.key, key) and
            std.mem.eql(u8, aggregate.schema_key, schema_key) and
            aggregate.star == stmt.star and
            identityEql(aggregate.arg_ids, arg_ids.constItems()) and
            identityEql(aggregate.ordered_ids, ordered_ids.constItems()))
        {
            if (!stmt.or_replace) {
                try self.fail(stmt.name.span, .duplicate_object, self.nameText(parts[parts.len - 1]), "aggregate already exists: {s}", .{self.nameText(parts[parts.len - 1])});
                return null;
            }
        }
    }
    return .{
        .name = self.nameText(parts[parts.len - 1]),
        .key = key,
        .schema_key = schema_key,
        .arg_ids = try self.finish([]const u8, 2, &arg_ids),
        .ordered_ids = try self.finish([]const u8, 2, &ordered_ids),
        .star = stmt.star,
    };
}

fn identityEql(a: []const []const u8, b: []const []const u8) bool {
    if (a.len != b.len) return false;
    for (a, b) |x, y| {
        if (!std.mem.eql(u8, x, y)) return false;
    }
    return true;
}

/// Validate ALTER AGGREGATE. Returns the modeled
/// aggregate index when one matches.
pub fn checkAlterAggregate(
    self: anytype,
    stmt: *const ast.AlterAggregate,
) CheckError!?usize {
    const parts = stmt.signature.name.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    var index: ?usize = null;
    for (self.aggregates, 0..) |aggregate, i| {
        if (std.mem.eql(u8, aggregate.key, key)) index = i;
    }
    if (index == null and pg_catalog.lookupFunctions(key).len == 0) {
        const display = try self.qualifiedText(stmt.signature.name);
        try self.fail(stmt.signature.name.span, .unknown_function, display, "aggregate does not exist: {s}", .{display});
    }
    switch (stmt.action) {
        .rename_to => {},
        .owner_to => |name| _ = try self.checkRole(name),
        .set_schema => |name| {
            const schema_key = try self.nameKey(name);
            if (!self.knownSchema(schema_key)) {
                try self.fail(name.span, .unknown_schema, self.nameText(name), "schema does not exist: {s}", .{self.nameText(name)});
            }
        },
    }
    return index;
}
