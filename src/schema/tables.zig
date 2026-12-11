//! Table-expression binding: turning FROM items
//! into scope bindings, alias columns, and join
//! column merging.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const check = @import("check.zig");
const className = check.className;
const findBinding = check.findBinding;
const findCte = check.findCte;
const bindingCol = check.bindingCol;

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const Table = model.Table;
const ResultColumn = model.ResultColumn;
const Expr = ast.Expr;
const Query = ast.Query;
const Name = ast.Name;

const joinClasses = check.joinClasses;
const parseOrdinal = check.parseOrdinal;
const ColInfo = check.ColInfo;
const Binding = check.Binding;
const Scope = check.Scope;
const Resolved = check.Resolved;
const ExprInfo = check.ExprInfo;
const AliasMode = check.AliasMode;
const ExprCtx = check.ExprCtx;
const AliasEntry = check.AliasEntry;
const GroupCtx = check.GroupCtx;
const QueryOutcome = check.QueryOutcome;
const CheckError = check.CheckError;

pub fn applyAliasCols(self: anytype, cols: []const ColInfo, alias: ast.TableAlias) CheckError![]const ColInfo {
    if (alias.columns.len == 0) return cols;
    if (alias.columns.len > cols.len) {
        try self.fail(alias.span, .arity_mismatch, self.nameText(alias.name), "alias column list has {d} names for {d} columns", .{ alias.columns.len, cols.len });
    }
    var out: SmallVector(ColInfo, 8) = .{};
    for (cols, 0..) |c, i| {
        var renamed = c;
        if (i < alias.columns.len) {
            const col_name = alias.columns.constItems()[i];
            renamed.name = self.nameText(col_name);
            renamed.key = try self.nameKey(col_name);
        }
        try out.append(self.alloc, renamed);
    }
    return self.finish(ColInfo, 8, &out);
}

pub fn bindingFromCols(self: anytype, cols: []const ColInfo, alias: ?ast.TableAlias, base_key: []const u8, base_display: []const u8, table: ?*const Table) CheckError!Binding {
    var finished = cols;
    var key = base_key;
    var display = base_display;
    if (alias) |a| {
        key = try self.nameKey(a.name);
        display = self.nameText(a.name);
        if (table != null and table.?.virtual and cols.len == 0 and a.columns.len > 0) {
            // The module-defined columns are unmodeled, so
            // an alias column list names them directly
            // instead of renaming modeled columns.
            var named: SmallVector(ColInfo, 8) = .{};
            for (a.columns.constItems()) |col_name| {
                try named.append(self.alloc, .{
                    .name = self.nameText(col_name),
                    .key = try self.nameKey(col_name),
                    .class = .any,
                    .nullable = true,
                });
            }
            finished = try self.finish(ColInfo, 8, &named);
        } else {
            finished = try self.applyAliasCols(cols, a);
        }
    }
    var binding = self.makeBinding(key, display, finished, table);
    if (alias) |a| binding.name_span = a.name.span;
    return binding;
}

pub fn colsFromResult(self: anytype, cols: []const ResultColumn) CheckError![]const ColInfo {
    var col_infos: SmallVector(ColInfo, 8) = .{};
    for (cols) |rc| {
        try col_infos.append(self.alloc, .{
            .name = rc.name,
            .key = try self.rawKey(rc.name),
            .class = rc.class,
            .nullable = rc.nullable,
        });
    }
    return self.finish(ColInfo, 8, &col_infos);
}

/// Bind a table-valued function call. SQLite prepares
/// only its registered table-valued functions: the
/// JSON table functions and the pragma table-valued
/// functions. Any other name in table position -
/// including scalar built-ins - is "no such table".
/// Bind an eponymous table-valued function named
/// without parentheses (pragma table-valued
/// functions and the JSON table functions accept
/// this form in SQLite). Returns false when the name
/// is not a table-valued function.
pub fn bindEponymousTvf(self: anytype, name_key: []const u8, qn: ast.QualifiedName, alias: ?ast.TableAlias, span: Span, scope: *Scope) CheckError!bool {
    if (self.dialect.strict_types) return false;
    const is_json = std.mem.eql(u8, name_key, "json_each") or std.mem.eql(u8, name_key, "json_tree");
    const is_pragma = std.mem.startsWith(u8, name_key, "pragma_");
    if (!is_json and !is_pragma) return false;
    // Reuse the call path with a synthetic zero-arg
    // call shape via the modeled-column tables.
    const display = try self.qualifiedText(qn);
    const name_text = self.nameText(qn.parts.constItems()[qn.parts.len - 1]);
    if (is_json) {
        try self.recordResolution(qn.span, .function, .resolved, name_text, "", 0);
        const json_cols = [_]struct { name: []const u8, class: model.TypeClass, aux: bool }{
            .{ .name = "key", .class = .any, .aux = false },
            .{ .name = "value", .class = .any, .aux = false },
            .{ .name = "type", .class = .text, .aux = false },
            .{ .name = "atom", .class = .any, .aux = false },
            .{ .name = "id", .class = .integer, .aux = false },
            .{ .name = "parent", .class = .integer, .aux = false },
            .{ .name = "fullkey", .class = .text, .aux = false },
            .{ .name = "path", .class = .text, .aux = false },
            .{ .name = "json", .class = .any, .aux = true },
            .{ .name = "root", .class = .text, .aux = true },
        };
        var cols: SmallVector(ColInfo, 8) = .{};
        for (json_cols) |c| {
            try cols.append(self.alloc, .{
                .name = c.name,
                .key = try self.rawKey(c.name),
                .class = c.class,
                .nullable = true,
                .aux = c.aux,
            });
        }
        const finished = try self.finish(ColInfo, 8, &cols);
        try scope.bindings.append(self.alloc, try self.bindingFromCols(finished, alias, "", "", null));
        return true;
    }
    // Pragma names: modeled and known-unmodeled sets
    // live in bindTableFunction; a zero-argument call
    // is always within arity, so delegate by checking
    // the name against the known pragma list here.
    const pragma_name = name_key["pragma_".len..];
    const known = isKnownPragma(pragma_name);
    if (!known) return false;
    try self.recordResolution(qn.span, .function, .resolved, name_text, "", 0);
    _ = display;
    if (pragmaTvCols(pragma_name)) |modeled| {
        var cols: SmallVector(ColInfo, 8) = .{};
        for (modeled) |c| {
            try cols.append(self.alloc, .{
                .name = c.name,
                .key = try self.rawKey(c.name),
                .class = c.class,
                .nullable = true,
            });
        }
        const finished = try self.finish(ColInfo, 8, &cols);
        try scope.bindings.append(self.alloc, try self.bindingFromCols(finished, alias, "", "", null));
    } else {
        var binding = self.makeBinding("", "", &.{}, null);
        binding.unknown_columns = true;
        if (alias) |a| {
            binding.key = try self.nameKey(a.name);
            binding.display = self.nameText(a.name);
        }
        try self.noteUnchecked(span, "table function columns");
        try scope.bindings.append(self.alloc, binding);
    }
    return true;
}

