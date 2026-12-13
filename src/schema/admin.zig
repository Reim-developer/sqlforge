//! PostgreSQL utility statement validation: SET,
//! SHOW, RESET, TRUNCATE, PREPARE, EXECUTE,
//! DEALLOCATE, GRANT, REVOKE, and COMMENT ON.
//! Installation properties the modeled schema
//! does not carry (parameter values, privileges
//! held, object ownership) are reported as
//! unchecked constructs; decidable verdicts
//! (unknown parameters, roles, relations, and
//! prepared statements, invalid privilege types,
//! foreign-key truncation dependencies) mirror
//! PostgreSQL 19.0.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const pg_catalog = @import("pg_catalog.zig");

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const CheckError = context_mod.CheckError;
const ResultColumn = model.ResultColumn;

/// Validate a configuration parameter name for
/// SET or RESET. A dotted name is a
/// custom-variable-class parameter, which
/// PostgreSQL accepts without a definition; a
/// plain name must be a parameter PostgreSQL
/// 19.0 defines, and parameters fixed at server
/// or connection start reject changes. Returns
/// the parameter display name.
/// Which statement changes a configuration
/// parameter: a session SET, an ALTER DATABASE
/// or ALTER ROLE default, or ALTER SYSTEM. The
/// contexts PostgreSQL rejects differ per form.
pub const SettingChange = enum { session, database, system };

pub fn checkSettingName(
    self: anytype,
    name: ast.QualifiedName,
    change: bool,
) CheckError![]const u8 {
    return checkSettingChange(
        self,
        name,
        if (change) .session else null,
    );
}

pub fn checkSettingChange(
    self: anytype,
    name: ast.QualifiedName,
    change: ?SettingChange,
) CheckError![]const u8 {
    const parts = name.parts.constItems();
    const display = try self.qualifiedText(name);
    if (parts.len > 1) {
        if (change != null) {
            try self.noteUnchecked(name.span, "custom configuration parameter");
        }
        return display;
    }
    const key = try self.nameKey(parts[0]);
    const setting = pg_catalog.lookupSetting(key) orelse {
        try self.fail(name.span, .constraint_violation, display, "unrecognized configuration parameter: {s}", .{display});
        return display;
    };
    if (change) |mode| {
        switch (setting.context) {
            .internal => {
                try self.fail(name.span, .constraint_violation, display, "parameter cannot be changed: {s}", .{display});
            },
            .postmaster => {
                if (mode != .system) {
                    try self.fail(name.span, .constraint_violation, display, "parameter cannot be changed without restarting the server: {s}", .{display});
                }
            },
            .backend, .superuser_backend => {
                if (mode == .session) {
                    try self.fail(name.span, .constraint_violation, display, "parameter cannot be set after connection start: {s}", .{display});
                }
            },
            .sighup, .superuser, .user => {},
        }
    }
    return display;
}

/// Check SET.
pub fn checkSet(self: anytype, stmt: *const ast.SetStmt) CheckError!void {
    switch (stmt.kind) {
        .parameter => |clause| {
            _ = try checkSettingName(self, clause.name, true);
            switch (clause.value) {
                .values => try self.noteUnchecked(stmt.span, "configuration parameter value"),
                .default_, .from_current => {},
            }
        },
        .role => |role| {
            if (role) |name| _ = try self.checkRole(name);
        },
        .session_authorization => |role| {
            if (role) |name| _ = try self.checkRole(name);
        },
        .constraints => |constraints| {
            for (constraints.names.constItems()) |qn| {
                try checkConstraintName(self, qn);
            }
        },
        .transaction, .session_characteristics => {},
        .transaction_snapshot => {
            try self.noteUnchecked(stmt.span, "transaction snapshot");
        },
        .time_zone => |time_zone| {
            switch (time_zone) {
                .value => try self.noteUnchecked(stmt.span, "time zone name"),
                .interval => |e| {
                    const scope = try self.newScope(null);
                    _ = try self.checkExpr(e, scope, .{
                        .allow_agg = false,
                        .allow_window = false,
                    });
                },
                .local, .default_ => {},
            }
        },
        // SET SCHEMA accepts any string; the
        // schema need not exist.
        .schema => {},
        .names => |encoding| {
            if (encoding) |name| {
                if (!isClientEncoding(name)) {
                    try self.fail(stmt.span, .constraint_violation, name, "invalid value for parameter \"client_encoding\": {s}", .{name});
                }
            }
        },
    }
}

/// A SET CONSTRAINTS name must name a modeled
/// constraint.
fn checkConstraintName(self: anytype, qn: ast.QualifiedName) CheckError!void {
    const parts = qn.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    for (self.tables) |table| {
        for (table.constraints) |constraint| {
            if (std.mem.eql(u8, constraint.key, key)) return;
        }
    }
    const display = try self.qualifiedText(qn);
    try self.fail(qn.span, .constraint_violation, display, "constraint does not exist: {s}", .{display});
}

/// Check SHOW and return its result columns.
pub fn checkShow(self: anytype, stmt: *const ast.ShowStmt) CheckError![]const ResultColumn {
    var cols: SmallVector(ResultColumn, 4) = .{};
    switch (stmt.kind) {
        .parameter => |name| {
            const display = try checkSettingName(self, name, false);
            try cols.append(self.alloc, .{
                .name = display,
                .class = .text,
                .nullable = false,
            });
        },
        .all => {
            for ([_][]const u8{ "name", "setting", "description" }) |col| {
                try cols.append(self.alloc, .{
                    .name = col,
                    .class = .text,
                    .nullable = false,
                });
            }
        },
        .time_zone => try cols.append(self.alloc, .{
            .name = "TimeZone",
            .class = .text,
            .nullable = false,
        }),
        .transaction_isolation_level => try cols.append(self.alloc, .{
            .name = "transaction_isolation",
            .class = .text,
            .nullable = false,
        }),
        .session_authorization => try cols.append(self.alloc, .{
            .name = "session_authorization",
            .class = .text,
            .nullable = false,
        }),
        .role => try cols.append(self.alloc, .{
            .name = "role",
            .class = .text,
            .nullable = false,
        }),
    }
    return self.finish(ResultColumn, 4, &cols);
}

