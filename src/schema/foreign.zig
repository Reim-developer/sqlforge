//! PostgreSQL foreign-data object validation:
//! foreign data wrappers, servers, and user
//! mappings. Decidable verdicts (duplicate and
//! unknown objects, option list edits, handler
//! and validator signatures, dependent objects
//! blocking a drop) mirror PostgreSQL 19.0 at
//! the stage the statement is decided. The
//! behavior of a wrapper's handler, validator,
//! and connection functions is reported
//! unchecked.

const std = @import("std");
const ast = @import("ast");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const objects_mod = @import("objects.zig");
const pg_catalog = @import("pg_catalog.zig");

const SmallVector = mem.SmallVector;
const CheckError = context_mod.CheckError;

pub fn findForeignDataWrapper(
    self: anytype,
    key: []const u8,
) ?*const model.ForeignDataWrapper {
    for (self.foreign_data_wrappers) |*fdw| {
        if (std.mem.eql(u8, fdw.key, key)) return fdw;
    }
    return null;
}

pub fn findForeignServer(
    self: anytype,
    key: []const u8,
) ?*const model.ForeignServer {
    for (self.foreign_servers) |*server| {
        if (std.mem.eql(u8, server.key, key)) return server;
    }
    return null;
}

pub fn findUserMapping(
    self: anytype,
    role_key: []const u8,
    server_key: []const u8,
) ?*const model.UserMapping {
    for (self.user_mappings) |*mapping| {
        if (std.mem.eql(u8, mapping.role_key, role_key) and
            std.mem.eql(u8, mapping.server_key, server_key))
        {
            return mapping;
        }
    }
    return null;
}

fn fdwIndex(self: anytype, key: []const u8) ?usize {
    for (self.foreign_data_wrappers, 0..) |fdw, i| {
        if (std.mem.eql(u8, fdw.key, key)) return i;
    }
    return null;
}

fn serverIndex(self: anytype, key: []const u8) ?usize {
    for (self.foreign_servers, 0..) |server, i| {
        if (std.mem.eql(u8, server.key, key)) return i;
    }
    return null;
}

fn mappingIndex(
    self: anytype,
    role_key: []const u8,
    server_key: []const u8,
) ?usize {
    for (self.user_mappings, 0..) |mapping, i| {
        if (std.mem.eql(u8, mapping.role_key, role_key) and
            std.mem.eql(u8, mapping.server_key, server_key))
        {
            return i;
        }
    }
    return null;
}

/// Validate a foreign server name reference and
/// return its match key. The server must be
/// modeled: PostgreSQL rejects an unknown
/// server at parse analysis.
pub fn checkServerName(
    self: anytype,
    server: ast.Name,
) CheckError![]const u8 {
    const key = try self.nameKey(server);
    if (findForeignServer(self, key) == null) {
        const display = self.nameText(server);
        try self.fail(server.span, .constraint_violation, display, "server does not exist: {s}", .{display});
    }
    return key;
}

// -- option lists -------------------------------------

/// Validate a CREATE option list: a repeated
/// option name rejects, as PostgreSQL rejects
/// it. Returns the modeled options.
pub fn checkForeignOptionsCreate(
    self: anytype,
    options: []const ast.ForeignOption,
) CheckError![]model.ForeignOption {
    var out: SmallVector(model.ForeignOption, 2) = .{};
    for (options) |*option| {
        const key = try self.nameKey(option.name);
        for (out.constItems()) |existing| {
            if (std.mem.eql(u8, existing.key, key)) {
                const display = self.nameText(option.name);
                try self.fail(option.name.span, .duplicate_object, display, "option provided more than once: {s}", .{display});
            }
        }
        try out.append(self.alloc, .{
            .name = self.nameText(option.name),
            .key = key,
            .value = option.value orelse "",
        });
    }
    return self.finish(model.ForeignOption, 2, &out);
}

