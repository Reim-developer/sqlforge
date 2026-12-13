//! PostgreSQL replication object validation:
//! publications and subscriptions. Decidable
//! verdicts (duplicate and unknown objects,
//! member tables, columns, and schemas, option
//! recognition and values, connection-string
//! syntax) mirror PostgreSQL 19.0 at the stage
//! the statement is decided. Remote publication
//! existence and the publisher connection are
//! reported unchecked.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const objects_mod = @import("objects.zig");
const pg_catalog = @import("pg_catalog.zig");

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const CheckError = context_mod.CheckError;

pub fn findPublication(self: anytype, key: []const u8) ?*const model.Publication {
    for (self.publications) |*publication| {
        if (std.mem.eql(u8, publication.key, key)) return publication;
    }
    return null;
}

pub fn findSubscription(self: anytype, key: []const u8) ?*const model.Subscription {
    for (self.subscriptions) |*subscription| {
        if (std.mem.eql(u8, subscription.key, key)) return subscription;
    }
    return null;
}

fn publicationIndex(self: anytype, key: []const u8) ?usize {
    for (self.publications, 0..) |publication, i| {
        if (std.mem.eql(u8, publication.key, key)) return i;
    }
    return null;
}

fn subscriptionIndex(self: anytype, key: []const u8) ?usize {
    for (self.subscriptions, 0..) |subscription, i| {
        if (std.mem.eql(u8, subscription.key, key)) return i;
    }
    return null;
}

// -- option lists -------------------------------------

/// The value shape one option accepts.
const OptionKind = enum {
    boolean,
    /// A word or string from a fixed set.
    enumeration,
    /// A comma-separated word list in a string.
    word_list,
    /// An integer, optionally negative.
    integer,
    /// A non-negative integer.
    non_negative_integer,
    /// A duration: an integer, or a string with
    /// a time unit.
    duration,
    /// A replication slot name, or NONE.
    slot_name,
    /// Any word or string.
    text,
};

const OptionSpec = struct {
    name: []const u8,
    kind: OptionKind,
    values: []const []const u8 = &.{},
};

const publication_options = [_]OptionSpec{
    .{ .name = "publish", .kind = .word_list, .values = &.{ "insert", "update", "delete", "truncate" } },
    .{ .name = "publish_via_partition_root", .kind = .boolean },
    .{ .name = "publish_generated_columns", .kind = .enumeration, .values = &.{ "none", "stored" } },
};

const subscription_create_options = [_]OptionSpec{
    .{ .name = "connect", .kind = .boolean },
    .{ .name = "enabled", .kind = .boolean },
    .{ .name = "create_slot", .kind = .boolean },
    .{ .name = "slot_name", .kind = .slot_name },
    .{ .name = "copy_data", .kind = .boolean },
    .{ .name = "synchronous_commit", .kind = .enumeration, .values = &.{ "local", "remote_write", "remote_apply", "on", "off" } },
    .{ .name = "binary", .kind = .boolean },
    .{ .name = "streaming", .kind = .enumeration, .values = &.{ "off", "on", "parallel", "true", "false", "yes", "no", "1", "0" } },
    .{ .name = "two_phase", .kind = .boolean },
    .{ .name = "disable_on_error", .kind = .boolean },
    .{ .name = "password_required", .kind = .boolean },
    .{ .name = "run_as_owner", .kind = .boolean },
    .{ .name = "origin", .kind = .enumeration, .values = &.{ "none", "any" } },
    .{ .name = "failover", .kind = .boolean },
    .{ .name = "retain_dead_tuples", .kind = .boolean },
    .{ .name = "max_retention_duration", .kind = .non_negative_integer },
    .{ .name = "wal_receiver_timeout", .kind = .duration },
};

/// ALTER SUBSCRIPTION SET admits the create
/// options except connect, enabled, create_slot,
/// and copy_data.
const subscription_set_options = [_]OptionSpec{
    .{ .name = "slot_name", .kind = .slot_name },
    .{ .name = "synchronous_commit", .kind = .enumeration, .values = &.{ "local", "remote_write", "remote_apply", "on", "off" } },
    .{ .name = "binary", .kind = .boolean },
    .{ .name = "streaming", .kind = .enumeration, .values = &.{ "off", "on", "parallel", "true", "false", "yes", "no", "1", "0" } },
    .{ .name = "two_phase", .kind = .boolean },
    .{ .name = "disable_on_error", .kind = .boolean },
    .{ .name = "password_required", .kind = .boolean },
    .{ .name = "run_as_owner", .kind = .boolean },
    .{ .name = "origin", .kind = .enumeration, .values = &.{ "none", "any" } },
    .{ .name = "failover", .kind = .boolean },
    .{ .name = "retain_dead_tuples", .kind = .boolean },
    .{ .name = "max_retention_duration", .kind = .non_negative_integer },
    .{ .name = "wal_receiver_timeout", .kind = .duration },
};