/// Check RESET.
pub fn checkReset(self: anytype, stmt: *const ast.ResetStmt) CheckError!void {
    switch (stmt.kind) {
        .parameter => |name| {
            _ = try checkSettingName(self, name, true);
        },
        .all, .time_zone, .session_authorization, .role => {},
    }
}

/// Check TRUNCATE: every target is a table or
/// materialized view, and a foreign key from a
/// table outside the list blocks truncation
/// without CASCADE.
pub fn checkTruncate(self: anytype, stmt: *const ast.Truncate) CheckError!void {
    var targets: SmallVector(*const model.Table, 2) = .{};
    for (stmt.tables.constItems()) |ref| {
        const table = try self.resolveTable(ref.name) orelse continue;
        const display = try self.qualifiedText(ref.name);
        if (table.is_view) {
            try self.fail(ref.name.span, .constraint_violation, display, "relation is not a table: {s}", .{display});
            continue;
        }
        if (table.is_sequence) {
            try self.fail(ref.name.span, .constraint_violation, display, "relation is not a table: {s}", .{display});
            continue;
        }
        try targets.append(self.alloc, table);
    }
    if (stmt.behavior == .cascade) return;
    for (targets.constItems()) |target| {
        for (self.tables) |*other| {
            if (std.mem.eql(u8, other.key, target.key) and
                std.mem.eql(u8, other.schema_key, target.schema_key)) continue;
            var in_list = false;
            for (targets.constItems()) |listed| {
                if (std.mem.eql(u8, listed.key, other.key) and
                    std.mem.eql(u8, listed.schema_key, other.schema_key))
                {
                    in_list = true;
                }
            }
            if (in_list) continue;
            for (other.fk_refs) |ref| {
                if (std.mem.eql(u8, ref.table, target.key) and
                    std.mem.eql(u8, ref.schema, target.schema_key))
                {
                    try self.fail(stmt.span, .constraint_violation, target.name, "cannot truncate a table referenced in a foreign key constraint: {s}", .{target.name});
                    return;
                }
            }
        }
    }
}

/// Find a modeled prepared statement by key.
pub fn findPrepared(self: anytype, key: []const u8) ?*const model.Prepared {
    for (self.prepared) |*prepared| {
        if (std.mem.eql(u8, prepared.key, key)) return prepared;
    }
    return null;
}

/// Check PREPARE and return the prepared
/// statement record derivation registers. A
/// duplicate name rejects, as in PostgreSQL.
pub fn checkPrepare(
    self: anytype,
    stmt: *const ast.Prepare,
) CheckError!?model.Prepared {
    const key = try self.nameKey(stmt.name);
    if (findPrepared(self, key) != null) {
        try self.fail(stmt.name.span, .duplicate_object, self.nameText(stmt.name), "prepared statement already exists: {s}", .{self.nameText(stmt.name)});
        return null;
    }
    var param_ids: SmallVector([]const u8, 2) = .{};
    var param_classes: SmallVector(model.TypeClass, 2) = .{};
    for (stmt.param_types.constItems()) |*ty| {
        const info = try self.typeNameInfo(ty.*, .column);
        try param_ids.append(self.alloc, info.type_id);
        try param_classes.append(self.alloc, info.class);
    }
    const saved_max = self.param_max;
    const saved_seen = self.param_seen;
    self.param_max = 0;
    self.param_seen = 0;
    const cols = try checkPreparedInner(self, stmt.statement);
    const used = self.param_max;
    self.param_max = saved_max;
    self.param_seen = saved_seen;
    return .{
        .name = self.nameText(stmt.name),
        .key = key,
        .param_ids = try self.finish([]const u8, 2, &param_ids),
        .param_classes = try self.finish(model.TypeClass, 2, &param_classes),
        .param_count = @max(stmt.param_types.len, used),
        .result_columns = cols,
    };
}

/// Check the statement inside PREPARE through
/// its family checker.
fn checkPreparedInner(
    self: anytype,
    stmt: *const ast.Statement,
) CheckError![]const ResultColumn {
    switch (stmt.kind) {
        .query => |q| {
            const outcome = try self.checkQuery(q, null);
            return outcome.cols;
        },
        .insert => |*ins| return self.checkInsert(ins),
        .update => |*upd| return self.checkUpdate(upd),
        .delete => |*del| return self.checkDelete(del),
        .merge => |m| return self.checkMerge(m),
        else => return &.{},
    }
}

