//! Expression printing: literals, operators with
//! precedence-aware parenthesization, function calls,
//! and window specifications.

const std = @import("std");
const ast = @import("ast");
const interner_mod = @import("interner");
const mem = @import("mem");
const printer_core = @import("printer.zig");
const expr_mod = @import("expr.zig");
const query_mod = @import("query.zig");
const stmt_mod = @import("stmt.zig");

const Writer = std.Io.Writer;
const Interner = interner_mod.Interner;
const Expr = ast.Expr;

const printName = printer_core.printName;
const printQualifiedName = printer_core.printQualifiedName;
const printCommaList = printer_core.printCommaList;
const printTypeName = printer_core.printTypeName;
const enumText = printer_core.enumText;
const Joiner = printer_core.Joiner;
const printParenList = printer_core.printParenList;
const printDelimitedList = printer_core.printDelimitedList;
const printOptKeywordExpr = printer_core.printOptKeywordExpr;
const printParenQuery = printer_core.printParenQuery;
const printOrderNulls = printer_core.printOrderNulls;
const printQuery = query_mod.printQuery;
const printValues = query_mod.printValues;
const printSelectList = query_mod.printSelectList;
const printTableExpr = query_mod.printTableExpr;
const printWithPrefix = query_mod.printWithPrefix;
const printStatement = stmt_mod.printStatement;
const printTableRef = stmt_mod.printTableRef;
const printColumnDef = stmt_mod.printColumnDef;
const printTableConstraint = stmt_mod.printTableConstraint;
const printIndexedColumn = stmt_mod.printIndexedColumn;
const printAssignments = stmt_mod.printAssignments;

pub fn printStringLiteral(w: *Writer, value: []const u8) Writer.Error!void {
    try w.writeByte('\'');
    for (value) |c| {
        if (c == '\'') try w.writeByte('\'');
        try w.writeByte(c);
    }
    try w.writeByte('\'');
}

pub fn printLiteral(w: *Writer, lit: ast.Literal) Writer.Error!void {
    switch (lit) {
        .null => try w.writeAll("NULL"),
        .true_ => try w.writeAll("TRUE"),
        .false_ => try w.writeAll("FALSE"),
        .number => |n| try w.writeAll(n),
        .string => |s| try printStringLiteral(w, s),
        .blob => |b| {
            try w.writeAll("X'");
            for (b) |byte| try w.print("{X:0>2}", .{byte});
            try w.writeByte('\'');
        },
        .bit_string => |s| {
            try w.writeAll("B'");
            try w.writeAll(s);
            try w.writeByte('\'');
        },
        .current_date => try w.writeAll("CURRENT_DATE"),
        .current_time => |p| {
            try w.writeAll("CURRENT_TIME");
            if (p) |v| try w.print("({d})", .{v});
        },
        .current_timestamp => |p| {
            try w.writeAll("CURRENT_TIMESTAMP");
            if (p) |v| try w.print("({d})", .{v});
        },
        .current_user => try w.writeAll("CURRENT_USER"),
        .session_user => try w.writeAll("SESSION_USER"),
    }
}

pub fn printParameter(w: *Writer, interner: *const Interner, param: ast.Parameter) Writer.Error!void {
    switch (param) {
        .anonymous => try w.writeByte('?'),
        .indexed => |i| try w.print("?{d}", .{i}),
        .dollar => |i| try w.print("${d}", .{i}),
        .named => |n| {
            try w.writeByte(n.sigil);
            try w.writeAll(interner.str(n.name));
        },
    }
}

const binary_op_texts = blk: {
    const Tag = std.meta.Tag(ast.BinaryOp);
    var table: [@typeInfo(Tag).@"enum".field_names.len][]const u8 = undefined;
    for (@typeInfo(Tag).@"enum".field_names, 0..) |name, i| {
        table[i] = switch (@field(Tag, name)) {
            .add => "+",
            .sub => "-",
            .mul => "*",
            .div => "/",
            .mod => "%",
            .concat => "||",
            .eq => "=",
            .ne => "<>",
            .lt => "<",
            .le => "<=",
            .gt => ">",
            .ge => ">=",
            .and_ => "AND",
            .or_ => "OR",
            .bit_and => "&",
            .bit_or => "|",
            .shift_left => "<<",
            .shift_right => ">>",
            .pow => "^",
            .json_arrow => "->",
            .json_arrow_text => "->>",
            .json_path => "#>",
            .json_path_text => "#>>",
            .contains => "@>",
            .contained_by => "<@",
            .key_exists => "?",
            .key_exists_any => "?|",
            .key_exists_all => "?&",
            .regex_match => "~",
            .regex_imatch => "~*",
            .regex_not_match => "!~",
            .regex_not_imatch => "!~*",
            .starts_with => "^@",
            .at_at => "@@",
            .custom => "",
        };
    }
    break :blk table;
};

