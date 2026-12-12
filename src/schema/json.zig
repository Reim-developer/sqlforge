//! SQL/JSON special-form checking: the child
//! sequence each form checks, aggregate context
//! rules, and the decidable clause verdicts
//! (RETURNING and FORMAT JSON type rules,
//! ENCODING names, PASSING duplicates, literal
//! path form and variable scope). Installation
//! properties the schema model does not carry
//! stay unchecked with an inventory entry.

const std = @import("std");
const ast = @import("ast");
const context_mod = @import("context.zig");
const CheckError = context_mod.CheckError;
const ExprInfo = context_mod.ExprInfo;
const ExprCtx = context_mod.ExprCtx;
const Expr = ast.Expr;
const JsonExpr = ast.JsonExpr;

fn behaviorDefault(b: ?JsonExpr.Behavior) ?*Expr {
    const value = b orelse return null;
    return switch (value) {
        .default => |e| e,
        else => null,
    };
}

fn windowChildCount(over: ?ast.Window) usize {
    const win = over orelse return 0;
    var n = win.partition_by.len + win.order_by.len;
    if (win.frame) |frame| {
        switch (frame.start) {
            .preceding, .following => n += 1,
            else => {},
        }
        if (frame.end) |end| switch (end) {
            .preceding, .following => n += 1,
            else => {},
        };
    }
    return n;
}

fn windowChildAt(over: ?ast.Window, index: usize) *Expr {
    const win = over.?;
    if (index < win.partition_by.len)
        return win.partition_by.constItems()[index];
    var i = index - win.partition_by.len;
    if (i < win.order_by.len)
        return win.order_by.constItems()[i].expr;
    i -= win.order_by.len;
    const frame = win.frame.?;
    switch (frame.start) {
        .preceding, .following => |e| {
            if (i == 0) return e;
            i -= 1;
        },
        else => {},
    }
    return switch (frame.end.?) {
        .preceding, .following => |e| e,
        else => unreachable,
    };
}

/// The number of child expressions the checker
/// sequences through for one JSON form. The
/// JSON_ARRAY query form checks through the
/// query frame instead and never reaches here.
pub fn childCount(j: *const JsonExpr) usize {
    return switch (j.kind) {
        .constructor, .serialize, .scalar => 1,
        .object => |o| o.pairs.len * 2,
        .array => |a| a.elements.len,
        .object_agg => |o| 2 +
            @as(usize, @intFromBool(o.filter != null)) +
            windowChildCount(o.over),
        .array_agg => |a| 1 + a.order_by.len +
            @as(usize, @intFromBool(a.filter != null)) +
            windowChildCount(a.over),
        .exists, .value, .query => |q| 2 + q.passing.len +
            @as(usize, @intFromBool(behaviorDefault(q.on_empty) != null)) +
            @as(usize, @intFromBool(behaviorDefault(q.on_error) != null)),
    };
}

/// The child expression at `index` in the
/// checking sequence.
pub fn childAt(j: *const JsonExpr, index: usize) *Expr {
    switch (j.kind) {
        .constructor => |c| return c.expr,
        .serialize => |s| return s.expr,
        .scalar => |s| return s.expr,
        .object => |o| {
            const pair = o.pairs[index / 2];
            return if (index % 2 == 0) pair.key else pair.value;
        },
        .array => |a| return a.elements[index].expr,
        .object_agg => |o| {
            if (index == 0) return o.pair.key;
            if (index == 1) return o.pair.value;
            var i = index - 2;
            if (o.filter) |filter| {
                if (i == 0) return filter;
                i -= 1;
            }
            return windowChildAt(o.over, i);
        },
        .array_agg => |a| {
            if (index == 0) return a.element.expr;
            var i = index - 1;
            if (i < a.order_by.len)
                return a.order_by.constItems()[i].expr;
            i -= a.order_by.len;
            if (a.filter) |filter| {
                if (i == 0) return filter;
                i -= 1;
            }
            return windowChildAt(a.over, i);
        },
        .exists, .value, .query => |q| {
            if (index == 0) return q.context;
            if (index == 1) return q.path;
            var i = index - 2;
            if (i < q.passing.len) return q.passing[i].value;
            i -= q.passing.len;
            if (behaviorDefault(q.on_empty)) |e| {
                if (i == 0) return e;
                i -= 1;
            }
            return behaviorDefault(q.on_error).?;
        },
    }
}

