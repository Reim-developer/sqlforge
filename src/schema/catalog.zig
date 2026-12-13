//! PostgreSQL catalog object validation:
//! access methods, languages, and tablespaces.
//! Decidable verdicts (duplicate and unknown
//! objects, handler signatures, option bounds,
//! dependent objects blocking a drop) mirror
//! PostgreSQL 19.0 at the stage the statement
//! is decided. Handler behavior and the
//! tablespace directory are installation
//! properties reported unchecked.

const std = @import("std");
const ast = @import("ast");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const objects_mod = @import("objects.zig");
const pg_catalog = @import("pg_catalog.zig");

const SmallVector = mem.SmallVector;
const CheckError = context_mod.CheckError;

// -- handler functions --------------------------------

/// One catalog handler function: its identity
/// argument type ids and return type id, as
/// PostgreSQL looks it up by signature.
const CatalogHandler = struct {
    name: []const u8,
    args: []const []const u8,
    returns: []const u8,
};

const catalog_handlers = [_]CatalogHandler{
    .{ .name = "bthandler", .args = &.{"internal"}, .returns = "index_am_handler" },
    .{ .name = "hashhandler", .args = &.{"internal"}, .returns = "index_am_handler" },
    .{ .name = "gisthandler", .args = &.{"internal"}, .returns = "index_am_handler" },
    .{ .name = "ginhandler", .args = &.{"internal"}, .returns = "index_am_handler" },
    .{ .name = "spghandler", .args = &.{"internal"}, .returns = "index_am_handler" },
    .{ .name = "brinhandler", .args = &.{"internal"}, .returns = "index_am_handler" },
    .{ .name = "heap_tableam_handler", .args = &.{"internal"}, .returns = "table_am_handler" },
    .{ .name = "plpgsql_call_handler", .args = &.{}, .returns = "language_handler" },
    .{ .name = "plpgsql_inline_handler", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "plpgsql_validator", .args = &.{"oid"}, .returns = "void" },
    .{ .name = "fmgr_internal_validator", .args = &.{"oid"}, .returns = "void" },
    .{ .name = "fmgr_c_validator", .args = &.{"oid"}, .returns = "void" },
    .{ .name = "fmgr_sql_validator", .args = &.{"oid"}, .returns = "void" },
};

/// True when the declared type text, spaces
/// removed, equals the spelling.
fn declaredIs(declared: []const u8, spelling: []const u8) bool {
    var buf: [64]u8 = undefined;
    var len: usize = 0;
    for (declared) |c| {
        if (c == ' ') continue;
        if (len == buf.len) return false;
        buf[len] = std.ascii.toLower(c);
        len += 1;
    }
    return std.mem.eql(u8, buf[0..len], spelling);
}

/// Validate a handler clause: the function must
/// exist with the identity argument types
/// PostgreSQL looks up, and return the handler
/// type when one is required. Modeled functions
/// and the catalog handler functions resolve;
/// the handler behavior is unchecked.
pub fn checkHandlerFunction(
    self: anytype,
    name: ast.QualifiedName,
    args: []const []const u8,
    returns: ?[]const u8,
    unchecked_what: []const u8,
) CheckError!void {
    const parts = name.parts.constItems();
    const display = try self.qualifiedText(name);
    if (parts.len == 0 or parts.len > 2) {
        try self.fail(name.span, .unknown_function, display, "function does not exist: {s}", .{display});
        return;
    }
    const key = try self.nameKey(parts[parts.len - 1]);
    const schema_key: []const u8 = if (parts.len == 2)
        try self.nameKey(parts[0])
    else
        "";
    const catalog_qualified = parts.len == 2 and
        std.mem.eql(u8, schema_key, "pg_catalog");
    if (parts.len == 1 or catalog_qualified) {
        for (catalog_handlers) |handler| {
            if (!std.mem.eql(u8, handler.name, key)) continue;
            if (handler.args.len != args.len) continue;
            var same = true;
            for (handler.args, args) |a, b| {
                if (!std.mem.eql(u8, a, b)) same = false;
            }
            if (!same) continue;
            if (returns) |want| {
                if (!std.mem.eql(u8, handler.returns, want)) {
                    try self.fail(name.span, .constraint_violation, display, "function must return type {s}: {s}", .{ want, display });
                    return;
                }
            }
            try self.noteUnchecked(name.span, unchecked_what);
            return;
        }
    }
    if (!catalog_qualified) {
        for (self.functions) |*function| {
            if (!std.mem.eql(u8, function.key, key)) continue;
            if (parts.len == 2) {
                const wanted = if (std.mem.eql(u8, schema_key, self.dialect.main_schema))
                    ""
                else
                    schema_key;
                if (!std.mem.eql(u8, function.schema_key, wanted)) continue;
            }
            var params: SmallVector(model.FunctionParam, 4) = .{};
            for (function.params) |param| {
                if (param.mode != .out) {
                    try params.append(self.alloc, param);
                }
            }
            const items = params.constItems();
            if (items.len != args.len) continue;
            var same = true;
            for (items, args) |param, arg| {
                if (!declaredIs(param.type_id, arg)) same = false;
            }
            if (!same) continue;
            if (returns) |want| {
                if (!declaredIs(function.return_declared, want) and
                    !declaredIs(function.return_type_id, want))
                {
                    try self.fail(name.span, .constraint_violation, display, "function must return type {s}: {s}", .{ want, display });
                    return;
                }
            }
            try self.noteUnchecked(name.span, unchecked_what);
            return;
        }
    }
    try self.fail(name.span, .unknown_function, display, "function does not exist: {s}", .{display});
}