/// Check EXECUTE against the modeled prepared
/// statements and return the result columns.
pub fn checkExecute(
    self: anytype,
    stmt: *const ast.ExecuteStmt,
) CheckError![]const ResultColumn {
    const key = try self.nameKey(stmt.name);
    const prepared = findPrepared(self, key) orelse {
        try self.fail(stmt.name.span, .constraint_violation, self.nameText(stmt.name), "prepared statement does not exist: {s}", .{self.nameText(stmt.name)});
        const scope = try self.newScope(null);
        for (stmt.args.constItems()) |arg| {
            _ = try self.checkExpr(arg, scope, .{
                .allow_agg = false,
                .allow_window = false,
            });
        }
        return &.{};
    };
    if (stmt.args.len != prepared.param_count) {
        try self.fail(stmt.span, .arity_mismatch, self.nameText(stmt.name), "prepared statement requires {d} parameters, {d} supplied", .{ prepared.param_count, stmt.args.len });
    }
    const scope = try self.newScope(null);
    for (stmt.args.constItems(), 0..) |arg, i| {
        const info = try self.checkExpr(arg, scope, .{
            .allow_agg = false,
            .allow_window = false,
        });
        if (i < prepared.param_classes.len) {
            const target: context_mod.ColInfo = .{
                .name = "",
                .key = "",
                .class = prepared.param_classes[i],
                .nullable = true,
            };
            try self.checkAssignable(arg.span, &target, info, false);
        }
    }
    return prepared.result_columns;
}

/// Check DEALLOCATE. Returns the key to remove,
/// an empty key for DEALLOCATE ALL, or null on
/// a diagnostic.
pub fn checkDeallocate(
    self: anytype,
    stmt: *const ast.Deallocate,
) CheckError!?[]const u8 {
    const name = stmt.name orelse return "";
    const key = try self.nameKey(name);
    if (findPrepared(self, key) == null) {
        try self.fail(name.span, .constraint_violation, self.nameText(name), "prepared statement does not exist: {s}", .{self.nameText(name)});
        return null;
    }
    return key;
}

/// Privilege names PostgreSQL 19.0 recognizes.
const privilege_names = [_][]const u8{
    "select",   "insert",     "update",  "delete",
    "truncate", "references", "trigger", "maintain",
    "usage",    "create",     "connect", "temporary",
    "temp",     "execute",    "set",     "alter system",
};

/// Privileges valid per target kind.
fn validPrivileges(target: ast.Grant.Target) []const []const u8 {
    return switch (target) {
        .table, .all_tables_in_schema => &.{
            "select",   "insert",     "update",  "delete",
            "truncate", "references", "trigger", "maintain",
        },
        .sequence, .all_sequences_in_schema => &.{
            "usage", "select", "update",
        },
        .database => &.{ "create", "connect", "temporary", "temp" },
        .domain, .type, .language, .foreign_data_wrapper, .foreign_server => &.{"usage"},
        .function, .procedure, .routine, .all_functions_in_schema, .all_procedures_in_schema, .all_routines_in_schema => &.{"execute"},
        .large_object => &.{ "select", "update" },
        .parameter => &.{ "set", "alter system" },
        .schema => &.{ "create", "usage" },
        .tablespace => &.{"create"},
    };
}

fn targetKindName(target: ast.Grant.Target) []const u8 {
    return switch (target) {
        .table, .all_tables_in_schema => "relation",
        .sequence, .all_sequences_in_schema => "sequence",
        .database => "database",
        .domain => "domain",
        .foreign_data_wrapper => "foreign data wrapper",
        .foreign_server => "foreign server",
        .function, .all_functions_in_schema => "function",
        .procedure, .all_procedures_in_schema => "procedure",
        .routine, .all_routines_in_schema => "routine",
        .language => "language",
        .large_object => "large object",
        .parameter => "parameter",
        .schema => "schema",
        .tablespace => "tablespace",
        .type => "type",
    };
}

/// Check GRANT and REVOKE. Privileges held and
/// object ownership are installation properties
/// reported unchecked; privilege validity,
/// object existence for modeled kinds, and role
/// existence are decided.
pub fn checkGrant(self: anytype, stmt: *const ast.Grant) CheckError!void {
    switch (stmt.kind) {
        .roles => |roles| {
            for (roles.constItems()) |role| {
                _ = try self.checkRole(role);
            }
            for (stmt.grantees.constItems()) |grantee| {
                try checkGrantee(self, grantee, true);
            }
        },
        .privileges => |privileges| {
            try checkPrivilegeList(self, stmt, privileges);
            try checkGrantTarget(self, stmt, privileges);
            for (stmt.grantees.constItems()) |grantee| {
                try checkGrantee(self, grantee, false);
                if (stmt.with_option and grantee.kind == .public) {
                    try self.fail(grantee.span, .constraint_violation, "public", "grant options can only be granted to roles", .{});
                }
            }
        },
    }
    if (stmt.granted_by) |granted_by| {
        try checkGrantee(self, granted_by, false);
    }
    try self.noteUnchecked(stmt.span, "privileges held");
}

fn checkGrantee(
    self: anytype,
    grantee: ast.Grant.Grantee,
    membership: bool,
) CheckError!void {
    switch (grantee.kind) {
        .role => |name| _ = try self.checkRole(name),
        .public => {
            if (membership) {
                try self.fail(grantee.span, .constraint_violation, "public", "role does not exist: public", .{});
            }
        },
        .current_role, .current_user, .session_user => {},
    }
}