pub fn binaryOpText(op: ast.BinaryOp) []const u8 {
    if (op == .custom) return op.custom;
    return binary_op_texts[@backingInt(std.meta.activeTag(op))];
}

pub fn exprBp(e: *const Expr) u8 {
    return switch (e.kind) {
        .binary => |b| b.op.bindingPower(),
        .unary => |u| if (u.op == .not_) 25 else 85,
        .is_null, .is_truth, .is_distinct_from, .between, .in_, .like, .quantified => 30,
        else => 100,
    };
}

/// Print an expression.
pub fn printExpr(w: *Writer, interner: *const Interner, e: *const Expr) Writer.Error!void {
    try writeExpr(w, interner, e, 0);
}

pub fn writeExpr(w: *Writer, interner: *const Interner, e: *const Expr, ctx_bp: u8) Writer.Error!void {
    if (exprBp(e) < ctx_bp) {
        try w.writeByte('(');
        try writeExprInner(w, interner, e);
        try w.writeByte(')');
        return;
    }
    try writeExprInner(w, interner, e);
}

pub fn writeExprInner(w: *Writer, interner: *const Interner, e: *const Expr) Writer.Error!void {
    switch (e.kind) {
        .literal => |lit| try printLiteral(w, lit),
        .column => |qn| try printQualifiedName(w, interner, qn),
        .parameter => |p| try printParameter(w, interner, p),
        .default => try w.writeAll("DEFAULT"),
        .unary => |u| try printUnaryExpr(w, interner, u),
        .binary => |b| try printBinaryExpr(w, interner, b),
        .is_null => |n| try printIsNull(w, interner, n),
        .is_truth => |n| try printIsTruth(w, interner, n),
        .is_distinct_from => |n| try printIsDistinctFrom(w, interner, n),
        .between => |b| try printBetween(w, interner, b),
        .in_ => |n| try printIn(w, interner, n),
        .like => |l| try printLike(w, interner, l),
        .case_ => |c| try printCase(w, interner, c),
        .cast => |c| try printCast(w, interner, c),
        .function_call => |*call| try printFunctionCall(w, interner, call),
        .extract => |x| try printExtract(w, interner, x),
        .substring => |s| try printSubstring(w, interner, s),
        .trim => |tr| try printTrim(w, interner, tr),
        .position => |p| try printPosition(w, interner, p),
        .overlay => |o| try printOverlay(w, interner, o),
        .subquery => |q| try printParenQuery(w, interner, q),
        .exists => |q| {
            try w.writeAll("EXISTS ");
            try printParenQuery(w, interner, q);
        },
        .row => |items| try printParenList(w, interner, "(", items, printExpr),
        .array => |a| try printArrayExpr(w, interner, a),
        .subscript => |s| try printSubscript(w, interner, s),
        .field => |f| try printFieldAccess(w, interner, f),
        .collate => |c| try printCollate(w, interner, c),
        .typed_literal => |tl| try printTypedLiteral(w, interner, tl),
        .quantified => |q| try printQuantified(w, interner, q),
    }
}

fn printUnaryExpr(w: *Writer, interner: *const Interner, u: Expr.Unary) Writer.Error!void {
    try w.writeAll(enumText(@TypeOf(u.op), u.op, .{
        .neg = "-",
        .pos = "+",
        .not_ = "NOT ",
        .bit_not = "~",
        .abs = "@",
        .sqrt = "|/",
        .cbrt = "||/",
    }));
    if (u.op == .abs) {
        // "@x" lexes as a parameter, so the operand
        // always prints parenthesized.
        try w.writeByte('(');
        try writeExpr(w, interner, u.expr, 0);
        try w.writeByte(')');
    } else {
        try writeExpr(w, interner, u.expr, if (u.op == .not_) 25 else 86);
    }
}

fn printBinaryExpr(w: *Writer, interner: *const Interner, b: Expr.Binary) Writer.Error!void {
    const bp = b.op.bindingPower();
    // Power is right-associative; every other binary
    // operator is left-associative.
    const left_bp = if (b.op == .pow) bp + 1 else bp;
    const right_bp = if (b.op == .pow) bp else bp + 1;
    try writeExpr(w, interner, b.left, left_bp);
    try w.print(" {s} ", .{binaryOpText(b.op)});
    try writeExpr(w, interner, b.right, right_bp);
}