// -- access methods -----------------------------------

pub fn findAccessMethod(
    self: anytype,
    key: []const u8,
) ?*const model.AccessMethod {
    for (self.access_methods) |*method| {
        if (std.mem.eql(u8, method.key, key)) return method;
    }
    return null;
}

/// The kind of an access method, modeled or
/// built in; null when no such method exists.
/// `heap` is the built-in table method; the
/// rest of the built-in set is index methods.
pub fn accessMethodKind(
    self: anytype,
    key: []const u8,
) ?model.AccessMethod.Kind {
    if (findAccessMethod(self, key)) |method| return method.kind;
    if (std.mem.eql(u8, key, "heap")) return .table;
    if (pg_catalog.containsName(&pg_catalog.access_methods, key)) {
        return .index;
    }
    return null;
}

pub fn checkCreateAccessMethod(
    self: anytype,
    stmt: *const ast.CreateAccessMethod,
) CheckError!?model.AccessMethod {
    const display = self.nameText(stmt.name);
    const key = try self.nameKey(stmt.name);
    if (accessMethodKind(self, key) != null) {
        try self.fail(stmt.name.span, .duplicate_object, display, "access method already exists: {s}", .{display});
        return null;
    }
    try checkHandlerFunction(
        self,
        stmt.handler,
        &.{"internal"},
        switch (stmt.kind) {
            .index => "index_am_handler",
            .table => "table_am_handler",
        },
        "access method handler",
    );
    return .{
        .name = display,
        .key = key,
        .kind = switch (stmt.kind) {
            .index => .index,
            .table => .table,
        },
    };
}

// -- languages ----------------------------------------

pub fn findLanguage(
    self: anytype,
    key: []const u8,
) ?*const model.Language {
    for (self.languages) |*language| {
        if (std.mem.eql(u8, language.key, key)) return language;
    }
    return null;
}

/// True when the language exists: modeled, or
/// one of the built-in languages.
pub fn languageKnown(self: anytype, key: []const u8) bool {
    if (findLanguage(self, key) != null) return true;
    return pg_catalog.containsName(&pg_catalog.languages, key);
}

fn languageIndex(self: anytype, key: []const u8) ?usize {
    for (self.languages, 0..) |language, i| {
        if (std.mem.eql(u8, language.key, key)) return i;
    }
    return null;
}

pub fn checkCreateLanguage(
    self: anytype,
    stmt: *const ast.CreateLanguage,
) CheckError!?model.Language {
    const display = self.nameText(stmt.name);
    const key = try self.nameKey(stmt.name);
    const existing = languageIndex(self, key);
    if (languageKnown(self, key) and !stmt.or_replace) {
        try self.fail(stmt.name.span, .duplicate_object, display, "language already exists: {s}", .{display});
        return null;
    }
    if (stmt.handler == null) {
        // The handler-less form installs the
        // language from the extension of the
        // same name; whether the installation
        // offers it is unchecked, as with
        // CREATE EXTENSION.
        try self.noteUnchecked(stmt.span, "language extension availability");
    }
    if (stmt.handler) |handler| {
        try checkHandlerFunction(
            self,
            handler,
            &.{},
            "language_handler",
            "language handler",
        );
    }
    if (stmt.inline_handler) |handler| {
        try checkHandlerFunction(
            self,
            handler,
            &.{"internal"},
            null,
            "language inline handler",
        );
    }
    if (stmt.validator) |validator| {
        try checkHandlerFunction(
            self,
            validator,
            &.{"oid"},
            null,
            "language validator",
        );
    }
    _ = existing;
    return .{
        .name = display,
        .key = key,
        .trusted = stmt.trusted,
    };
}