const TvCol = struct { name: []const u8, class: model.TypeClass };

fn pragmaTvCols(pragma_name: []const u8) ?[]const TvCol {
    const table = [_]struct { name: []const u8, cols: []const TvCol }{
        .{ .name = "table_info", .cols = &.{ .{ .name = "cid", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "type", .class = .text }, .{ .name = "notnull", .class = .integer }, .{ .name = "dflt_value", .class = .any }, .{ .name = "pk", .class = .integer } } },
        .{ .name = "table_xinfo", .cols = &.{ .{ .name = "cid", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "type", .class = .text }, .{ .name = "notnull", .class = .integer }, .{ .name = "dflt_value", .class = .any }, .{ .name = "pk", .class = .integer }, .{ .name = "hidden", .class = .integer } } },
        .{ .name = "table_list", .cols = &.{ .{ .name = "schema", .class = .text }, .{ .name = "name", .class = .text }, .{ .name = "type", .class = .text }, .{ .name = "ncol", .class = .integer }, .{ .name = "wr", .class = .integer }, .{ .name = "strict", .class = .integer } } },
        .{ .name = "index_list", .cols = &.{ .{ .name = "seq", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "unique", .class = .integer }, .{ .name = "origin", .class = .text }, .{ .name = "partial", .class = .integer } } },
        .{ .name = "index_info", .cols = &.{ .{ .name = "seqno", .class = .integer }, .{ .name = "cid", .class = .integer }, .{ .name = "name", .class = .text } } },
        .{ .name = "index_xinfo", .cols = &.{ .{ .name = "seqno", .class = .integer }, .{ .name = "cid", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "desc", .class = .integer }, .{ .name = "coll", .class = .text }, .{ .name = "key", .class = .integer } } },
        .{ .name = "foreign_key_list", .cols = &.{ .{ .name = "id", .class = .integer }, .{ .name = "seq", .class = .integer }, .{ .name = "table", .class = .text }, .{ .name = "from", .class = .text }, .{ .name = "to", .class = .text }, .{ .name = "on_update", .class = .text }, .{ .name = "on_delete", .class = .text }, .{ .name = "match", .class = .text } } },
        .{ .name = "foreign_key_check", .cols = &.{ .{ .name = "table", .class = .text }, .{ .name = "rowid", .class = .integer }, .{ .name = "parent", .class = .text }, .{ .name = "fkid", .class = .integer } } },
        .{ .name = "database_list", .cols = &.{ .{ .name = "seq", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "file", .class = .text } } },
        .{ .name = "function_list", .cols = &.{ .{ .name = "name", .class = .text }, .{ .name = "builtin", .class = .integer }, .{ .name = "type", .class = .text }, .{ .name = "enc", .class = .text }, .{ .name = "narg", .class = .integer }, .{ .name = "flags", .class = .integer } } },
        .{ .name = "module_list", .cols = &.{.{ .name = "name", .class = .text }} },
        .{ .name = "collation_list", .cols = &.{ .{ .name = "seq", .class = .integer }, .{ .name = "name", .class = .text } } },
        .{ .name = "pragma_list", .cols = &.{.{ .name = "name", .class = .text }} },
        .{ .name = "compile_options", .cols = &.{.{ .name = "compile_options", .class = .text }} },
        .{ .name = "integrity_check", .cols = &.{.{ .name = "integrity_check", .class = .text }} },
        .{ .name = "quick_check", .cols = &.{.{ .name = "quick_check", .class = .text }} },
        .{ .name = "user_version", .cols = &.{.{ .name = "user_version", .class = .integer }} },
        .{ .name = "application_id", .cols = &.{.{ .name = "application_id", .class = .integer }} },
        .{ .name = "schema_version", .cols = &.{.{ .name = "schema_version", .class = .integer }} },
        .{ .name = "data_version", .cols = &.{.{ .name = "data_version", .class = .integer }} },
        .{ .name = "freelist_count", .cols = &.{.{ .name = "freelist_count", .class = .integer }} },
        .{ .name = "page_count", .cols = &.{.{ .name = "page_count", .class = .integer }} },
        .{ .name = "max_page_count", .cols = &.{.{ .name = "max_page_count", .class = .integer }} },
        .{ .name = "page_size", .cols = &.{.{ .name = "page_size", .class = .integer }} },
        .{ .name = "cache_size", .cols = &.{.{ .name = "cache_size", .class = .integer }} },
        .{ .name = "mmap_size", .cols = &.{.{ .name = "mmap_size", .class = .integer }} },
        .{ .name = "journal_size_limit", .cols = &.{.{ .name = "journal_size_limit", .class = .integer }} },
        .{ .name = "wal_autocheckpoint", .cols = &.{.{ .name = "wal_autocheckpoint", .class = .integer }} },
        .{ .name = "synchronous", .cols = &.{.{ .name = "synchronous", .class = .integer }} },
        .{ .name = "temp_store", .cols = &.{.{ .name = "temp_store", .class = .integer }} },
        .{ .name = "auto_vacuum", .cols = &.{.{ .name = "auto_vacuum", .class = .integer }} },
        .{ .name = "foreign_keys", .cols = &.{.{ .name = "foreign_keys", .class = .integer }} },
        .{ .name = "recursive_triggers", .cols = &.{.{ .name = "recursive_triggers", .class = .integer }} },
        .{ .name = "trusted_schema", .cols = &.{.{ .name = "trusted_schema", .class = .integer }} },
        .{ .name = "secure_delete", .cols = &.{.{ .name = "secure_delete", .class = .integer }} },
        .{ .name = "query_only", .cols = &.{.{ .name = "query_only", .class = .integer }} },
        .{ .name = "defer_foreign_keys", .cols = &.{.{ .name = "defer_foreign_keys", .class = .integer }} },
        .{ .name = "ignore_check_constraints", .cols = &.{.{ .name = "ignore_check_constraints", .class = .integer }} },
        .{ .name = "reverse_unordered_selects", .cols = &.{.{ .name = "reverse_unordered_selects", .class = .integer }} },
        .{ .name = "automatic_index", .cols = &.{.{ .name = "automatic_index", .class = .integer }} },
        .{ .name = "case_sensitive_like", .cols = &.{.{ .name = "case_sensitive_like", .class = .integer }} },
        .{ .name = "count_changes", .cols = &.{.{ .name = "count_changes", .class = .integer }} },
        .{ .name = "full_column_names", .cols = &.{.{ .name = "full_column_names", .class = .integer }} },
        .{ .name = "short_column_names", .cols = &.{.{ .name = "short_column_names", .class = .integer }} },
        .{ .name = "legacy_alter_table", .cols = &.{.{ .name = "legacy_alter_table", .class = .integer }} },
        .{ .name = "legacy_file_format", .cols = &.{.{ .name = "legacy_file_format", .class = .integer }} },
        .{ .name = "read_uncommitted", .cols = &.{.{ .name = "read_uncommitted", .class = .integer }} },
        .{ .name = "writable_schema", .cols = &.{.{ .name = "writable_schema", .class = .integer }} },
        .{ .name = "cell_size_check", .cols = &.{.{ .name = "cell_size_check", .class = .integer }} },
        .{ .name = "checkpoint_fullsync", .cols = &.{.{ .name = "checkpoint_fullsync", .class = .integer }} },
        .{ .name = "fullfsync", .cols = &.{.{ .name = "fullfsync", .class = .integer }} },
        .{ .name = "cache_spill", .cols = &.{.{ .name = "cache_spill", .class = .integer }} },
        .{ .name = "busy_timeout", .cols = &.{.{ .name = "busy_timeout", .class = .integer }} },
        .{ .name = "threads", .cols = &.{.{ .name = "threads", .class = .integer }} },
        .{ .name = "hard_heap_limit", .cols = &.{.{ .name = "hard_heap_limit", .class = .integer }} },
        .{ .name = "soft_heap_limit", .cols = &.{.{ .name = "soft_heap_limit", .class = .integer }} },
        .{ .name = "analysis_limit", .cols = &.{.{ .name = "analysis_limit", .class = .integer }} },
        .{ .name = "max_recursive", .cols = &.{.{ .name = "max_recursive", .class = .integer }} },
        .{ .name = "incremental_vacuum", .cols = &.{.{ .name = "incremental_vacuum", .class = .integer }} },
        .{ .name = "optimize", .cols = &.{.{ .name = "optimize", .class = .integer }} },
        .{ .name = "shrink_memory", .cols = &.{.{ .name = "shrink_memory", .class = .integer }} },
        .{ .name = "wal_checkpoint", .cols = &.{.{ .name = "wal_checkpoint", .class = .integer }} },
        .{ .name = "encoding", .cols = &.{.{ .name = "encoding", .class = .text }} },
        .{ .name = "journal_mode", .cols = &.{.{ .name = "journal_mode", .class = .text }} },
        .{ .name = "locking_mode", .cols = &.{.{ .name = "locking_mode", .class = .text }} },
    };
    for (table) |entry| {
        if (std.mem.eql(u8, pragma_name, entry.name)) return entry.cols;
    }
    return null;
}