/// Apply an ALTER option list to the modeled
/// options: ADD (or the bare spelling) requires
/// the option absent, SET and DROP require it
/// present, as PostgreSQL decides each element
/// against the list the previous elements left.
pub fn applyForeignOptions(
    self: anytype,
    existing: []const model.ForeignOption,
    options: []const ast.ForeignOption,
) CheckError![]model.ForeignOption {
    var out: SmallVector(model.ForeignOption, 2) = .{};
    for (existing) |option| try out.append(self.alloc, option);
    for (options) |*option| {
        const key = try self.nameKey(option.name);
        const display = self.nameText(option.name);
        var found: ?usize = null;
        for (out.constItems(), 0..) |candidate, i| {
            if (std.mem.eql(u8, candidate.key, key)) found = i;
        }
        switch (option.op) {
            .none, .add => {
                if (found != null) {
                    try self.fail(option.name.span, .duplicate_object, display, "option provided more than once: {s}", .{display});
                } else {
                    try out.append(self.alloc, .{
                        .name = display,
                        .key = key,
                        .value = option.value orelse "",
                    });
                }
            },
            .set => {
                if (found) |i| {
                    out.items()[i].value = option.value orelse "";
                } else {
                    try self.fail(option.name.span, .constraint_violation, display, "option not found: {s}", .{display});
                }
            },
            .drop => {
                if (found) |i| {
                    var kept: SmallVector(model.ForeignOption, 2) = .{};
                    for (out.constItems(), 0..) |candidate, j| {
                        if (j != i) try kept.append(self.alloc, candidate);
                    }
                    out = kept;
                } else {
                    try self.fail(option.name.span, .constraint_violation, display, "option not found: {s}", .{display});
                }
            },
        }
    }
    return self.finish(model.ForeignOption, 2, &out);
}

// -- function clauses ---------------------------------

/// The modeled function a clause names, by
/// unqualified or schema-qualified name.
fn findClauseFunction(
    self: anytype,
    name: ast.QualifiedName,
) ?*const model.UserFunction {
    const parts = name.parts.constItems();
    if (parts.len == 0 or parts.len > 2) return null;
    const key = self.nameKey(parts[parts.len - 1]) catch return null;
    const schema_key: []const u8 = if (parts.len == 2)
        self.nameKey(parts[0]) catch return null
    else
        "";
    for (self.functions) |*function| {
        if (!std.mem.eql(u8, function.key, key)) continue;
        if (parts.len == 2) {
            const wanted = if (std.mem.eql(u8, schema_key, self.dialect.main_schema))
                ""
            else
                schema_key;
            if (!std.mem.eql(u8, function.schema_key, wanted)) continue;
        }
        return function;
    }
    return null;
}

/// True when the declared type text, spaces
/// removed, equals one of the spellings.
fn declaredIs(declared: []const u8, spellings: []const []const u8) bool {
    var buf: [64]u8 = undefined;
    var len: usize = 0;
    for (declared) |c| {
        if (c == ' ') continue;
        if (len == buf.len) return false;
        buf[len] = std.ascii.toLower(c);
        len += 1;
    }
    for (spellings) |spelling| {
        if (std.mem.eql(u8, buf[0..len], spelling)) return true;
    }
    return false;
}

/// Validate one HANDLER, VALIDATOR, or
/// CONNECTION clause: the function must exist
/// with the signature PostgreSQL looks up, and
/// a handler must return fdw_handler. The
/// function behavior itself is unchecked.
fn checkFunctionClause(
    self: anytype,
    clause: ?ast.ForeignFunctionClause,
    kind: enum { handler, validator, connection },
) CheckError!void {
    const value = clause orelse return;
    const name = switch (value) {
        .none => return,
        .function => |function| function,
    };
    const display = try self.qualifiedText(name);
    const function = findClauseFunction(self, name);
    const signature_ok = if (function) |found| blk: {
        var params: SmallVector(model.FunctionParam, 4) = .{};
        for (found.params) |param| {
            if (param.mode != .out) {
                params.append(self.alloc, param) catch
                    return error.OutOfMemory;
            }
        }
        const items = params.constItems();
        break :blk switch (kind) {
            .handler => items.len == 0,
            .validator => items.len == 2 and
                declaredIs(items[0].type_id, &.{"text[]"}) and
                declaredIs(items[1].type_id, &.{"oid"}),
            .connection => items.len == 3 and
                declaredIs(items[0].type_id, &.{"oid"}) and
                declaredIs(items[1].type_id, &.{"oid"}) and
                declaredIs(items[2].type_id, &.{"internal"}),
        };
    } else false;
    if (!signature_ok) {
        try self.fail(name.span, .unknown_function, display, "function does not exist: {s}", .{display});
        return;
    }
    if (kind == .handler and
        !declaredIs(function.?.return_declared, &.{"fdw_handler"}))
    {
        try self.fail(name.span, .constraint_violation, display, "function must return type fdw_handler: {s}", .{display});
        return;
    }
    try self.noteUnchecked(name.span, switch (kind) {
        .handler => "foreign data wrapper handler",
        .validator => "foreign data wrapper validator",
        .connection => "foreign data wrapper connection function",
    });
}

/// True when the role may own a foreign data
/// wrapper: PostgreSQL requires a superuser.
fn roleIsSuperuser(self: anytype, key: []const u8) bool {
    if (std.mem.eql(u8, key, "postgres") or
        std.mem.eql(u8, key, "current_user") or
        std.mem.eql(u8, key, "session_user") or
        std.mem.eql(u8, key, "current_role")) return true;
    for (self.roles) |role| {
        if (std.mem.eql(u8, role.key, key)) return role.superuser;
    }
    return false;
}