const subscription_refresh_options = [_]OptionSpec{
    .{ .name = "copy_data", .kind = .boolean },
};

const subscription_publication_options = [_]OptionSpec{
    .{ .name = "refresh", .kind = .boolean },
    .{ .name = "copy_data", .kind = .boolean },
};

/// One validated option: its spec and the
/// normalized value text (empty for a bare
/// boolean option, which means true).
const ValidatedOption = struct {
    spec: *const OptionSpec,
    value: []const u8,
    span: Span,
};

fn optionValueText(
    self: anytype,
    option: *const ast.Utility.Option,
) CheckError!?[]const u8 {
    const value = option.value orelse return null;
    return switch (value) {
        .word => |word| try lowerText(self, word),
        .string => |string| string,
        .number => |number| number,
        .star, .columns => null,
    };
}

fn lowerText(self: anytype, text: []const u8) CheckError![]const u8 {
    return std.ascii.allocLowerString(self.alloc, text);
}

fn parseBoolText(text: []const u8) ?bool {
    const truthy = [_][]const u8{ "true", "t", "yes", "y", "on", "1" };
    const falsy = [_][]const u8{ "false", "f", "no", "n", "off", "0" };
    for (truthy) |word| {
        if (std.ascii.eqlIgnoreCase(text, word)) return true;
    }
    for (falsy) |word| {
        if (std.ascii.eqlIgnoreCase(text, word)) return false;
    }
    return null;
}

/// Validate one option list against a spec
/// table: recognition, duplication, and value
/// shape. Returns the validated options.
fn validateOptions(
    self: anytype,
    options: []const ast.Utility.Option,
    specs: []const OptionSpec,
    what: []const u8,
) CheckError![]ValidatedOption {
    var out: SmallVector(ValidatedOption, 4) = .{};
    for (options) |*option| {
        const key = try lowerText(self, self.nameText(option.name));
        var spec: ?*const OptionSpec = null;
        for (specs) |*candidate| {
            if (std.mem.eql(u8, candidate.name, key)) spec = candidate;
        }
        const found = spec orelse {
            try self.fail(option.name.span, .constraint_violation, self.nameText(option.name), "unrecognized {s} parameter: {s}", .{ what, self.nameText(option.name) });
            continue;
        };
        for (out.constItems()) |existing| {
            if (existing.spec == found) {
                try self.fail(option.name.span, .constraint_violation, self.nameText(option.name), "conflicting or redundant options: {s}", .{self.nameText(option.name)});
            }
        }
        const value = try optionValueText(self, option);
        const text = value orelse "";
        const valid = switch (found.kind) {
            .boolean => value == null or parseBoolText(text) != null,
            .enumeration => blk: {
                if (value == null) break :blk false;
                for (found.values) |allowed| {
                    if (std.ascii.eqlIgnoreCase(text, allowed)) break :blk true;
                }
                break :blk false;
            },
            .word_list => blk: {
                if (value == null) break :blk false;
                var parts = std.mem.splitScalar(u8, text, ',');
                var ok = true;
                while (parts.next()) |part| {
                    const word = std.mem.trim(u8, part, " \t");
                    if (word.len == 0) continue;
                    var known = false;
                    for (found.values) |allowed| {
                        if (std.ascii.eqlIgnoreCase(word, allowed)) known = true;
                    }
                    if (!known) ok = false;
                }
                break :blk ok;
            },
            .integer => value != null and
                std.fmt.parseInt(i64, text, 10) catch null != null,
            .non_negative_integer => blk: {
                if (value == null) break :blk false;
                const parsed = std.fmt.parseInt(i64, text, 10) catch break :blk false;
                break :blk parsed >= 0;
            },
            .duration => blk: {
                if (value == null) break :blk false;
                if (std.fmt.parseInt(i64, text, 10) catch null != null) {
                    break :blk true;
                }
                break :blk validDurationText(text);
            },
            .slot_name => blk: {
                if (value == null) break :blk false;
                if (std.ascii.eqlIgnoreCase(text, "none")) break :blk true;
                break :blk validSlotName(text);
            },
            .text => value != null,
        };
        if (!valid) {
            try self.fail(option.name.span, .constraint_violation, self.nameText(option.name), "invalid value for {s} parameter {s}: {s}", .{ what, self.nameText(option.name), text });
            continue;
        }
        try out.append(self.alloc, .{
            .spec = found,
            .value = text,
            .span = option.name.span,
        });
    }
    return self.finish(ValidatedOption, 4, &out);
}