fn isKnownPragma(pragma_name: []const u8) bool {
    if (pragmaTvCols(pragma_name) != null) return true;
    const known_pragmas = [_][]const u8{
        "analysis_limit",           "application_id",            "auto_vacuum",          "automatic_index",
        "busy_timeout",             "cache_size",                "cache_spill",          "case_sensitive_like",
        "cell_size_check",          "checkpoint_fullsync",       "count_changes",        "data_store_directory",
        "data_version",             "defer_foreign_keys",        "encoding",             "foreign_keys",
        "freelist_count",           "full_column_names",         "fullfsync",            "hard_heap_limit",
        "ignore_check_constraints", "incremental_vacuum",        "journal_mode",         "journal_size_limit",
        "legacy_alter_table",       "legacy_file_format",        "locking_mode",         "max_page_count",
        "max_recursive",            "mmap_size",                 "optimize",             "page_count",
        "page_size",                "parser_trace",              "query_only",           "read_uncommitted",
        "recursive_triggers",       "reverse_unordered_selects", "schema_version",       "secure_delete",
        "short_column_names",       "shrink_memory",             "soft_heap_limit",      "stats",
        "synchronous",              "temp_store",                "temp_store_directory", "threads",
        "trusted_schema",           "user_version",              "vdbe_trace",           "wal_autocheckpoint",
        "wal_checkpoint",           "wal_index",                 "writable_schema",
    };
    for (known_pragmas) |kp| {
        if (std.mem.eql(u8, pragma_name, kp)) return true;
    }
    return false;
}