fn checkPrivilegeList(
    self: anytype,
    stmt: *const ast.Grant,
    privileges: ast.Grant.Privileges,
) CheckError!void {
    const valid = validPrivileges(privileges.target);
    if (privileges.all) |columns| {
        if (columns.len > 0 and privileges.target != .table) {
            try self.fail(stmt.span, .constraint_violation, "", "column privileges are only valid for relations", .{});
        }
        return;
    }
    for (privileges.list.constItems()) |privilege| {
        const key = try self.nameKey(privilege.name);
        var recognized = false;
        for (privilege_names) |known| {
            if (std.mem.eql(u8, known, key)) recognized = true;
        }
        if (!recognized) {
            try self.fail(privilege.name.span, .constraint_violation, self.nameText(privilege.name), "unrecognized privilege type: {s}", .{self.nameText(privilege.name)});
            continue;
        }
        var allowed = false;
        for (valid) |known| {
            if (std.mem.eql(u8, known, key)) allowed = true;
        }
        if (!allowed) {
            try self.fail(privilege.name.span, .constraint_violation, self.nameText(privilege.name), "invalid privilege type {s} for {s}", .{
                self.nameText(privilege.name),
                targetKindName(privileges.target),
            });
            continue;
        }
        if (privilege.columns.len > 0) {
            if (privileges.target != .table) {
                try self.fail(privilege.name.span, .constraint_violation, self.nameText(privilege.name), "column privileges are only valid for relations", .{});
            } else if (!std.mem.eql(u8, key, "select") and
                !std.mem.eql(u8, key, "insert") and
                !std.mem.eql(u8, key, "update") and
                !std.mem.eql(u8, key, "references"))
            {
                try self.fail(privilege.name.span, .constraint_violation, self.nameText(privilege.name), "invalid privilege type {s} for column", .{self.nameText(privilege.name)});
            }
        }
    }
}

fn checkGrantTarget(
    self: anytype,
    stmt: *const ast.Grant,
    privileges: ast.Grant.Privileges,
) CheckError!void {
    switch (privileges.target) {
        .table => |names| {
            for (names.constItems()) |qn| {
                const table = try self.resolveTable(qn) orelse continue;
                try checkPrivilegeColumns(self, privileges, table);
            }
        },
        .sequence => |names| {
            for (names.constItems()) |qn| {
                const table = try self.resolveTable(qn) orelse continue;
                if (!table.is_sequence) {
                    const display = try self.qualifiedText(qn);
                    try self.fail(qn.span, .constraint_violation, display, "relation is not a sequence: {s}", .{display});
                }
            }
        },
        .schema, .all_tables_in_schema, .all_sequences_in_schema, .all_functions_in_schema, .all_procedures_in_schema, .all_routines_in_schema => |names| {
            for (names.constItems()) |name| {
                const key = try self.nameKey(name);
                if (!self.knownSchema(key)) {
                    try self.fail(name.span, .unknown_schema, self.nameText(name), "schema does not exist: {s}", .{self.nameText(name)});
                }
            }
        },
        .function => |sigs| for (sigs.constItems()) |sig| {
            try checkGrantFunction(self, sig, .function);
        },
        .procedure => |sigs| for (sigs.constItems()) |sig| {
            try checkGrantFunction(self, sig, .procedure);
        },
        .routine => |sigs| for (sigs.constItems()) |sig| {
            try checkGrantFunction(self, sig, .routine);
        },
        .domain => |names| for (names.constItems()) |qn| {
            try checkGrantType(self, qn, true);
        },
        .type => |names| for (names.constItems()) |qn| {
            try checkGrantType(self, qn, false);
        },
        .language => |names| for (names.constItems()) |name| {
            const key = try self.nameKey(name);
            if (!self.languageKnown(key)) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "language does not exist: {s}", .{self.nameText(name)});
            } else {
                // GRANT and REVOKE are not
                // allowed on untrusted
                // languages.
                const trusted = if (self.findLanguage(key)) |language|
                    language.trusted
                else
                    std.mem.eql(u8, key, "sql") or
                        std.mem.eql(u8, key, "plpgsql");
                if (!trusted) {
                    try self.fail(name.span, .constraint_violation, self.nameText(name), "language is not trusted: {s}", .{self.nameText(name)});
                }
            }
        },
        .parameter => |names| for (names.constItems()) |qn| {
            _ = try checkSettingName(self, qn, false);
        },
        .foreign_data_wrapper => |names| for (names.constItems()) |name| {
            const key = try self.nameKey(name);
            if (self.findForeignDataWrapper(key) == null) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "foreign-data wrapper does not exist: {s}", .{self.nameText(name)});
            }
        },
        .foreign_server => |names| for (names.constItems()) |name| {
            _ = try self.checkServerName(name);
        },
        .tablespace => |names| for (names.constItems()) |name| {
            try self.checkTablespaceName(name);
        },
        .database => |names| for (names.constItems()) |name| {
            const key = try self.nameKey(name);
            if (!self.databaseKnown(key)) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "database does not exist: {s}", .{self.nameText(name)});
            }
        },
        .large_object => {
            try self.noteUnchecked(stmt.span, "installation object");
        },
    }
}

/// Column privileges name columns of the target
/// relation.
fn checkPrivilegeColumns(
    self: anytype,
    privileges: ast.Grant.Privileges,
    table: *const model.Table,
) CheckError!void {
    var columns: SmallVector(Name, 2) = .{};
    if (privileges.all) |all_columns| {
        for (all_columns.constItems()) |name| {
            try columns.append(self.alloc, name);
        }
    }
    for (privileges.list.constItems()) |privilege| {
        for (privilege.columns.constItems()) |name| {
            try columns.append(self.alloc, name);
        }
    }
    for (columns.constItems()) |name| {
        const key = try self.nameKey(name);
        var found = false;
        for (table.columns) |column| {
            if (std.mem.eql(u8, column.key, key)) found = true;
        }
        if (!found) {
            try self.fail(name.span, .unknown_column, self.nameText(name), "column does not exist: {s}", .{self.nameText(name)});
        }
    }
}

const Name = ast.Name;

const FunctionKind = enum { function, procedure, routine };