fn validDurationText(text: []const u8) bool {
    const units = [_][]const u8{ "us", "ms", "s", "min", "h", "d" };
    const trimmed = std.mem.trim(u8, text, " \t");
    for (units) |unit| {
        if (std.mem.endsWith(u8, trimmed, unit)) {
            const number = std.mem.trim(
                u8,
                trimmed[0 .. trimmed.len - unit.len],
                " \t",
            );
            if (std.fmt.parseInt(i64, number, 10) catch null != null) {
                return true;
            }
        }
    }
    return false;
}

fn validSlotName(text: []const u8) bool {
    if (text.len == 0 or text.len > 63) return false;
    for (text) |c| {
        if (!(std.ascii.isLower(c) or std.ascii.isDigit(c) or c == '_')) {
            return false;
        }
    }
    return true;
}

fn findValidated(
    options: []const ValidatedOption,
    name: []const u8,
) ?*const ValidatedOption {
    for (options) |*option| {
        if (std.mem.eql(u8, option.spec.name, name)) return option;
    }
    return null;
}

fn validatedBool(
    options: []const ValidatedOption,
    name: []const u8,
) ?bool {
    const option = findValidated(options, name) orelse return null;
    if (option.value.len == 0) return true;
    return parseBoolText(option.value);
}

// -- publications -------------------------------------

/// The member state one publication object list
/// describes, before it becomes a record.
const MemberState = struct {
    all_tables: bool = false,
    all_sequences: bool = false,
    tables: SmallVector(model.Publication.TableMember, 2) = .{},
    schemas: SmallVector([]const u8, 2) = .{},
    except_tables: SmallVector(model.Identity, 1) = .{},
};

/// Resolve one publication table entry to its
/// member record, validating the relation kind,
/// column list, and WHERE expression.
fn resolvePublicationTable(
    self: anytype,
    entry: *const ast.PublicationEntry.TableEntry,
    has_schema_member: bool,
) CheckError!?model.Publication.TableMember {
    const table = try self.resolveTable(entry.name) orelse return null;
    const display = try self.qualifiedText(entry.name);
    if (table.is_view or table.is_materialized_view or
        table.is_sequence or table.virtual or table.is_foreign)
    {
        try self.fail(entry.name.span, .constraint_violation, display, "cannot add relation to publication: {s}", .{display});
        return null;
    }
    var columns: SmallVector([]const u8, 2) = .{};
    if (entry.columns.len != 0 and has_schema_member) {
        try self.fail(entry.name.span, .constraint_violation, display, "cannot use column list for relation in publication with TABLES IN SCHEMA elements: {s}", .{display});
    }
    for (entry.columns.constItems()) |column| {
        const key = try self.nameKey(column);
        var found = false;
        for (table.columns) |existing| {
            if (std.mem.eql(u8, existing.key, key)) found = true;
        }
        if (!found) {
            try self.fail(column.span, .unknown_column, self.nameText(column), "column does not exist: {s}", .{self.nameText(column)});
            continue;
        }
        for (columns.constItems()) |existing| {
            if (std.mem.eql(u8, existing, key)) {
                try self.fail(column.span, .duplicate_column, self.nameText(column), "duplicate column in publication column list: {s}", .{self.nameText(column)});
            }
        }
        try columns.append(self.alloc, key);
    }
    if (entry.where) |where| {
        const scope = try self.tableScope(table, table.key, table.name);
        const info = try self.checkExpr(where, scope, .{
            .allow_agg = false,
            .allow_window = false,
        });
        try self.checkBooleanOperand(where.span, info, "PUBLICATION WHERE");
        if (info.has_subquery) {
            try self.fail(where.span, .constraint_violation, "", "invalid publication WHERE expression", .{});
        }
        try self.checkDeterministic(where, "publication WHERE expression");
        try checkPublicationWhereFunctions(self, where);
    }
    return .{
        .table_key = table.key,
        .schema_key = table.schema_key,
        .columns = try mem.finishSlice(self.alloc, []const u8, columns.constItems()),
    };
}

/// Publication WHERE expressions admit only
/// built-in immutable functions: a user-defined
/// function call rejects even when immutable.
fn checkPublicationWhereFunctions(
    self: anytype,
    expr: *const ast.Expr,
) CheckError!void {
    const CtxT = @TypeOf(self.*);
    const Visitor = struct {
        ctx: *CtxT,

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
            if (T != ast.Expr) return .descend;
            switch (node.kind) {
                .function_call => |call| {
                    const parts = call.name.parts.constItems();
                    const name = v.ctx.nameText(parts[parts.len - 1]);
                    const lower = try std.ascii.allocLowerString(v.ctx.alloc, name);
                    const builtin = pg_catalog.lookupFunctions(lower).len > 0 or
                        std.mem.eql(u8, lower, "coalesce") or
                        std.mem.eql(u8, lower, "greatest") or
                        std.mem.eql(u8, lower, "least") or
                        std.mem.eql(u8, lower, "nullif");
                    if (!builtin) {
                        try v.ctx.fail(node.span, .constraint_violation, name, "invalid publication WHERE expression: {s}", .{name});
                    }
                },
                .parameter => {
                    try v.ctx.fail(node.span, .constraint_violation, "", "invalid publication WHERE expression", .{});
                },
                else => {},
            }
            return .descend;
        }
    };
    var visitor = Visitor{ .ctx = self };
    try ast.walk.walkCtx(expr, &visitor);
}

