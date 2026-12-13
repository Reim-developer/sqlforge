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

const conversion_args = [_][]const u8{
    "integer", "integer", "cstring",
    "internal", "integer", "boolean",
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
    .{ .name = "big5_to_euc_tw", .args = &conversion_args, .returns = "void" },
    .{ .name = "big5_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "euc_cn_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "euc_jis_2004_to_shift_jis_2004", .args = &conversion_args, .returns = "void" },
    .{ .name = "euc_jis_2004_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "euc_jp_to_sjis", .args = &conversion_args, .returns = "void" },
    .{ .name = "euc_jp_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "euc_kr_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "euc_tw_to_big5", .args = &conversion_args, .returns = "void" },
    .{ .name = "euc_tw_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "gb18030_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "gbk_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "iso8859_1_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "iso8859_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "iso_to_koi8r", .args = &conversion_args, .returns = "void" },
    .{ .name = "iso_to_win1251", .args = &conversion_args, .returns = "void" },
    .{ .name = "iso_to_win866", .args = &conversion_args, .returns = "void" },
    .{ .name = "johab_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "koi8r_to_iso", .args = &conversion_args, .returns = "void" },
    .{ .name = "koi8r_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "koi8r_to_win1251", .args = &conversion_args, .returns = "void" },
    .{ .name = "koi8r_to_win866", .args = &conversion_args, .returns = "void" },
    .{ .name = "koi8u_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "latin2_to_win1250", .args = &conversion_args, .returns = "void" },
    .{ .name = "shift_jis_2004_to_euc_jis_2004", .args = &conversion_args, .returns = "void" },
    .{ .name = "shift_jis_2004_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "sjis_to_euc_jp", .args = &conversion_args, .returns = "void" },
    .{ .name = "sjis_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "uhc_to_utf8", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_big5", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_euc_cn", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_euc_jis_2004", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_euc_jp", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_euc_kr", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_euc_tw", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_gb18030", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_gbk", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_iso8859", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_iso8859_1", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_johab", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_koi8r", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_koi8u", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_shift_jis_2004", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_sjis", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_uhc", .args = &conversion_args, .returns = "void" },
    .{ .name = "utf8_to_win", .args = &conversion_args, .returns = "void" },
    .{ .name = "win1250_to_latin2", .args = &conversion_args, .returns = "void" },
    .{ .name = "win1251_to_iso", .args = &conversion_args, .returns = "void" },
    .{ .name = "win1251_to_koi8r", .args = &conversion_args, .returns = "void" },
    .{ .name = "win1251_to_win866", .args = &conversion_args, .returns = "void" },
    .{ .name = "win866_to_iso", .args = &conversion_args, .returns = "void" },
    .{ .name = "win866_to_koi8r", .args = &conversion_args, .returns = "void" },
    .{ .name = "win866_to_win1251", .args = &conversion_args, .returns = "void" },
    .{ .name = "win_to_utf8", .args = &conversion_args, .returns = "void" },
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

// -- collations ---------------------------------------

pub fn findCollation(
    self: anytype,
    schema_key: []const u8,
    key: []const u8,
) ?*const model.Collation {
    for (self.collations) |*collation| {
        if (std.mem.eql(u8, collation.schema_key, schema_key) and
            std.mem.eql(u8, collation.key, key))
        {
            return collation;
        }
    }
    return null;
}

/// True when a collation name resolves: a
/// modeled collation in the schema, or a
/// catalog collation for pg_catalog and for
/// unqualified names.
fn collationKnown(
    self: anytype,
    schema_key: []const u8,
    key: []const u8,
) bool {
    if (findCollation(self, schema_key, key) != null) return true;
    if (schema_key.len == 0) {
        return self.dialect.isKnownCollation(key);
    }
    return false;
}

pub fn checkCreateCollation(
    self: anytype,
    cc: *const ast.CreateCollation,
) CheckError!?model.Collation {
    const schema_key = (try self.objectSchemaKey(cc.name)) orelse
        return null;
    const parts = cc.name.parts.constItems();
    const name = parts[parts.len - 1];
    const key = try self.nameKey(name);
    const display = try self.qualifiedText(cc.name);
    if (findCollation(self, schema_key, key) != null or
        (schema_key.len == 0 and self.dialect.isKnownCollation(key)))
    {
        try self.fail(cc.name.span, .duplicate_object, display, "collation already exists: {s}", .{display});
        return null;
    }
    var record: model.Collation = .{
        .name = self.nameText(name),
        .key = key,
        .schema_key = schema_key,
    };
    if (cc.from) |from| {
        const from_key = try self.nameKey(from.name);
        const from_schema: []const u8 = if (from.schema) |s|
            self.relationSchemaKey(try self.nameKey(s))
        else
            "";
        const catalog_from = from.schema != null and
            std.mem.eql(u8, try self.nameKey(from.schema.?), "pg_catalog");
        const known = catalog_from and
            self.dialect.isKnownCollation(from_key) or
            collationKnown(self, from_schema, from_key);
        if (!known) {
            try self.fail(from.name.span, .unknown_collation, self.nameText(from.name), "collation does not exist: {s}", .{self.nameText(from.name)});
            return null;
        }
        if (findCollation(self, from_schema, from_key)) |source| {
            record.provider = source.provider;
            record.deterministic = source.deterministic;
        }
        return record;
    }
    var locale: ?[]const u8 = null;
    var lc_collate: ?[]const u8 = null;
    var lc_ctype: ?[]const u8 = null;
    var provider: ?model.Collation.Provider = null;
    var deterministic: ?bool = null;
    var rules = false;
    var version = false;
    for (cc.options.constItems()) |option| {
        const opt_key = try self.nameKey(option.name);
        const seen = blk: {
            if (std.mem.eql(u8, opt_key, "locale")) break :blk locale != null;
            if (std.mem.eql(u8, opt_key, "lc_collate")) break :blk lc_collate != null;
            if (std.mem.eql(u8, opt_key, "lc_ctype")) break :blk lc_ctype != null;
            if (std.mem.eql(u8, opt_key, "provider")) break :blk provider != null;
            if (std.mem.eql(u8, opt_key, "deterministic")) break :blk deterministic != null;
            if (std.mem.eql(u8, opt_key, "rules")) break :blk rules;
            if (std.mem.eql(u8, opt_key, "version")) break :blk version;
            break :blk false;
        };
        if (seen) {
            try self.fail(option.span, .constraint_violation, self.nameText(option.name), "conflicting or redundant options: {s}", .{self.nameText(option.name)});
            return null;
        }
        if (std.mem.eql(u8, opt_key, "locale") or
            std.mem.eql(u8, opt_key, "lc_collate") or
            std.mem.eql(u8, opt_key, "lc_ctype") or
            std.mem.eql(u8, opt_key, "rules") or
            std.mem.eql(u8, opt_key, "version"))
        {
            if (option.value != .string) {
                try self.fail(option.span, .constraint_violation, self.nameText(option.name), "collation attribute value must be a string: {s}", .{self.nameText(option.name)});
                return null;
            }
            if (std.mem.eql(u8, opt_key, "locale")) locale = option.value.string;
            if (std.mem.eql(u8, opt_key, "lc_collate")) lc_collate = option.value.string;
            if (std.mem.eql(u8, opt_key, "lc_ctype")) lc_ctype = option.value.string;
            if (std.mem.eql(u8, opt_key, "rules")) rules = true;
            if (std.mem.eql(u8, opt_key, "version")) version = true;
        } else if (std.mem.eql(u8, opt_key, "provider")) {
            const text: []const u8 = switch (option.value) {
                .string => |s| s,
                .name => |n| self.nameText(n),
                .boolean => "",
            };
            if (std.ascii.eqlIgnoreCase(text, "libc")) {
                provider = .libc;
            } else if (std.ascii.eqlIgnoreCase(text, "icu")) {
                provider = .icu;
            } else {
                try self.fail(option.span, .constraint_violation, text, "unrecognized collation provider: {s}", .{text});
                return null;
            }
        } else if (std.mem.eql(u8, opt_key, "deterministic")) {
            if (option.value != .boolean) {
                try self.fail(option.span, .constraint_violation, self.nameText(option.name), "collation attribute value must be a boolean: {s}", .{self.nameText(option.name)});
                return null;
            }
            deterministic = option.value.boolean;
        } else {
            try self.fail(option.span, .constraint_violation, self.nameText(option.name), "collation attribute not recognized: {s}", .{self.nameText(option.name)});
            return null;
        }
    }
    record.provider = provider orelse .libc;
    record.deterministic = deterministic orelse true;
    if ((lc_collate == null) != (lc_ctype == null)) {
        try self.fail(cc.span, .constraint_violation, display, "lc_collate and lc_ctype must be specified together: {s}", .{display});
        return null;
    }
    if (locale == null and lc_collate == null) {
        try self.fail(cc.span, .constraint_violation, display, "parameter \"locale\" must be specified: {s}", .{display});
        return null;
    }
    if (!record.deterministic and record.provider != .icu) {
        try self.fail(cc.span, .constraint_violation, display, "nondeterministic collations not supported with this provider: {s}", .{display});
        return null;
    }
    if (rules and record.provider != .icu) {
        try self.fail(cc.span, .constraint_violation, display, "ICU rules cannot be specified unless locale provider is ICU: {s}", .{display});
        return null;
    }
    if (version and record.provider == .libc) {
        try self.fail(cc.span, .constraint_violation, display, "collation has no actual version, but a version was recorded: {s}", .{display});
        return null;
    }
    // Locale validity and the collation version
    // are properties of the server installation.
    try self.noteUnchecked(cc.span, "collation locale");
    return record;
}

pub fn alterCollation(
    self: anytype,
    ac: *const ast.AlterCollation,
) CheckError!?objects_mod.AlterOutcome(model.Collation) {
    const key = try self.nameKey(ac.name.name);
    const schema_key: []const u8 = if (ac.name.schema) |s|
        self.relationSchemaKey(try self.nameKey(s))
    else
        "";
    const display = self.nameText(ac.name.name);
    const index = blk: {
        for (self.collations, 0..) |*collation, i| {
            if (std.mem.eql(u8, collation.schema_key, schema_key) and
                std.mem.eql(u8, collation.key, key))
            {
                break :blk i;
            }
        }
        break :blk null;
    } orelse {
        if (!collationKnown(self, schema_key, key)) {
            try self.fail(ac.name.name.span, .unknown_collation, display, "collation does not exist: {s}", .{display});
        } else {
            // A catalog collation: validate the
            // action, but the rename or move of a
            // catalog collation is not modeled.
            try validateCollationAlter(self, ac, schema_key, key);
            try self.noteUnchecked(ac.span, "catalog collation alter");
        }
        return null;
    };
    try validateCollationAlter(self, ac, schema_key, key);
    var record = self.collations[index];
    switch (ac.action) {
        .rename_to => |name| {
            record.name = self.nameText(name);
            record.key = try self.nameKey(name);
        },
        .owner_to => |role| record.owner_key = try self.nameKey(role),
        .set_schema => |schema| {
            record.schema_key = self.relationSchemaKey(try self.nameKey(schema));
        },
        .refresh_version => {},
    }
    return .{ .index = index, .value = record };
}

fn validateCollationAlter(
    self: anytype,
    ac: *const ast.AlterCollation,
    schema_key: []const u8,
    key: []const u8,
) CheckError!void {
    switch (ac.action) {
        .rename_to => |name| {
            const new_key = try self.nameKey(name);
            if (!std.mem.eql(u8, new_key, key) and
                collationKnown(self, schema_key, new_key))
            {
                try self.fail(name.span, .duplicate_object, self.nameText(name), "collation already exists: {s}", .{self.nameText(name)});
            }
        },
        .owner_to => |role| _ = try self.checkRole(role),
        .set_schema => |schema| {
            const target = try self.nameKey(schema);
            if (!self.knownSchema(target)) {
                try self.fail(schema.span, .unknown_schema, self.nameText(schema), "schema does not exist: {s}", .{self.nameText(schema)});
            } else if (findCollation(self, self.relationSchemaKey(target), key) != null) {
                try self.fail(schema.span, .duplicate_object, self.nameText(ac.name.name), "collation already exists in schema: {s}", .{self.nameText(ac.name.name)});
            }
        },
        .refresh_version => {},
    }
}

// -- conversions --------------------------------------

pub fn findConversion(
    self: anytype,
    schema_key: []const u8,
    key: []const u8,
) ?*const model.Conversion {
    for (self.conversions) |*conversion| {
        if (std.mem.eql(u8, conversion.schema_key, schema_key) and
            std.mem.eql(u8, conversion.key, key))
        {
            return conversion;
        }
    }
    return null;
}

/// The server encodings PostgreSQL 19.0
/// accepts, with aliases. Matching ignores
/// case, hyphens, underscores, and spaces, as
/// PostgreSQL encoding lookup does.
fn isServerEncoding(name: []const u8) bool {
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

pub fn checkCreateConversion(
    self: anytype,
    cc: *const ast.CreateConversion,
) CheckError!?model.Conversion {
    const schema_key = (try self.objectSchemaKey(cc.name)) orelse
        return null;
    const parts = cc.name.parts.constItems();
    const name = parts[parts.len - 1];
    const key = try self.nameKey(name);
    const display = try self.qualifiedText(cc.name);
    if (findConversion(self, schema_key, key) != null) {
        try self.fail(cc.name.span, .duplicate_object, display, "conversion already exists: {s}", .{display});
        return null;
    }
    if (!isServerEncoding(cc.source_encoding)) {
        try self.fail(cc.span, .constraint_violation, cc.source_encoding, "invalid encoding name: {s}", .{cc.source_encoding});
        return null;
    }
    if (!isServerEncoding(cc.target_encoding)) {
        try self.fail(cc.span, .constraint_violation, cc.target_encoding, "invalid encoding name: {s}", .{cc.target_encoding});
        return null;
    }
    try self.checkHandlerFunction(cc.function, &.{
        "integer", "integer", "cstring",
        "internal", "integer", "boolean",
    }, null, "conversion function");
    return .{
        .name = self.nameText(name),
        .key = key,
        .schema_key = schema_key,
        .is_default = cc.is_default,
        .source_encoding = cc.source_encoding,
        .target_encoding = cc.target_encoding,
    };
}

pub fn alterConversion(
    self: anytype,
    ac: *const ast.AlterConversion,
) CheckError!?objects_mod.AlterOutcome(model.Conversion) {
    const parts = ac.name.parts.constItems();
    const name = parts[parts.len - 1];
    const key = try self.nameKey(name);
    const schema_key: []const u8 = if (parts.len == 2)
        self.relationSchemaKey(try self.nameKey(parts[0]))
    else
        "";
    const display = try self.qualifiedText(ac.name);
    const index = blk: {
        for (self.conversions, 0..) |*conversion, i| {
            if (std.mem.eql(u8, conversion.schema_key, schema_key) and
                std.mem.eql(u8, conversion.key, key))
            {
                break :blk i;
            }
        }
        break :blk null;
    } orelse {
        try self.fail(ac.name.span, .constraint_violation, display, "conversion does not exist: {s}", .{display});
        return null;
    };
    var record = self.conversions[index];
    switch (ac.action) {
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            if (!std.mem.eql(u8, new_key, key) and
                findConversion(self, schema_key, new_key) != null)
            {
                try self.fail(new_name.span, .duplicate_object, self.nameText(new_name), "conversion already exists: {s}", .{self.nameText(new_name)});
                return null;
            }
            record.name = self.nameText(new_name);
            record.key = new_key;
        },
        .owner_to => |role| {
            _ = try self.checkRole(role);
            record.owner_key = try self.nameKey(role);
        },
        .set_schema => |schema| {
            const target = try self.nameKey(schema);
            if (!self.knownSchema(target)) {
                try self.fail(schema.span, .unknown_schema, self.nameText(schema), "schema does not exist: {s}", .{self.nameText(schema)});
                return null;
            }
            const target_key = self.relationSchemaKey(target);
            if (findConversion(self, target_key, key) != null) {
                try self.fail(schema.span, .duplicate_object, display, "conversion already exists in schema: {s}", .{display});
                return null;
            }
            record.schema_key = target_key;
        },
    }
    return .{ .index = index, .value = record };
}
