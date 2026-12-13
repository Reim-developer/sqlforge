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
    "integer",  "integer", "cstring",
    "internal", "int4",    "boolean",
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
    .{ .name = "prsd_start", .args = &.{ "internal", "int4" }, .returns = "internal" },
    .{ .name = "prsd_nexttoken", .args = &.{ "internal", "internal", "internal" }, .returns = "internal" },
    .{ .name = "prsd_end", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "prsd_lextype", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "prsd_headline", .args = &.{ "internal", "internal", "tsquery" }, .returns = "internal" },
    .{ .name = "dsimple_init", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "dsimple_lexize", .args = &.{ "internal", "internal", "internal", "internal" }, .returns = "internal" },
    .{ .name = "dsnowball_init", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "dsnowball_lexize", .args = &.{ "internal", "internal", "internal", "internal" }, .returns = "internal" },
    .{ .name = "dsynonym_init", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "dsynonym_lexize", .args = &.{ "internal", "internal", "internal", "internal" }, .returns = "internal" },
    .{ .name = "dispell_init", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "dispell_lexize", .args = &.{ "internal", "internal", "internal", "internal" }, .returns = "internal" },
    .{ .name = "thesaurus_init", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "thesaurus_lexize", .args = &.{ "internal", "internal", "internal", "internal" }, .returns = "internal" },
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