/// Resolve a publication object list into member
/// state. Duplicate table and schema members in
/// one list collapse, as PostgreSQL accepts the
/// repeated entry.
fn resolvePublicationEntries(
    self: anytype,
    entries: []const ast.PublicationEntry,
) CheckError!MemberState {
    var state: MemberState = .{};
    var has_schema_member = false;
    for (entries) |*entry| {
        if (entry.* == .schema) has_schema_member = true;
    }
    for (entries) |*entry| {
        switch (entry.*) {
            .all_tables => |all_tables| {
                state.all_tables = true;
                for (all_tables.except.constItems()) |*except| {
                    const table = try self.resolveTable(except.name) orelse continue;
                    try state.except_tables.append(self.alloc, .{
                        .table = table.key,
                        .column = "",
                        .schema = table.schema_key,
                    });
                }
            },
            .all_sequences => state.all_sequences = true,
            .table => |*table_entry| {
                const member = try resolvePublicationTable(
                    self,
                    table_entry,
                    has_schema_member,
                ) orelse continue;
                var duplicate = false;
                for (state.tables.constItems()) |existing| {
                    if (std.mem.eql(u8, existing.table_key, member.table_key) and
                        std.mem.eql(u8, existing.schema_key, member.schema_key))
                    {
                        duplicate = true;
                    }
                }
                if (!duplicate) try state.tables.append(self.alloc, member);
            },
            .schema => |schema| {
                const schema_key: []const u8 = if (schema) |name| blk: {
                    const key = try self.nameKey(name);
                    if (!self.knownSchema(key) and
                        !self.dialect.isCatalogSchema(key))
                    {
                        try self.fail(name.span, .unknown_schema, self.nameText(name), "schema does not exist: {s}", .{self.nameText(name)});
                        continue;
                    }
                    break :blk self.relationSchemaKey(key);
                } else "";
                var duplicate = false;
                for (state.schemas.constItems()) |existing| {
                    if (std.mem.eql(u8, existing, schema_key)) duplicate = true;
                }
                if (!duplicate) try state.schemas.append(self.alloc, schema_key);
            },
        }
    }
    return state;
}

fn memberStateRecord(
    self: anytype,
    name: []const u8,
    key: []const u8,
    state: *MemberState,
) CheckError!model.Publication {
    return .{
        .name = name,
        .key = key,
        .all_tables = state.all_tables,
        .all_sequences = state.all_sequences,
        .tables = try mem.finishSlice(
            self.alloc,
            model.Publication.TableMember,
            state.tables.constItems(),
        ),
        .schemas = try mem.finishSlice(
            self.alloc,
            []const u8,
            state.schemas.constItems(),
        ),
        .except_tables = try mem.finishSlice(
            self.alloc,
            model.Identity,
            state.except_tables.constItems(),
        ),
    };
}

/// Validate CREATE PUBLICATION and return its
/// record.
pub fn checkCreatePublication(
    self: anytype,
    stmt: *const ast.CreatePublication,
) CheckError!?model.Publication {
    const display = self.nameText(stmt.name);
    const key = try self.nameKey(stmt.name);
    if (findPublication(self, key) != null) {
        try self.fail(stmt.name.span, .duplicate_object, display, "publication already exists: {s}", .{display});
        return null;
    }
    _ = try validateOptions(
        self,
        stmt.options.constItems(),
        &publication_options,
        "publication",
    );
    var state = try resolvePublicationEntries(self, stmt.entries.constItems());
    return try memberStateRecord(self, display, key, &state);
}