fn aggOver(j: *const JsonExpr) ?ast.Window {
    return switch (j.kind) {
        .object_agg => |o| o.over,
        .array_agg => |a| a.over,
        else => null,
    };
}

fn isAgg(j: *const JsonExpr) bool {
    return j.kind == .object_agg or j.kind == .array_agg;
}

fn formName(j: *const JsonExpr) []const u8 {
    return switch (j.kind) {
        .constructor => "JSON",
        .serialize => "JSON_SERIALIZE",
        .scalar => "JSON_SCALAR",
        .object => "JSON_OBJECT",
        .array => "JSON_ARRAY",
        .object_agg => "JSON_OBJECTAGG",
        .array_agg => "JSON_ARRAYAGG",
        .exists => "JSON_EXISTS",
        .value => "JSON_VALUE",
        .query => "JSON_QUERY",
    };
}

/// Validate the aggregate or window context of
/// one JSON form and return the context its
/// children check under: aggregate arguments,
/// ORDER BY, and FILTER are row-level inputs;
/// window aggregate arguments evaluate after
/// grouping.
pub fn childCtx(
    self: anytype,
    expr: *const Expr,
    j: *const JsonExpr,
    ectx: ExprCtx,
) CheckError!ExprCtx {
    if (!isAgg(j)) return ectx;
    if (aggOver(j) != null) {
        if (!ectx.allow_window) {
            try self.fail(expr.span, .aggregate_misuse, formName(j), "window function not allowed here: {s}", .{formName(j)});
        }
        return .{
            .allow_agg = ectx.allow_agg,
            .allow_window = false,
            .in_agg_arg = ectx.in_agg_arg,
            .alias_mode = ectx.alias_mode,
            .allow_set_returning = ectx.allow_set_returning,
        };
    }
    if (!ectx.allow_agg) {
        if (ectx.in_agg_arg) {
            try self.fail(expr.span, .aggregate_misuse, formName(j), "nested aggregate function: {s}", .{formName(j)});
        } else {
            try self.fail(expr.span, .aggregate_misuse, formName(j), "aggregate function not allowed here: {s}", .{formName(j)});
        }
    }
    return .{
        .allow_agg = false,
        .allow_window = false,
        .in_agg_arg = true,
        .alias_mode = ectx.alias_mode,
        .allow_set_returning = false,
    };
}

fn infoAt(infos: []const ExprInfo, i: usize) ExprInfo {
    return if (i < infos.len) infos[i] else .{ .class = .any, .nullable = true };
}

fn isNullLiteralInfo(info: ExprInfo) bool {
    return context_mod.isNullLiteral(info);
}

/// A class PostgreSQL cannot read as a JSON
/// text input under an explicit FORMAT JSON
/// clause.
fn formatInputBad(info: ExprInfo) bool {
    if (info.is_param or isNullLiteralInfo(info)) return false;
    return switch (info.class) {
        .integer, .real, .numeric, .boolean, .datetime, .interval, .array, .money, .uuid => true,
        else => false,
    };
}