// -- CREATE / ALTER -----------------------------------

pub fn checkCreateForeignDataWrapper(
    self: anytype,
    stmt: *const ast.CreateForeignDataWrapper,
) CheckError!?model.ForeignDataWrapper {
    const display = self.nameText(stmt.name);
    const key = try self.nameKey(stmt.name);
    if (findForeignDataWrapper(self, key) != null) {
        try self.fail(stmt.name.span, .duplicate_object, display, "foreign-data wrapper already exists: {s}", .{display});
        return null;
    }
    try checkFunctionClause(self, stmt.handler, .handler);
    try checkFunctionClause(self, stmt.validator, .validator);
    try checkFunctionClause(self, stmt.connection, .connection);
    const options = try checkForeignOptionsCreate(
        self,
        stmt.options.constItems(),
    );
    return .{ .name = display, .key = key, .options = options };
}

pub fn alterForeignDataWrapper(
    self: anytype,
    stmt: *const ast.AlterForeignDataWrapper,
) CheckError!?objects_mod.AlterOutcome(model.ForeignDataWrapper) {
    const display = self.nameText(stmt.name);
    const key = try self.nameKey(stmt.name);
    const index = fdwIndex(self, key) orelse {
        try self.fail(stmt.name.span, .constraint_violation, display, "foreign-data wrapper does not exist: {s}", .{display});
        return null;
    };
    var record = self.foreign_data_wrappers[index];
    switch (stmt.action) {
        .clauses => |clauses| {
            try checkFunctionClause(self, clauses.handler, .handler);
            try checkFunctionClause(self, clauses.validator, .validator);
            try checkFunctionClause(self, clauses.connection, .connection);
            if (clauses.options_present) {
                record.options = try applyForeignOptions(
                    self,
                    record.options,
                    clauses.options.constItems(),
                );
            }
        },
        .owner_to => |role| {
            if (try self.checkRole(role)) {
                const role_key = try self.nameKey(role);
                if (!roleIsSuperuser(self, role_key)) {
                    const role_display = self.nameText(role);
                    try self.fail(role.span, .constraint_violation, role_display, "permission denied: foreign-data wrapper owner must be a superuser: {s}", .{role_display});
                } else {
                    record.owner_key = role_key;
                }
            }
        },
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            if (findForeignDataWrapper(self, new_key) != null) {
                const new_display = self.nameText(new_name);
                try self.fail(new_name.span, .duplicate_object, new_display, "foreign-data wrapper already exists: {s}", .{new_display});
            } else {
                record.name = self.nameText(new_name);
                record.key = new_key;
            }
        },
    }
    return .{ .index = index, .value = record };
}

pub fn checkCreateServer(
    self: anytype,
    stmt: *const ast.CreateServer,
) CheckError!?model.ForeignServer {
    const display = self.nameText(stmt.name);
    const key = try self.nameKey(stmt.name);
    if (findForeignServer(self, key) != null) {
        if (stmt.if_not_exists) return null;
        try self.fail(stmt.name.span, .duplicate_object, display, "server already exists: {s}", .{display});
        return null;
    }
    const fdw_key = try self.nameKey(stmt.fdw);
    if (findForeignDataWrapper(self, fdw_key) == null) {
        const fdw_display = self.nameText(stmt.fdw);
        try self.fail(stmt.fdw.span, .constraint_violation, fdw_display, "foreign-data wrapper does not exist: {s}", .{fdw_display});
    }
    const options = try checkForeignOptionsCreate(
        self,
        stmt.options.constItems(),
    );
    return .{
        .name = display,
        .key = key,
        .fdw_key = fdw_key,
        .options = options,
    };
}

pub fn alterServer(
    self: anytype,
    stmt: *const ast.AlterServer,
) CheckError!?objects_mod.AlterOutcome(model.ForeignServer) {
    const display = self.nameText(stmt.name);
    const key = try self.nameKey(stmt.name);
    const index = serverIndex(self, key) orelse {
        try self.fail(stmt.name.span, .constraint_violation, display, "server does not exist: {s}", .{display});
        return null;
    };
    var record = self.foreign_servers[index];
    switch (stmt.action) {
        .clauses => |clauses| {
            if (clauses.options_present) {
                record.options = try applyForeignOptions(
                    self,
                    record.options,
                    clauses.options.constItems(),
                );
            }
        },
        .owner_to => |role| {
            if (try self.checkRole(role)) {
                record.owner_key = try self.nameKey(role);
            }
        },
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            if (findForeignServer(self, new_key) != null) {
                const new_display = self.nameText(new_name);
                try self.fail(new_name.span, .duplicate_object, new_display, "server already exists: {s}", .{new_display});
            } else {
                record.name = self.nameText(new_name);
                record.key = new_key;
            }
        },
    }
    return .{ .index = index, .value = record };
}