/// Validate ALTER PUBLICATION and return the
/// mutated record.
pub fn alterPublication(
    self: anytype,
    stmt: *const ast.AlterPublication,
) CheckError!?objects_mod.AlterOutcome(model.Publication) {
    const display = self.nameText(stmt.name);
    const key = try self.nameKey(stmt.name);
    const index = publicationIndex(self, key) orelse {
        try self.fail(stmt.name.span, .constraint_violation, display, "publication does not exist: {s}", .{display});
        return null;
    };
    var record = self.publications[index];
    switch (stmt.action) {
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            if (findPublication(self, new_key) != null) {
                try self.fail(new_name.span, .duplicate_object, self.nameText(new_name), "publication already exists: {s}", .{self.nameText(new_name)});
                return null;
            }
            record.name = self.nameText(new_name);
            record.key = new_key;
        },
        .owner_to => |role| {
            _ = try self.checkRole(role);
            record.owner_key = try self.nameKey(role);
        },
        .set_options => |options| {
            _ = try validateOptions(
                self,
                options.constItems(),
                &publication_options,
                "publication",
            );
        },
        .add => |entries| {
            if (record.all_tables or record.all_sequences) {
                try self.fail(stmt.span, .constraint_violation, display, "publication is defined as FOR ALL TABLES or ALL SEQUENCES: {s}", .{display});
                return null;
            }
            var state = try resolvePublicationEntries(self, entries.constItems());
            var tables: SmallVector(model.Publication.TableMember, 2) = .{};
            for (record.tables) |member| try tables.append(self.alloc, member);
            for (state.tables.constItems()) |member| {
                var duplicate = false;
                for (record.tables) |existing| {
                    if (std.mem.eql(u8, existing.table_key, member.table_key) and
                        std.mem.eql(u8, existing.schema_key, member.schema_key))
                    {
                        duplicate = true;
                    }
                }
                if (duplicate) {
                    try self.fail(stmt.span, .constraint_violation, member.table_key, "relation is already member of publication: {s}", .{member.table_key});
                } else {
                    try tables.append(self.alloc, member);
                }
            }
            var schemas: SmallVector([]const u8, 2) = .{};
            for (record.schemas) |schema| try schemas.append(self.alloc, schema);
            for (state.schemas.constItems()) |schema| {
                var duplicate = false;
                for (record.schemas) |existing| {
                    if (std.mem.eql(u8, existing, schema)) duplicate = true;
                }
                if (duplicate) {
                    try self.fail(stmt.span, .constraint_violation, schema, "schema is already member of publication: {s}", .{schema});
                } else {
                    try schemas.append(self.alloc, schema);
                }
            }
            if (state.schemas.len != 0) {
                for (tables.constItems()) |member| {
                    if (member.columns.len != 0) {
                        try self.fail(stmt.span, .constraint_violation, member.table_key, "cannot use column list for relation in publication with TABLES IN SCHEMA elements: {s}", .{member.table_key});
                    }
                }
            }
            record.tables = try mem.finishSlice(
                self.alloc,
                model.Publication.TableMember,
                tables.constItems(),
            );
            record.schemas = try mem.finishSlice(
                self.alloc,
                []const u8,
                schemas.constItems(),
            );
        },
        .drop => |entries| {
            if (record.all_tables or record.all_sequences) {
                try self.fail(stmt.span, .constraint_violation, display, "publication is defined as FOR ALL TABLES or ALL SEQUENCES: {s}", .{display});
                return null;
            }
            for (entries.constItems()) |entry| {
                if (entry == .table) {
                    if (entry.table.columns.len != 0) {
                        try self.fail(stmt.span, .constraint_violation, display, "column list must not be specified in ALTER PUBLICATION DROP: {s}", .{display});
                    }
                    if (entry.table.where != null) {
                        try self.fail(stmt.span, .constraint_violation, display, "cannot use a WHERE clause when removing a table from a publication: {s}", .{display});
                    }
                }
            }
            var state = try resolvePublicationEntries(self, entries.constItems());
            var tables: SmallVector(model.Publication.TableMember, 2) = .{};
            for (record.tables) |member| try tables.append(self.alloc, member);
            for (state.tables.constItems()) |member| {
                var found = false;
                var kept: SmallVector(model.Publication.TableMember, 2) = .{};
                for (tables.constItems()) |existing| {
                    if (std.mem.eql(u8, existing.table_key, member.table_key) and
                        std.mem.eql(u8, existing.schema_key, member.schema_key))
                    {
                        found = true;
                    } else {
                        try kept.append(self.alloc, existing);
                    }
                }
                if (!found) {
                    try self.fail(stmt.span, .constraint_violation, member.table_key, "relation is not part of the publication: {s}", .{member.table_key});
                }
                tables = kept;
            }
            var schemas: SmallVector([]const u8, 2) = .{};
            for (record.schemas) |schema| try schemas.append(self.alloc, schema);
            for (state.schemas.constItems()) |schema| {
                var found = false;
                var kept: SmallVector([]const u8, 2) = .{};
                for (schemas.constItems()) |existing| {
                    if (std.mem.eql(u8, existing, schema)) {
                        found = true;
                    } else {
                        try kept.append(self.alloc, existing);
                    }
                }
                if (!found) {
                    try self.fail(stmt.span, .constraint_violation, schema, "tables from schema are not part of the publication: {s}", .{schema});
                }
                schemas = kept;
            }
            record.tables = try mem.finishSlice(
                self.alloc,
                model.Publication.TableMember,
                tables.constItems(),
            );
            record.schemas = try mem.finishSlice(
                self.alloc,
                []const u8,
                schemas.constItems(),
            );
        },
        .set_entries => |entries| {
            var state = try resolvePublicationEntries(self, entries.constItems());
            const wants_all = state.all_tables or state.all_sequences;
            if ((record.all_tables or record.all_sequences) and !wants_all) {
                try self.fail(stmt.span, .constraint_violation, display, "publication is defined as FOR ALL TABLES or ALL SEQUENCES: {s}", .{display});
                return null;
            }
            const owner_key = record.owner_key;
            record = try memberStateRecord(self, record.name, record.key, &state);
            record.owner_key = owner_key;
        },
    }
    return .{ .index = index, .value = record };
}