fn printIsNull(w: *Writer, interner: *const Interner, n: Expr.IsNull) Writer.Error!void {
    try writeExpr(w, interner, n.expr, 31);
    try w.writeAll(if (n.negated) " IS NOT NULL" else " IS NULL");
}

fn printIsTruth(w: *Writer, interner: *const Interner, n: Expr.IsTruth) Writer.Error!void {
    try writeExpr(w, interner, n.expr, 31);
    try w.writeAll(if (n.negated) " IS NOT " else " IS ");
    try w.writeAll(enumText(@TypeOf(n.value), n.value, .{
        .true_ = "TRUE",
        .false_ = "FALSE",
        .unknown = "UNKNOWN",
    }));
}

fn printIsDistinctFrom(w: *Writer, interner: *const Interner, n: Expr.IsDistinctFrom) Writer.Error!void {
    try writeExpr(w, interner, n.left, 31);
    try w.writeAll(if (n.negated) " IS NOT DISTINCT FROM " else " IS DISTINCT FROM ");
    try writeExpr(w, interner, n.right, 31);
}

fn printBetween(w: *Writer, interner: *const Interner, b: Expr.Between) Writer.Error!void {
    try writeExpr(w, interner, b.expr, 31);
    try w.writeAll(if (b.negated) " NOT BETWEEN " else " BETWEEN ");
    try writeExpr(w, interner, b.low, 31);
    try w.writeAll(" AND ");
    try writeExpr(w, interner, b.high, 31);
}

fn printIn(w: *Writer, interner: *const Interner, n: Expr.In) Writer.Error!void {
    try writeExpr(w, interner, n.expr, 31);
    try w.writeAll(if (n.negated) " NOT IN " else " IN ");
    switch (n.source) {
        .list => |items| try printParenList(w, interner, "(", items, printExpr),
        .query => |q| try printParenQuery(w, interner, q),
        .table => |qn| try printQualifiedName(w, interner, qn),
        .table_function => |call| try printFunctionCall(w, interner, &call),
    }
}

fn printLike(w: *Writer, interner: *const Interner, l: Expr.Like) Writer.Error!void {
    try writeExpr(w, interner, l.expr, 31);
    if (l.negated) try w.writeAll(" NOT");
    try w.writeAll(enumText(@TypeOf(l.op), l.op, .{
        .like = " LIKE ",
        .ilike = " ILIKE ",
        .glob = " GLOB ",
        .regexp = " REGEXP ",
        .match = " MATCH ",
        .similar = " SIMILAR TO ",
    }));
    try writeExpr(w, interner, l.pattern, 31);
    if (l.escape) |esc| {
        try w.writeAll(" ESCAPE ");
        try writeExpr(w, interner, esc, 31);
    }
}

fn printCase(w: *Writer, interner: *const Interner, c: Expr.Case) Writer.Error!void {
    try w.writeAll("CASE");
    if (c.operand) |operand| {
        try w.writeByte(' ');
        try writeExpr(w, interner, operand, 0);
    }
    for (c.whens.constItems()) |when| {
        try w.writeAll(" WHEN ");
        try writeExpr(w, interner, when.condition, 0);
        try w.writeAll(" THEN ");
        try writeExpr(w, interner, when.result, 0);
    }
    try printOptKeywordExpr(w, interner, " ELSE ", c.else_);
    try w.writeAll(" END");
}

fn printCast(w: *Writer, interner: *const Interner, c: Expr.Cast) Writer.Error!void {
    try w.writeAll("CAST(");
    try writeExpr(w, interner, c.expr, 0);
    try w.writeAll(" AS ");
    try printTypeName(w, interner, &c.type_name);
    try w.writeByte(')');
}

fn printExtract(w: *Writer, interner: *const Interner, x: Expr.Extract) Writer.Error!void {
    try w.writeAll("EXTRACT(");
    try printName(w, interner, x.field);
    try w.writeAll(" FROM ");
    try writeExpr(w, interner, x.source, 0);
    try w.writeByte(')');
}

fn printSubstring(w: *Writer, interner: *const Interner, s: Expr.Substring) Writer.Error!void {
    try w.writeAll("SUBSTRING(");
    try writeExpr(w, interner, s.string, 0);
    try printOptKeywordExpr(w, interner, " FROM ", s.from);
    try printOptKeywordExpr(w, interner, " FOR ", s.for_);
    try w.writeByte(')');
}