fn checkFormat(
    self: anytype,
    span: ast.Span,
    format: ?JsonExpr.Format,
    input: ?ExprInfo,
) CheckError!void {
    const f = format orelse return;
    if (input) |info| {
        if (formatInputBad(info)) {
            try self.fail(span, .type_mismatch, "", "cannot use non-string types with explicit FORMAT JSON clause", .{});
        }
        if (f.encoding != null and info.class != .blob and
            info.class != .any and info.class != .other and
            !info.is_param and !isNullLiteralInfo(info))
        {
            try self.fail(span, .type_mismatch, "", "JSON ENCODING clause is only allowed for bytea input type", .{});
        }
    }
    if (f.encoding) |encoding| {
        const known = std.ascii.eqlIgnoreCase(encoding, "utf8") or
            std.ascii.eqlIgnoreCase(encoding, "utf16") or
            std.ascii.eqlIgnoreCase(encoding, "utf32");
        if (!known) {
            const lower = try std.ascii.allocLowerString(self.alloc, encoding);
            try self.fail(span, .type_mismatch, lower, "unrecognized JSON encoding: {s}", .{lower});
        }
    }
}

/// Check a RETURNING clause of a constructor or
/// aggregate form: the result type must accept a
/// cast from json, and an ENCODING clause needs
/// a bytea result. Returns the result info
/// fields when a clause is present.
fn checkConstructorReturning(
    self: anytype,
    span: ast.Span,
    returning: ?JsonExpr.Returning,
    info: *ExprInfo,
) CheckError!void {
    const r = returning orelse {
        info.reclassify(.json);
        info.declared = "json";
        return;
    };
    const ti = try self.typeNameInfo(r.type_name, .cast);
    switch (ti.class) {
        .integer, .real, .numeric, .boolean, .datetime, .interval, .array, .money, .uuid => {
            try self.fail(span, .type_mismatch, ti.declared, "cannot cast type json to {s}", .{ti.declared});
        },
        else => {},
    }
    if (r.format) |f| {
        if (f.encoding != null and ti.class != .blob and ti.class != .any) {
            try self.fail(span, .type_mismatch, "", "cannot set JSON encoding for non-bytea output types", .{});
        }
        try checkFormat(self, span, r.format, null);
    }
    info.reclassify(ti.class);
    info.declared = ti.declared;
    info.type_key = ti.type_key;
    info.type_schema_key = ti.type_schema_key;
    info.element_class = ti.element_class;
}

/// Literal path form: a string literal path
/// must read as a jsonpath (a leading $ and
/// balanced brackets and quotes), and every
/// $variable it references outside quotes must
/// be a PASSING variable. A non-literal path is
/// an installation property of its value and
/// stays unchecked with an inventory entry.
fn checkPathLiteral(
    self: anytype,
    span: ast.Span,
    path: *const Expr,
    passing: []const JsonExpr.Passing,
) CheckError!void {
    const text: ?[]const u8 = switch (path.kind) {
        .literal => |lit| switch (lit) {
            .string => |s| s,
            else => null,
        },
        .typed_literal => |t| t.value,
        else => null,
    };
    const path_text = text orelse {
        try self.noteUnchecked(span, "JSON path expression");
        return;
    };
    const trimmed = std.mem.trim(u8, path_text, " \t\r\n");
    var valid = trimmed.len > 0 and trimmed[0] == '$';
    var depth: i32 = 0;
    var in_quote = false;
    var i: usize = 0;
    while (valid and i < trimmed.len) : (i += 1) {
        const c = trimmed[i];
        if (in_quote) {
            if (c == '\\') {
                i += 1;
            } else if (c == '"') {
                in_quote = false;
            }
            continue;
        }
        switch (c) {
            '"' => in_quote = true,
            '[', '(' => depth += 1,
            ']', ')' => {
                depth -= 1;
                if (depth < 0) valid = false;
            },
            '$' => {
                // A $variable reference: the name
                // must be a PASSING variable.
                var j = i + 1;
                if (j < trimmed.len and
                    (std.ascii.isAlphabetic(trimmed[j]) or trimmed[j] == '_'))
                {
                    const start = j;
                    while (j < trimmed.len and
                        (std.ascii.isAlphanumeric(trimmed[j]) or trimmed[j] == '_'))
                        j += 1;
                    const var_name = trimmed[start..j];
                    var found = false;
                    for (passing) |p| {
                        if (std.ascii.eqlIgnoreCase(self.nameText(p.name), var_name))
                            found = true;
                    }
                    if (!found) {
                        try self.fail(path.span, .unknown_column, var_name, "JSON path variable not in PASSING clause: {s}", .{var_name});
                    }
                    i = j - 1;
                }
            },
            else => {},
        }
    }
    if (in_quote or depth != 0) valid = false;
    if (!valid) {
        try self.fail(path.span, .invalid_literal, path_text, "invalid JSON path: \"{s}\"", .{path_text});
    }
}