/// Validate a handler clause written as a
/// string literal naming the function, as the
/// definition grammar admits.
fn checkHandlerFunctionText(
    self: anytype,
    span: ast.Span,
    text: []const u8,
    args: []const []const u8,
    returns: []const u8,
) CheckError!void {
    var schema_key: []const u8 = "";
    var key_text = text;
    if (std.mem.indexOfScalar(u8, text, '.')) |dot| {
        schema_key = try std.ascii.allocLowerString(self.alloc, text[0..dot]);
        key_text = text[dot + 1 ..];
    }
    const key = try std.ascii.allocLowerString(self.alloc, key_text);
    if (schema_key.len == 0 or std.mem.eql(u8, schema_key, "pg_catalog")) {
        for (catalog_handlers) |handler| {
            if (!std.mem.eql(u8, handler.name, key)) continue;
            if (handler.args.len != args.len) continue;
            var same = true;
            for (handler.args, args) |a, b| {
                if (!std.mem.eql(u8, a, b)) same = false;
            }
            if (!same) continue;
            if (!std.mem.eql(u8, handler.returns, returns)) {
                try self.fail(span, .constraint_violation, text, "function must return type {s}: {s}", .{ returns, text });
                return;
            }
            try self.noteUnchecked(span, "text search handler");
            return;
        }
    }
    for (self.functions) |*function| {
        if (!std.mem.eql(u8, function.key, key)) continue;
        if (schema_key.len > 0 and !std.mem.eql(u8, schema_key, "pg_catalog")) {
            const wanted = if (std.mem.eql(u8, schema_key, self.dialect.main_schema))
                ""
            else
                schema_key;
            if (!std.mem.eql(u8, function.schema_key, wanted)) continue;
        }
        var count: usize = 0;
        var same = true;
        for (function.params) |param| {
            if (param.mode == .out) continue;
            if (count >= args.len or !declaredIs(param.type_id, args[count])) {
                same = false;
            }
            count += 1;
        }
        if (!same or count != args.len) continue;
        if (!declaredIs(function.return_declared, returns) and
            !declaredIs(function.return_type_id, returns))
        {
            try self.fail(span, .constraint_violation, text, "function must return type {s}: {s}", .{ returns, text });
            return;
        }
        try self.noteUnchecked(span, "text search handler");
        return;
    }
    try self.fail(span, .unknown_function, text, "function does not exist: {s}", .{text});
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
        .reset_options => {
            // PostgreSQL accepts an unknown
            // parameter in RESET; only SET
            // validates parameter names.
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
        "integer",  "integer", "cstring",
        "internal", "int4",    "boolean",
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

// -- databases ----------------------------------------

pub fn findDatabase(
    self: anytype,
    key: []const u8,
) ?*const model.Database {
    for (self.databases) |*database| {
        if (std.mem.eql(u8, database.key, key)) return database;
    }
    return null;
}

/// True when a database name resolves: modeled
/// or preinstalled.
pub fn databaseKnown(self: anytype, key: []const u8) bool {
    if (findDatabase(self, key) != null) return true;
    return std.mem.eql(u8, key, "postgres") or
        std.mem.eql(u8, key, "template0") or
        std.mem.eql(u8, key, "template1");
}

fn databaseOptionText(
    self: anytype,
    option: ast.DatabaseOption,
) []const u8 {
    return switch (option.value) {
        .string => |text| text,
        .number => |text| text,
        .name => |name| self.nameText(name),
        .boolean => |b| if (b) "true" else "false",
    };
}

fn databaseOptionBool(
    self: anytype,
    option: ast.DatabaseOption,
) ?bool {
    _ = self;
    return switch (option.value) {
        .boolean => |b| b,
        .name => |name| blk: {
            _ = name;
            break :blk null;
        },
        .string => |text| blk: {
            if (std.ascii.eqlIgnoreCase(text, "true")) break :blk true;
            if (std.ascii.eqlIgnoreCase(text, "false")) break :blk false;
            break :blk null;
        },
        .number => null,
    };
}

/// Validate CREATE DATABASE options into the
/// record. Template contents, encoding and
/// locale compatibility with the template, and
/// the locale itself are installation
/// properties reported unchecked.
pub fn checkCreateDatabase(
    self: anytype,
    cd: *const ast.CreateDatabase,
) CheckError!?model.Database {
    const key = try self.nameKey(cd.name);
    const display = self.nameText(cd.name);
    if (databaseKnown(self, key)) {
        try self.fail(cd.name.span, .duplicate_object, display, "database already exists: {s}", .{display});
        return null;
    }
    var record: model.Database = .{
        .name = display,
        .key = key,
    };
    var seen: SmallVector([]const u8, 4) = .{};
    for (cd.options.constItems()) |option| {
        const opt_key = try self.nameKey(option.name);
        for (seen.constItems()) |prior| {
            if (std.mem.eql(u8, prior, opt_key)) {
                try self.fail(option.span, .constraint_violation, self.nameText(option.name), "conflicting or redundant options: {s}", .{self.nameText(option.name)});
                return null;
            }
        }
        try seen.append(self.alloc, opt_key);
        const text = databaseOptionText(self, option);
        if (std.mem.eql(u8, opt_key, "owner")) {
            if (option.value == .name) {
                _ = try self.checkRole(option.value.name);
                record.owner_key = try self.nameKey(option.value.name);
            } else {
                try self.fail(option.span, .constraint_violation, text, "invalid owner: {s}", .{text});
                return null;
            }
        } else if (std.mem.eql(u8, opt_key, "template")) {
            const template_key = try self.rawKey(text);
            if (!databaseKnown(self, template_key)) {
                try self.fail(option.span, .constraint_violation, text, "template database does not exist: {s}", .{text});
                return null;
            }
        } else if (std.mem.eql(u8, opt_key, "encoding")) {
            if (!isServerEncoding(text)) {
                try self.fail(option.span, .constraint_violation, text, "invalid encoding name: {s}", .{text});
                return null;
            }
        } else if (std.mem.eql(u8, opt_key, "tablespace")) {
            if (option.value == .name) {
                try self.checkTablespaceName(option.value.name);
                record.tablespace_key = try self.nameKey(option.value.name);
            } else {
                try self.fail(option.span, .constraint_violation, text, "invalid tablespace: {s}", .{text});
                return null;
            }
        } else if (std.mem.eql(u8, opt_key, "connection_limit")) {
            const limit = std.fmt.parseInt(i64, text, 10) catch {
                try self.fail(option.span, .constraint_violation, text, "invalid connection limit: {s}", .{text});
                return null;
            };
            if (limit < -1) {
                try self.fail(option.span, .constraint_violation, text, "invalid connection limit: {s}", .{text});
                return null;
            }
            record.connection_limit = limit;
        } else if (std.mem.eql(u8, opt_key, "allow_connections")) {
            record.allow_connections = databaseOptionBool(self, option) orelse {
                try self.fail(option.span, .constraint_violation, text, "invalid boolean value: {s}", .{text});
                return null;
            };
        } else if (std.mem.eql(u8, opt_key, "is_template")) {
            record.is_template = databaseOptionBool(self, option) orelse {
                try self.fail(option.span, .constraint_violation, text, "invalid boolean value: {s}", .{text});
                return null;
            };
        } else if (std.mem.eql(u8, opt_key, "locale_provider")) {
            if (!std.ascii.eqlIgnoreCase(text, "libc") and
                !std.ascii.eqlIgnoreCase(text, "icu") and
                !std.ascii.eqlIgnoreCase(text, "builtin"))
            {
                try self.fail(option.span, .constraint_violation, text, "invalid locale provider: {s}", .{text});
                return null;
            }
        } else if (std.mem.eql(u8, opt_key, "strategy")) {
            if (!std.ascii.eqlIgnoreCase(text, "wal_log") and
                !std.ascii.eqlIgnoreCase(text, "file_copy"))
            {
                try self.fail(option.span, .constraint_violation, text, "invalid create database strategy: {s}", .{text});
                return null;
            }
        } else if (std.mem.eql(u8, opt_key, "locale") or
            std.mem.eql(u8, opt_key, "lc_collate") or
            std.mem.eql(u8, opt_key, "lc_ctype") or
            std.mem.eql(u8, opt_key, "icu_locale") or
            std.mem.eql(u8, opt_key, "icu_rules") or
            std.mem.eql(u8, opt_key, "builtin_locale") or
            std.mem.eql(u8, opt_key, "collation_version"))
        {
            // Locale names and their compatibility
            // with the template are installation
            // properties.
        } else {
            try self.fail(option.span, .constraint_violation, self.nameText(option.name), "option not recognized: {s}", .{self.nameText(option.name)});
            return null;
        }
    }
    try self.noteUnchecked(cd.span, "database template contents");
    return record;
}

pub fn alterDatabase(
    self: anytype,
    ad: *const ast.AlterDatabase,
) CheckError!?objects_mod.AlterOutcome(model.Database) {
    const key = try self.nameKey(ad.name);
    const display = self.nameText(ad.name);
    if (!databaseKnown(self, key)) {
        try self.fail(ad.name.span, .constraint_violation, display, "database does not exist: {s}", .{display});
        return null;
    }
    // Validate the action for preinstalled and
    // modeled databases alike.
    switch (ad.action) {
        .rename_to => |name| {
            const new_key = try self.nameKey(name);
            if (!std.mem.eql(u8, new_key, key) and
                databaseKnown(self, new_key))
            {
                try self.fail(name.span, .duplicate_object, self.nameText(name), "database already exists: {s}", .{self.nameText(name)});
                return null;
            }
        },
        .owner_to => |role| _ = try self.checkRole(role),
        .set_tablespace => |name| try self.checkTablespaceName(name),
        .set_parameter => |clause| {
            _ = try self.checkSettingChange(clause.name, .database);
            if (clause.value == .values) {
                try self.noteUnchecked(ad.span, "configuration parameter value");
            }
        },
        .reset_parameter => |parameter| {
            if (parameter) |qn| {
                _ = try self.checkSettingChange(qn, null);
            }
        },
        .with_options => |options| {
            for (options.constItems()) |option| {
                const opt_key = try self.nameKey(option.name);
                const text = databaseOptionText(self, option);
                if (std.mem.eql(u8, opt_key, "connection_limit")) {
                    const limit = std.fmt.parseInt(i64, text, 10) catch {
                        try self.fail(option.span, .constraint_violation, text, "invalid connection limit: {s}", .{text});
                        return null;
                    };
                    if (limit < -1) {
                        try self.fail(option.span, .constraint_violation, text, "invalid connection limit: {s}", .{text});
                        return null;
                    }
                } else if (std.mem.eql(u8, opt_key, "allow_connections") or
                    std.mem.eql(u8, opt_key, "is_template"))
                {
                    if (databaseOptionBool(self, option) == null) {
                        try self.fail(option.span, .constraint_violation, text, "invalid boolean value: {s}", .{text});
                        return null;
                    }
                } else {
                    try self.fail(option.span, .constraint_violation, self.nameText(option.name), "option not recognized: {s}", .{self.nameText(option.name)});
                    return null;
                }
            }
        },
        .refresh_collation_version => {},
    }
    const index = blk: {
        for (self.databases, 0..) |*database, i| {
            if (std.mem.eql(u8, database.key, key)) break :blk i;
        }
        break :blk null;
    } orelse {
        // A preinstalled database: the action
        // validated, but its rename or owner
        // change is not modeled.
        try self.noteUnchecked(ad.span, "preinstalled database alter");
        return null;
    };
    var record = self.databases[index];
    switch (ad.action) {
        .rename_to => |name| {
            record.name = self.nameText(name);
            record.key = try self.nameKey(name);
        },
        .owner_to => |role| record.owner_key = try self.nameKey(role),
        .set_tablespace => |name| {
            record.tablespace_key = try self.nameKey(name);
        },
        .with_options => |options| {
            for (options.constItems()) |option| {
                const opt_key = try self.nameKey(option.name);
                if (std.mem.eql(u8, opt_key, "connection_limit")) {
                    record.connection_limit = std.fmt.parseInt(
                        i64,
                        databaseOptionText(self, option),
                        10,
                    ) catch -1;
                } else if (std.mem.eql(u8, opt_key, "allow_connections")) {
                    record.allow_connections = databaseOptionBool(self, option) orelse true;
                } else if (std.mem.eql(u8, opt_key, "is_template")) {
                    record.is_template = databaseOptionBool(self, option) orelse false;
                }
            }
        },
        .set_parameter, .reset_parameter, .refresh_collation_version => {},
    }
    return .{ .index = index, .value = record };
}

pub fn checkAlterSystem(
    self: anytype,
    as: *const ast.AlterSystem,
) CheckError!void {
    switch (as.action) {
        .set_parameter => |clause| {
            _ = try self.checkSettingChange(clause.name, .system);
            if (clause.value == .values) {
                try self.noteUnchecked(as.span, "configuration parameter value");
            }
        },
        .reset_parameter => |parameter| {
            if (parameter) |qn| {
                _ = try self.checkSettingChange(qn, null);
            }
        },
    }
}

// -- event triggers -----------------------------------

pub fn findEventTrigger(
    self: anytype,
    key: []const u8,
) ?*const model.EventTrigger {
    for (self.event_triggers) |*trigger| {
        if (std.mem.eql(u8, trigger.key, key)) return trigger;
    }
    return null;
}

/// The command tags PostgreSQL 19.0 accepts in
/// WHEN TAG IN, verified against the oracle.
const event_trigger_tags = [_][]const u8{
    "CREATE AGGREGATE",              "CREATE CAST",                    "CREATE COLLATION",
    "CREATE CONVERSION",             "CREATE DOMAIN",                  "CREATE EXTENSION",
    "CREATE FOREIGN DATA WRAPPER",   "CREATE FOREIGN TABLE",           "CREATE FUNCTION",
    "CREATE INDEX",                  "CREATE LANGUAGE",                "CREATE MATERIALIZED VIEW",
    "CREATE OPERATOR",               "CREATE OPERATOR CLASS",          "CREATE OPERATOR FAMILY",
    "CREATE RULE",                   "CREATE SCHEMA",                  "CREATE SEQUENCE",
    "CREATE SERVER",                 "CREATE TABLE",                   "CREATE TEXT SEARCH CONFIGURATION",
    "CREATE TEXT SEARCH DICTIONARY", "CREATE TEXT SEARCH PARSER",      "CREATE TEXT SEARCH TEMPLATE",
    "CREATE TRIGGER",                "CREATE TYPE",                    "CREATE USER MAPPING",
    "CREATE VIEW",                   "CREATE PUBLICATION",             "CREATE SUBSCRIPTION",
    "CREATE STATISTICS",             "CREATE ACCESS METHOD",           "CREATE PROCEDURE",
    "CREATE ROUTINE",                "CREATE POLICY",                  "CREATE TRANSFORM",
    "ALTER AGGREGATE",               "ALTER CAST",                     "ALTER COLLATION",
    "ALTER CONVERSION",              "ALTER DOMAIN",                   "ALTER EXTENSION",
    "ALTER FOREIGN DATA WRAPPER",    "ALTER FOREIGN TABLE",            "ALTER FUNCTION",
    "ALTER INDEX",                   "ALTER LANGUAGE",                 "ALTER MATERIALIZED VIEW",
    "ALTER OPERATOR",                "ALTER OPERATOR CLASS",           "ALTER OPERATOR FAMILY",
    "ALTER RULE",                    "ALTER SCHEMA",                   "ALTER SEQUENCE",
    "ALTER SERVER",                  "ALTER TABLE",                    "ALTER TEXT SEARCH CONFIGURATION",
    "ALTER TEXT SEARCH DICTIONARY",  "ALTER TEXT SEARCH PARSER",       "ALTER TEXT SEARCH TEMPLATE",
    "ALTER TRIGGER",                 "ALTER TYPE",                     "ALTER USER MAPPING",
    "ALTER VIEW",                    "ALTER PUBLICATION",              "ALTER SUBSCRIPTION",
    "ALTER STATISTICS",              "ALTER ACCESS METHOD",            "ALTER PROCEDURE",
    "ALTER ROUTINE",                 "ALTER LARGE OBJECT",             "ALTER DEFAULT PRIVILEGES",
    "ALTER POLICY",                  "ALTER TRANSFORM",                "DROP AGGREGATE",
    "DROP CAST",                     "DROP COLLATION",                 "DROP CONVERSION",
    "DROP DOMAIN",                   "DROP EXTENSION",                 "DROP FOREIGN DATA WRAPPER",
    "DROP FOREIGN TABLE",            "DROP FUNCTION",                  "DROP INDEX",
    "DROP LANGUAGE",                 "DROP MATERIALIZED VIEW",         "DROP OPERATOR",
    "DROP OPERATOR CLASS",           "DROP OPERATOR FAMILY",           "DROP RULE",
    "DROP SCHEMA",                   "DROP SEQUENCE",                  "DROP SERVER",
    "DROP TABLE",                    "DROP TEXT SEARCH CONFIGURATION", "DROP TEXT SEARCH DICTIONARY",
    "DROP TEXT SEARCH PARSER",       "DROP TEXT SEARCH TEMPLATE",      "DROP TRIGGER",
    "DROP TYPE",                     "DROP USER MAPPING",              "DROP VIEW",
    "DROP PUBLICATION",              "DROP SUBSCRIPTION",              "DROP STATISTICS",
    "DROP ACCESS METHOD",            "DROP PROCEDURE",                 "DROP ROUTINE",
    "DROP POLICY",                   "DROP TRANSFORM",                 "COMMENT",
    "GRANT",                         "REVOKE",                         "SECURITY LABEL",
    "SELECT INTO",                   "CREATE TABLE AS",                "DROP OWNED",
    "REFRESH MATERIALIZED VIEW",     "IMPORT FOREIGN SCHEMA",
};

pub fn checkCreateEventTrigger(
    self: anytype,
    cet: *const ast.CreateEventTrigger,
) CheckError!?model.EventTrigger {
    const key = try self.nameKey(cet.name);
    const display = self.nameText(cet.name);
    if (findEventTrigger(self, key) != null) {
        try self.fail(cet.name.span, .duplicate_object, display, "event trigger already exists: {s}", .{display});
        return null;
    }
    const event_key = try self.nameKey(cet.event);
    const events = [_][]const u8{
        "ddl_command_start", "ddl_command_end",
        "sql_drop",          "table_rewrite",
        "login",
    };
    var event_known = false;
    for (events) |event| {
        if (std.mem.eql(u8, event, event_key)) event_known = true;
    }
    if (!event_known) {
        try self.fail(cet.event.span, .constraint_violation, self.nameText(cet.event), "unrecognized event name: {s}", .{self.nameText(cet.event)});
        return null;
    }
    if (cet.tags_present and std.mem.eql(u8, event_key, "login")) {
        try self.fail(cet.span, .constraint_violation, display, "tag filtering is not supported for login event triggers: {s}", .{display});
        return null;
    }
    for (cet.tags.constItems()) |tag| {
        var known = false;
        for (event_trigger_tags) |candidate| {
            if (std.ascii.eqlIgnoreCase(candidate, tag)) known = true;
        }
        if (!known) {
            try self.fail(cet.span, .constraint_violation, tag, "filter value not recognized for filter variable tag: {s}", .{tag});
            return null;
        }
    }
    const parts = cet.function.parts.constItems();
    const function_key = try self.nameKey(parts[parts.len - 1]);
    const function_schema: []const u8 = if (parts.len == 2)
        self.relationSchemaKey(try self.nameKey(parts[0]))
    else
        "";
    var found = false;
    for (self.functions) |*function| {
        if (!std.mem.eql(u8, function.key, function_key)) continue;
        if (parts.len == 2 and
            !std.mem.eql(u8, function.schema_key, function_schema))
        {
            continue;
        }
        var params: usize = 0;
        for (function.params) |param| {
            if (param.mode != .out) params += 1;
        }
        if (params != 0) continue;
        found = true;
        if (!declaredIs(function.return_declared, "event_trigger") and
            !declaredIs(function.return_type_id, "event_trigger"))
        {
            const fdisplay = try self.qualifiedText(cet.function);
            try self.fail(cet.function.span, .constraint_violation, fdisplay, "function must return type event_trigger: {s}", .{fdisplay});
            return null;
        }
    }
    if (!found) {
        const fdisplay = try self.qualifiedText(cet.function);
        try self.fail(cet.function.span, .unknown_function, fdisplay, "function does not exist: {s}", .{fdisplay});
        return null;
    }
    try self.noteUnchecked(cet.span, "event trigger function");
    return .{
        .name = display,
        .key = key,
        .function_key = function_key,
        .function_schema_key = function_schema,
        .event = event_key,
    };
}

/// True when a role is a superuser: the
/// bootstrap superuser or a modeled role
/// created with SUPERUSER.
pub fn roleIsSuperuser(self: anytype, key: []const u8) bool {
    if (std.mem.eql(u8, key, "postgres")) return true;
    for (self.roles) |role| {
        if (std.mem.eql(u8, role.key, key)) return role.superuser;
    }
    return false;
}

pub fn alterEventTrigger(
    self: anytype,
    aet: *const ast.AlterEventTrigger,
) CheckError!?objects_mod.AlterOutcome(model.EventTrigger) {
    const key = try self.nameKey(aet.name);
    const display = self.nameText(aet.name);
    const index = blk: {
        for (self.event_triggers, 0..) |*trigger, i| {
            if (std.mem.eql(u8, trigger.key, key)) break :blk i;
        }
        break :blk null;
    } orelse {
        try self.fail(aet.name.span, .constraint_violation, display, "event trigger does not exist: {s}", .{display});
        return null;
    };
    var record = self.event_triggers[index];
    switch (aet.action) {
        .rename_to => |name| {
            const new_key = try self.nameKey(name);
            if (!std.mem.eql(u8, new_key, key) and
                findEventTrigger(self, new_key) != null)
            {
                try self.fail(name.span, .duplicate_object, self.nameText(name), "event trigger already exists: {s}", .{self.nameText(name)});
                return null;
            }
            record.name = self.nameText(name);
            record.key = new_key;
        },
        .owner_to => |role| {
            _ = try self.checkRole(role);
            const role_key = try self.nameKey(role);
            if (!self.roleIsSuperuser(role_key)) {
                try self.fail(role.span, .constraint_violation, self.nameText(role), "permission denied to change owner of event trigger; the owner must be a superuser: {s}", .{self.nameText(role)});
                return null;
            }
            record.owner_key = role_key;
        },
        .enable => {},
    }
    return .{ .index = index, .value = record };
}

// -- statistics ---------------------------------------

pub fn findStatistics(
    self: anytype,
    schema_key: []const u8,
    key: []const u8,
) ?*const model.Statistics {
    for (self.statistics) |*statistics| {
        if (std.mem.eql(u8, statistics.schema_key, schema_key) and
            std.mem.eql(u8, statistics.key, key))
        {
            return statistics;
        }
    }
    return null;
}

pub fn checkCreateStatistics(
    self: anytype,
    cs: *const ast.CreateStatistics,
) CheckError!?model.Statistics {
    const table = (try self.resolveTable(cs.table)) orelse
        return null;
    const schema_key = (try self.objectSchemaKey(cs.name)) orelse
        return null;
    const parts = cs.name.parts.constItems();
    const written = self.nameText(parts[parts.len - 1]);
    // An anonymous statistics object takes the
    // generated name table_columns_stat.
    var key: []const u8 = undefined;
    var display: []const u8 = written;
    if (written.len == 0) {
        var buf: SmallVector(u8, 32) = .{};
        try buf.appendSlice(self.alloc, table.key);
        for (cs.items.constItems()) |item| {
            try buf.append(self.alloc, '_');
            switch (item) {
                .column => |name| try buf.appendSlice(
                    self.alloc,
                    try self.nameKey(name),
                ),
                .expression => try buf.appendSlice(self.alloc, "expr"),
            }
        }
        try buf.appendSlice(self.alloc, "_stat");
        key = try self.rawKey(buf.constItems());
        display = key;
    } else {
        key = try self.nameKey(parts[parts.len - 1]);
    }
    if (findStatistics(self, schema_key, key) != null) {
        try self.fail(cs.name.span, .duplicate_object, display, "statistics object already exists: {s}", .{display});
        return null;
    }
    for (cs.kinds.constItems()) |kind| {
        const kind_key = try self.nameKey(kind);
        if (!std.mem.eql(u8, kind_key, "ndistinct") and
            !std.mem.eql(u8, kind_key, "dependencies") and
            !std.mem.eql(u8, kind_key, "mcv"))
        {
            try self.fail(kind.span, .constraint_violation, self.nameText(kind), "unrecognized statistics kind: {s}", .{self.nameText(kind)});
            return null;
        }
    }
    var columns_seen: SmallVector([]const u8, 4) = .{};
    var non_virtual: usize = 0;
    for (cs.items.constItems()) |item| {
        switch (item) {
            .column => |name| {
                const column_key = try self.nameKey(name);
                var exists = false;
                for (table.columns) |column| {
                    if (std.mem.eql(u8, column.key, column_key)) exists = true;
                }
                if (!exists) {
                    try self.fail(name.span, .unknown_column, self.nameText(name), "column does not exist: {s}", .{self.nameText(name)});
                    return null;
                }
                for (columns_seen.constItems()) |seen| {
                    if (std.mem.eql(u8, seen, column_key)) {
                        try self.fail(name.span, .duplicate_column, self.nameText(name), "duplicate column name in statistics definition: {s}", .{self.nameText(name)});
                        return null;
                    }
                }
                try columns_seen.append(self.alloc, column_key);
                non_virtual += 1;
            },
            .expression => |expr| {
                const scope = try self.tableScope(table, table.key, table.name);
                _ = try self.checkExpr(expr, scope, .{
                    .allow_agg = false,
                    .allow_window = false,
                    .allow_set_returning = false,
                });
            },
        }
    }
    if (cs.items.len == 1 and non_virtual == 1) {
        try self.fail(cs.span, .constraint_violation, display, "cannot create extended statistics on a single non-virtual column: {s}", .{display});
        return null;
    }
    return .{
        .name = display,
        .key = key,
        .schema_key = schema_key,
        .table_key = table.key,
        .table_schema_key = table.schema_key,
    };
}

pub fn alterStatistics(
    self: anytype,
    as: *const ast.AlterStatistics,
) CheckError!?objects_mod.AlterOutcome(model.Statistics) {
    const parts = as.name.parts.constItems();
    const name = parts[parts.len - 1];
    const key = try self.nameKey(name);
    const schema_key: []const u8 = if (parts.len == 2)
        self.relationSchemaKey(try self.nameKey(parts[0]))
    else
        "";
    const display = try self.qualifiedText(as.name);
    const index = blk: {
        for (self.statistics, 0..) |*statistics, i| {
            if (std.mem.eql(u8, statistics.schema_key, schema_key) and
                std.mem.eql(u8, statistics.key, key))
            {
                break :blk i;
            }
        }
        break :blk null;
    } orelse {
        try self.fail(as.name.span, .constraint_violation, display, "statistics object does not exist: {s}", .{display});
        return null;
    };
    var record = self.statistics[index];
    switch (as.action) {
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            if (!std.mem.eql(u8, new_key, key) and
                findStatistics(self, schema_key, new_key) != null)
            {
                try self.fail(new_name.span, .duplicate_object, self.nameText(new_name), "statistics object already exists: {s}", .{self.nameText(new_name)});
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
            if (findStatistics(self, target_key, key) != null) {
                try self.fail(schema.span, .duplicate_object, display, "statistics object already exists in schema: {s}", .{display});
                return null;
            }
            record.schema_key = target_key;
        },
        .set_statistics => |value| {
            const target = std.fmt.parseInt(i64, value, 10) catch {
                try self.fail(as.span, .constraint_violation, value, "invalid statistics target: {s}", .{value});
                return null;
            };
            if (target < -1) {
                try self.fail(as.span, .constraint_violation, value, "statistics target is too low: {s}", .{value});
                return null;
            }
        },
    }
    return .{ .index = index, .value = record };
}

// -- extensions ---------------------------------------

/// The identity string of an extension member
/// object, and whether it exists. Kinds the
/// modeled schema does not carry (text search
/// objects, transforms, casts, operators)
/// resolve unchecked with a note.
fn extensionMemberIdentity(
    self: anytype,
    member: ast.AlterExtension.Member,
) CheckError!?[]const u8 {
    const parts = member.name.parts.constItems();
    const key = if (parts.len > 0)
        try self.nameKey(parts[parts.len - 1])
    else
        "";
    const schema_key: []const u8 = if (parts.len == 2)
        self.relationSchemaKey(try self.nameKey(parts[0]))
    else
        "";
    const display = try self.qualifiedText(member.name);
    const exists: bool = switch (member.kind) {
        .access_method => self.accessMethodKind(key) != null,
        .aggregate => blk: {
            for (self.aggregates) |aggregate| {
                if (std.mem.eql(u8, aggregate.key, key)) break :blk true;
            }
            break :blk false;
        },
        .collation => findCollation(self, schema_key, key) != null or
            (schema_key.len == 0 and self.dialect.isKnownCollation(key)),
        .conversion => findConversion(self, schema_key, key) != null,
        .domain, .type => self.findTypeIn(key, schema_key, parts.len == 1) != null,
        .event_trigger => findEventTrigger(self, key) != null,
        .foreign_data_wrapper => self.findForeignDataWrapper(key) != null,
        .foreign_table, .materialized_view, .sequence, .table, .view => blk: {
            const table = if (parts.len == 2)
                self.findTableInSchema(key, try self.nameKey(parts[0]))
            else
                self.findTable(key);
            if (table) |found| {
                break :blk switch (member.kind) {
                    .foreign_table => found.is_foreign,
                    .materialized_view => found.is_materialized_view,
                    .view => found.is_view and !found.is_materialized_view,
                    .table => !found.is_view and !found.is_foreign,
                    else => true,
                };
            }
            if (member.kind == .sequence) {
                break :blk self.findSequenceIn(key, schema_key, parts.len == 1) != null;
            }
            break :blk false;
        },
        .function, .procedure, .routine => blk: {
            for (self.functions) |function| {
                if (std.mem.eql(u8, function.key, key)) break :blk true;
            }
            break :blk false;
        },
        .operator_class, .operator_family => blk: {
            const method_key = try self.nameKey(member.extra.?);
            break :blk self.findOperatorClass(
                key,
                schema_key,
                method_key,
                member.kind == .operator_family,
            ) != null;
        },
        .publication => self.findPublication(key) != null,
        .schema => self.knownSchema(key),
        .server => self.findForeignServer(key) != null,
        .statistics => findStatistics(self, schema_key, key) != null,
        .tablespace => self.tablespaceKnown(key),
        .cast, .operator, .text_search_configuration, .text_search_dictionary, .text_search_parser, .text_search_template, .transform => blk: {
            try self.noteUnchecked(member.name.span, "extension member object");
            break :blk true;
        },
    };
    if (!exists) {
        try self.fail(member.name.span, .constraint_violation, display, "extension member object does not exist: {s}", .{display});
        return null;
    }
    if (member.kind == .publication or
        member.kind == .statistics or
        member.kind == .tablespace)
    {
        try self.fail(member.name.span, .constraint_violation, display, "cannot add an object of this type to an extension: {s}", .{display});
        return null;
    }
    return try std.fmt.allocPrint(
        self.alloc,
        "{s}:{s}:{s}",
        .{ @tagName(member.kind), schema_key, key },
    );
}

pub fn alterExtension(
    self: anytype,
    ae: *const ast.AlterExtension,
) CheckError!?objects_mod.AlterOutcome(model.Extension) {
    const key = try self.nameKey(ae.name);
    const display = self.nameText(ae.name);
    const index = blk: {
        for (self.extensions, 0..) |*extension, i| {
            if (std.mem.eql(u8, extension.key, key)) break :blk i;
        }
        break :blk null;
    } orelse {
        try self.fail(ae.name.span, .constraint_violation, display, "extension does not exist: {s}", .{display});
        return null;
    };
    var record = self.extensions[index];
    switch (ae.action) {
        .update => {
            // Version availability is a property
            // of the server installation.
            try self.noteUnchecked(ae.span, "extension version");
        },
        .set_schema => |schema| {
            const target = try self.nameKey(schema);
            if (!self.knownSchema(target)) {
                try self.fail(schema.span, .unknown_schema, self.nameText(schema), "schema does not exist: {s}", .{self.nameText(schema)});
                return null;
            }
            if (std.mem.eql(u8, key, "plpgsql")) {
                try self.fail(ae.span, .constraint_violation, display, "extension does not support SET SCHEMA: {s}", .{display});
                return null;
            }
            try self.noteUnchecked(ae.span, "extension schema placement");
            record.schema_key = self.relationSchemaKey(target);
        },
        .add_member => |member| {
            const identity = (try extensionMemberIdentity(self, member)) orelse
                return null;
            for (record.members) |existing| {
                if (std.mem.eql(u8, existing, identity)) {
                    try self.fail(ae.span, .constraint_violation, display, "object is already a member of extension: {s}", .{display});
                    return null;
                }
            }
            var members: SmallVector([]const u8, 4) = .{};
            for (record.members) |existing| {
                try members.append(self.alloc, existing);
            }
            try members.append(self.alloc, identity);
            record.members = try self.finish([]const u8, 4, &members);
        },
        .drop_member => |member| {
            const identity = (try extensionMemberIdentity(self, member)) orelse
                return null;
            var members: SmallVector([]const u8, 4) = .{};
            var found = false;
            for (record.members) |existing| {
                if (std.mem.eql(u8, existing, identity)) {
                    found = true;
                } else {
                    try members.append(self.alloc, existing);
                }
            }
            if (!found) {
                try self.fail(ae.span, .constraint_violation, display, "object is not a member of extension: {s}", .{display});
                return null;
            }
            record.members = try self.finish([]const u8, 4, &members);
        },
    }
    return .{ .index = index, .value = record };
}

// -- operator classes and families --------------------

/// The strategy bound of an access method for
/// family members: operator strategies, then
/// function strategies. PostgreSQL validates
/// the number against the method.
fn strategyBound(
    method_key: []const u8,
    function: bool,
) ?i64 {
    const bounds = [_]struct {
        method: []const u8,
        operator: i64,
        function: i64,
    }{
        .{ .method = "btree", .operator = 5, .function = 2 },
        .{ .method = "hash", .operator = 1, .function = 2 },
        .{ .method = "gist", .operator = 32, .function = 11 },
        .{ .method = "gin", .operator = 32, .function = 7 },
        .{ .method = "spgist", .operator = 32, .function = 7 },
        .{ .method = "brin", .operator = 32, .function = 4 },
    };
    for (bounds) |bound| {
        if (std.mem.eql(u8, bound.method, method_key)) {
            return if (function) bound.function else bound.operator;
        }
    }
    return null;
}

pub fn alterOperatorClass(
    self: anytype,
    aoc: *const ast.AlterOperatorClass,
) CheckError!?objects_mod.AlterOutcome(model.OperatorClass) {
    const parts = aoc.name.parts.constItems();
    const key = try self.nameKey(parts[parts.len - 1]);
    const schema_key: []const u8 = if (parts.len == 2)
        self.relationSchemaKey(try self.nameKey(parts[0]))
    else
        "";
    const method_key = try self.nameKey(aoc.method);
    const display = try self.qualifiedText(aoc.name);
    const index = blk: {
        for (self.opclasses, 0..) |*oc, i| {
            if (std.mem.eql(u8, oc.key, key) and
                std.mem.eql(u8, oc.schema_key, schema_key) and
                std.mem.eql(u8, oc.method_key, method_key) and
                oc.family == aoc.family)
            {
                break :blk i;
            }
        }
        break :blk null;
    } orelse {
        try self.fail(aoc.name.span, .constraint_violation, display, "operator {s} does not exist for access method: {s}", .{
            if (aoc.family) "family" else "class",
            display,
        });
        return null;
    };
    var record = self.opclasses[index];
    switch (aoc.action) {
        .rename_to => |name| {
            const new_key = try self.nameKey(name);
            if (!std.mem.eql(u8, new_key, key) and
                self.findOperatorClass(new_key, schema_key, method_key, aoc.family) != null)
            {
                try self.fail(name.span, .duplicate_object, self.nameText(name), "operator class already exists: {s}", .{self.nameText(name)});
                return null;
            }
            record.name = self.nameText(name);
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
            if (self.findOperatorClass(key, target_key, method_key, aoc.family) != null) {
                try self.fail(schema.span, .duplicate_object, display, "operator class already exists in schema: {s}", .{display});
                return null;
            }
            record.schema_key = target_key;
        },
        .add_member, .drop_member => |member| {
            const adding = aoc.action == .add_member;
            const strategy = std.fmt.parseInt(i64, member.strategy, 10) catch 0;
            if (strategyBound(method_key, member.function)) |bound| {
                if (strategy < 1 or strategy > bound) {
                    try self.fail(aoc.span, .constraint_violation, member.strategy, "invalid {s} number, must be between 1 and {d}: {s}", .{
                        if (member.function) "function" else "operator",
                        bound,
                        member.strategy,
                    });
                    return null;
                }
            }
            var type_ids: SmallVector([]const u8, 2) = .{};
            for (member.types.constItems()) |*ty| {
                const ti = try self.typeNameInfo(ty.*, .column);
                try type_ids.append(self.alloc, ti.type_id);
            }
            var identity_buf: SmallVector(u8, 32) = .{};
            try identity_buf.appendSlice(
                self.alloc,
                if (member.function) "function:" else "operator:",
            );
            try identity_buf.appendSlice(self.alloc, member.strategy);
            for (type_ids.constItems()) |type_id| {
                try identity_buf.append(self.alloc, ':');
                try identity_buf.appendSlice(self.alloc, type_id);
            }
            const identity = try self.rawKey(identity_buf.constItems());
            var members: SmallVector([]const u8, 4) = .{};
            var found = false;
            for (record.members) |existing| {
                if (std.mem.eql(u8, existing, identity)) {
                    found = true;
                    if (!adding) continue;
                }
                try members.append(self.alloc, existing);
            }
            if (adding and found) {
                try self.fail(aoc.span, .duplicate_object, display, "member already exists in operator family: {s}", .{display});
                return null;
            }
            if (!adding and !found) {
                try self.fail(aoc.span, .constraint_violation, display, "member does not exist in operator family: {s}", .{display});
                return null;
            }
            if (adding) try members.append(self.alloc, identity);
            record.members = try self.finish([]const u8, 4, &members);
        },
    }
    return .{ .index = index, .value = record };
}

// -- schemas ------------------------------------------

pub fn alterSchema(
    self: anytype,
    as: *const ast.AlterSchema,
) CheckError!?objects_mod.AlterOutcome(model.UserSchema) {
    const key = try self.nameKey(as.name);
    const display = self.nameText(as.name);
    if (!self.knownSchema(key)) {
        try self.fail(as.name.span, .unknown_schema, display, "schema does not exist: {s}", .{display});
        return null;
    }
    switch (as.action) {
        .rename_to => |name| {
            const new_key = try self.nameKey(name);
            if (std.mem.startsWith(u8, new_key, "pg_")) {
                try self.fail(name.span, .constraint_violation, self.nameText(name), "unacceptable schema name: {s}", .{self.nameText(name)});
                return null;
            }
            if (!std.mem.eql(u8, new_key, key) and
                self.knownSchema(new_key))
            {
                try self.fail(name.span, .duplicate_object, self.nameText(name), "schema already exists: {s}", .{self.nameText(name)});
                return null;
            }
        },
        .owner_to => |role| _ = try self.checkRole(role),
    }
    const index = blk: {
        for (self.schemas, 0..) |*schema, i| {
            if (std.mem.eql(u8, schema.key, key)) break :blk i;
        }
        break :blk null;
    } orelse {
        // A built-in schema: the action
        // validated, but its rename is not
        // modeled.
        try self.noteUnchecked(as.span, "built-in schema alter");
        return null;
    };
    var record = self.schemas[index];
    switch (as.action) {
        .rename_to => |name| {
            record.name = self.nameText(name);
            record.key = try self.nameKey(name);
        },
        .owner_to => |role| record.owner_key = try self.nameKey(role),
    }
    return .{ .index = index, .value = record };
}

// -- text search objects ------------------------------

const ts_configurations = [_][]const u8{
    "arabic",    "armenian", "basque",     "catalan",
    "danish",    "dutch",    "english",    "esperanto",
    "estonian",  "finnish",  "french",     "german",
    "greek",     "hindi",    "hungarian",  "indonesian",
    "irish",     "italian",  "lithuanian", "nepali",
    "norwegian", "polish",   "portuguese", "romanian",
    "russian",   "serbian",  "simple",     "spanish",
    "swedish",   "tamil",    "turkish",    "yiddish",
};

const ts_dictionaries = [_][]const u8{
    "arabic_stem",     "armenian_stem",   "basque_stem",
    "catalan_stem",    "danish_stem",     "dutch_stem",
    "english_stem",    "esperanto_stem",  "estonian_stem",
    "finnish_stem",    "french_stem",     "german_stem",
    "greek_stem",      "hindi_stem",      "hungarian_stem",
    "indonesian_stem", "irish_stem",      "italian_stem",
    "lithuanian_stem", "nepali_stem",     "norwegian_stem",
    "polish_stem",     "portuguese_stem", "romanian_stem",
    "russian_stem",    "serbian_stem",    "simple",
    "spanish_stem",    "swedish_stem",    "tamil_stem",
    "turkish_stem",    "yiddish_stem",
};

const ts_parsers = [_][]const u8{"default"};
const ts_templates = [_][]const u8{
    "ispell", "simple", "snowball", "synonym", "thesaurus",
};

/// Token types of the default parser, as
/// ts_token_type reports them.
const ts_default_tokens = [_][]const u8{
    "asciiword",       "word",   "numword",  "email",         "url",
    "host",            "sfloat", "version",  "hword_numpart", "hword_part",
    "hword_asciipart", "blank",  "tag",      "protocol",      "numhword",
    "asciihword",      "hword",  "url_path", "file",          "float",
    "int",             "uint",   "entity",
};

fn tsBuiltinList(kind: model.TextSearchObject.Kind) []const []const u8 {
    return switch (kind) {
        .configuration => &ts_configurations,
        .dictionary => &ts_dictionaries,
        .parser => &ts_parsers,
        .template => &ts_templates,
    };
}

fn tsKindText(kind: model.TextSearchObject.Kind) []const u8 {
    return switch (kind) {
        .configuration => "text search configuration",
        .dictionary => "text search dictionary",
        .parser => "text search parser",
        .template => "text search template",
    };
}

pub fn findTextSearch(
    self: anytype,
    kind: model.TextSearchObject.Kind,
    schema_key: []const u8,
    key: []const u8,
) ?*const model.TextSearchObject {
    for (self.text_search) |*object| {
        if (object.kind == kind and
            std.mem.eql(u8, object.schema_key, schema_key) and
            std.mem.eql(u8, object.key, key))
        {
            return object;
        }
    }
    return null;
}

fn textSearchIndex(
    self: anytype,
    kind: model.TextSearchObject.Kind,
    schema_key: []const u8,
    key: []const u8,
) ?usize {
    for (self.text_search, 0..) |*object, i| {
        if (object.kind == kind and
            std.mem.eql(u8, object.schema_key, schema_key) and
            std.mem.eql(u8, object.key, key))
        {
            return i;
        }
    }
    return null;
}

/// One resolved text search identity: the
/// normalized schema key ("pg_catalog" for a
/// catalog object, empty for the main schema)
/// and the object key, with the modeled record
/// when one exists.
pub const TextSearchRef = struct {
    schema_key: []const u8,
    key: []const u8,
    record: ?*const model.TextSearchObject = null,
};

/// Resolve a text search object name without
/// recording a diagnostic. Null means the name
/// does not resolve: an unknown schema, or no
/// modeled or catalog object of the kind.
pub fn resolveTextSearch(
    self: anytype,
    kind: model.TextSearchObject.Kind,
    qn: ast.QualifiedName,
) CheckError!?TextSearchRef {
    const parts = qn.parts.constItems();
    if (parts.len == 0 or parts.len > 2) return null;
    const key = try self.nameKey(parts[parts.len - 1]);
    if (parts.len == 2) {
        const qualifier = try self.nameKey(parts[0]);
        if (std.mem.eql(u8, qualifier, "pg_catalog")) {
            if (pg_catalog.containsName(tsBuiltinList(kind), key)) {
                return .{ .schema_key = "pg_catalog", .key = key };
            }
            return null;
        }
        if (!self.knownSchema(qualifier)) return null;
        const schema_key = self.relationSchemaKey(qualifier);
        const record = findTextSearch(self, kind, schema_key, key) orelse
            return null;
        return .{
            .schema_key = schema_key,
            .key = key,
            .record = record,
        };
    }
    const schema_key = self.default_schema_key;
    if (findTextSearch(self, kind, schema_key, key)) |record| {
        return .{
            .schema_key = schema_key,
            .key = key,
            .record = record,
        };
    }
    if (schema_key.len == 0 and
        pg_catalog.containsName(tsBuiltinList(kind), key))
    {
        return .{ .schema_key = "pg_catalog", .key = key };
    }
    return null;
}

/// Resolve a text search name, recording the
/// existence diagnostic PostgreSQL records.
fn checkTextSearchRef(
    self: anytype,
    kind: model.TextSearchObject.Kind,
    qn: ast.QualifiedName,
) CheckError!?TextSearchRef {
    if (try resolveTextSearch(self, kind, qn)) |ref| return ref;
    const parts = qn.parts.constItems();
    if (parts.len == 2) {
        const qualifier = try self.nameKey(parts[0]);
        if (!std.mem.eql(u8, qualifier, "pg_catalog") and
            !self.knownSchema(qualifier))
        {
            try self.fail(qn.span, .unknown_schema, self.nameText(parts[0]), "schema does not exist: {s}", .{self.nameText(parts[0])});
            return null;
        }
    }
    const display = try self.qualifiedText(qn);
    try self.fail(qn.span, .constraint_violation, display, "{s} does not exist: {s}", .{ tsKindText(kind), display });
    return null;
}

/// Resolve the text search object an option
/// value names: a name value as written, or a
/// string value read as a possibly qualified
/// name.
fn optionRef(
    self: anytype,
    kind: model.TextSearchObject.Kind,
    option: ast.TextSearchOption,
) CheckError!?TextSearchRef {
    switch (option.value) {
        .name => |name| return checkTextSearchRef(self, kind, name),
        .string => |text| {
            var schema_key: []const u8 = self.default_schema_key;
            var key_text = text;
            if (std.mem.indexOfScalar(u8, text, '.')) |dot| {
                const qualifier = try std.ascii.allocLowerString(self.alloc, text[0..dot]);
                key_text = text[dot + 1 ..];
                if (std.mem.eql(u8, qualifier, "pg_catalog")) {
                    schema_key = "pg_catalog";
                } else if (self.knownSchema(qualifier)) {
                    schema_key = self.relationSchemaKey(qualifier);
                } else {
                    try self.fail(option.span, .unknown_schema, qualifier, "schema does not exist: {s}", .{qualifier});
                    return null;
                }
            }
            const key = try std.ascii.allocLowerString(self.alloc, key_text);
            if (findTextSearch(self, kind, schema_key, key)) |record| {
                return .{ .schema_key = schema_key, .key = key, .record = record };
            }
            if ((schema_key.len == 0 or
                std.mem.eql(u8, schema_key, "pg_catalog")) and
                pg_catalog.containsName(tsBuiltinList(kind), key))
            {
                return .{ .schema_key = "pg_catalog", .key = key };
            }
            try self.fail(option.span, .constraint_violation, text, "{s} does not exist: {s}", .{ tsKindText(kind), text });
            return null;
        },
        .boolean => {
            try self.fail(option.span, .constraint_violation, self.nameText(option.name), "option requires a name value: {s}", .{self.nameText(option.name)});
            return null;
        },
    }
}

/// Validate the option list of a dictionary
/// against its template. A catalog template
/// decides its option names and required
/// options; a modeled template's init function
/// decides, which is unchecked.
fn checkDictionaryOptions(
    self: anytype,
    template: TextSearchRef,
    options: []const ast.TextSearchOption,
    creating: bool,
) CheckError!void {
    if (!std.mem.eql(u8, template.schema_key, "pg_catalog")) {
        try self.noteUnchecked(options[0].span, "dictionary options");
        return;
    }
    const allowed: []const []const u8 =
        if (std.mem.eql(u8, template.key, "simple"))
            &.{ "stopwords", "accept" }
        else if (std.mem.eql(u8, template.key, "snowball"))
            &.{ "language", "stopwords" }
        else if (std.mem.eql(u8, template.key, "synonym"))
            &.{"synonyms"}
        else if (std.mem.eql(u8, template.key, "thesaurus"))
            &.{ "dictfile", "dictionary" }
        else
            &.{ "dictfile", "afffile", "stopwords" };
    var seen: SmallVector([]const u8, 4) = .{};
    for (options) |option| {
        const key = try self.nameKey(option.name);
        if (creating and std.mem.eql(u8, key, "template")) continue;
        var known = false;
        for (allowed) |name| {
            if (std.mem.eql(u8, name, key)) known = true;
        }
        if (!known) {
            try self.fail(option.span, .constraint_violation, self.nameText(option.name), "unrecognized {s} dictionary parameter: {s}", .{ template.key, self.nameText(option.name) });
            continue;
        }
        try seen.append(self.alloc, key);
        if (std.mem.eql(u8, key, "accept") and
            option.value != .boolean)
        {
            try self.fail(option.span, .constraint_violation, self.nameText(option.name), "accept requires a Boolean value", .{});
        }
    }
    if (!creating) return;
    const required: []const []const u8 =
        if (std.mem.eql(u8, template.key, "snowball"))
            &.{"language"}
        else if (std.mem.eql(u8, template.key, "synonym"))
            &.{"synonyms"}
        else if (std.mem.eql(u8, template.key, "thesaurus"))
            &.{"dictfile"}
        else if (std.mem.eql(u8, template.key, "ispell"))
            &.{ "afffile", "dictfile" }
        else
            &.{};
    for (required) |name| {
        var found = false;
        for (seen.constItems()) |key| {
            if (std.mem.eql(u8, key, name)) found = true;
        }
        if (!found) {
            try self.fail(options[0].span, .constraint_violation, name, "missing {s} parameter", .{name});
        }
    }
}

/// The mappings a COPY of a catalog
/// configuration carries: every default token
/// mapped to the configuration's dictionary.
fn catalogConfigMappings(
    self: anytype,
    key: []const u8,
) CheckError![]const model.TextSearchObject.Mapping {
    const dict = if (std.mem.eql(u8, key, "simple"))
        "pg_catalog.simple"
    else
        try std.fmt.allocPrint(self.alloc, "pg_catalog.{s}_stem", .{key});
    var mappings: SmallVector(model.TextSearchObject.Mapping, 4) = .{};
    for (ts_default_tokens) |token| {
        var dictionaries: SmallVector([]const u8, 1) = .{};
        try dictionaries.append(self.alloc, dict);
        try mappings.append(self.alloc, .{
            .token = token,
            .dictionaries = try mem.finishSlice(self.alloc, []const u8, dictionaries.constItems()),
        });
    }
    return mem.finishSlice(self.alloc, model.TextSearchObject.Mapping, mappings.constItems());
}

/// Validate CREATE TEXT SEARCH and return its
/// record.
pub fn checkCreateTextSearch(
    self: anytype,
    stmt: *const ast.CreateTextSearch,
) CheckError!?model.TextSearchObject {
    const kind: model.TextSearchObject.Kind = switch (stmt.kind) {
        .configuration => .configuration,
        .dictionary => .dictionary,
        .parser => .parser,
        .template => .template,
    };
    const schema_key = (try self.objectSchemaKey(stmt.name)) orelse
        return null;
    const parts = stmt.name.parts.constItems();
    const name = parts[parts.len - 1];
    const key = try self.nameKey(name);
    const display = try self.qualifiedText(stmt.name);
    if (findTextSearch(self, kind, schema_key, key) != null) {
        try self.fail(stmt.name.span, .duplicate_object, display, "{s} already exists: {s}", .{ tsKindText(kind), display });
        return null;
    }
    var record: model.TextSearchObject = .{
        .kind = kind,
        .name = self.nameText(name),
        .key = key,
        .schema_key = schema_key,
    };
    const options = stmt.options.constItems();
    switch (kind) {
        .configuration => {
            var parser_ref: ?TextSearchRef = null;
            var copy_ref: ?TextSearchRef = null;
            for (options) |option| {
                const option_key = try self.nameKey(option.name);
                const is_parser = std.mem.eql(u8, option_key, "parser");
                const is_copy = std.mem.eql(u8, option_key, "copy");
                if (!is_parser and !is_copy) {
                    try self.fail(option.span, .constraint_violation, self.nameText(option.name), "text search configuration parameter not recognized: {s}", .{self.nameText(option.name)});
                    continue;
                }
                if (is_parser) {
                    parser_ref = try optionRef(self, .parser, option);
                } else {
                    copy_ref = try optionRef(self, .configuration, option);
                }
            }
            if (parser_ref != null and copy_ref != null) {
                try self.fail(stmt.span, .constraint_violation, display, "cannot specify both PARSER and COPY options", .{});
                return null;
            }
            if (parser_ref) |ref| {
                record.bound_key = ref.key;
                record.bound_schema_key = ref.schema_key;
            } else if (copy_ref) |ref| {
                if (ref.record) |source| {
                    record.bound_key = source.bound_key;
                    record.bound_schema_key = source.bound_schema_key;
                    record.mappings = source.mappings;
                } else {
                    record.bound_key = "default";
                    record.bound_schema_key = "pg_catalog";
                    record.mappings = try catalogConfigMappings(self, ref.key);
                }
            } else {
                try self.fail(stmt.span, .constraint_violation, display, "text search configuration requires a PARSER or COPY option", .{});
                return null;
            }
        },
        .dictionary => {
            var template_ref: ?TextSearchRef = null;
            for (options) |option| {
                const option_key = try self.nameKey(option.name);
                if (!std.mem.eql(u8, option_key, "template")) continue;
                template_ref = try optionRef(self, .template, option);
            }
            const template = template_ref orelse {
                try self.fail(stmt.span, .constraint_violation, display, "text search template is required", .{});
                return null;
            };
            record.bound_key = template.key;
            record.bound_schema_key = template.schema_key;
            try checkDictionaryOptions(self, template, options, true);
        },
        .parser, .template => {
            const specs: []const struct {
                name: []const u8,
                args: []const []const u8,
                returns: []const u8,
                required: bool,
            } = if (kind == .parser) &.{
                .{ .name = "start", .args = &.{ "internal", "int4" }, .returns = "internal", .required = true },
                .{ .name = "gettoken", .args = &.{ "internal", "internal", "internal" }, .returns = "internal", .required = true },
                .{ .name = "end", .args = &.{"internal"}, .returns = "void", .required = true },
                .{ .name = "lextypes", .args = &.{"internal"}, .returns = "internal", .required = true },
                .{ .name = "headline", .args = &.{ "internal", "internal", "tsquery" }, .returns = "internal", .required = false },
            } else &.{
                .{ .name = "init", .args = &.{"internal"}, .returns = "internal", .required = false },
                .{ .name = "lexize", .args = &.{ "internal", "internal", "internal", "internal" }, .returns = "internal", .required = true },
            };
            var seen: SmallVector([]const u8, 4) = .{};
            for (options) |option| {
                const option_key = try self.nameKey(option.name);
                var spec: ?@TypeOf(specs[0]) = null;
                for (specs) |candidate| {
                    if (std.mem.eql(u8, candidate.name, option_key)) {
                        spec = candidate;
                    }
                }
                const found = spec orelse {
                    try self.fail(option.span, .constraint_violation, self.nameText(option.name), "{s} parameter not recognized: {s}", .{ tsKindText(kind), self.nameText(option.name) });
                    continue;
                };
                try seen.append(self.alloc, option_key);
                switch (option.value) {
                    .name => |qn| try self.checkHandlerFunction(qn, found.args, found.returns, "text search handler"),
                    .string => |text| try checkHandlerFunctionText(self, option.span, text, found.args, found.returns),
                    .boolean => try self.fail(option.span, .constraint_violation, self.nameText(option.name), "handler option requires a function name: {s}", .{self.nameText(option.name)}),
                }
            }
            for (specs) |spec| {
                if (!spec.required) continue;
                var found = false;
                for (seen.constItems()) |seen_key| {
                    if (std.mem.eql(u8, seen_key, spec.name)) found = true;
                }
                if (!found) {
                    try self.fail(stmt.span, .constraint_violation, display, "{s} {s} method is required", .{ tsKindText(kind), spec.name });
                    return null;
                }
            }
        },
    }
    return record;
}

/// Validate one mapping action against a
/// configuration record and return the updated
/// mappings. A catalog configuration's
/// mappings are not modeled; the action
/// validates its tokens and dictionaries and
/// leaves the record unchanged.
fn checkTextSearchMapping(
    self: anytype,
    record: *model.TextSearchObject,
    mapping: ast.AlterTextSearch.Mapping,
    modeled: bool,
) CheckError!void {
    const default_parser = std.mem.eql(u8, record.bound_key, "default") and
        std.mem.eql(u8, record.bound_schema_key, "pg_catalog");
    var tokens: SmallVector([]const u8, 2) = .{};
    for (mapping.tokens.constItems()) |token| {
        const token_key = try self.nameKey(token);
        try tokens.append(self.alloc, token_key);
        if (default_parser and
            !pg_catalog.containsName(&ts_default_tokens, token_key))
        {
            try self.fail(token.span, .constraint_violation, self.nameText(token), "token type does not exist: {s}", .{self.nameText(token)});
        }
    }
    if (!default_parser and modeled) {
        try self.noteUnchecked(mapping.tokens.constItems()[0].span, "parser token types");
    }
    var dictionaries: SmallVector([]const u8, 2) = .{};
    for (mapping.dictionaries.constItems()) |qn| {
        if (try checkTextSearchRef(self, .dictionary, qn)) |ref| {
            const identity = try std.fmt.allocPrint(self.alloc, "{s}.{s}", .{ ref.schema_key, ref.key });
            try dictionaries.append(self.alloc, identity);
        }
    }
    if (!modeled) return;
    var mappings: SmallVector(model.TextSearchObject.Mapping, 4) = .{};
    for (record.mappings) |existing| {
        try mappings.append(self.alloc, existing);
    }
    switch (mapping.mode) {
        .add, .alter => {
            if (mapping.replace_from) |old_qn| {
                const old = (try checkTextSearchRef(self, .dictionary, old_qn)) orelse return;
                const old_identity = try std.fmt.allocPrint(self.alloc, "{s}.{s}", .{ old.schema_key, old.key });
                for (mappings.items()) |*existing| {
                    if (tokens.len > 0) {
                        var listed = false;
                        for (tokens.constItems()) |token| {
                            if (std.mem.eql(u8, token, existing.token)) listed = true;
                        }
                        if (!listed) continue;
                    }
                    var replaced: SmallVector([]const u8, 2) = .{};
                    for (existing.dictionaries) |dict| {
                        try replaced.append(self.alloc, if (std.mem.eql(u8, dict, old_identity))
                            dictionaries.constItems()[0]
                        else
                            dict);
                    }
                    existing.dictionaries = try mem.finishSlice(self.alloc, []const u8, replaced.constItems());
                }
            } else {
                for (tokens.constItems()) |token| {
                    var replaced = false;
                    for (mappings.items()) |*existing| {
                        if (std.mem.eql(u8, existing.token, token)) {
                            if (mapping.mode == .add) {
                                var merged: SmallVector([]const u8, 2) = .{};
                                for (existing.dictionaries) |dict| {
                                    try merged.append(self.alloc, dict);
                                }
                                for (dictionaries.constItems()) |dict| {
                                    try merged.append(self.alloc, dict);
                                }
                                existing.dictionaries = try mem.finishSlice(self.alloc, []const u8, merged.constItems());
                            } else {
                                existing.dictionaries = try mem.finishSlice(self.alloc, []const u8, dictionaries.constItems());
                            }
                            replaced = true;
                        }
                    }
                    if (!replaced) {
                        try mappings.append(self.alloc, .{
                            .token = token,
                            .dictionaries = try mem.finishSlice(self.alloc, []const u8, dictionaries.constItems()),
                        });
                    }
                }
            }
        },
        .drop => {
            for (tokens.constItems()) |token| {
                var found = false;
                for (mappings.constItems()) |existing| {
                    if (std.mem.eql(u8, existing.token, token)) found = true;
                }
                if (!found and !mapping.if_exists) {
                    try self.fail(stmtSpan(mapping), .constraint_violation, token, "mapping for token type does not exist: {s}", .{token});
                }
            }
            var kept: SmallVector(model.TextSearchObject.Mapping, 4) = .{};
            for (mappings.constItems()) |existing| {
                var dropped = false;
                for (tokens.constItems()) |token| {
                    if (std.mem.eql(u8, token, existing.token)) dropped = true;
                }
                if (!dropped) try kept.append(self.alloc, existing);
            }
            mappings = kept;
        },
    }
    record.mappings = try mem.finishSlice(self.alloc, model.TextSearchObject.Mapping, mappings.constItems());
}

fn stmtSpan(mapping: ast.AlterTextSearch.Mapping) ast.Span {
    if (mapping.tokens.len > 0) return mapping.tokens.constItems()[0].span;
    return .{ .start = 0, .len = 0 };
}

/// Validate ALTER TEXT SEARCH. Returns the
/// mutated record and its index when the
/// object is modeled.
pub fn alterTextSearch(
    self: anytype,
    stmt: *const ast.AlterTextSearch,
) CheckError!?objects_mod.AlterOutcome(model.TextSearchObject) {
    const kind: model.TextSearchObject.Kind = switch (stmt.kind) {
        .configuration => .configuration,
        .dictionary => .dictionary,
        .parser => .parser,
        .template => .template,
    };
    const ref = (try checkTextSearchRef(self, kind, stmt.name)) orelse
        return null;
    var record: model.TextSearchObject = if (ref.record) |existing|
        existing.*
    else
        .{
            .kind = kind,
            .name = ref.key,
            .key = ref.key,
            .schema_key = ref.schema_key,
            .bound_key = if (kind == .configuration) "default" else "",
            .bound_schema_key = if (kind == .configuration) "pg_catalog" else "",
        };
    switch (stmt.action) {
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            if (!std.mem.eql(u8, new_key, ref.key) and
                findTextSearch(self, kind, ref.schema_key, new_key) != null)
            {
                try self.fail(new_name.span, .duplicate_object, self.nameText(new_name), "{s} already exists: {s}", .{ tsKindText(kind), self.nameText(new_name) });
            }
            record.name = self.nameText(new_name);
            record.key = new_key;
        },
        .owner_to => |role| {
            if (try self.checkRole(role)) {
                record.owner_key = try self.nameKey(role);
            }
        },
        .set_schema => |schema| {
            const target = try self.nameKey(schema);
            if (!self.knownSchema(target)) {
                try self.fail(schema.span, .unknown_schema, self.nameText(schema), "schema does not exist: {s}", .{self.nameText(schema)});
            } else if (findTextSearch(self, kind, self.relationSchemaKey(target), ref.key) != null) {
                try self.fail(schema.span, .duplicate_object, ref.key, "{s} already exists in schema: {s}", .{ tsKindText(kind), ref.key });
            } else {
                record.schema_key = self.relationSchemaKey(target);
            }
        },
        .dictionary_options => |options| {
            const template: TextSearchRef = .{
                .schema_key = record.bound_schema_key,
                .key = record.bound_key,
            };
            if (template.key.len == 0) {
                // A catalog dictionary: its
                // template is the snowball or
                // simple template by name.
                const catalog_template: TextSearchRef = .{
                    .schema_key = "pg_catalog",
                    .key = if (std.mem.eql(u8, ref.key, "simple")) "simple" else "snowball",
                };
                try checkDictionaryOptions(self, catalog_template, options.constItems(), false);
            } else {
                try checkDictionaryOptions(self, template, options.constItems(), false);
            }
        },
        .mapping => |mapping| {
            try checkTextSearchMapping(self, &record, mapping, ref.record != null);
        },
    }
    const index = textSearchIndex(self, kind, ref.schema_key, ref.key) orelse {
        // A catalog object: the action
        // validated; its mutation is not
        // modeled, as with catalog collations.
        try self.noteUnchecked(stmt.span, "catalog text search alter");
        return null;
    };
    return .{ .index = index, .value = record };
}

/// True when a modeled text search object
/// depends on the named object, blocking a
/// plain DROP: configurations depend on their
/// parser and mapping dictionaries,
/// dictionaries on their template.
fn textSearchHasDependents(
    self: anytype,
    kind: model.TextSearchObject.Kind,
    schema_key: []const u8,
    key: []const u8,
) bool {
    const identity = std.fmt.allocPrint(self.alloc, "{s}.{s}", .{ schema_key, key }) catch return false;
    for (self.text_search) |object| {
        if (object.kind == .configuration and kind == .parser and
            std.mem.eql(u8, object.bound_key, key) and
            std.mem.eql(u8, object.bound_schema_key, schema_key))
        {
            return true;
        }
        if (object.kind == .dictionary and kind == .template and
            std.mem.eql(u8, object.bound_key, key) and
            std.mem.eql(u8, object.bound_schema_key, schema_key))
        {
            return true;
        }
        if (object.kind == .configuration and kind == .dictionary) {
            for (object.mappings) |mapping| {
                for (mapping.dictionaries) |dict| {
                    if (std.mem.eql(u8, dict, identity)) return true;
                }
            }
        }
    }
    // Catalog configurations depend on the
    // default parser, the snowball and simple
    // templates, and their stem dictionaries.
    if (std.mem.eql(u8, schema_key, "pg_catalog")) {
        if (kind == .parser and std.mem.eql(u8, key, "default")) return true;
        if (kind == .template and
            (std.mem.eql(u8, key, "snowball") or
                std.mem.eql(u8, key, "simple")))
        {
            return true;
        }
        if (kind == .dictionary) return true;
    }
    return false;
}

/// Validate DROP TEXT SEARCH. Returns true
/// when the drop kind was handled.
pub fn checkDropTextSearch(
    self: anytype,
    drop: *const ast.Drop,
) CheckError!bool {
    const kind: model.TextSearchObject.Kind = switch (drop.kind) {
        .text_search_configuration => .configuration,
        .text_search_dictionary => .dictionary,
        .text_search_parser => .parser,
        .text_search_template => .template,
        else => return false,
    };
    for (drop.names.constItems()) |qn| {
        const ref = (try resolveTextSearch(self, kind, qn)) orelse {
            if (!drop.if_exists) {
                const parts = qn.parts.constItems();
                if (parts.len == 2) {
                    const qualifier = try self.nameKey(parts[0]);
                    if (!std.mem.eql(u8, qualifier, "pg_catalog") and
                        !self.knownSchema(qualifier))
                    {
                        try self.fail(qn.span, .unknown_schema, self.nameText(parts[0]), "schema does not exist: {s}", .{self.nameText(parts[0])});
                        continue;
                    }
                }
                const display = try self.qualifiedText(qn);
                try self.fail(qn.span, .constraint_violation, display, "{s} does not exist: {s}", .{ tsKindText(kind), display });
            }
            continue;
        };
        const cascade = drop.behavior == .cascade;
        if (!cascade and
            textSearchHasDependents(self, kind, ref.schema_key, ref.key))
        {
            const display = try self.qualifiedText(qn);
            try self.fail(qn.span, .constraint_violation, display, "cannot drop {s} because other objects depend on it: {s}", .{ tsKindText(kind), display });
        }
    }
    return true;
}

/// Validate a regconfig name in text form, as
/// a string literal coerced to regconfig or
/// the first argument of a text search
/// function resolves at prepare time.
pub fn checkRegconfigLiteral(
    self: anytype,
    span: ast.Span,
    text: []const u8,
) CheckError!void {
    var schema_key: []const u8 = self.default_schema_key;
    var key_text = text;
    if (std.mem.indexOfScalar(u8, text, '.')) |dot| {
        const qualifier = text[0..dot];
        key_text = text[dot + 1 ..];
        var buf: [128]u8 = undefined;
        if (qualifier.len > buf.len) return;
        const lowered = std.ascii.lowerString(&buf, qualifier);
        if (std.mem.eql(u8, lowered, "pg_catalog")) {
            schema_key = "pg_catalog";
        } else if (self.knownSchema(lowered)) {
            schema_key = self.relationSchemaKey(lowered);
        } else {
            try self.fail(span, .unknown_schema, qualifier, "schema does not exist: {s}", .{qualifier});
            return;
        }
    }
    var buf: [128]u8 = undefined;
    if (key_text.len > buf.len) {
        try self.fail(span, .constraint_violation, text, "text search configuration does not exist: {s}", .{text});
        return;
    }
    const key = std.ascii.lowerString(&buf, key_text);
    if (findTextSearch(self, .configuration, schema_key, key) != null) return;
    if ((schema_key.len == 0 or
        std.mem.eql(u8, schema_key, "pg_catalog")) and
        pg_catalog.containsName(&ts_configurations, key))
    {
        return;
    }
    try self.fail(span, .constraint_violation, text, "text search configuration does not exist: {s}", .{text});
}

// -- transforms ---------------------------------------

/// Catalog functions with one argument where
/// the argument or the return is internal:
/// the only catalog signatures a transform
/// clause can name.
const transform_catalog_functions = [_]CatalogHandler{
    .{ .name = "anyarray_recv", .args = &.{"internal"}, .returns = "anyarray" },
    .{ .name = "anycompatiblearray_recv", .args = &.{"internal"}, .returns = "anycompatiblearray" },
    .{ .name = "array_agg_array_serialize", .args = &.{"internal"}, .returns = "bytea" },
    .{ .name = "array_agg_serialize", .args = &.{"internal"}, .returns = "bytea" },
    .{ .name = "array_append_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "array_prepend_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "array_subscript_handler", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "array_subscript_handler_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "array_typanalyze", .args = &.{"internal"}, .returns = "bool" },
    .{ .name = "array_unnest_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "bernoulli", .args = &.{"internal"}, .returns = "tsm_handler" },
    .{ .name = "bool_alltrue", .args = &.{"internal"}, .returns = "bool" },
    .{ .name = "bool_anytrue", .args = &.{"internal"}, .returns = "bool" },
    .{ .name = "boolrecv", .args = &.{"internal"}, .returns = "bool" },
    .{ .name = "box_recv", .args = &.{"internal"}, .returns = "box" },
    .{ .name = "bpchar_sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "brin_bloom_opcinfo", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "brin_bloom_options", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "brin_bloom_summary_recv", .args = &.{"internal"}, .returns = "pg_brin_bloom_summary" },
    .{ .name = "brin_inclusion_opcinfo", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "brin_minmax_multi_opcinfo", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "brin_minmax_multi_options", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "brin_minmax_multi_summary_recv", .args = &.{"internal"}, .returns = "pg_brin_minmax_multi_summary" },
    .{ .name = "brin_minmax_opcinfo", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "brinhandler", .args = &.{"internal"}, .returns = "index_am_handler" },
    .{ .name = "btboolskipsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btbpchar_pattern_sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btcharskipsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btfloat4sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btfloat8sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "bthandler", .args = &.{"internal"}, .returns = "index_am_handler" },
    .{ .name = "btint2skipsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btint2sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btint4skipsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btint4sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btint8skipsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btint8sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btnamesortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btoid8skipsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btoid8sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btoidskipsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "btoidsortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "bttext_pattern_sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "bttextsortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "bytea_sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "bytea_string_agg_finalfn", .args = &.{"internal"}, .returns = "bytea" },
    .{ .name = "bytearecv", .args = &.{"internal"}, .returns = "bytea" },
    .{ .name = "cash_recv", .args = &.{"internal"}, .returns = "money" },
    .{ .name = "charrecv", .args = &.{"internal"}, .returns = "char" },
    .{ .name = "cidr_recv", .args = &.{"internal"}, .returns = "cidr" },
    .{ .name = "cidrecv", .args = &.{"internal"}, .returns = "cid" },
    .{ .name = "circle_recv", .args = &.{"internal"}, .returns = "circle" },
    .{ .name = "cstring_recv", .args = &.{"internal"}, .returns = "cstring" },
    .{ .name = "date_recv", .args = &.{"internal"}, .returns = "date" },
    .{ .name = "date_skipsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "date_sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "dispell_init", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "dsimple_init", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "dsnowball_init", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "dsynonym_init", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "elem_contained_by_range_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "float4recv", .args = &.{"internal"}, .returns = "float4" },
    .{ .name = "float8recv", .args = &.{"internal"}, .returns = "float8" },
    .{ .name = "generate_series_int4_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "generate_series_int8_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "generate_series_numeric_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "generate_series_timestamp_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "ginhandler", .args = &.{"internal"}, .returns = "index_am_handler" },
    .{ .name = "gist_circle_compress", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "gist_point_compress", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "gist_point_fetch", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "gist_point_sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "gist_poly_compress", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "gisthandler", .args = &.{"internal"}, .returns = "index_am_handler" },
    .{ .name = "gtsquery_compress", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "gtsvector_compress", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "gtsvector_decompress", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "gtsvector_options", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "hashhandler", .args = &.{"internal"}, .returns = "index_am_handler" },
    .{ .name = "hashvarlena", .args = &.{"internal"}, .returns = "int4" },
    .{ .name = "heap_tableam_handler", .args = &.{"internal"}, .returns = "table_am_handler" },
    .{ .name = "inet_gist_compress", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "inet_gist_fetch", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "inet_recv", .args = &.{"internal"}, .returns = "inet" },
    .{ .name = "int2recv", .args = &.{"internal"}, .returns = "int2" },
    .{ .name = "int2vectorrecv", .args = &.{"internal"}, .returns = "int2vector" },
    .{ .name = "int4recv", .args = &.{"internal"}, .returns = "int4" },
    .{ .name = "int8_avg_serialize", .args = &.{"internal"}, .returns = "bytea" },
    .{ .name = "int8inc_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "int8recv", .args = &.{"internal"}, .returns = "int8" },
    .{ .name = "internal_in", .args = &.{"cstring"}, .returns = "internal" },
    .{ .name = "internal_out", .args = &.{"internal"}, .returns = "cstring" },
    .{ .name = "interval_avg", .args = &.{"internal"}, .returns = "interval" },
    .{ .name = "interval_avg_serialize", .args = &.{"internal"}, .returns = "bytea" },
    .{ .name = "interval_sum", .args = &.{"internal"}, .returns = "interval" },
    .{ .name = "interval_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "json_agg_finalfn", .args = &.{"internal"}, .returns = "json" },
    .{ .name = "json_object_agg_finalfn", .args = &.{"internal"}, .returns = "json" },
    .{ .name = "json_recv", .args = &.{"internal"}, .returns = "json" },
    .{ .name = "jsonb_agg_finalfn", .args = &.{"internal"}, .returns = "jsonb" },
    .{ .name = "jsonb_object_agg_finalfn", .args = &.{"internal"}, .returns = "jsonb" },
    .{ .name = "jsonb_recv", .args = &.{"internal"}, .returns = "jsonb" },
    .{ .name = "jsonb_subscript_handler", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "jsonpath_recv", .args = &.{"internal"}, .returns = "jsonpath" },
    .{ .name = "line_recv", .args = &.{"internal"}, .returns = "line" },
    .{ .name = "lseg_recv", .args = &.{"internal"}, .returns = "lseg" },
    .{ .name = "macaddr8_recv", .args = &.{"internal"}, .returns = "macaddr8" },
    .{ .name = "macaddr_recv", .args = &.{"internal"}, .returns = "macaddr" },
    .{ .name = "macaddr_sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "multirange_gist_compress", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "multirange_typanalyze", .args = &.{"internal"}, .returns = "bool" },
    .{ .name = "namerecv", .args = &.{"internal"}, .returns = "name" },
    .{ .name = "network_sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "network_subset_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "numeric_avg", .args = &.{"internal"}, .returns = "numeric" },
    .{ .name = "numeric_avg_serialize", .args = &.{"internal"}, .returns = "bytea" },
    .{ .name = "numeric_poly_avg", .args = &.{"internal"}, .returns = "numeric" },
    .{ .name = "numeric_poly_serialize", .args = &.{"internal"}, .returns = "bytea" },
    .{ .name = "numeric_poly_stddev_pop", .args = &.{"internal"}, .returns = "numeric" },
    .{ .name = "numeric_poly_stddev_samp", .args = &.{"internal"}, .returns = "numeric" },
    .{ .name = "numeric_poly_sum", .args = &.{"internal"}, .returns = "numeric" },
    .{ .name = "numeric_poly_var_pop", .args = &.{"internal"}, .returns = "numeric" },
    .{ .name = "numeric_poly_var_samp", .args = &.{"internal"}, .returns = "numeric" },
    .{ .name = "numeric_serialize", .args = &.{"internal"}, .returns = "bytea" },
    .{ .name = "numeric_sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "numeric_stddev_pop", .args = &.{"internal"}, .returns = "numeric" },
    .{ .name = "numeric_stddev_samp", .args = &.{"internal"}, .returns = "numeric" },
    .{ .name = "numeric_sum", .args = &.{"internal"}, .returns = "numeric" },
    .{ .name = "numeric_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "numeric_var_pop", .args = &.{"internal"}, .returns = "numeric" },
    .{ .name = "numeric_var_samp", .args = &.{"internal"}, .returns = "numeric" },
    .{ .name = "oid8recv", .args = &.{"internal"}, .returns = "oid8" },
    .{ .name = "oidrecv", .args = &.{"internal"}, .returns = "oid" },
    .{ .name = "oidvectorrecv", .args = &.{"internal"}, .returns = "oidvector" },
    .{ .name = "path_recv", .args = &.{"internal"}, .returns = "path" },
    .{ .name = "pg_ddl_command_recv", .args = &.{"internal"}, .returns = "pg_ddl_command" },
    .{ .name = "pg_dependencies_recv", .args = &.{"internal"}, .returns = "pg_dependencies" },
    .{ .name = "pg_lsn_recv", .args = &.{"internal"}, .returns = "pg_lsn" },
    .{ .name = "pg_mcv_list_recv", .args = &.{"internal"}, .returns = "pg_mcv_list" },
    .{ .name = "pg_ndistinct_recv", .args = &.{"internal"}, .returns = "pg_ndistinct" },
    .{ .name = "pg_node_tree_recv", .args = &.{"internal"}, .returns = "pg_node_tree" },
    .{ .name = "pg_snapshot_recv", .args = &.{"internal"}, .returns = "pg_snapshot" },
    .{ .name = "plpgsql_inline_handler", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "point_recv", .args = &.{"internal"}, .returns = "point" },
    .{ .name = "poly_recv", .args = &.{"internal"}, .returns = "polygon" },
    .{ .name = "prsd_end", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "prsd_lextype", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "range_contains_elem_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "range_sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "range_typanalyze", .args = &.{"internal"}, .returns = "bool" },
    .{ .name = "raw_array_subscript_handler", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "regclassrecv", .args = &.{"internal"}, .returns = "regclass" },
    .{ .name = "regcollationrecv", .args = &.{"internal"}, .returns = "regcollation" },
    .{ .name = "regconfigrecv", .args = &.{"internal"}, .returns = "regconfig" },
    .{ .name = "regdatabaserecv", .args = &.{"internal"}, .returns = "regdatabase" },
    .{ .name = "regdictionaryrecv", .args = &.{"internal"}, .returns = "regdictionary" },
    .{ .name = "regnamespacerecv", .args = &.{"internal"}, .returns = "regnamespace" },
    .{ .name = "regoperatorrecv", .args = &.{"internal"}, .returns = "regoperator" },
    .{ .name = "regoperrecv", .args = &.{"internal"}, .returns = "regoper" },
    .{ .name = "regprocedurerecv", .args = &.{"internal"}, .returns = "regprocedure" },
    .{ .name = "regprocrecv", .args = &.{"internal"}, .returns = "regproc" },
    .{ .name = "regrolerecv", .args = &.{"internal"}, .returns = "regrole" },
    .{ .name = "regtyperecv", .args = &.{"internal"}, .returns = "regtype" },
    .{ .name = "spghandler", .args = &.{"internal"}, .returns = "index_am_handler" },
    .{ .name = "string_agg_finalfn", .args = &.{"internal"}, .returns = "text" },
    .{ .name = "string_agg_serialize", .args = &.{"internal"}, .returns = "bytea" },
    .{ .name = "system", .args = &.{"internal"}, .returns = "tsm_handler" },
    .{ .name = "text_starts_with_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "texticlike_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "texticregexeq_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "textlike_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "textrecv", .args = &.{"internal"}, .returns = "text" },
    .{ .name = "textregexeq_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "thesaurus_init", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "tidrecv", .args = &.{"internal"}, .returns = "tid" },
    .{ .name = "time_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "timestamp_skipsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "timestamp_sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "timestamp_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "ts_typanalyze", .args = &.{"internal"}, .returns = "bool" },
    .{ .name = "tsqueryrecv", .args = &.{"internal"}, .returns = "tsquery" },
    .{ .name = "tsvectorrecv", .args = &.{"internal"}, .returns = "tsvector" },
    .{ .name = "txid_snapshot_recv", .args = &.{"internal"}, .returns = "txid_snapshot" },
    .{ .name = "unknownrecv", .args = &.{"internal"}, .returns = "unknown" },
    .{ .name = "uuid_recv", .args = &.{"internal"}, .returns = "uuid" },
    .{ .name = "uuid_skipsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "uuid_sortsupport", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "varbit_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "varchar_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "void_recv", .args = &.{"internal"}, .returns = "void" },
    .{ .name = "window_cume_dist_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "window_dense_rank_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "window_ntile_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "window_percent_rank_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "window_rank_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "window_row_number_support", .args = &.{"internal"}, .returns = "internal" },
    .{ .name = "xid8recv", .args = &.{"internal"}, .returns = "xid8" },
    .{ .name = "xidrecv", .args = &.{"internal"}, .returns = "xid" },
    .{ .name = "xml_recv", .args = &.{"internal"}, .returns = "xml" },
};

/// Validate one transform function clause: the
/// function must exist with the signature
/// PostgreSQL looks up. A catalog function
/// resolves through the catalog function
/// table; a modeled function through its
/// declared signature.
fn checkTransformFunction(
    self: anytype,
    sig: ast.Grant.FunctionSignature,
    arg_id: []const u8,
    return_id: []const u8,
) CheckError!void {
    const parts = sig.name.parts.constItems();
    const display = try self.qualifiedText(sig.name);
    if (sig.args) |args| {
        if (args.len != 1) {
            try self.fail(sig.name.span, .unknown_function, display, "function does not exist: {s}", .{display});
            return;
        }
        const given = (try self.typeNameInfo(args.constItems()[0], .cast)).type_id;
        if (!std.mem.eql(u8, given, arg_id)) {
            try self.fail(sig.name.span, .unknown_function, display, "function does not exist: {s}", .{display});
            return;
        }
    }
    const key = try self.nameKey(parts[parts.len - 1]);
    const catalog_qualified = parts.len == 1 or
        std.mem.eql(u8, try self.nameKey(parts[0]), "pg_catalog");
    for (self.functions) |*function| {
        if (!std.mem.eql(u8, function.key, key)) continue;
        if (parts.len == 2) {
            const qualifier = try self.nameKey(parts[0]);
            const wanted = if (std.mem.eql(u8, qualifier, self.dialect.main_schema))
                ""
            else
                qualifier;
            if (!std.mem.eql(u8, function.schema_key, wanted)) continue;
        }
        var params: SmallVector(model.FunctionParam, 2) = .{};
        for (function.params) |param| {
            if (param.mode != .out) try params.append(self.alloc, param);
        }
        if (params.len != 1) continue;
        if (!declaredIs(params.constItems()[0].type_id, arg_id)) continue;
        if (!declaredIs(function.return_declared, return_id) and
            !declaredIs(function.return_type_id, return_id))
        {
            try self.fail(sig.name.span, .constraint_violation, display, "transform function must return type {s}: {s}", .{ return_id, display });
            return;
        }
        return;
    }
    if (catalog_qualified) {
        for (transform_catalog_functions) |function| {
            if (!std.mem.eql(u8, function.name, key)) continue;
            if (std.mem.eql(u8, function.args[0], arg_id) and
                std.mem.eql(u8, function.returns, return_id))
            {
                return;
            }
            try self.fail(sig.name.span, .constraint_violation, display, "transform function must return type {s}: {s}", .{ return_id, display });
            return;
        }
        if (pg_catalog.lookupFunctions(key).len > 0) {
            try self.fail(sig.name.span, .constraint_violation, display, "transform function must return type {s}: {s}", .{ return_id, display });
            return;
        }
    }
    try self.fail(sig.name.span, .unknown_function, display, "function does not exist: {s}", .{display});
}

/// Validate CREATE TRANSFORM and return its
/// record.
pub fn checkCreateTransform(
    self: anytype,
    stmt: *const ast.CreateTransform,
) CheckError!?model.Transform {
    const type_id = (try self.typeNameInfo(stmt.type_name, .cast)).type_id;
    const language_key = try self.nameKey(stmt.language);
    if (!self.languageKnown(language_key)) {
        try self.fail(stmt.language.span, .constraint_violation, self.nameText(stmt.language), "language does not exist: {s}", .{self.nameText(stmt.language)});
        return null;
    }
    for (self.transforms) |existing| {
        if (std.mem.eql(u8, existing.type_id, type_id) and
            std.mem.eql(u8, existing.language_key, language_key) and
            !stmt.or_replace)
        {
            try self.fail(stmt.span, .duplicate_object, type_id, "transform already exists for type {s} language {s}", .{ type_id, language_key });
            return null;
        }
    }
    if (stmt.from_function) |sig| {
        try checkTransformFunction(self, sig, type_id, "internal");
    }
    if (stmt.to_function) |sig| {
        try checkTransformFunction(self, sig, "internal", type_id);
    }
    return .{ .type_id = type_id, .language_key = language_key };
}

/// Validate DROP TRANSFORM.
pub fn checkDropTransform(
    self: anytype,
    drop: *const ast.Drop,
) CheckError!void {
    const transform = drop.transform orelse return;
    if (drop.if_exists) {
        // PostgreSQL admits an unknown type or
        // language under IF EXISTS.
        return;
    }
    const type_id = (try self.typeNameInfo(transform.type_name, .cast)).type_id;
    const language_key = try self.nameKey(transform.language);
    if (!self.languageKnown(language_key)) {
        try self.fail(transform.language.span, .constraint_violation, self.nameText(transform.language), "language does not exist: {s}", .{self.nameText(transform.language)});
        return;
    }
    for (self.transforms) |existing| {
        if (std.mem.eql(u8, existing.type_id, type_id) and
            std.mem.eql(u8, existing.language_key, language_key))
        {
            return;
        }
    }
    try self.fail(drop.span, .constraint_violation, type_id, "transform does not exist for type {s} language {s}", .{ type_id, language_key });
}