pub fn bindTableFunction(self: anytype, table_expr: *const ast.TableExpr, call: *const ast.FunctionCall, alias: ?ast.TableAlias, scope: *Scope) CheckError!void {
    const parts = call.name.parts.constItems();
    const display = try self.qualifiedText(call.name);
    const name_key = try self.nameKey(parts[parts.len - 1]);
    const name_text = self.nameText(parts[parts.len - 1]);

    // Arguments are ordinary expressions; lateral
    // references to preceding bindings are permitted.
    for (call.args.constItems()) |arg| {
        const e = switch (arg) {
            .expr => |x| x,
            .named => |n| n.value,
        };
        _ = try self.checkExpr(e, scope, .{ .allow_agg = false, .allow_window = false });
    }

    if (self.dialect.strict_types) {
        // Strict dialects model table functions
        // loosely: columns are unknown unless an alias
        // column list names them.
        try self.recordResolution(call.name.span, .function, .unchecked, "", "", 0);
        var binding = self.makeBinding("", "", &.{}, null);
        binding.unknown_columns = true;
        if (alias) |a| {
            binding.key = try self.nameKey(a.name);
            binding.display = self.nameText(a.name);
            if (a.columns.len > 0) {
                var cols: SmallVector(ColInfo, 8) = .{};
                for (a.columns.constItems()) |col| {
                    try cols.append(self.alloc, .{
                        .name = self.nameText(col),
                        .key = try self.nameKey(col),
                        .class = .any,
                        .nullable = true,
                    });
                }
                binding.cols = try self.finish(ColInfo, 8, &cols);
                binding.unknown_columns = false;
            }
        }
        if (binding.unknown_columns) {
            try self.noteUnchecked(table_expr.span, "table function columns");
        }
        try scope.bindings.append(self.alloc, binding);
        return;
    }

    const TvCols = struct { name: []const u8, class: model.TypeClass };
    const json_cols = [_]TvCols{
        .{ .name = "key", .class = .any },
        .{ .name = "value", .class = .any },
        .{ .name = "type", .class = .text },
        .{ .name = "atom", .class = .any },
        .{ .name = "id", .class = .integer },
        .{ .name = "parent", .class = .integer },
        .{ .name = "fullkey", .class = .text },
        .{ .name = "path", .class = .text },
    };
    const PragmaTv = struct { name: []const u8, cols: []const TvCols, max_args: usize = 2 };
    const pragma_tvs = [_]PragmaTv{
        .{ .name = "table_info", .cols = &.{ .{ .name = "cid", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "type", .class = .text }, .{ .name = "notnull", .class = .integer }, .{ .name = "dflt_value", .class = .any }, .{ .name = "pk", .class = .integer } } },
        .{ .name = "table_xinfo", .cols = &.{ .{ .name = "cid", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "type", .class = .text }, .{ .name = "notnull", .class = .integer }, .{ .name = "dflt_value", .class = .any }, .{ .name = "pk", .class = .integer }, .{ .name = "hidden", .class = .integer } } },
        .{ .name = "index_list", .cols = &.{ .{ .name = "seq", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "unique", .class = .integer }, .{ .name = "origin", .class = .text }, .{ .name = "partial", .class = .integer } } },
        .{ .name = "index_info", .cols = &.{ .{ .name = "seqno", .class = .integer }, .{ .name = "cid", .class = .integer }, .{ .name = "name", .class = .text } } },
        .{ .name = "index_xinfo", .cols = &.{ .{ .name = "seqno", .class = .integer }, .{ .name = "cid", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "desc", .class = .integer }, .{ .name = "coll", .class = .text }, .{ .name = "key", .class = .integer } } },
        .{ .name = "foreign_key_list", .cols = &.{ .{ .name = "id", .class = .integer }, .{ .name = "seq", .class = .integer }, .{ .name = "table", .class = .text }, .{ .name = "from", .class = .text }, .{ .name = "to", .class = .text }, .{ .name = "on_update", .class = .text }, .{ .name = "on_delete", .class = .text }, .{ .name = "match", .class = .text } } },
        .{ .name = "foreign_key_check", .cols = &.{ .{ .name = "table", .class = .text }, .{ .name = "rowid", .class = .integer }, .{ .name = "parent", .class = .text }, .{ .name = "fkid", .class = .integer } } },
        .{ .name = "database_list", .max_args = 0, .cols = &.{ .{ .name = "seq", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "file", .class = .text } } },
        .{ .name = "function_list", .max_args = 0, .cols = &.{ .{ .name = "name", .class = .text }, .{ .name = "builtin", .class = .integer }, .{ .name = "type", .class = .text }, .{ .name = "enc", .class = .text }, .{ .name = "narg", .class = .integer }, .{ .name = "flags", .class = .integer } } },
        .{ .name = "module_list", .max_args = 0, .cols = &.{.{ .name = "name", .class = .text }} },
        .{ .name = "collation_list", .max_args = 0, .cols = &.{ .{ .name = "seq", .class = .integer }, .{ .name = "name", .class = .text } } },
        .{ .name = "pragma_list", .max_args = 0, .cols = &.{.{ .name = "name", .class = .text }} },
        .{ .name = "compile_options", .max_args = 0, .cols = &.{.{ .name = "compile_options", .class = .text }} },
        .{ .name = "integrity_check", .max_args = 1, .cols = &.{.{ .name = "integrity_check", .class = .text }} },
        .{ .name = "quick_check", .max_args = 1, .cols = &.{.{ .name = "quick_check", .class = .text }} },
        .{ .name = "table_list", .max_args = 1, .cols = &.{ .{ .name = "schema", .class = .text }, .{ .name = "name", .class = .text }, .{ .name = "type", .class = .text }, .{ .name = "ncol", .class = .integer }, .{ .name = "wr", .class = .integer }, .{ .name = "strict", .class = .integer } } },
        .{ .name = "user_version", .max_args = 1, .cols = &.{.{ .name = "user_version", .class = .integer }} },
        .{ .name = "application_id", .max_args = 1, .cols = &.{.{ .name = "application_id", .class = .integer }} },
        .{ .name = "schema_version", .max_args = 1, .cols = &.{.{ .name = "schema_version", .class = .integer }} },
        .{ .name = "data_version", .max_args = 1, .cols = &.{.{ .name = "data_version", .class = .integer }} },
        .{ .name = "freelist_count", .max_args = 1, .cols = &.{.{ .name = "freelist_count", .class = .integer }} },
        .{ .name = "page_count", .max_args = 1, .cols = &.{.{ .name = "page_count", .class = .integer }} },
        .{ .name = "max_page_count", .max_args = 1, .cols = &.{.{ .name = "max_page_count", .class = .integer }} },
        .{ .name = "page_size", .max_args = 1, .cols = &.{.{ .name = "page_size", .class = .integer }} },
        .{ .name = "cache_size", .max_args = 1, .cols = &.{.{ .name = "cache_size", .class = .integer }} },
        .{ .name = "mmap_size", .max_args = 1, .cols = &.{.{ .name = "mmap_size", .class = .integer }} },
        .{ .name = "journal_size_limit", .max_args = 1, .cols = &.{.{ .name = "journal_size_limit", .class = .integer }} },
        .{ .name = "wal_autocheckpoint", .max_args = 1, .cols = &.{.{ .name = "wal_autocheckpoint", .class = .integer }} },
        .{ .name = "synchronous", .max_args = 1, .cols = &.{.{ .name = "synchronous", .class = .integer }} },
        .{ .name = "temp_store", .max_args = 1, .cols = &.{.{ .name = "temp_store", .class = .integer }} },
        .{ .name = "auto_vacuum", .max_args = 1, .cols = &.{.{ .name = "auto_vacuum", .class = .integer }} },
        .{ .name = "foreign_keys", .max_args = 1, .cols = &.{.{ .name = "foreign_keys", .class = .integer }} },
        .{ .name = "recursive_triggers", .max_args = 1, .cols = &.{.{ .name = "recursive_triggers", .class = .integer }} },
        .{ .name = "trusted_schema", .max_args = 1, .cols = &.{.{ .name = "trusted_schema", .class = .integer }} },
        .{ .name = "secure_delete", .max_args = 1, .cols = &.{.{ .name = "secure_delete", .class = .integer }} },
        .{ .name = "query_only", .max_args = 1, .cols = &.{.{ .name = "query_only", .class = .integer }} },
        .{ .name = "defer_foreign_keys", .max_args = 1, .cols = &.{.{ .name = "defer_foreign_keys", .class = .integer }} },
        .{ .name = "ignore_check_constraints", .max_args = 1, .cols = &.{.{ .name = "ignore_check_constraints", .class = .integer }} },
        .{ .name = "reverse_unordered_selects", .max_args = 1, .cols = &.{.{ .name = "reverse_unordered_selects", .class = .integer }} },
        .{ .name = "automatic_index", .max_args = 1, .cols = &.{.{ .name = "automatic_index", .class = .integer }} },
        .{ .name = "case_sensitive_like", .max_args = 1, .cols = &.{.{ .name = "case_sensitive_like", .class = .integer }} },
        .{ .name = "count_changes", .max_args = 1, .cols = &.{.{ .name = "count_changes", .class = .integer }} },
        .{ .name = "full_column_names", .max_args = 1, .cols = &.{.{ .name = "full_column_names", .class = .integer }} },
        .{ .name = "short_column_names", .max_args = 1, .cols = &.{.{ .name = "short_column_names", .class = .integer }} },
        .{ .name = "legacy_alter_table", .max_args = 1, .cols = &.{.{ .name = "legacy_alter_table", .class = .integer }} },
        .{ .name = "legacy_file_format", .max_args = 1, .cols = &.{.{ .name = "legacy_file_format", .class = .integer }} },
        .{ .name = "read_uncommitted", .max_args = 1, .cols = &.{.{ .name = "read_uncommitted", .class = .integer }} },
        .{ .name = "writable_schema", .max_args = 1, .cols = &.{.{ .name = "writable_schema", .class = .integer }} },
        .{ .name = "cell_size_check", .max_args = 1, .cols = &.{.{ .name = "cell_size_check", .class = .integer }} },
        .{ .name = "checkpoint_fullsync", .max_args = 1, .cols = &.{.{ .name = "checkpoint_fullsync", .class = .integer }} },
        .{ .name = "fullfsync", .max_args = 1, .cols = &.{.{ .name = "fullfsync", .class = .integer }} },
        .{ .name = "cache_spill", .max_args = 1, .cols = &.{.{ .name = "cache_spill", .class = .integer }} },
        .{ .name = "busy_timeout", .max_args = 1, .cols = &.{.{ .name = "busy_timeout", .class = .integer }} },
        .{ .name = "threads", .max_args = 1, .cols = &.{.{ .name = "threads", .class = .integer }} },
        .{ .name = "hard_heap_limit", .max_args = 1, .cols = &.{.{ .name = "hard_heap_limit", .class = .integer }} },
        .{ .name = "soft_heap_limit", .max_args = 1, .cols = &.{.{ .name = "soft_heap_limit", .class = .integer }} },
        .{ .name = "analysis_limit", .max_args = 1, .cols = &.{.{ .name = "analysis_limit", .class = .integer }} },
        .{ .name = "max_recursive", .max_args = 1, .cols = &.{.{ .name = "max_recursive", .class = .integer }} },
        .{ .name = "incremental_vacuum", .max_args = 1, .cols = &.{.{ .name = "incremental_vacuum", .class = .integer }} },
        .{ .name = "optimize", .max_args = 1, .cols = &.{.{ .name = "optimize", .class = .integer }} },
        .{ .name = "shrink_memory", .max_args = 1, .cols = &.{.{ .name = "shrink_memory", .class = .integer }} },
        .{ .name = "wal_checkpoint", .max_args = 1, .cols = &.{.{ .name = "wal_checkpoint", .class = .integer }} },
        .{ .name = "encoding", .max_args = 1, .cols = &.{.{ .name = "encoding", .class = .text }} },
        .{ .name = "journal_mode", .max_args = 1, .cols = &.{.{ .name = "journal_mode", .class = .text }} },
        .{ .name = "locking_mode", .max_args = 1, .cols = &.{.{ .name = "locking_mode", .class = .text }} },
    };

    var modeled: ?[]const TvCols = null;
    var known_unmodeled = false;
    var max_args: usize = 2;
    if (std.mem.eql(u8, name_key, "json_each") or std.mem.eql(u8, name_key, "json_tree")) {
        if (call.args.len > 2) {
            try self.fail(table_expr.span, .arity_mismatch, name_text, "too many arguments on {s}() - max 2", .{name_text});
        }
        modeled = &json_cols;
    } else if (std.mem.startsWith(u8, name_key, "pragma_")) {
        const pragma_name = name_key["pragma_".len..];
        for (pragma_tvs) |ptv| {
            if (std.mem.eql(u8, pragma_name, ptv.name)) {
                modeled = ptv.cols;
                max_args = ptv.max_args;
                break;
            }
        }
        if (modeled == null) {
            // Other pragma table-valued functions exist
            // for pragmas returning rows; the modeled
            // set above covers the documented ones.
            // An unrecognized pragma name is still a
            // prepare error in SQLite, so probe the
            // known pragma list.
            const known_pragmas = [_][]const u8{
                "analysis_limit",     "application_id",       "auto_vacuum",               "automatic_index",
                "busy_timeout",       "cache_size",           "cache_spill",               "case_sensitive_like",
                "cell_size_check",    "checkpoint_fullsync",  "collation_list",            "compile_options",
                "count_changes",      "data_store_directory", "data_version",              "database_list",
                "defer_foreign_keys", "encoding",             "foreign_key_check",         "foreign_key_list",
                "foreign_keys",       "freelist_count",       "full_column_names",         "fullfsync",
                "function_list",      "hard_heap_limit",      "ignore_check_constraints",  "incremental_vacuum",
                "index_info",         "index_list",           "index_xinfo",               "integrity_check",
                "journal_mode",       "journal_size_limit",   "legacy_alter_table",        "legacy_file_format",
                "locking_mode",       "max_page_count",       "max_recursive",             "mmap_size",
                "module_list",        "optimize",             "page_count",                "page_size",
                "parser_trace",       "pragma_list",          "query_only",                "quick_check",
                "read_uncommitted",   "recursive_triggers",   "reverse_unordered_selects", "schema_version",
                "secure_delete",      "short_column_names",   "shrink_memory",             "soft_heap_limit",
                "stats",              "synchronous",          "table_info",                "table_list",
                "table_xinfo",        "temp_store",           "temp_store_directory",      "threads",
                "trusted_schema",     "user_version",         "vdbe_trace",                "wal_autocheckpoint",
                "wal_checkpoint",     "wal_index",            "writable_schema",
            };
            for (known_pragmas) |kp| {
                if (std.mem.eql(u8, pragma_name, kp)) {
                    known_unmodeled = true;
                    break;
                }
            }
        }
    }

    if (modeled != null or known_unmodeled) {
        if (call.args.len > max_args) {
            try self.fail(table_expr.span, .arity_mismatch, name_text, "too many arguments on {s}() - max {d}", .{ name_text, max_args });
        }
    }
    if (modeled == null and !known_unmodeled) {
        try self.fail(table_expr.span, .unknown_table, display, "no such table: {s}", .{display});
        try self.recordResolution(call.name.span, .function, .unresolved, "", "", 0);
        return;
    }
    try self.recordResolution(call.name.span, .function, .resolved, name_text, "", 0);

    if (known_unmodeled) {
        var binding = self.makeBinding("", "", &.{}, null);
        binding.unknown_columns = true;
        if (alias) |a| {
            binding.key = try self.nameKey(a.name);
            binding.display = self.nameText(a.name);
        }
        try self.noteUnchecked(table_expr.span, "table function columns");
        try scope.bindings.append(self.alloc, binding);
        return;
    }

    var cols: SmallVector(ColInfo, 8) = .{};
    for (modeled.?) |c| {
        try cols.append(self.alloc, .{
            .name = c.name,
            .key = try self.rawKey(c.name),
            .class = c.class,
            .nullable = true,
        });
    }
    if (std.mem.eql(u8, name_key, "json_each") or std.mem.eql(u8, name_key, "json_tree")) {
        // Hidden constraint columns of the JSON table
        // functions: selectable by name, absent from
        // star expansion.
        try cols.append(self.alloc, .{
            .name = "json",
            .key = try self.rawKey("json"),
            .class = .any,
            .nullable = true,
            .aux = true,
        });
        try cols.append(self.alloc, .{
            .name = "root",
            .key = try self.rawKey("root"),
            .class = .text,
            .nullable = true,
            .aux = true,
        });
    }
    const finished = try self.finish(ColInfo, 8, &cols);
    try scope.bindings.append(self.alloc, try self.bindingFromCols(finished, alias, "", "", null));
}