/// The decidable verdicts of one JSON form,
/// after its children check. `info` carries the
/// merged child references; the tail sets the
/// result class and nullability.
pub fn tail(
    self: anytype,
    expr: *const Expr,
    j: *const JsonExpr,
    infos: []const ExprInfo,
    info: *ExprInfo,
) CheckError!void {
    switch (j.kind) {
        .constructor => |c| {
            const input = infoAt(infos, 0);
            try checkFormat(self, c.expr.span, c.format, input);
            if (c.unique) |unique| {
                if (unique.with and !input.is_param and
                    !isNullLiteralInfo(input) and
                    input.class != .text and input.class != .blob and
                    input.class != .any and input.class != .other)
                {
                    try self.fail(expr.span, .type_mismatch, "", "cannot use non-string types with WITH UNIQUE KEYS clause", .{});
                }
            }
            // Only string, bytea, and json inputs
            // cast to json in PostgreSQL; other
            // classes reject, and unmodeled types
            // stay unchecked.
            if (!input.is_param and !isNullLiteralInfo(input) and
                input.class != .text and input.class != .blob and
                input.class != .json and input.class != .any and
                input.class != .other)
            {
                try self.fail(expr.span, .type_mismatch, "", "cannot cast type {s} to json", .{context_mod.className(input.class)});
            }
            info.reclassify(.json);
            info.declared = "json";
            info.nullable = input.nullable;
        },
        .serialize => |s| {
            const input = infoAt(infos, 0);
            if (s.format != null) {
                try checkFormat(self, s.expr.span, s.format, input);
            } else if (formatInputBad(input)) {
                try self.fail(expr.span, .type_mismatch, "", "cannot use non-string types with implicit FORMAT JSON clause", .{});
            }
            if (s.returning) |r| {
                const ti = try self.typeNameInfo(r.type_name, .cast);
                if (ti.class != .text and ti.class != .blob and ti.class != .any) {
                    try self.fail(expr.span, .type_mismatch, ti.declared, "cannot use type {s} in RETURNING clause of JSON_SERIALIZE()", .{ti.declared});
                }
                if (r.format) |f| {
                    if (f.encoding != null and ti.class != .blob and ti.class != .any) {
                        try self.fail(expr.span, .type_mismatch, "", "cannot set JSON encoding for non-bytea output types", .{});
                    }
                    try checkFormat(self, expr.span, r.format, null);
                }
                info.reclassify(ti.class);
                info.declared = ti.declared;
                info.type_key = ti.type_key;
                info.type_schema_key = ti.type_schema_key;
                info.element_class = ti.element_class;
            } else {
                info.reclassify(.text);
                info.declared = "text";
            }
            info.nullable = input.nullable;
        },
        .scalar => {
            info.reclassify(.json);
            info.declared = "json";
            info.nullable = infoAt(infos, 0).nullable;
        },
        .object => |o| {
            // A null object key rejects at execution
            // in PostgreSQL, not at prepare.
            for (o.pairs, 0..) |pair, i| {
                try checkFormat(self, pair.value.span, pair.format, infoAt(infos, i * 2 + 1));
            }
            try checkConstructorReturning(self, expr.span, o.returning, info);
            info.nullable = false;
        },
        .array => |a| {
            if (a.query != null) {
                try checkFormat(self, expr.span, a.query_format, infoAt(infos, 0));
            }
            for (a.elements, 0..) |el, i| {
                try checkFormat(self, el.expr.span, el.format, infoAt(infos, i));
            }
            try checkConstructorReturning(self, expr.span, a.returning, info);
            info.nullable = false;
        },
        .object_agg => |o| {
            try checkFormat(self, o.pair.value.span, o.pair.format, infoAt(infos, 1));
            try checkConstructorReturning(self, expr.span, o.returning, info);
            info.nullable = true;
            if (o.over != null) {
                info.has_window = true;
            } else {
                info.has_agg = true;
            }
        },
        .array_agg => |a| {
            try checkFormat(self, a.element.expr.span, a.element.format, infoAt(infos, 0));
            try checkConstructorReturning(self, expr.span, a.returning, info);
            info.nullable = true;
            if (a.over != null) {
                info.has_window = true;
            } else {
                info.has_agg = true;
            }
        },
        .exists, .value, .query => |q| {
            // PASSING variable names are unique.
            for (q.passing, 0..) |p, i| {
                for (q.passing[0..i]) |earlier| {
                    if (std.ascii.eqlIgnoreCase(
                        self.nameText(p.name),
                        self.nameText(earlier.name),
                    )) {
                        try self.fail(p.name.span, .constraint_violation, self.nameText(p.name), "duplicate PASSING variable: {s}", .{self.nameText(p.name)});
                    }
                }
                try checkFormat(self, p.value.span, p.format, infoAt(infos, 2 + i));
            }
            try checkFormat(self, q.context.span, q.context_format, infoAt(infos, 0));
            try checkPathLiteral(self, expr.span, q.path, q.passing);
            if (q.returning) |r| {
                const ti = try self.typeNameInfo(r.type_name, .cast);
                if (j.kind == .exists and ti.class != .boolean and ti.class != .any) {
                    try self.fail(expr.span, .type_mismatch, ti.declared, "JSON_EXISTS RETURNING type must be boolean, found {s}", .{ti.declared});
                }
                if (r.format) |f| {
                    if (f.encoding != null and ti.class != .blob and ti.class != .any) {
                        try self.fail(expr.span, .type_mismatch, "", "cannot set JSON encoding for non-bytea output types", .{});
                    }
                    try checkFormat(self, expr.span, r.format, null);
                }
                info.reclassify(ti.class);
                info.declared = ti.declared;
                info.type_key = ti.type_key;
                info.type_schema_key = ti.type_schema_key;
                info.element_class = ti.element_class;
            } else if (j.kind == .exists) {
                info.reclassify(.boolean);
            } else if (j.kind == .query) {
                info.reclassify(.json);
                info.declared = "jsonb";
            } else {
                info.reclassify(.text);
            }
            info.nullable = true;
        },
    }
}