// -- subscriptions ------------------------------------

/// The libpq connection keywords PostgreSQL
/// 19.0 accepts in a connection string.
const conninfo_keywords = [_][]const u8{
    "service",                  "user",
    "password",                 "passfile",
    "channel_binding",          "connect_timeout",
    "dbname",                   "host",
    "hostaddr",                 "port",
    "client_encoding",          "options",
    "application_name",         "fallback_application_name",
    "keepalives",               "keepalives_idle",
    "keepalives_interval",      "keepalives_count",
    "tcp_user_timeout",         "sslmode",
    "sslnegotiation",           "sslcompression",
    "sslcert",                  "sslkey",
    "sslcertmode",              "sslpassword",
    "sslrootcert",              "sslcrl",
    "sslcrldir",                "sslsni",
    "requirepeer",              "require_auth",
    "min_protocol_version",     "max_protocol_version",
    "ssl_min_protocol_version", "ssl_max_protocol_version",
    "gssencmode",               "krbsrvname",
    "gsslib",                   "gssdelegation",
    "replication",              "target_session_attrs",
    "load_balance_hosts",       "scram_client_key",
    "scram_server_key",         "oauth_issuer",
    "oauth_client_id",          "oauth_client_secret",
    "oauth_scope",              "oauth_ca_file",
    "sslkeylogfile",
};

fn conninfoKeywordKnown(keyword: []const u8) bool {
    for (conninfo_keywords) |known| {
        if (std.mem.eql(u8, known, keyword)) return true;
    }
    return false;
}

/// Validate connection-string syntax the way
/// libpq does: keyword and value pairs with
/// optional quoting, or a postgresql:// URI
/// whose query parameters are connection
/// keywords. Values themselves (host, port,
/// credentials) are connection-time properties.
pub fn validConninfo(text: []const u8) bool {
    const trimmed = std.mem.trim(u8, text, " \t\n\r");
    if (std.mem.startsWith(u8, trimmed, "postgresql://") or
        std.mem.startsWith(u8, trimmed, "postgres://"))
    {
        return validConninfoUri(trimmed);
    }
    var i: usize = 0;
    while (true) {
        while (i < text.len and std.ascii.isWhitespace(text[i])) i += 1;
        if (i >= text.len) return true;
        const start = i;
        while (i < text.len and
            (std.ascii.isAlphanumeric(text[i]) or text[i] == '_')) i += 1;
        if (i == start) return false;
        if (!conninfoKeywordKnown(text[start..i])) return false;
        while (i < text.len and std.ascii.isWhitespace(text[i])) i += 1;
        if (i >= text.len or text[i] != '=') return false;
        i += 1;
        while (i < text.len and std.ascii.isWhitespace(text[i])) i += 1;
        if (i < text.len and text[i] == '\'') {
            i += 1;
            var closed = false;
            while (i < text.len) {
                if (text[i] == '\\' and i + 1 < text.len) {
                    i += 2;
                    continue;
                }
                if (text[i] == '\'') {
                    closed = true;
                    i += 1;
                    break;
                }
                i += 1;
            }
            if (!closed) return false;
        } else {
            while (i < text.len and !std.ascii.isWhitespace(text[i])) {
                if (text[i] == '\\' and i + 1 < text.len) i += 1;
                i += 1;
            }
        }
    }
}

fn validConninfoUri(text: []const u8) bool {
    const query_at = std.mem.indexOfScalar(u8, text, '?') orelse return true;
    var params = std.mem.splitScalar(u8, text[query_at + 1 ..], '&');
    while (params.next()) |param| {
        if (param.len == 0) continue;
        const eq = std.mem.indexOfScalar(u8, param, '=') orelse return false;
        if (!conninfoKeywordKnown(param[0..eq])) return false;
    }
    return true;
}

fn checkConninfo(
    self: anytype,
    span: Span,
    conninfo: []const u8,
) CheckError!void {
    if (!validConninfo(conninfo)) {
        try self.fail(span, .constraint_violation, "", "invalid connection string syntax", .{});
    }
}