pub fn addTableExpr(self: anytype, scope: *Scope, table_expr: *const ast.TableExpr, query_scope: *Scope) CheckError!void {
    switch (table_expr.kind) {
        .table => |t| {
            if (t.indexed_by) |idx_name| {
                const idx_key = try self.nameKey(idx_name);
                const name_parts = t.name.parts.constItems();
                const table_key = try self.nameKey(name_parts[name_parts.len - 1]);
                if (self.findIndex(idx_key)) |idx| {
                    if (std.mem.eql(u8, idx.table_key, table_key)) {
                        try self.recordResolution(idx_name.span, .index, .resolved, idx.name, "", 0);
                    } else {
                        try self.fail(idx_name.span, .unknown_index, self.nameText(idx_name), "no such index: {s}", .{self.nameText(idx_name)});
                        try self.recordResolution(idx_name.span, .index, .unresolved, "", "", 0);
                    }
                } else {
                    try self.fail(idx_name.span, .unknown_index, self.nameText(idx_name), "no such index: {s}", .{self.nameText(idx_name)});
                    try self.recordResolution(idx_name.span, .index, .unresolved, "", "", 0);
                }
            }
            const parts = t.name.parts.constItems();
            // A CTE with this name shadows the schema
            // table.
            if (parts.len == 1) {
                const key = try self.nameKey(parts[0]);
                if (findCte(scope, key)) |cte| {
                    try self.recordResolution(t.name.span, .cte, .resolved, cte.display, "", 0);
                    var binding = try self.bindingFromCols(cte.cols, t.alias, cte.key, cte.display, null);
                    if (t.alias == null) binding.name_span = t.name.span;
                    try scope.bindings.append(self.alloc, binding);
                    return;
                }
            }
            // Eponymous table-valued functions may be
            // named without parentheses when no table
            // or CTE shadows the name.
            if (parts.len <= 2) {
                const tkey = try self.nameKey(parts[parts.len - 1]);
                if (self.findTable(tkey) == null and try self.bindEponymousTvf(tkey, t.name, t.alias, table_expr.span, scope)) {
                    return;
                }
            }
            const table = try self.resolveTable(t.name) orelse return;
            const cols = try self.tableCols(table);
            const display = self.nameText(parts[parts.len - 1]);
            var binding = try self.bindingFromCols(cols, t.alias, table.key, display, table);
            if (t.alias == null) binding.name_span = t.name.span;
            try scope.bindings.append(self.alloc, binding);
        },
        .subquery => |s| {
            const outer = if (table_expr.lateral) scope else query_scope;
            const outcome = try self.checkQuery(s.query, outer);
            if (s.alias == null and self.dialect.strict_types) {
                try self.fail(table_expr.span, .missing_alias, "", "subquery in FROM must have an alias", .{});
            }
            const cols = try self.colsFromResult(outcome.cols);
            try scope.bindings.append(self.alloc, try self.bindingFromCols(cols, s.alias, "", "", null));
        },
        .function => |f| {
            try self.bindTableFunction(table_expr, &f.call, f.alias, scope);
        },
        .join => {
            // Join chains build left-deep trees of
            // unbounded length; walk the spine
            // iteratively so a hostile chain cannot
            // overflow the stack. The order of binding,
            // nullable marking, and constraint checks
            // matches the recursive formulation: the
            // leftmost operand binds first, then each
            // join from innermost to outermost binds its
            // right operand and applies its marking and
            // constraint over the bindings in scope.
            const left_start = scope.bindings.len;
            var spine: SmallVector(*const ast.TableExpr, 8) = .{};
            defer spine.deinit(self.alloc);
            var cur = table_expr;
            while (cur.kind == .join) {
                try spine.append(self.alloc, cur);
                cur = cur.kind.join.left;
            }
            try self.addTableExpr(scope, cur, query_scope);
            var i = spine.len;
            while (i > 0) {
                i -= 1;
                const j = &spine.constItems()[i].kind.join;
                const right_start = scope.bindings.len;
                try self.addTableExpr(scope, j.right, query_scope);
                const right_end = scope.bindings.len;
                switch (j.kind) {
                    .left => for (scope.bindings.items()[right_start..right_end]) |*b| {
                        b.nullable_side = true;
                    },
                    .right => for (scope.bindings.items()[left_start..right_start]) |*b| {
                        b.nullable_side = true;
                    },
                    .full => for (scope.bindings.items()[left_start..right_end]) |*b| {
                        b.nullable_side = true;
                    },
                    .inner, .cross => {},
                }
                if (j.natural) {
                    try self.mergeNaturalColumns(scope, left_start, right_start, right_end);
                }
                if (j.constraint) |constraint| {
                    switch (constraint) {
                        .on => |on_expr| {
                            const info = try self.checkExpr(on_expr, scope, .{ .allow_agg = false, .allow_window = false });
                            try self.checkBooleanOperand(on_expr.span, info, "ON");
                        },
                        .using => |cols| {
                            for (cols.constItems()) |col| {
                                try self.mergeUsingColumn(scope, col, left_start, right_start, right_end);
                            }
                        },
                    }
                }
            }
        },
        .values => |v| {
            const cols = try self.checkValues(v.rows, scope);
            const col_infos = try self.colsFromResult(cols);
            try scope.bindings.append(self.alloc, try self.bindingFromCols(col_infos, v.alias, "", "", null));
        },
        .paren => |*p| {
            const start = scope.bindings.len;
            try self.addTableExpr(scope, p.inner, query_scope);
            if (p.alias) |alias| {
                // The alias renames the merged columns
                // of the parenthesized expression.
                var cols: SmallVector(ColInfo, 8) = .{};
                for (scope.bindings.items()[start..]) |b| {
                    for (b.cols) |c| try cols.append(self.alloc, c);
                }
                scope.bindings.len = start;
                const merged = try self.finish(ColInfo, 8, &cols);
                try scope.bindings.append(self.alloc, try self.bindingFromCols(merged, alias, "", "", null));
            }
        },
    }
}