/// Bind a JSON_TABLE table expression: the
/// context, path, PASSING, column path, and
/// behavior DEFAULT expressions check in the
/// surrounding scope (the form is lateral, like
/// a table function); the COLUMNS list derives
/// the output columns, flattened through NESTED
/// lists. Duplicate output column names and
/// duplicate PASSING variables reject; literal
/// paths check their form and variable scope.
pub fn bindJsonTable(
    self: anytype,
    te: *const ast.TableExpr,
    scope: *context_mod.Scope,
) CheckError!void {
    const mem = @import("mem");
    const jt = te.kind.json_table;
    const ectx: ExprCtx = .{
        .allow_agg = false,
        .allow_window = false,
        .allow_set_returning = false,
    };
    const context_info = try self.checkExpr(jt.context, scope, ectx);
    try checkFormat(self, jt.context.span, jt.context_format, context_info);
    _ = try self.checkExpr(jt.path, scope, ectx);
    for (jt.passing, 0..) |p, i| {
        for (jt.passing[0..i]) |earlier| {
            if (std.ascii.eqlIgnoreCase(
                self.nameText(p.name),
                self.nameText(earlier.name),
            )) {
                try self.fail(p.name.span, .constraint_violation, self.nameText(p.name), "duplicate PASSING variable: {s}", .{self.nameText(p.name)});
            }
        }
        const info = try self.checkExpr(p.value, scope, ectx);
        try checkFormat(self, p.value.span, p.format, info);
    }
    try checkPathLiteral(self, te.span, jt.path, jt.passing);

    var cols: mem.SmallVector(context_mod.ColInfo, 8) = .{};
    // Worklist of column lists: NESTED lists
    // flatten in place, in written order.
    var work: mem.SmallVector(WorkItem, 4) = .{};
    try work.append(self.alloc, .{ .columns = jt.columns, .index = 0 });
    while (work.len > 0) {
        const top = &work.items()[work.len - 1];
        if (top.index >= top.columns.len) {
            work.len -= 1;
            continue;
        }
        const column = &top.columns[top.index];
        top.index += 1;
        switch (column.*) {
            .nested => |nested| {
                _ = try self.checkExpr(nested.path, scope, ectx);
                try checkPathLiteral(self, te.span, nested.path, jt.passing);
                try work.append(self.alloc, .{
                    .columns = nested.columns,
                    .index = 0,
                });
            },
            .ordinality => |name| {
                try appendJsonColumn(self, &cols, name, .integer, "bigint");
            },
            .exists => |e| {
                const ti = try self.typeNameInfo(e.type_name, .column);
                if (ti.class != .boolean and ti.class != .any) {
                    try self.fail(e.name.span, .type_mismatch, ti.declared, "EXISTS column type must be boolean, found {s}", .{ti.declared});
                }
                if (e.path) |path| {
                    _ = try self.checkExpr(path, scope, ectx);
                    try checkPathLiteral(self, te.span, path, jt.passing);
                }
                try appendJsonColumn(self, &cols, e.name, .boolean, "boolean");
            },
            .regular => |r| {
                const ti = try self.typeNameInfo(r.type_name, .column);
                if (r.format) |format| {
                    try checkFormat(self, r.name.span, format, null);
                }
                if (r.path) |path| {
                    _ = try self.checkExpr(path, scope, ectx);
                    try checkPathLiteral(self, te.span, path, jt.passing);
                }
                for ([_]?JsonExpr.Behavior{ r.on_empty, r.on_error }) |b| {
                    if (behaviorDefault(b)) |default_expr| {
                        _ = try self.checkExpr(default_expr, scope, ectx);
                    }
                }
                try appendJsonColumn(self, &cols, r.name, ti.class, ti.declared);
            },
        }
    }
    try self.noteUnchecked(te.span, "JSON_TABLE path semantics");
    try self.recordResolution(te.span, .function, .resolved, "json_table", "", 0);
    const finished = try self.finish(context_mod.ColInfo, 8, &cols);
    try scope.bindings.append(
        self.alloc,
        try self.bindingFromCols(finished, jt.alias, "", "", null),
    );
}

const WorkItem = struct {
    columns: []const ast.JsonTable.Column,
    index: usize,
};

fn appendJsonColumn(
    self: anytype,
    cols: anytype,
    name: ast.Name,
    class: @import("model.zig").TypeClass,
    declared: []const u8,
) CheckError!void {
    const key = try self.nameKey(name);
    for (cols.constItems()) |existing| {
        if (std.mem.eql(u8, existing.key, key)) {
            try self.fail(name.span, .duplicate_column, self.nameText(name), "duplicate column name: {s}", .{self.nameText(name)});
        }
    }
    try cols.append(self.alloc, .{
        .name = self.nameText(name),
        .key = key,
        .class = class,
        .nullable = true,
        .declared = declared,
    });
}