/// A FUNCTION, PROCEDURE, or ROUTINE grant
/// target resolves against modeled functions
/// and the catalog.
fn checkGrantFunction(
    self: anytype,
    sig: ast.Grant.FunctionSignature,
    want: FunctionKind,
) CheckError!void {
    const parts = sig.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    const qualified_catalog = parts.len == 2 and
        std.mem.eql(u8, try self.nameKey(parts[0]), "pg_catalog");
    var modeled: usize = 0;
    var modeled_match = false;
    var modeled_wrong_kind = false;
    for (self.functions) |candidate| {
        if (!std.mem.eql(u8, candidate.key, key)) continue;
        if (qualified_catalog) continue;
        modeled += 1;
        if (sig.args) |args| {
            var identity: SmallVector([]const u8, 4) = .{};
            for (args.constItems()) |*ty| {
                const info = try self.typeNameInfo(ty.*, .cast);
                try identity.append(self.alloc, info.type_id);
            }
            const candidate_identity = try self.identityParams(candidate.params);
            if (identityEqlLocal(candidate_identity, identity.constItems())) {
                if (want == .routine or
                    (want == .procedure) == candidate.procedure)
                {
                    modeled_match = true;
                } else {
                    modeled_wrong_kind = true;
                }
            }
        }
    }
    const catalog = if (parts.len == 1 or qualified_catalog)
        pg_catalog.lookupFunctions(key)
    else
        &.{};
    if (sig.args) |args| {
        if (modeled_match) return;
        if (modeled_wrong_kind) {
            try self.fail(sig.name.span, .constraint_violation, display, "{s} is not a {s}: {s}", .{
                display,
                @tagName(want),
                display,
            });
            return;
        }
        for (catalog) |candidate| {
            if (args.len >= candidate.min_args and
                args.len <= candidate.arg_classes.len)
            {
                return;
            }
        }
        try self.fail(sig.name.span, .unknown_function, display, "function does not exist: {s}", .{display});
        return;
    }
    const total = modeled + catalog.len;
    if (total == 0) {
        try self.fail(sig.name.span, .unknown_function, display, "function does not exist: {s}", .{display});
    } else if (total > 1) {
        try self.fail(sig.name.span, .constraint_violation, display, "function name is not unique: {s}", .{display});
    }
}

fn identityEqlLocal(a: []const []const u8, b: []const []const u8) bool {
    if (a.len != b.len) return false;
    for (a, b) |x, y| {
        if (!std.mem.eql(u8, x, y)) return false;
    }
    return true;
}

/// A TYPE or DOMAIN grant target resolves
/// against modeled types and the catalog.
fn checkGrantType(
    self: anytype,
    qn: ast.QualifiedName,
    domain: bool,
) CheckError!void {
    const parts = qn.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    const display = try self.qualifiedText(qn);
    const want_schema: []const u8 = if (parts.len == 2)
        self.relationSchemaKey(try self.nameKey(parts[0]))
    else
        "";
    if (self.findTypeIn(key, want_schema, parts.len == 1)) |ty| {
        if (domain and ty.kind != .domain) {
            try self.fail(qn.span, .constraint_violation, display, "type is not a domain: {s}", .{display});
        }
        return;
    }
    // Catalog types resolve by internal name;
    // a modeled relation also carries a type.
    if (!domain and pg_catalog.lookupType(key) != null and
        (parts.len == 1 or std.mem.eql(u8, want_schema, "pg_catalog")))
    {
        return;
    }
    for (self.tables) |table| {
        if (std.mem.eql(u8, table.key, key)) return;
    }
    try self.fail(qn.span, .constraint_violation, display, "{s} does not exist: {s}", .{
        if (domain) "domain" else "type",
        display,
    });
}

