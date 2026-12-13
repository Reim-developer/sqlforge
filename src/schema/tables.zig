//! Table-expression binding: turning FROM items
//! into scope bindings, alias columns, and join
//! column merging.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const className = context_mod.className;
const findBinding = context_mod.findBinding;
const findCte = context_mod.findCte;
const bindingCol = context_mod.bindingCol;

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const Table = model.Table;
const ResultColumn = model.ResultColumn;
const Expr = ast.Expr;
const Query = ast.Query;
const Name = ast.Name;

const joinClasses = context_mod.joinClasses;
const parseOrdinal = context_mod.parseOrdinal;
const ColInfo = context_mod.ColInfo;
const Binding = context_mod.Binding;
const Scope = context_mod.Scope;
const Resolved = context_mod.Resolved;
const ExprInfo = context_mod.ExprInfo;
const AliasMode = context_mod.AliasMode;
const ExprCtx = context_mod.ExprCtx;
const AliasEntry = context_mod.AliasEntry;
const GroupCtx = context_mod.GroupCtx;
const QueryOutcome = context_mod.QueryOutcome;
const CheckError = context_mod.CheckError;

pub fn applyAliasCols(self: anytype, cols: []const ColInfo, alias: ast.TableAlias) CheckError![]const ColInfo {
    if (alias.columns.len == 0) return cols;
    for (alias.column_types) |col_type| {
        if (col_type != null) {
            // A column definition list is only
            // allowed for functions returning
            // record, which bind elsewhere.
            try self.fail(alias.span, .constraint_violation, self.nameText(alias.name), "a column definition list is only allowed for functions returning record", .{});
            break;
        }
    }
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
    if (self.dialect.table_function_mode != .sqlite_registry) return false;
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

const PragmaInfo = struct {
    name: []const u8,
    cols: []const TvCol,
    max_args: usize,
    modeled: bool,
};

/// The single pragma table: result columns, argument
/// bound, and whether the checker models the pragma's
/// rows. The PRAGMA statement path and the pragma
/// table-valued-function path both read it.
const pragma_table = [_]PragmaInfo{
    .{ .name = "table_info", .cols = &.{ .{ .name = "cid", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "type", .class = .text }, .{ .name = "notnull", .class = .integer }, .{ .name = "dflt_value", .class = .any }, .{ .name = "pk", .class = .integer } }, .max_args = 2, .modeled = true },
    .{ .name = "table_xinfo", .cols = &.{ .{ .name = "cid", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "type", .class = .text }, .{ .name = "notnull", .class = .integer }, .{ .name = "dflt_value", .class = .any }, .{ .name = "pk", .class = .integer }, .{ .name = "hidden", .class = .integer } }, .max_args = 2, .modeled = true },
    .{ .name = "index_list", .cols = &.{ .{ .name = "seq", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "unique", .class = .integer }, .{ .name = "origin", .class = .text }, .{ .name = "partial", .class = .integer } }, .max_args = 2, .modeled = true },
    .{ .name = "index_info", .cols = &.{ .{ .name = "seqno", .class = .integer }, .{ .name = "cid", .class = .integer }, .{ .name = "name", .class = .text } }, .max_args = 2, .modeled = true },
    .{ .name = "index_xinfo", .cols = &.{ .{ .name = "seqno", .class = .integer }, .{ .name = "cid", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "desc", .class = .integer }, .{ .name = "coll", .class = .text }, .{ .name = "key", .class = .integer } }, .max_args = 2, .modeled = true },
    .{ .name = "foreign_key_list", .cols = &.{ .{ .name = "id", .class = .integer }, .{ .name = "seq", .class = .integer }, .{ .name = "table", .class = .text }, .{ .name = "from", .class = .text }, .{ .name = "to", .class = .text }, .{ .name = "on_update", .class = .text }, .{ .name = "on_delete", .class = .text }, .{ .name = "match", .class = .text } }, .max_args = 2, .modeled = true },
    .{ .name = "foreign_key_check", .cols = &.{ .{ .name = "table", .class = .text }, .{ .name = "rowid", .class = .integer }, .{ .name = "parent", .class = .text }, .{ .name = "fkid", .class = .integer } }, .max_args = 2, .modeled = true },
    .{ .name = "database_list", .cols = &.{ .{ .name = "seq", .class = .integer }, .{ .name = "name", .class = .text }, .{ .name = "file", .class = .text } }, .max_args = 0, .modeled = true },
    .{ .name = "function_list", .cols = &.{ .{ .name = "name", .class = .text }, .{ .name = "builtin", .class = .integer }, .{ .name = "type", .class = .text }, .{ .name = "enc", .class = .text }, .{ .name = "narg", .class = .integer }, .{ .name = "flags", .class = .integer } }, .max_args = 0, .modeled = true },
    .{ .name = "module_list", .cols = &.{.{ .name = "name", .class = .text }}, .max_args = 0, .modeled = true },
    .{ .name = "collation_list", .cols = &.{ .{ .name = "seq", .class = .integer }, .{ .name = "name", .class = .text } }, .max_args = 0, .modeled = true },
    .{ .name = "pragma_list", .cols = &.{.{ .name = "name", .class = .text }}, .max_args = 0, .modeled = true },
    .{ .name = "compile_options", .cols = &.{.{ .name = "compile_options", .class = .text }}, .max_args = 0, .modeled = true },
    .{ .name = "integrity_check", .cols = &.{.{ .name = "integrity_check", .class = .text }}, .max_args = 1, .modeled = true },
    .{ .name = "quick_check", .cols = &.{.{ .name = "quick_check", .class = .text }}, .max_args = 1, .modeled = true },
    .{ .name = "table_list", .cols = &.{ .{ .name = "schema", .class = .text }, .{ .name = "name", .class = .text }, .{ .name = "type", .class = .text }, .{ .name = "ncol", .class = .integer }, .{ .name = "wr", .class = .integer }, .{ .name = "strict", .class = .integer } }, .max_args = 1, .modeled = true },
    .{ .name = "user_version", .cols = &.{.{ .name = "user_version", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "application_id", .cols = &.{.{ .name = "application_id", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "schema_version", .cols = &.{.{ .name = "schema_version", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "data_version", .cols = &.{.{ .name = "data_version", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "freelist_count", .cols = &.{.{ .name = "freelist_count", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "page_count", .cols = &.{.{ .name = "page_count", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "max_page_count", .cols = &.{.{ .name = "max_page_count", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "page_size", .cols = &.{.{ .name = "page_size", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "cache_size", .cols = &.{.{ .name = "cache_size", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "mmap_size", .cols = &.{.{ .name = "mmap_size", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "journal_size_limit", .cols = &.{.{ .name = "journal_size_limit", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "wal_autocheckpoint", .cols = &.{.{ .name = "wal_autocheckpoint", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "synchronous", .cols = &.{.{ .name = "synchronous", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "temp_store", .cols = &.{.{ .name = "temp_store", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "auto_vacuum", .cols = &.{.{ .name = "auto_vacuum", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "foreign_keys", .cols = &.{.{ .name = "foreign_keys", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "recursive_triggers", .cols = &.{.{ .name = "recursive_triggers", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "trusted_schema", .cols = &.{.{ .name = "trusted_schema", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "secure_delete", .cols = &.{.{ .name = "secure_delete", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "query_only", .cols = &.{.{ .name = "query_only", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "defer_foreign_keys", .cols = &.{.{ .name = "defer_foreign_keys", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "ignore_check_constraints", .cols = &.{.{ .name = "ignore_check_constraints", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "reverse_unordered_selects", .cols = &.{.{ .name = "reverse_unordered_selects", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "automatic_index", .cols = &.{.{ .name = "automatic_index", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "case_sensitive_like", .cols = &.{.{ .name = "case_sensitive_like", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "count_changes", .cols = &.{.{ .name = "count_changes", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "full_column_names", .cols = &.{.{ .name = "full_column_names", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "short_column_names", .cols = &.{.{ .name = "short_column_names", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "legacy_alter_table", .cols = &.{.{ .name = "legacy_alter_table", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "legacy_file_format", .cols = &.{.{ .name = "legacy_file_format", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "read_uncommitted", .cols = &.{.{ .name = "read_uncommitted", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "writable_schema", .cols = &.{.{ .name = "writable_schema", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "cell_size_check", .cols = &.{.{ .name = "cell_size_check", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "checkpoint_fullsync", .cols = &.{.{ .name = "checkpoint_fullsync", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "fullfsync", .cols = &.{.{ .name = "fullfsync", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "cache_spill", .cols = &.{.{ .name = "cache_spill", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "busy_timeout", .cols = &.{.{ .name = "busy_timeout", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "threads", .cols = &.{.{ .name = "threads", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "hard_heap_limit", .cols = &.{.{ .name = "hard_heap_limit", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "soft_heap_limit", .cols = &.{.{ .name = "soft_heap_limit", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "analysis_limit", .cols = &.{.{ .name = "analysis_limit", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "max_recursive", .cols = &.{.{ .name = "max_recursive", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "incremental_vacuum", .cols = &.{.{ .name = "incremental_vacuum", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "optimize", .cols = &.{.{ .name = "optimize", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "shrink_memory", .cols = &.{.{ .name = "shrink_memory", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "wal_checkpoint", .cols = &.{.{ .name = "wal_checkpoint", .class = .integer }}, .max_args = 1, .modeled = true },
    .{ .name = "encoding", .cols = &.{.{ .name = "encoding", .class = .text }}, .max_args = 1, .modeled = true },
    .{ .name = "journal_mode", .cols = &.{.{ .name = "journal_mode", .class = .text }}, .max_args = 1, .modeled = true },
    .{ .name = "locking_mode", .cols = &.{.{ .name = "locking_mode", .class = .text }}, .max_args = 1, .modeled = true },
    .{ .name = "data_store_directory", .cols = &.{}, .max_args = 2, .modeled = false },
    .{ .name = "parser_trace", .cols = &.{}, .max_args = 2, .modeled = false },
    .{ .name = "stats", .cols = &.{}, .max_args = 2, .modeled = false },
    .{ .name = "temp_store_directory", .cols = &.{}, .max_args = 2, .modeled = false },
    .{ .name = "vdbe_trace", .cols = &.{}, .max_args = 2, .modeled = false },
    .{ .name = "wal_index", .cols = &.{}, .max_args = 2, .modeled = false },
};

fn lookupPragma(pragma_name: []const u8) ?PragmaInfo {
    for (pragma_table) |entry| {
        if (std.mem.eql(u8, pragma_name, entry.name)) return entry;
    }
    return null;
}

fn pragmaTvCols(pragma_name: []const u8) ?[]const TvCol {
    const entry = lookupPragma(pragma_name) orelse return null;
    return if (entry.modeled) entry.cols else null;
}

fn isKnownPragma(pragma_name: []const u8) bool {
    return lookupPragma(pragma_name) != null;
}

/// Bind ROWS FROM (f(...), g(...)) [WITH
/// ORDINALITY] [AS alias(cols)]: each function
/// binds as a table function into a scratch
/// scope, and the merged columns bind under the
/// alias, with the ordinality column last.
pub fn bindRowsFrom(self: anytype, table_expr: *const ast.TableExpr, scope: *Scope) CheckError!void {
    const rf = table_expr.kind.rows_from;
    var cols: SmallVector(ColInfo, 8) = .{};
    var unknown = false;
    for (rf.calls) |*call| {
        const scratch = try self.newScope(scope.parent);
        // Lateral references resolve against the
        // enclosing scope bindings.
        for (scope.bindings.constItems()) |b| {
            try scratch.bindings.append(self.alloc, b);
        }
        const before = scratch.bindings.len;
        try self.bindTableFunction(table_expr, call, null, false, scratch);
        for (scratch.bindings.items()[before..]) |b| {
            if (b.unknown_columns) unknown = true;
            for (b.cols) |c| try cols.append(self.alloc, c);
        }
    }
    if (rf.with_ordinality) {
        try cols.append(self.alloc, .{
            .name = "ordinality",
            .key = try self.rawKey("ordinality"),
            .class = .integer,
            .nullable = false,
        });
    }
    const merged = try self.finish(ColInfo, 8, &cols);
    var binding = try self.bindingFromCols(merged, rf.alias, "", "", null);
    binding.unknown_columns = unknown and rf.alias == null;
    try scope.bindings.append(self.alloc, binding);
}

pub fn bindTableFunction(self: anytype, table_expr: *const ast.TableExpr, call: *const ast.FunctionCall, alias: ?ast.TableAlias, with_ordinality: bool, scope: *Scope) CheckError!void {
    const parts = call.name.parts.constItems();
    const display = try self.qualifiedText(call.name);
    const name_key = try self.nameKey(parts[parts.len - 1]);
    const name_text = self.nameText(parts[parts.len - 1]);

    // Arguments are ordinary expressions; lateral
    // references to preceding bindings are permitted.
    var arg_infos: SmallVector(ExprInfo, 4) = .{};
    var arg_names: SmallVector(?[]const u8, 4) = .{};
    for (call.args.constItems()) |arg| {
        const e = switch (arg) {
            .expr => |x| blk: {
                try arg_names.append(self.alloc, null);
                break :blk x;
            },
            .named => |n| blk: {
                try arg_names.append(self.alloc, try self.nameKey(n.name));
                break :blk n.value;
            },
            .variadic => |x| blk: {
                try arg_names.append(self.alloc, null);
                break :blk x;
            },
        };
        const info = try self.checkExpr(e, scope, .{ .allow_agg = false, .allow_window = false, .allow_set_returning = false });
        try arg_infos.append(self.alloc, info);
    }

    if (self.dialect.table_function_mode == .pg_catalog) {
        try bindPgTableFunction(self, table_expr, call, alias, with_ordinality, scope, arg_infos.constItems(), arg_names.constItems());
        return;
    }

    const json_cols = [_]TvCol{
        .{ .name = "key", .class = .any },
        .{ .name = "value", .class = .any },
        .{ .name = "type", .class = .text },
        .{ .name = "atom", .class = .any },
        .{ .name = "id", .class = .integer },
        .{ .name = "parent", .class = .integer },
        .{ .name = "fullkey", .class = .text },
        .{ .name = "path", .class = .text },
    };

    var modeled: ?[]const TvCol = null;
    var known_unmodeled = false;
    var max_args: usize = 2;
    if (std.mem.eql(u8, name_key, "json_each") or std.mem.eql(u8, name_key, "json_tree")) {
        if (call.args.len > 2) {
            try self.fail(table_expr.span, .arity_mismatch, name_text, "too many arguments on {s}() - max 2", .{name_text});
        }
        modeled = &json_cols;
    } else if (std.mem.startsWith(u8, name_key, "pragma_")) {
        const pragma_name = name_key["pragma_".len..];
        if (lookupPragma(pragma_name)) |entry| {
            if (entry.modeled) {
                modeled = entry.cols;
                max_args = entry.max_args;
            } else {
                // Other pragma table-valued functions
                // exist for pragmas returning rows; the
                // modeled set covers the documented
                // ones.
                known_unmodeled = true;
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

/// PostgreSQL FROM function: any pg_catalog function
/// may appear; aggregates and window functions may
/// not. A scalar or set-returning result binds one
/// column named for the function. Record results bind
/// unknown columns, named by an alias column list
/// when one is present.
fn bindPgTableFunction(
    self: anytype,
    table_expr: *const ast.TableExpr,
    call: *const ast.FunctionCall,
    alias: ?ast.TableAlias,
    with_ordinality: bool,
    scope: *Scope,
    arg_infos: []const ExprInfo,
    arg_names: []const ?[]const u8,
) CheckError!void {
    const parts = call.name.parts.constItems();
    const name_text = self.nameText(parts[parts.len - 1]);
    const name_key = try self.nameKey(parts[parts.len - 1]);
    const fn_name = try std.ascii.allocLowerString(self.alloc, name_text);
    var qualifier_failed = false;
    var qualifier_catalog = false;
    var qualifier_schema_key: ?[]const u8 = null;
    if (parts.len > 1) {
        const schema_key = try self.nameKey(parts[parts.len - 2]);
        if (std.mem.eql(u8, schema_key, "pg_catalog")) {
            qualifier_catalog = true;
            qualifier_schema_key = schema_key;
        } else if (self.knownSchema(schema_key)) {
            qualifier_schema_key = self.relationSchemaKey(schema_key);
        } else if (self.dialect.isCatalogSchema(schema_key)) {
            qualifier_failed = true;
        } else {
            qualifier_failed = true;
            try self.fail(call.name.span, .unknown_schema, schema_key, "schema does not exist: {s}", .{schema_key});
        }
    }
    const catalog_match = if (qualifier_failed or
        (qualifier_schema_key != null and !qualifier_catalog))
        null
    else
        self.matchPgFunction(fn_name, arg_infos, arg_names, null, call.args.len > 0 and
            call.args.constItems()[call.args.len - 1] == .variadic);
    const user_match = if (qualifier_failed or qualifier_catalog)
        .none
    else
        self.matchUserFunction(name_key, qualifier_schema_key, arg_infos, arg_names, call.args.len > 0 and
            call.args.constItems()[call.args.len - 1] == .variadic);
    switch (user_match) {
        .ambiguous => {
            try self.fail(call.name.span, .constraint_violation, name_text, "function is not unique: {s}", .{name_text});
            try self.recordResolution(call.name.span, .function, .ambiguous, "", "", 0);
            var binding = self.makeBinding(fn_name, name_text, &.{}, null);
            binding.unknown_columns = true;
            try scope.bindings.append(self.alloc, binding);
            return;
        },
        .procedure => |procedure| {
            if (catalog_match == null) {
                try self.fail(call.name.span, .constraint_violation, name_text, "{s} is a procedure; use CALL", .{procedure.name});
                try self.recordResolution(call.name.span, .function, .resolved, procedure.name, "", 0);
                var binding = self.makeBinding(fn_name, name_text, &.{}, null);
                binding.unknown_columns = true;
                try scope.bindings.append(self.alloc, binding);
                return;
            }
        },
        .matched => |matched| {
            if (catalog_match == null or matched.score >= catalog_match.?.score) {
                const function = matched.function;
                try self.recordResolution(call.name.span, .function, .resolved, function.name, "", 0);
                if (self.function_ref_collector) |collector| {
                    const identity = try std.fmt.allocPrint(self.alloc, "{s}.{s}", .{ function.schema_key, function.key });
                    var known = false;
                    for (collector.constItems()) |used| {
                        if (std.mem.eql(u8, used, identity)) known = true;
                    }
                    if (!known) try collector.append(self.alloc, identity);
                }
                var cols: SmallVector(ColInfo, 8) = .{};
                if (function.returns_table.len > 0) {
                    for (function.returns_table) |column| {
                        try cols.append(self.alloc, .{
                            .name = column.name,
                            .key = column.key,
                            .class = column.class,
                            .nullable = true,
                            .declared = column.declared,
                            .element_class = column.element_class,
                            .type_key = column.type_key,
                            .type_schema_key = column.type_schema_key,
                        });
                    }
                } else if (std.mem.eql(u8, function.return_declared, "record")) {
                    if (alias == null or alias.?.columns.len == 0) {
                        try self.fail(table_expr.span, .constraint_violation, name_text, "function returning record called in FROM must have a column definition list: {s}", .{name_text});
                        var binding = self.makeBinding(fn_name, name_text, &.{}, null);
                        binding.unknown_columns = true;
                        if (alias) |a| {
                            binding.key = try self.nameKey(a.name);
                            binding.display = self.nameText(a.name);
                        }
                        try scope.bindings.append(self.alloc, binding);
                        return;
                    }
                    for (alias.?.columns.constItems(), 0..) |col, i| {
                        var info: ColInfo = .{
                            .name = self.nameText(col),
                            .key = try self.nameKey(col),
                            .class = .any,
                            .nullable = true,
                        };
                        if (i < alias.?.column_types.len) {
                            if (alias.?.column_types[i]) |ty| {
                                const ti = try self.typeNameInfo(ty, .column);
                                info.class = ti.class;
                                info.declared = ti.declared;
                                info.element_class = ti.element_class;
                                info.type_key = ti.type_key;
                                info.type_schema_key = ti.type_schema_key;
                            }
                        }
                        try cols.append(self.alloc, info);
                    }
                    // The alias column list already
                    // named the columns; bind without
                    // renaming them again.
                    if (with_ordinality) {
                        try cols.append(self.alloc, .{
                            .name = "ordinality",
                            .key = try self.rawKey("ordinality"),
                            .class = .integer,
                            .nullable = false,
                        });
                    }
                    const finished = try self.finish(ColInfo, 8, &cols);
                    var binding = self.makeBinding(try self.nameKey(alias.?.name), self.nameText(alias.?.name), finished, null);
                    binding.name_span = alias.?.name.span;
                    try scope.bindings.append(self.alloc, binding);
                    return;
                } else {
                    var type_key: []const u8 = "";
                    var type_schema_key: []const u8 = "";
                    if (std.mem.indexOfScalar(u8, function.return_type_id, '.')) |dot| {
                        var rest = function.return_type_id[dot + 1 ..];
                        while (std.mem.endsWith(u8, rest, "[]")) rest = rest[0 .. rest.len - 2];
                        type_schema_key = function.return_type_id[0..dot];
                        type_key = rest;
                    }
                    try cols.append(self.alloc, .{
                        .name = function.name,
                        .key = function.key,
                        .class = function.return_class,
                        .nullable = true,
                        .declared = function.return_declared,
                        .element_class = function.return_element_class,
                        .type_key = type_key,
                        .type_schema_key = type_schema_key,
                    });
                    if (alias) |a| {
                        if (a.columns.len == 0) {
                            cols.items()[0].name = self.nameText(a.name);
                            cols.items()[0].key = try self.nameKey(a.name);
                        }
                    }
                }
                if (with_ordinality) {
                    try cols.append(self.alloc, .{
                        .name = "ordinality",
                        .key = try self.rawKey("ordinality"),
                        .class = .integer,
                        .nullable = false,
                    });
                }
                const finished = try self.finish(ColInfo, 8, &cols);
                try scope.bindings.append(self.alloc, try self.bindingFromCols(finished, alias, function.key, function.name, null));
                return;
            }
        },
        .none => {},
    }
    const match = catalog_match;
    if (match == null) {
        const described = !qualifier_catalog and
            self.userFunctionNameVisible(name_key, qualifier_schema_key);
        if (!described and qualifier_schema_key == null and
            self.options.unknown_functions == .unchecked)
        {
            try self.noteUnchecked(table_expr.span, "unknown function");
            try self.recordResolution(call.name.span, .function, .unchecked, "", "", 0);
            var binding = self.makeBinding(fn_name, name_text, &.{}, null);
            binding.unknown_columns = true;
            if (alias) |a| {
                binding.key = try self.nameKey(a.name);
                binding.display = self.nameText(a.name);
            }
            try scope.bindings.append(self.alloc, binding);
            return;
        }
        try self.fail(call.name.span, .unknown_function, name_text, "function does not exist: {s}", .{name_text});
        try self.recordResolution(call.name.span, .function, .unresolved, "", "", 0);
        var binding = self.makeBinding(fn_name, name_text, &.{}, null);
        binding.unknown_columns = true;
        try scope.bindings.append(self.alloc, binding);
        return;
    }
    const m = match.?;
    try self.recordResolution(call.name.span, .function, .resolved, name_text, "", 0);
    if (m.sig.kind == .aggregate or m.sig.kind == .ordered_set or m.sig.kind == .hypothetical) {
        try self.fail(table_expr.span, .aggregate_misuse, name_text, "aggregate functions are not allowed in FROM: {s}", .{name_text});
    }
    if (m.sig.kind == .window) {
        try self.fail(table_expr.span, .aggregate_misuse, name_text, "window function requires OVER: {s}", .{name_text});
    }
    if (m.class == .other or m.class == .any) {
        // Record or unmodeled result: columns are
        // unknown unless the alias list names them.
        var binding = self.makeBinding(fn_name, name_text, &.{}, null);
        binding.unknown_columns = true;
        if (alias) |a| {
            binding.key = try self.nameKey(a.name);
            binding.display = self.nameText(a.name);
            if (a.columns.len > 0) {
                var cols: SmallVector(ColInfo, 8) = .{};
                for (a.columns.constItems(), 0..) |col, i| {
                    var info: ColInfo = .{
                        .name = self.nameText(col),
                        .key = try self.nameKey(col),
                        .class = .any,
                        .nullable = true,
                    };
                    if (i < a.column_types.len) {
                        if (a.column_types[i]) |ty| {
                            const ti = try self.typeNameInfo(ty, .column);
                            info.class = ti.class;
                            info.declared = ti.declared;
                            info.element_class = ti.element_class;
                            info.type_key = ti.type_key;
                            info.type_schema_key = ti.type_schema_key;
                        }
                    }
                    try cols.append(self.alloc, info);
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
    var cols: SmallVector(ColInfo, 8) = .{};
    try cols.append(self.alloc, .{
        .name = fn_name,
        .key = try self.rawKey(fn_name),
        .class = m.class,
        .nullable = m.nullable,
        .element_class = m.element_class,
    });
    if (with_ordinality) {
        try cols.append(self.alloc, .{
            .name = "ordinality",
            .key = try self.rawKey("ordinality"),
            .class = .integer,
            .nullable = false,
        });
    }
    if (alias) |a| {
        if (a.columns.len == 0 and cols.len > 0) {
            // A bare alias renames the single function
            // result column in PostgreSQL.
            cols.items()[0].name = self.nameText(a.name);
            cols.items()[0].key = try self.nameKey(a.name);
        }
    }
    const finished = try self.finish(ColInfo, 8, &cols);
    try scope.bindings.append(self.alloc, try self.bindingFromCols(finished, alias, fn_name, name_text, null));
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