/// Validate CREATE SUBSCRIPTION and return its
/// record. The SERVER form resolves against
/// modeled foreign servers through the seam the
/// foreign-object checker fills; until a server
/// is modeled the name is reported unchecked by
/// the caller-visible note in `checkServerName`.
pub fn checkCreateSubscription(
    self: anytype,
    stmt: *const ast.CreateSubscription,
) CheckError!?model.Subscription {
    const display = self.nameText(stmt.name);
    const key = try self.nameKey(stmt.name);
    if (findSubscription(self, key) != null) {
        try self.fail(stmt.name.span, .duplicate_object, display, "subscription already exists: {s}", .{display});
        return null;
    }
    const options = try validateOptions(
        self,
        stmt.options.constItems(),
        &subscription_create_options,
        "subscription",
    );
    var server_key: []const u8 = "";
    switch (stmt.source) {
        .connection => |conninfo| try checkConninfo(self, stmt.span, conninfo),
        .server => |server| {
            server_key = try self.checkServerName(server);
        },
    }
    const connect = validatedBool(options, "connect") orelse true;
    const enabled = validatedBool(options, "enabled");
    if (!connect and enabled != null and enabled.?) {
        try self.fail(stmt.span, .constraint_violation, display, "connect = false and enabled = true are mutually exclusive options", .{});
    }
    if (!connect and (validatedBool(options, "copy_data") orelse false)) {
        try self.fail(stmt.span, .constraint_violation, display, "connect = false and copy_data = true are mutually exclusive options", .{});
    }
    var publications: SmallVector([]const u8, 2) = .{};
    for (stmt.publications.constItems()) |publication| {
        try publications.append(self.alloc, try self.nameKey(publication));
    }
    try self.noteUnchecked(stmt.span, "remote publication");
    if (connect) {
        try self.noteUnchecked(stmt.span, "publisher connection");
    }
    const slot = findValidated(options, "slot_name");
    return .{
        .name = display,
        .key = key,
        .publications = try mem.finishSlice(
            self.alloc,
            []const u8,
            publications.constItems(),
        ),
        .enabled = if (!connect) false else enabled orelse true,
        .has_slot = if (slot) |option|
            !std.ascii.eqlIgnoreCase(option.value, "none")
        else
            true,
        .server_key = server_key,
    };
}