/// Check COMMENT ON. Modeled object kinds
/// resolve against the schema and catalog;
/// kinds the modeled schema does not carry are
/// reported unchecked.
pub fn checkComment(self: anytype, stmt: *const ast.Comment) CheckError!void {
    switch (stmt.target) {
        .table, .view, .materialized_view, .foreign_table, .sequence => |qn| {
            const table = try self.resolveTable(qn) orelse return;
            const display = try self.qualifiedText(qn);
            switch (stmt.target) {
                .view => if (!table.is_view) {
                    try self.fail(qn.span, .constraint_violation, display, "relation is not a view: {s}", .{display});
                },
                .materialized_view => if (!table.is_materialized_view) {
                    try self.fail(qn.span, .constraint_violation, display, "relation is not a materialized view: {s}", .{display});
                },
                .sequence => if (!table.is_sequence) {
                    try self.fail(qn.span, .constraint_violation, display, "relation is not a sequence: {s}", .{display});
                },
                .foreign_table => if (!table.is_foreign) {
                    try self.fail(qn.span, .constraint_violation, display, "relation is not a foreign table: {s}", .{display});
                },
                .table => if (table.is_foreign) {
                    try self.fail(qn.span, .constraint_violation, display, "relation is not a table: {s}", .{display});
                },
                else => {},
            }
        },
        .column => |qn| try checkCommentColumn(self, qn),
        .index => |qn| {
            const parts = qn.parts.constItems();
            const key = try self.nameKey(parts[parts.len - 1]);
            var found = false;
            for (self.indexes) |idx| {
                if (std.mem.eql(u8, idx.key, key)) found = true;
            }
            if (!found) {
                const display = try self.qualifiedText(qn);
                try self.fail(qn.span, .constraint_violation, display, "index does not exist: {s}", .{display});
            }
        },
        .schema => |name| {
            const key = try self.nameKey(name);
            if (!self.knownSchema(key)) {
                try self.fail(name.span, .unknown_schema, self.nameText(name), "schema does not exist: {s}", .{self.nameText(name)});
            }
        },
        .extension => |name| {
            const key = try self.nameKey(name);
            if (self.findExtension(key) == null) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "extension does not exist: {s}", .{self.nameText(name)});
            }
        },
        .role => |name| _ = try self.checkRole(name),
        .language => |name| {
            const key = try self.nameKey(name);
            if (!self.languageKnown(key)) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "language does not exist: {s}", .{self.nameText(name)});
            }
        },
        .access_method => |name| {
            const key = try self.nameKey(name);
            if (self.accessMethodKind(key) == null) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "access method does not exist: {s}", .{self.nameText(name)});
            }
        },
        .tablespace => |name| try self.checkTablespaceName(name),
        .function => |sig| try checkCommentFunction(self, sig, .function),
        .procedure => |sig| try checkCommentFunction(self, sig, .procedure),
        .routine => |sig| try checkCommentFunction(self, sig, .routine),
        .aggregate => |sig| try checkCommentAggregate(self, sig),
        .operator => |sig| try checkCommentOperator(self, sig),
        .cast => |cast| try checkCommentCast(self, cast),
        .type => |qn| try checkGrantType(self, qn, false),
        .domain => |qn| try checkGrantType(self, qn, true),
        .collation => |qn| {
            const parts = qn.parts.constItems();
            const key = try self.nameKey(parts[parts.len - 1]);
            const schema_key: []const u8 = if (parts.len == 2)
                self.relationSchemaKey(try self.nameKey(parts[0]))
            else
                "";
            const known = self.findCollation(schema_key, key) != null or
                (schema_key.len == 0 and
                    pg_catalog.containsName(&pg_catalog.collations, key));
            if (!known) {
                const display = try self.qualifiedText(qn);
                try self.fail(qn.span, .constraint_violation, display, "collation does not exist: {s}", .{display});
            }
        },
        .conversion => |qn| {
            const parts = qn.parts.constItems();
            const key = try self.nameKey(parts[parts.len - 1]);
            const schema_key: []const u8 = if (parts.len == 2)
                self.relationSchemaKey(try self.nameKey(parts[0]))
            else
                "";
            if (self.findConversion(schema_key, key) == null) {
                const display = try self.qualifiedText(qn);
                try self.fail(qn.span, .constraint_violation, display, "conversion does not exist: {s}", .{display});
            }
        },
        .constraint_on_table => |named| {
            const table = try self.resolveTable(named.table) orelse return;
            const key = try self.nameKey(named.name);
            var found = false;
            for (table.constraints) |constraint| {
                if (std.mem.eql(u8, constraint.key, key)) found = true;
            }
            if (!found) {
                try self.fail(named.name.span, .constraint_violation, self.nameText(named.name), "constraint does not exist: {s}", .{self.nameText(named.name)});
            }
        },
        .constraint_on_domain => |named| {
            const parts = named.domain.parts.constItems();
            const domain_key = try self.nameKey(parts[parts.len - 1]);
            const display = try self.qualifiedText(named.domain);
            const want_schema: []const u8 = if (parts.len == 2)
                self.relationSchemaKey(try self.nameKey(parts[0]))
            else
                "";
            const ty = self.findTypeIn(domain_key, want_schema, parts.len == 1) orelse {
                try self.fail(named.domain.span, .constraint_violation, display, "domain does not exist: {s}", .{display});
                return;
            };
            if (ty.kind != .domain) {
                try self.fail(named.domain.span, .constraint_violation, display, "type is not a domain: {s}", .{display});
                return;
            }
            const key = try self.nameKey(named.name);
            var found = false;
            for (ty.constraint_keys) |existing| {
                if (std.mem.eql(u8, existing, key)) found = true;
            }
            if (!found) {
                try self.fail(named.name.span, .constraint_violation, self.nameText(named.name), "constraint does not exist: {s}", .{self.nameText(named.name)});
            }
        },
        .trigger_on_table => |named| {
            const table = try self.resolveTable(named.table) orelse return;
            const key = try self.nameKey(named.name);
            var found = false;
            for (self.triggers) |trg| {
                if (std.mem.eql(u8, trg.key, key) and
                    std.mem.eql(u8, trg.table_key, table.key))
                {
                    found = true;
                }
            }
            if (!found) {
                try self.fail(named.name.span, .constraint_violation, self.nameText(named.name), "trigger does not exist: {s}", .{self.nameText(named.name)});
            }
        },
        .rule_on_table => |named| {
            const table = try self.resolveTable(named.table) orelse return;
            const key = try self.nameKey(named.name);
            var found = false;
            for (self.rules) |rule| {
                if (std.mem.eql(u8, rule.key, key) and
                    std.mem.eql(u8, rule.table_key, table.key))
                {
                    found = true;
                }
            }
            if (!found) {
                try self.fail(named.name.span, .constraint_violation, self.nameText(named.name), "rule does not exist: {s}", .{self.nameText(named.name)});
            }
        },
        .policy_on_table => |named| {
            const table = try self.resolveTable(named.table) orelse return;
            const key = try self.nameKey(named.name);
            var found = false;
            for (self.policies) |policy| {
                if (std.mem.eql(u8, policy.key, key) and
                    std.mem.eql(u8, policy.table_key, table.key))
                {
                    found = true;
                }
            }
            if (!found) {
                try self.fail(named.name.span, .constraint_violation, self.nameText(named.name), "policy does not exist: {s}", .{self.nameText(named.name)});
            }
        },
        .operator_class, .operator_family => |named| {
            const parts = named.name.parts.constItems();
            const key = try self.nameKey(parts[parts.len - 1]);
            const method_key = try self.nameKey(named.method);
            var found = false;
            for (self.opclasses) |opclass| {
                if (std.mem.eql(u8, opclass.key, key) and
                    std.mem.eql(u8, opclass.method_key, method_key))
                {
                    found = true;
                }
            }
            if (!found) {
                try self.noteUnchecked(stmt.span, "operator class");
            }
        },
        .publication => |name| {
            const key = try self.nameKey(name);
            if (self.findPublication(key) == null) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "publication does not exist: {s}", .{self.nameText(name)});
            }
        },
        .subscription => |name| {
            const key = try self.nameKey(name);
            if (self.findSubscription(key) == null) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "subscription does not exist: {s}", .{self.nameText(name)});
            }
        },
        .foreign_data_wrapper => |name| {
            const key = try self.nameKey(name);
            if (self.findForeignDataWrapper(key) == null) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "foreign-data wrapper does not exist: {s}", .{self.nameText(name)});
            }
        },
        .server => |name| {
            _ = try self.checkServerName(name);
        },
        .database => |name| {
            // COMMENT ON a shared object warns
            // and succeeds when it does not
            // exist.
            const key = try self.nameKey(name);
            if (!self.databaseKnown(key)) {
                try self.noteUnchecked(stmt.span, "comment on nonexistent database");
            }
        },
        .event_trigger => |name| {
            const key = try self.nameKey(name);
            if (self.findEventTrigger(key) == null) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "event trigger does not exist: {s}", .{self.nameText(name)});
            }
        },
        .statistics => |qn| {
            const parts = qn.parts.constItems();
            const key = try self.nameKey(parts[parts.len - 1]);
            const schema_key: []const u8 = if (parts.len == 2)
                self.relationSchemaKey(try self.nameKey(parts[0]))
            else
                "";
            if (self.findStatistics(schema_key, key) == null) {
                const display = try self.qualifiedText(qn);
                try self.fail(qn.span, .constraint_violation, display, "statistics object does not exist: {s}", .{display});
            }
        },
        .large_object => {
            try self.noteUnchecked(stmt.span, "large object");
        },
        .text_search_configuration, .text_search_dictionary, .text_search_parser, .text_search_template => |qn| {
            const kind: model.TextSearchObject.Kind = switch (stmt.target) {
                .text_search_configuration => .configuration,
                .text_search_dictionary => .dictionary,
                .text_search_parser => .parser,
                else => .template,
            };
            if ((try self.resolveTextSearch(kind, qn)) == null) {
                const display = try self.qualifiedText(qn);
                try self.fail(qn.span, .constraint_violation, display, "text search object does not exist: {s}", .{display});
            }
        },
        .transform => |transform| {
            const type_id = (try self.typeNameInfo(transform.type_name, .cast)).type_id;
            const language_key = try self.nameKey(transform.language);
            var found = false;
            for (self.transforms) |existing| {
                if (std.mem.eql(u8, existing.type_id, type_id) and
                    std.mem.eql(u8, existing.language_key, language_key))
                {
                    found = true;
                }
            }
            if (!found) {
                try self.fail(stmt.span, .constraint_violation, type_id, "transform does not exist for type {s} language {s}", .{ type_id, language_key });
            }
        },
    }
}