pub fn alterLanguage(
    self: anytype,
    stmt: *const ast.AlterLanguage,
) CheckError!?objects_mod.AlterOutcome(model.Language) {
    const display = self.nameText(stmt.name);
    const key = try self.nameKey(stmt.name);
    const index = languageIndex(self, key) orelse {
        if (languageKnown(self, key)) {
            // A built-in language: renaming or
            // reowning it is admitted and leaves
            // the modeled set unchanged.
            switch (stmt.action) {
                .rename_to => |new_name| {
                    const new_key = try self.nameKey(new_name);
                    if (languageKnown(self, new_key)) {
                        const new_display = self.nameText(new_name);
                        try self.fail(new_name.span, .duplicate_object, new_display, "language already exists: {s}", .{new_display});
                    }
                },
                .owner_to => |role| _ = try self.checkRole(role),
            }
            return null;
        }
        try self.fail(stmt.name.span, .constraint_violation, display, "language does not exist: {s}", .{display});
        return null;
    };
    var record = self.languages[index];
    switch (stmt.action) {
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            if (languageKnown(self, new_key)) {
                const new_display = self.nameText(new_name);
                try self.fail(new_name.span, .duplicate_object, new_display, "language already exists: {s}", .{new_display});
            } else {
                record.name = self.nameText(new_name);
                record.key = new_key;
            }
        },
        .owner_to => |role| {
            if (try self.checkRole(role)) {
                record.owner_key = try self.nameKey(role);
            }
        },
    }
    return .{ .index = index, .value = record };
}

// -- tablespaces --------------------------------------

pub fn findTablespace(
    self: anytype,
    key: []const u8,
) ?*const model.Tablespace {
    for (self.tablespaces) |*tablespace| {
        if (std.mem.eql(u8, tablespace.key, key)) return tablespace;
    }
    return null;
}

/// True when the tablespace exists: modeled,
/// or one of the built-in tablespaces.
pub fn tablespaceKnown(self: anytype, key: []const u8) bool {
    if (findTablespace(self, key) != null) return true;
    return std.mem.eql(u8, key, "pg_default") or
        std.mem.eql(u8, key, "pg_global");
}

fn tablespaceIndex(self: anytype, key: []const u8) ?usize {
    for (self.tablespaces, 0..) |tablespace, i| {
        if (std.mem.eql(u8, tablespace.key, key)) return i;
    }
    return null;
}

/// Validate a tablespace name reference.
pub fn checkTablespaceName(
    self: anytype,
    name: ast.Name,
) CheckError!void {
    const key = try self.nameKey(name);
    if (!tablespaceKnown(self, key)) {
        const display = self.nameText(name);
        try self.fail(name.span, .constraint_violation, display, "tablespace does not exist: {s}", .{display});
    }
}

/// Validate tablespace options: the option
/// names PostgreSQL admits, no repeats, and
/// the value bounds it decides.
fn checkTablespaceOptions(
    self: anytype,
    options: []const ast.TablespaceOption,
) CheckError!void {
    for (options, 0..) |*option, i| {
        const key = try self.nameKey(option.name);
        const display = self.nameText(option.name);
        for (options[0..i]) |*prior| {
            if (std.mem.eql(u8, try self.nameKey(prior.name), key)) {
                try self.fail(option.name.span, .duplicate_object, display, "parameter specified more than once: {s}", .{display});
            }
        }
        const float_option = std.mem.eql(u8, key, "seq_page_cost") or
            std.mem.eql(u8, key, "random_page_cost");
        const int_option = std.mem.eql(u8, key, "effective_io_concurrency") or
            std.mem.eql(u8, key, "maintenance_io_concurrency");
        if (!float_option and !int_option) {
            try self.fail(option.name.span, .constraint_violation, display, "unrecognized parameter: {s}", .{display});
            continue;
        }
        if (float_option) {
            const value = std.fmt.parseFloat(f64, option.value) catch {
                try self.fail(option.span, .constraint_violation, display, "invalid value for floating point option {s}: {s}", .{ display, option.value });
                continue;
            };
            if (value < 0) {
                try self.fail(option.span, .constraint_violation, display, "value out of bounds for option {s}: {s}", .{ display, option.value });
            }
        } else {
            const value = std.fmt.parseInt(i64, option.value, 10) catch {
                try self.fail(option.span, .constraint_violation, display, "invalid value for integer option {s}: {s}", .{ display, option.value });
                continue;
            };
            if (value < 0 or value > 1000) {
                try self.fail(option.span, .constraint_violation, display, "value out of bounds for option {s}: {s}", .{ display, option.value });
            }
        }
    }
}