/// The modeled role key a user mapping binds:
/// empty for PUBLIC, the session role for the
/// session specifications, the named role
/// otherwise. A named role must exist.
pub fn userMappingRoleKey(
    self: anytype,
    role: ast.UserMappingRole,
) CheckError![]const u8 {
    return switch (role) {
        .public => "",
        .current_role, .current_user, .session_user, .user => "postgres",
        .role => |name| blk: {
            _ = try self.checkRole(name);
            break :blk try self.nameKey(name);
        },
    };
}

pub fn checkCreateUserMapping(
    self: anytype,
    stmt: *const ast.CreateUserMapping,
) CheckError!?model.UserMapping {
    const role_key = try userMappingRoleKey(self, stmt.role);
    const server_key = try self.nameKey(stmt.server);
    if (findUserMapping(self, role_key, server_key) != null) {
        if (stmt.if_not_exists) return null;
        const display = self.nameText(stmt.server);
        try self.fail(stmt.server.span, .duplicate_object, display, "user mapping already exists for server: {s}", .{display});
        return null;
    }
    _ = try checkServerName(self, stmt.server);
    const options = try checkForeignOptionsCreate(
        self,
        stmt.options.constItems(),
    );
    return .{
        .role_key = role_key,
        .server_key = server_key,
        .options = options,
    };
}

pub fn alterUserMapping(
    self: anytype,
    stmt: *const ast.AlterUserMapping,
) CheckError!?objects_mod.AlterOutcome(model.UserMapping) {
    const role_key = try userMappingRoleKey(self, stmt.role);
    const server_key = try self.nameKey(stmt.server);
    const index = mappingIndex(self, role_key, server_key) orelse {
        const display = self.nameText(stmt.server);
        try self.fail(stmt.server.span, .constraint_violation, display, "user mapping does not exist for server: {s}", .{display});
        return null;
    };
    var record = self.user_mappings[index];
    record.options = try applyForeignOptions(
        self,
        record.options,
        stmt.options.constItems(),
    );
    return .{ .index = index, .value = record };
}

pub fn checkDropUserMapping(
    self: anytype,
    stmt: *const ast.DropUserMapping,
) CheckError!void {
    const role_key = try userMappingRoleKey(self, stmt.role);
    const server_key = try self.nameKey(stmt.server);
    if (findUserMapping(self, role_key, server_key) == null and
        !stmt.if_exists)
    {
        const display = self.nameText(stmt.server);
        try self.fail(stmt.server.span, .constraint_violation, display, "user mapping does not exist for server: {s}", .{display});
    }
}

// -- DROP dependents ----------------------------------

/// True when a modeled server depends on the
/// wrapper, blocking DROP without CASCADE.
pub fn fdwHasDependents(self: anytype, key: []const u8) bool {
    for (self.foreign_servers) |server| {
        if (std.mem.eql(u8, server.fdw_key, key)) return true;
    }
    return false;
}

/// True when a modeled user mapping or
/// subscription depends on the server, blocking
/// DROP without CASCADE. Foreign tables are
/// checked by the caller through the relation
/// model.
pub fn serverHasDependents(self: anytype, key: []const u8) bool {
    for (self.user_mappings) |mapping| {
        if (std.mem.eql(u8, mapping.server_key, key)) return true;
    }
    for (self.subscriptions) |subscription| {
        if (std.mem.eql(u8, subscription.server_key, key)) return true;
    }
    return false;
}

/// True when a modeled foreign table depends
/// on the server, blocking DROP without
/// CASCADE.
pub fn serverHasForeignTables(
    self: anytype,
    key: []const u8,
) bool {
    for (self.tables) |table| {
        if (table.is_foreign and
            std.mem.eql(u8, table.foreign_server_key, key))
        {
            return true;
        }
    }
    return false;
}

comptime {
    _ = pg_catalog;
}

/// CREATE FOREIGN TABLE: validate the server
/// and table options, then derive the relation
/// through the shared CREATE TABLE derivation.
/// The remote table definition is not checked;
/// the handler resolves it at execution time.
pub fn deriveCreateForeignTable(
    self: anytype,
    stmt: *const ast.CreateForeignTable,
) CheckError!?model.Table {
    const server_key = try self.checkServerName(stmt.server);
    const options = try self.checkForeignOptionsCreate(
        stmt.options.constItems(),
    );
    var table = (try self.deriveCreateTableForm(&stmt.table, true)) orelse
        return null;
    table.foreign_server_key = server_key;
    table.foreign_options = options;
    try self.noteUnchecked(stmt.span, "remote table");
    return table;
}