fn checkCommentColumn(self: anytype, qn: ast.QualifiedName) CheckError!void {
    const parts = qn.parts.constItems();
    if (parts.len < 2) {
        const display = try self.qualifiedText(qn);
        try self.fail(qn.span, .constraint_violation, display, "column name must be qualified: {s}", .{display});
        return;
    }
    var table_parts: SmallVector(Name, 2) = .{};
    for (parts[0 .. parts.len - 1]) |part| {
        try table_parts.append(self.alloc, part);
    }
    const table_qn: ast.QualifiedName = .{
        .span = qn.span,
        .parts = table_parts,
    };
    const table = try self.resolveTable(table_qn) orelse return;
    const key = try self.nameKey(parts[parts.len - 1]);
    for (table.columns) |column| {
        if (std.mem.eql(u8, column.key, key)) return;
    }
    try self.fail(qn.span, .unknown_column, self.nameText(parts[parts.len - 1]), "column does not exist: {s}", .{self.nameText(parts[parts.len - 1])});
}

fn checkCommentFunction(
    self: anytype,
    sig: ast.Drop.FunctionSignature,
    want: FunctionKind,
) CheckError!void {
    var grant_sig: ast.Grant.FunctionSignature = .{ .name = sig.name };
    if (sig.args) |args| {
        var types: SmallVector(ast.TypeName, 2) = .{};
        for (args.constItems()) |arg| {
            if (arg.mode == .out) continue;
            try types.append(self.alloc, arg.type_name);
        }
        grant_sig.args = types;
    }
    try checkGrantFunction(self, grant_sig, want);
}

fn checkCommentAggregate(
    self: anytype,
    sig: ast.Drop.AggregateSignature,
) CheckError!void {
    const parts = sig.name.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    for (self.aggregates) |aggregate| {
        if (std.mem.eql(u8, aggregate.key, key)) return;
    }
    if (pg_catalog.lookupFunctions(key).len > 0) return;
    const display = try self.qualifiedText(sig.name);
    try self.fail(sig.name.span, .unknown_function, display, "aggregate does not exist: {s}", .{display});
}