pub fn checkCreateTablespace(
    self: anytype,
    stmt: *const ast.CreateTablespace,
) CheckError!?model.Tablespace {
    const display = self.nameText(stmt.name);
    const key = try self.nameKey(stmt.name);
    if (std.mem.startsWith(u8, key, "pg_")) {
        try self.fail(stmt.name.span, .constraint_violation, display, "unacceptable tablespace name: {s}", .{display});
        return null;
    }
    if (tablespaceKnown(self, key)) {
        try self.fail(stmt.name.span, .duplicate_object, display, "tablespace already exists: {s}", .{display});
        return null;
    }
    var owner_key: []const u8 = "";
    if (stmt.owner) |owner| {
        if (try self.checkRole(owner)) {
            owner_key = try self.nameKey(owner);
        }
    }
    if (stmt.location.len == 0 or stmt.location[0] != '/') {
        try self.fail(stmt.span, .constraint_violation, display, "tablespace location must be an absolute path", .{});
    }
    try checkTablespaceOptions(self, stmt.options.constItems());
    try self.noteUnchecked(stmt.span, "tablespace directory");
    return .{
        .name = display,
        .key = key,
        .owner_key = owner_key,
    };
}

pub fn alterTablespace(
    self: anytype,
    stmt: *const ast.AlterTablespace,
) CheckError!?objects_mod.AlterOutcome(model.Tablespace) {
    const display = self.nameText(stmt.name);
    const key = try self.nameKey(stmt.name);
    const index = tablespaceIndex(self, key);
    if (index == null and !tablespaceKnown(self, key)) {
        try self.fail(stmt.name.span, .constraint_violation, display, "tablespace does not exist: {s}", .{display});
        return null;
    }
    // A built-in tablespace has no modeled
    // record; its alterations validate and
    // leave the modeled set unchanged, except
    // a rename, which derivation records by
    // registering the new name. The checker
    // only validates here.
    var record: model.Tablespace = if (index) |i|
        self.tablespaces[i]
    else
        .{ .name = display, .key = key };
    switch (stmt.action) {
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            const new_display = self.nameText(new_name);
            if (std.mem.startsWith(u8, new_key, "pg_")) {
                try self.fail(new_name.span, .constraint_violation, new_display, "unacceptable tablespace name: {s}", .{new_display});
            } else if (tablespaceKnown(self, new_key)) {
                try self.fail(new_name.span, .duplicate_object, new_display, "tablespace already exists: {s}", .{new_display});
            } else {
                record.name = new_display;
                record.key = new_key;
            }
        },
        .owner_to => |role| {
            if (try self.checkRole(role)) {
                record.owner_key = try self.nameKey(role);
            }
        },
        .set_options => |options| {
            try checkTablespaceOptions(self, options.constItems());
        },
        .reset_options => |names| {
            for (names.constItems()) |name| {
                const option_key = try self.nameKey(name);
                const known = std.mem.eql(u8, option_key, "seq_page_cost") or
                    std.mem.eql(u8, option_key, "random_page_cost") or
                    std.mem.eql(u8, option_key, "effective_io_concurrency") or
                    std.mem.eql(u8, option_key, "maintenance_io_concurrency");
                if (!known) {
                    try self.fail(name.span, .constraint_violation, self.nameText(name), "unrecognized parameter: {s}", .{self.nameText(name)});
                }
            }
        },
    }
    if (index) |i| {
        return .{ .index = i, .value = record };
    }
    return null;
}