pub fn mergeUsingColumn(self: anytype, scope: *Scope, col: Name, left_start: usize, right_start: usize, right_end: usize) CheckError!void {
    const key = try self.nameKey(col);
    var found_left = false;
    for (scope.bindings.items()[left_start..right_start]) |*b| {
        for (b.cols) |c| {
            if (!c.hidden and std.mem.eql(u8, c.key, key)) found_left = true;
        }
    }
    var found_right = false;
    for (scope.bindings.items()[right_start..right_end]) |*b| {
        var new_cols: SmallVector(ColInfo, 8) = .{};
        for (b.cols) |c| {
            var cc = c;
            if (std.mem.eql(u8, c.key, key)) {
                found_right = true;
                cc.hidden = true;
            }
            try new_cols.append(self.alloc, cc);
        }
        b.cols = try self.finish(ColInfo, 8, &new_cols);
    }
    if (!found_left or !found_right) {
        try self.fail(col.span, .unknown_column, self.nameText(col), "USING column not present on both sides: {s}", .{self.nameText(col)});
        try self.recordResolution(col.span, .column, .unresolved, "", "", 0);
    } else {
        try self.recordResolution(col.span, .column, .resolved, "", self.nameText(col), 0);
    }
}

pub fn mergeNaturalColumns(self: anytype, scope: *Scope, left_start: usize, right_start: usize, right_end: usize) CheckError!void {
    var left_keys: SmallVector([]const u8, 8) = .{};
    for (scope.bindings.items()[left_start..right_start]) |*b| {
        for (b.cols) |c| {
            if (!c.hidden) try left_keys.append(self.alloc, c.key);
        }
    }
    for (scope.bindings.items()[right_start..right_end]) |*b| {
        var new_cols: SmallVector(ColInfo, 8) = .{};
        for (b.cols) |c| {
            var cc = c;
            for (left_keys.constItems()) |k| {
                if (std.mem.eql(u8, k, c.key)) cc.hidden = true;
            }
            try new_cols.append(self.alloc, cc);
        }
        b.cols = try self.finish(ColInfo, 8, &new_cols);
    }
}