fn checkCommentOperator(
    self: anytype,
    sig: ast.Drop.OperatorSignature,
) CheckError!void {
    const left_id: []const u8 = if (sig.left) |left|
        (try self.typeNameInfo(left, .cast)).type_id
    else
        "";
    const right_id = (try self.typeNameInfo(sig.right, .cast)).type_id;
    for (self.operators) |operator| {
        if (std.mem.eql(u8, operator.text, sig.op.text) and
            std.mem.eql(u8, operator.left_id, left_id) and
            std.mem.eql(u8, operator.right_id, right_id))
        {
            return;
        }
    }
    if (pg_catalog.lookupOperator(sig.op.text, left_id, right_id)) {
        return;
    }
    try self.fail(sig.op.span, .constraint_violation, sig.op.text, "operator does not exist: {s}", .{sig.op.text});
}

fn checkCommentCast(
    self: anytype,
    cast: ast.Drop.CastTarget,
) CheckError!void {
    const source_id = (try self.typeNameInfo(cast.source, .cast)).type_id;
    const target_id = (try self.typeNameInfo(cast.target, .cast)).type_id;
    for (self.casts) |modeled| {
        if (std.mem.eql(u8, modeled.source_id, source_id) and
            std.mem.eql(u8, modeled.target_id, target_id))
        {
            return;
        }
    }
    if (pg_catalog.lookupCast(source_id, target_id)) return;
    try self.fail(cast.source.span, .constraint_violation, source_id, "cast does not exist", .{});
}

/// The client encodings PostgreSQL 19.0 accepts
/// for SET NAMES, with their aliases. Matching
/// ignores case, hyphens, underscores, and
/// spaces, as PostgreSQL encoding lookup does.
fn isClientEncoding(name: []const u8) bool {
    var normalized: [24]u8 = undefined;
    var len: usize = 0;
    for (name) |c| {
        if (c == '-' or c == '_' or c == ' ') continue;
        if (len == normalized.len) return false;
        normalized[len] = std.ascii.toLower(c);
        len += 1;
    }
    const key = normalized[0..len];
    const encodings = [_][]const u8{
        "sqlascii",    "utf8",         "unicode",
        "latin1",      "latin2",       "latin3",
        "latin4",      "latin5",       "latin6",
        "latin7",      "latin8",       "latin9",
        "latin10",     "iso88591",     "iso88592",
        "iso88593",    "iso88594",     "iso88595",
        "iso88596",    "iso88597",     "iso88598",
        "iso885910",   "win1250",      "win1251",
        "win1252",     "win1253",      "win1254",
        "win1255",     "win1256",      "win1257",
        "win1258",     "windows1250",  "windows1251",
        "windows1252", "windows1253",  "windows1254",
        "windows1255", "windows1256",  "windows1257",
        "windows1258", "win866",       "win874",
        "koi8",        "koi8r",        "koi8u",
        "eucjp",       "euccn",        "euckr",
        "euctw",       "eucjis2004",   "sjis",
        "shiftjis",    "shiftjis2004", "johab",
        "uhc",         "big5",         "gbk",
        "gb18030",     "tcvn",         "vscii",
        "alt",
    };
    for (encodings) |known| {
        if (std.mem.eql(u8, known, key)) return true;
    }
    return false;
}

/// Validate ALTER DEFAULT PRIVILEGES: the
/// FOR ROLE roles, IN SCHEMA schemas, and
/// grantees exist, and each privilege is one
/// PostgreSQL admits for the object kind.
/// Default privileges themselves are
/// installation state and are not modeled.
pub fn checkAlterDefaultPrivileges(
    self: anytype,
    stmt: *const ast.AlterDefaultPrivileges,
) CheckError!void {
    for (stmt.for_roles.constItems()) |role| {
        _ = try self.checkRole(role);
    }
    for (stmt.schemas.constItems()) |name| {
        const schema_key = try self.nameKey(name);
        if (!self.knownSchema(schema_key)) {
            try self.fail(name.span, .unknown_schema, self.nameText(name), "schema does not exist: {s}", .{self.nameText(name)});
        }
    }
    if (stmt.all) |columns| {
        if (columns.len > 0) {
            try self.fail(stmt.span, .constraint_violation, "ALL", "default privileges cannot be set for columns", .{});
        }
    }
    const allowed: []const []const u8 = switch (stmt.target) {
        .tables => &.{
            "select",   "insert",     "update",  "delete",
            "truncate", "references", "trigger", "maintain",
        },
        .sequences => &.{ "usage", "select", "update" },
        .functions, .routines => &.{"execute"},
        .types => &.{"usage"},
        .schemas => &.{ "create", "usage" },
        .large_objects => &.{ "select", "update" },
    };
    for (stmt.privileges.constItems()) |privilege| {
        const key = try self.nameKey(privilege.name);
        var known = false;
        for (allowed) |candidate| {
            if (std.mem.eql(u8, candidate, key)) known = true;
        }
        if (!known) {
            try self.fail(privilege.name.span, .constraint_violation, self.nameText(privilege.name), "invalid privilege type for default privileges: {s}", .{self.nameText(privilege.name)});
        }
        if (privilege.columns.len > 0) {
            try self.fail(privilege.name.span, .constraint_violation, self.nameText(privilege.name), "default privileges cannot be set for columns", .{});
        }
    }
    for (stmt.grantees.constItems()) |grantee| {
        switch (grantee.kind) {
            .role => |name| _ = try self.checkRole(name),
            else => {},
        }
    }
    try self.noteUnchecked(stmt.span, "default privileges are installation state");
}

/// Validate ALTER LARGE OBJECT: the new owner
/// exists; large object existence is
/// installation state.
pub fn checkAlterLargeObject(
    self: anytype,
    stmt: *const ast.AlterLargeObject,
) CheckError!void {
    _ = try self.checkRole(stmt.owner);
    try self.noteUnchecked(stmt.span, "large object existence is installation state");
}