/// Validate ALTER SUBSCRIPTION and return the
/// mutated record.
pub fn alterSubscription(
    self: anytype,
    stmt: *const ast.AlterSubscription,
) CheckError!?objects_mod.AlterOutcome(model.Subscription) {
    const display = self.nameText(stmt.name);
    const key = try self.nameKey(stmt.name);
    const index = subscriptionIndex(self, key) orelse {
        try self.fail(stmt.name.span, .constraint_violation, display, "subscription does not exist: {s}", .{display});
        return null;
    };
    var record = self.subscriptions[index];
    switch (stmt.action) {
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            if (findSubscription(self, new_key) != null) {
                try self.fail(new_name.span, .duplicate_object, self.nameText(new_name), "subscription already exists: {s}", .{self.nameText(new_name)});
                return null;
            }
            record.name = self.nameText(new_name);
            record.key = new_key;
        },
        .owner_to => |role| {
            _ = try self.checkRole(role);
            record.owner_key = try self.nameKey(role);
        },
        .connection => |conninfo| {
            try checkConninfo(self, stmt.span, conninfo);
            record.server_key = "";
        },
        .server => |server| {
            record.server_key = try self.checkServerName(server);
        },
        .set_publication => |*change| {
            const options = try validateOptions(
                self,
                change.options.constItems(),
                &subscription_publication_options,
                "subscription",
            );
            try checkRefreshAllowed(self, stmt, &record, options);
            var publications: SmallVector([]const u8, 2) = .{};
            for (change.publications.constItems()) |publication| {
                try publications.append(self.alloc, try self.nameKey(publication));
            }
            record.publications = try mem.finishSlice(
                self.alloc,
                []const u8,
                publications.constItems(),
            );
            try self.noteUnchecked(stmt.span, "remote publication");
        },
        .add_publication => |*change| {
            const options = try validateOptions(
                self,
                change.options.constItems(),
                &subscription_publication_options,
                "subscription",
            );
            try checkRefreshAllowed(self, stmt, &record, options);
            var publications: SmallVector([]const u8, 2) = .{};
            for (record.publications) |publication| {
                try publications.append(self.alloc, publication);
            }
            for (change.publications.constItems()) |publication| {
                const pub_key = try self.nameKey(publication);
                var duplicate = false;
                for (record.publications) |existing| {
                    if (std.mem.eql(u8, existing, pub_key)) duplicate = true;
                }
                if (duplicate) {
                    try self.fail(publication.span, .constraint_violation, self.nameText(publication), "publication is already in subscription: {s}", .{self.nameText(publication)});
                } else {
                    try publications.append(self.alloc, pub_key);
                }
            }
            record.publications = try mem.finishSlice(
                self.alloc,
                []const u8,
                publications.constItems(),
            );
            try self.noteUnchecked(stmt.span, "remote publication");
        },
        .drop_publication => |*change| {
            const options = try validateOptions(
                self,
                change.options.constItems(),
                &subscription_publication_options,
                "subscription",
            );
            try checkRefreshAllowed(self, stmt, &record, options);
            var publications: SmallVector([]const u8, 2) = .{};
            for (record.publications) |publication| {
                try publications.append(self.alloc, publication);
            }
            for (change.publications.constItems()) |publication| {
                const pub_key = try self.nameKey(publication);
                var found = false;
                var kept: SmallVector([]const u8, 2) = .{};
                for (publications.constItems()) |existing| {
                    if (std.mem.eql(u8, existing, pub_key)) {
                        found = true;
                    } else {
                        try kept.append(self.alloc, existing);
                    }
                }
                if (!found) {
                    try self.fail(publication.span, .constraint_violation, self.nameText(publication), "publication is not in subscription: {s}", .{self.nameText(publication)});
                }
                publications = kept;
            }
            if (publications.len == 0) {
                try self.fail(stmt.span, .constraint_violation, display, "cannot drop all the publications from a subscription", .{});
            }
            record.publications = try mem.finishSlice(
                self.alloc,
                []const u8,
                publications.constItems(),
            );
        },
        .refresh_publication => |*refresh| {
            _ = try validateOptions(
                self,
                refresh.options.constItems(),
                &subscription_refresh_options,
                "subscription",
            );
            if (!record.enabled) {
                try self.fail(stmt.span, .constraint_violation, display, "ALTER SUBSCRIPTION ... REFRESH PUBLICATION is not allowed for disabled subscriptions", .{});
            }
            try self.noteUnchecked(stmt.span, "remote publication");
        },
        .refresh_sequences => {
            if (!record.enabled) {
                try self.fail(stmt.span, .constraint_violation, display, "ALTER SUBSCRIPTION ... REFRESH SEQUENCES is not allowed for disabled subscriptions", .{});
            }
            try self.noteUnchecked(stmt.span, "remote sequence");
        },
        .enable => {
            if (!record.has_slot) {
                try self.fail(stmt.span, .constraint_violation, display, "cannot enable subscription that does not have a slot name", .{});
            }
            record.enabled = true;
            try self.noteUnchecked(stmt.span, "publisher connection");
        },
        .disable => record.enabled = false,
        .set_options => |options| {
            const validated = try validateOptions(
                self,
                options.constItems(),
                &subscription_set_options,
                "subscription",
            );
            if (findValidated(validated, "slot_name")) |slot| {
                record.has_slot = !std.ascii.eqlIgnoreCase(slot.value, "none");
            }
        },
        .skip => |options| {
            const specs = [_]OptionSpec{
                .{ .name = "lsn", .kind = .text },
            };
            const validated = try validateOptions(
                self,
                options.constItems(),
                &specs,
                "subscription",
            );
            if (findValidated(validated, "lsn")) |lsn| {
                if (!validLsn(lsn.value)) {
                    try self.fail(lsn.span, .constraint_violation, lsn.value, "invalid input syntax for type pg_lsn: {s}", .{lsn.value});
                }
            } else if (options.len == 0) {
                try self.fail(stmt.span, .constraint_violation, display, "SKIP requires an lsn option", .{});
            }
        },
    }
    return .{ .index = index, .value = record };
}

/// A publication change with refresh (the
/// default) is not allowed on a disabled
/// subscription.
fn checkRefreshAllowed(
    self: anytype,
    stmt: *const ast.AlterSubscription,
    record: *const model.Subscription,
    options: []const ValidatedOption,
) CheckError!void {
    const refresh = validatedBool(options, "refresh") orelse true;
    if (refresh and !record.enabled) {
        try self.fail(stmt.span, .constraint_violation, record.name, "ALTER SUBSCRIPTION with refresh is not allowed for disabled subscriptions", .{});
    }
}

fn validLsn(text: []const u8) bool {
    const slash = std.mem.indexOfScalar(u8, text, '/') orelse return false;
    const high = std.fmt.parseInt(u64, text[0..slash], 16) catch return false;
    const low = std.fmt.parseInt(u64, text[slash + 1 ..], 16) catch return false;
    if (high > 0xFFFF_FFFF or low > 0xFFFF_FFFF) return false;
    return high != 0 or low != 0;
}