fn printTrim(w: *Writer, interner: *const Interner, tr: Expr.Trim) Writer.Error!void {
    try w.writeAll("TRIM(");
    try w.writeAll(enumText(@TypeOf(tr.mode), tr.mode, .{
        .both = "",
        .leading = "LEADING ",
        .trailing = "TRAILING ",
    }));
    if (tr.chars) |chars| {
        try writeExpr(w, interner, chars, 0);
        try w.writeAll(" FROM ");
    }
    try writeExpr(w, interner, tr.source, 0);
    try w.writeByte(')');
}

fn printPosition(w: *Writer, interner: *const Interner, p: Expr.Position) Writer.Error!void {
    try w.writeAll("POSITION(");
    try writeExpr(w, interner, p.substring, 0);
    try w.writeAll(" IN ");
    try writeExpr(w, interner, p.string, 0);
    try w.writeByte(')');
}

fn printOverlay(w: *Writer, interner: *const Interner, o: Expr.Overlay) Writer.Error!void {
    try w.writeAll("OVERLAY(");
    try writeExpr(w, interner, o.string, 0);
    try w.writeAll(" PLACING ");
    try writeExpr(w, interner, o.placing, 0);
    try w.writeAll(" FROM ");
    try writeExpr(w, interner, o.from, 0);
    try printOptKeywordExpr(w, interner, " FOR ", o.for_);
    try w.writeByte(')');
}

fn printArrayExpr(w: *Writer, interner: *const Interner, a: Expr.Array) Writer.Error!void {
    switch (a) {
        .elements => |items| try printDelimitedList(w, interner, "ARRAY[", ']', items, printExpr),
        .query => |q| {
            try w.writeAll("ARRAY");
            try printParenQuery(w, interner, q);
        },
    }
}

fn printSubscript(w: *Writer, interner: *const Interner, s: Expr.Subscript) Writer.Error!void {
    try writeExpr(w, interner, s.base, 90);
    try w.writeByte('[');
    if (s.slice) |slice| {
        if (slice.lower) |lower| try writeExpr(w, interner, lower, 0);
        try w.writeByte(':');
        if (slice.upper) |upper| try writeExpr(w, interner, upper, 0);
    } else if (s.index) |index| {
        try writeExpr(w, interner, index, 0);
    }
    try w.writeByte(']');
}

fn printFieldAccess(w: *Writer, interner: *const Interner, f: Expr.Field) Writer.Error!void {
    try writeExpr(w, interner, f.base, 90);
    try w.writeByte('.');
    try printName(w, interner, f.name);
}

fn printCollate(w: *Writer, interner: *const Interner, c: Expr.Collate) Writer.Error!void {
    try writeExpr(w, interner, c.expr, 90);
    try w.writeAll(" COLLATE ");
    try printName(w, interner, c.name);
}

fn printTypedLiteral(w: *Writer, interner: *const Interner, tl: Expr.TypedLiteral) Writer.Error!void {
    try printTypeName(w, interner, &tl.type_name);
    try w.writeByte(' ');
    try printStringLiteral(w, tl.value);
}

fn printQuantified(w: *Writer, interner: *const Interner, q: Expr.Quantified) Writer.Error!void {
    try writeExpr(w, interner, q.left, 31);
    try w.print(" {s} ", .{binaryOpText(q.op)});
    try w.writeAll(enumText(@TypeOf(q.quantifier), q.quantifier, .{
        .any = "ANY (",
        .some = "SOME (",
        .all = "ALL (",
    }));
    if (q.right.kind == .subquery) {
        try printQuery(w, interner, q.right.kind.subquery);
    } else {
        try writeExpr(w, interner, q.right, 0);
    }
    try w.writeByte(')');
}

pub fn printFunctionArg(w: *Writer, interner: *const Interner, arg: ast.FunctionCall.Arg) Writer.Error!void {
    switch (arg) {
        .expr => |e| try writeExpr(w, interner, e, 0),
        .named => |n| {
            try printName(w, interner, n.name);
            try w.writeAll(if (n.fat_arrow) " => " else " := ");
            try writeExpr(w, interner, n.value, 0);
        },
    }
}

/// Print a function call.
pub fn printFunctionCall(w: *Writer, interner: *const Interner, call: *const ast.FunctionCall) Writer.Error!void {
    try printQualifiedName(w, interner, call.name);
    try w.writeByte('(');
    if (call.star) {
        try w.writeByte('*');
    } else {
        if (call.distinct) try w.writeAll("DISTINCT ");
        try printCommaList(w, interner, call.args, ", ", printFunctionArg);
        if (call.order_by.len > 0) {
            try w.writeByte(' ');
            try printOrderBy(w, interner, call.order_by.constItems());
        }
    }
    try w.writeByte(')');
    if (call.within_group) |items| {
        try w.writeAll(" WITHIN GROUP (");
        try printOrderBy(w, interner, items.constItems());
        try w.writeByte(')');
    }
    if (call.filter) |filter| {
        try w.writeAll(" FILTER (WHERE ");
        try writeExpr(w, interner, filter, 0);
        try w.writeByte(')');
    }
    if (call.over) |*window| {
        try w.writeAll(" OVER ");
        try printWindow(w, interner, window);
    }
}

/// Print a window specification (without the OVER keyword).
pub fn printWindow(w: *Writer, interner: *const Interner, window: *const ast.Window) Writer.Error!void {
    const bare = window.name != null and window.partition_by.len == 0 and
        window.order_by.len == 0 and window.frame == null;
    if (bare) {
        try printName(w, interner, window.name.?);
        return;
    }
    try printWindowParen(w, interner, window);
}

/// Print a window specification in parenthesized form.
pub fn printWindowParen(w: *Writer, interner: *const Interner, window: *const ast.Window) Writer.Error!void {
    try w.writeByte('(');
    var joiner: Joiner = .{};
    if (window.name) |name| {
        try joiner.next(w);
        try printName(w, interner, name);
    }
    if (window.partition_by.len > 0) {
        try joiner.next(w);
        try w.writeAll("PARTITION BY ");
        try printCommaList(w, interner, window.partition_by, ", ", printExpr);
    }
    if (window.order_by.len > 0) {
        try joiner.next(w);
        try printOrderBy(w, interner, window.order_by.constItems());
    }
    if (window.frame) |frame| {
        try joiner.next(w);
        try printFrame(w, interner, &frame);
    }
    try w.writeByte(')');
}

pub fn printFrame(w: *Writer, interner: *const Interner, frame: *const ast.Window.Frame) Writer.Error!void {
    try w.writeAll(enumText(@TypeOf(frame.unit), frame.unit, .{
        .rows = "ROWS ",
        .range = "RANGE ",
        .groups = "GROUPS ",
    }));
    if (frame.end) |end| {
        try w.writeAll("BETWEEN ");
        try printFrameBound(w, interner, &frame.start);
        try w.writeAll(" AND ");
        try printFrameBound(w, interner, &end);
    } else {
        try printFrameBound(w, interner, &frame.start);
    }
    if (frame.exclude) |exclude| {
        try w.writeAll(enumText(@TypeOf(exclude), exclude, .{
            .current_row = " EXCLUDE CURRENT ROW",
            .group = " EXCLUDE GROUP",
            .ties = " EXCLUDE TIES",
            .no_others = " EXCLUDE NO OTHERS",
        }));
    }
}

pub fn printFrameBound(w: *Writer, interner: *const Interner, bound: *const ast.Window.Bound) Writer.Error!void {
    switch (bound.*) {
        .unbounded_preceding => try w.writeAll("UNBOUNDED PRECEDING"),
        .unbounded_following => try w.writeAll("UNBOUNDED FOLLOWING"),
        .current_row => try w.writeAll("CURRENT ROW"),
        .preceding => |e| {
            try writeExpr(w, interner, e, 0);
            try w.writeAll(" PRECEDING");
        },
        .following => |e| {
            try writeExpr(w, interner, e, 0);
            try w.writeAll(" FOLLOWING");
        },
    }
}

/// Print an ORDER BY clause including the keywords.
pub fn printOrderItem(w: *Writer, interner: *const Interner, item: *const ast.OrderItem) Writer.Error!void {
    try writeExpr(w, interner, item.expr, 0);
    try printOrderNulls(w, item.order, item.nulls);
}

pub fn printOrderBy(w: *Writer, interner: *const Interner, items: []const ast.OrderItem) Writer.Error!void {
    try w.writeAll("ORDER BY ");
    try printCommaList(w, interner, items, ", ", printOrderItem);
}

pub fn printLimit(w: *Writer, interner: *const Interner, limit: ast.Limit) Writer.Error!void {
    if (limit.count) |count| {
        try w.writeAll(" LIMIT ");
        try writeExpr(w, interner, count, 0);
    } else if (limit.offset == null) {
        try w.writeAll(" LIMIT ALL");
    }
    try printOptKeywordExpr(w, interner, " OFFSET ", limit.offset);
}
