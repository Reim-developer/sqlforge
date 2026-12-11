//! Expression printing: literals, operators with
//! precedence-aware parenthesization, function calls,
//! and window specifications.

const std = @import("std");
const ast = @import("ast");
const interner_mod = @import("interner");
const mem = @import("mem");
const printer_core = @import("printer.zig");
const dialect_mod = @import("dialect");
const Ctx = printer_core.Ctx;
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

pub fn printParameter(w: *Writer, ctx: Ctx, param: ast.Parameter) Writer.Error!void {
    switch (param) {
        .anonymous => try w.writeByte('?'),
        .indexed => |i| try w.print("?{d}", .{i}),
        .dollar => |i| try w.print("${d}", .{i}),
        .named => |n| {
            try w.writeByte(n.sigil);
            try w.writeAll(ctx.interner.str(n.name));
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

pub fn exprBp(ctx: Ctx, e: *const Expr) u8 {
    return switch (e.kind) {
        .binary => |b| dialect_mod.bindingPowerForMode(ctx.mode, b.op),
        .unary => |u| if (u.op == .not_) 25 else dialect_mod.unaryMinusBpForMode(ctx.mode),
        .is_null, .is_truth, .is_distinct_from, .between, .in_, .like, .quantified => 30,
        else => 100,
    };
}

/// Print an expression.
pub fn printExpr(w: *Writer, ctx: Ctx, e: *const Expr) Writer.Error!void {
    try writeExpr(w, ctx, e, 0);
}

pub fn writeExpr(w: *Writer, ctx: Ctx, e: *const Expr, ctx_bp: u8) Writer.Error!void {
    // Binary left spines iterate: a left-deep tree
    // (a long operator chain) must not recurse once
    // per link. Right operands recurse through this
    // function, but their depth is bounded by the
    // parser's nesting budget.
    if (e.kind == .binary) return writeBinarySpine(w, ctx, e, ctx_bp);
    if (exprBp(ctx, e) < ctx_bp) {
        try w.writeByte('(');
        try writeExprInner(w, ctx, e);
        try w.writeByte(')');
        return;
    }
    try writeExprInner(w, ctx, e);
}

const SpineFrame = struct {
    node: *const Expr,
    paren: bool,
    right_bp: u8,
};

/// Print a binary expression by walking its left
/// spine: collect frames down the spine, emit every
/// opening parenthesis the spine needs, print the
/// leftmost operand, then unwind printing each
/// operator and right operand. Parentheses open in
/// spine order before the leftmost operand because
/// each frame's parentheses wrap everything its
/// subtree prints.
fn writeBinarySpine(w: *Writer, ctx: Ctx, e: *const Expr, ctx_bp: u8) Writer.Error!void {
    var frames: std.ArrayList(SpineFrame) = .empty;
    defer frames.deinit(std.heap.page_allocator);
    var cur: *const Expr = e;
    var parent_bp = ctx_bp;
    while (cur.kind == .binary) {
        const b = cur.kind.binary;
        const bp = dialect_mod.bindingPowerForMode(ctx.mode, b.op);
        const right_assoc = b.op == .pow and dialect_mod.powRightAssocForMode(ctx.mode);
        const left_bp = if (right_assoc) bp + 1 else bp;
        const right_bp = if (right_assoc) bp else bp + 1;
        frames.append(std.heap.page_allocator, .{
            .node = cur,
            .paren = bp < parent_bp,
            .right_bp = right_bp,
        }) catch {
            // Allocation failure: fall back to plain
            // recursion (correct, merely deep).
            if (exprBp(ctx, e) < ctx_bp) {
                try w.writeByte('(');
                try writeExprInner(w, ctx, e);
                try w.writeByte(')');
                return;
            }
            try writeExprInner(w, ctx, e);
            return;
        };
        parent_bp = left_bp;
        cur = b.left;
    }
    for (frames.items) |frame| {
        if (frame.paren) try w.writeByte('(');
    }
    try writeExpr(w, ctx, cur, parent_bp);
    var i = frames.items.len;
    while (i > 0) {
        i -= 1;
        const frame = frames.items[i];
        const b = frame.node.kind.binary;
        try w.print(" {s} ", .{binaryOpText(b.op)});
        try writeExpr(w, ctx, b.right, frame.right_bp);
        if (frame.paren) try w.writeByte(')');
    }
}

pub fn writeExprInner(w: *Writer, ctx: Ctx, e: *const Expr) Writer.Error!void {
    switch (e.kind) {
        .literal => |lit| try printLiteral(w, lit),
        .column => |qn| try printQualifiedName(w, ctx, qn),
        .parameter => |p| try printParameter(w, ctx, p),
        .default => try w.writeAll("DEFAULT"),
        .unary => |u| try printUnaryExpr(w, ctx, u),
        .binary => |b| try printBinaryExpr(w, ctx, b),
        .is_null => |n| try printIsNull(w, ctx, n),
        .is_truth => |n| try printIsTruth(w, ctx, n),
        .is_distinct_from => |n| try printIsDistinctFrom(w, ctx, n),
        .between => |b| try printBetween(w, ctx, b),
        .in_ => |n| try printIn(w, ctx, n),
        .like => |l| try printLike(w, ctx, l),
        .case_ => |c| try printCase(w, ctx, c),
        .cast => |c| try printCast(w, ctx, c),
        .function_call => |*call| try printFunctionCall(w, ctx, call),
        .extract => |x| try printExtract(w, ctx, x),
        .substring => |s| try printSubstring(w, ctx, s),
        .trim => |tr| try printTrim(w, ctx, tr),
        .position => |p| try printPosition(w, ctx, p),
        .overlay => |o| try printOverlay(w, ctx, o),
        .subquery => |q| try printParenQuery(w, ctx, q),
        .exists => |q| {
            try w.writeAll("EXISTS ");
            try printParenQuery(w, ctx, q);
        },
        .row => |items| try printParenList(w, ctx, "(", items, printExpr),
        .array => |a| try printArrayExpr(w, ctx, a),
        .subscript => |s| try printSubscript(w, ctx, s),
        .field => |f| try printFieldAccess(w, ctx, f),
        .collate => |c| try printCollate(w, ctx, c),
        .typed_literal => |tl| try printTypedLiteral(w, ctx, tl),
        .quantified => |q| try printQuantified(w, ctx, q),
    }
}

fn printUnaryExpr(w: *Writer, ctx: Ctx, u: Expr.Unary) Writer.Error!void {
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
        try writeExpr(w, ctx, u.expr, 0);
        try w.writeByte(')');
    } else {
        // Unary operators are right-associative: a
        // unary operand prints without parentheses
        // (its binding power equals the operand
        // context), while binary operands (all below
        // the unary binding power) parenthesize.
        // Adding one here parenthesized every unary
        // link, so long unary chains printed deeper
        // than the parser accepts and broke the
        // round-trip invariant.
        const operand_bp: u8 = if (u.op == .not_)
            25
        else
            dialect_mod.unaryMinusBpForMode(ctx.mode);
        // "--" would lex as a line comment: separate
        // a minus from a following minus operand.
        if (u.op == .neg and u.expr.kind == .unary and u.expr.kind.unary.op == .neg) {
            try w.writeByte(' ');
        }
        try writeExpr(w, ctx, u.expr, operand_bp);
    }
}

fn printBinaryExpr(w: *Writer, ctx: Ctx, b: Expr.Binary) Writer.Error!void {
    const bp = dialect_mod.bindingPowerForMode(ctx.mode, b.op);
    // Power associativity is dialect-resolved
    // (PostgreSQL ^ is left-associative); every other
    // binary operator is left-associative.
    const right_assoc = b.op == .pow and dialect_mod.powRightAssocForMode(ctx.mode);
    const left_bp = if (right_assoc) bp + 1 else bp;
    const right_bp = if (right_assoc) bp else bp + 1;
    try writeExpr(w, ctx, b.left, left_bp);
    try w.print(" {s} ", .{binaryOpText(b.op)});
    try writeExpr(w, ctx, b.right, right_bp);
}

fn printIsNull(w: *Writer, ctx: Ctx, n: Expr.IsNull) Writer.Error!void {
    try writeExpr(w, ctx, n.expr, 31);
    try w.writeAll(if (n.negated) " IS NOT NULL" else " IS NULL");
}

fn printIsTruth(w: *Writer, ctx: Ctx, n: Expr.IsTruth) Writer.Error!void {
    try writeExpr(w, ctx, n.expr, 31);
    try w.writeAll(if (n.negated) " IS NOT " else " IS ");
    try w.writeAll(enumText(@TypeOf(n.value), n.value, .{
        .true_ = "TRUE",
        .false_ = "FALSE",
        .unknown = "UNKNOWN",
    }));
}

fn printIsDistinctFrom(w: *Writer, ctx: Ctx, n: Expr.IsDistinctFrom) Writer.Error!void {
    try writeExpr(w, ctx, n.left, 31);
    try w.writeAll(if (n.negated) " IS NOT DISTINCT FROM " else " IS DISTINCT FROM ");
    try writeExpr(w, ctx, n.right, 31);
}

fn printBetween(w: *Writer, ctx: Ctx, b: Expr.Between) Writer.Error!void {
    try writeExpr(w, ctx, b.expr, 31);
    try w.writeAll(if (b.negated) " NOT BETWEEN " else " BETWEEN ");
    try writeExpr(w, ctx, b.low, 31);
    try w.writeAll(" AND ");
    try writeExpr(w, ctx, b.high, 31);
}

fn printIn(w: *Writer, ctx: Ctx, n: Expr.In) Writer.Error!void {
    try writeExpr(w, ctx, n.expr, 31);
    try w.writeAll(if (n.negated) " NOT IN " else " IN ");
    switch (n.source) {
        .list => |items| try printParenList(w, ctx, "(", items, printExpr),
        .query => |q| try printParenQuery(w, ctx, q),
        .table => |qn| try printQualifiedName(w, ctx, qn),
        .table_function => |call| try printFunctionCall(w, ctx, &call),
    }
}

fn printLike(w: *Writer, ctx: Ctx, l: Expr.Like) Writer.Error!void {
    try writeExpr(w, ctx, l.expr, 31);
    if (l.negated) try w.writeAll(" NOT");
    try w.writeAll(enumText(@TypeOf(l.op), l.op, .{
        .like = " LIKE ",
        .ilike = " ILIKE ",
        .glob = " GLOB ",
        .regexp = " REGEXP ",
        .match = " MATCH ",
        .similar = " SIMILAR TO ",
    }));
    try writeExpr(w, ctx, l.pattern, 31);
    if (l.escape) |esc| {
        try w.writeAll(" ESCAPE ");
        try writeExpr(w, ctx, esc, 31);
    }
}

fn printCase(w: *Writer, ctx: Ctx, c: Expr.Case) Writer.Error!void {
    try w.writeAll("CASE");
    if (c.operand) |operand| {
        try w.writeByte(' ');
        try writeExpr(w, ctx, operand, 0);
    }
    for (c.whens.constItems()) |when| {
        try w.writeAll(" WHEN ");
        try writeExpr(w, ctx, when.condition, 0);
        try w.writeAll(" THEN ");
        try writeExpr(w, ctx, when.result, 0);
    }
    try printOptKeywordExpr(w, ctx, " ELSE ", c.else_);
    try w.writeAll(" END");
}

fn printCast(w: *Writer, ctx: Ctx, c: Expr.Cast) Writer.Error!void {
    try w.writeAll("CAST(");
    try writeExpr(w, ctx, c.expr, 0);
    try w.writeAll(" AS ");
    try printTypeName(w, ctx, &c.type_name);
    try w.writeByte(')');
}

fn printExtract(w: *Writer, ctx: Ctx, x: Expr.Extract) Writer.Error!void {
    try w.writeAll("EXTRACT(");
    try printName(w, ctx, x.field);
    try w.writeAll(" FROM ");
    try writeExpr(w, ctx, x.source, 0);
    try w.writeByte(')');
}

fn printSubstring(w: *Writer, ctx: Ctx, s: Expr.Substring) Writer.Error!void {
    try w.writeAll("SUBSTRING(");
    try writeExpr(w, ctx, s.string, 0);
    try printOptKeywordExpr(w, ctx, " FROM ", s.from);
    try printOptKeywordExpr(w, ctx, " FOR ", s.for_);
    try w.writeByte(')');
}

fn printTrim(w: *Writer, ctx: Ctx, tr: Expr.Trim) Writer.Error!void {
    try w.writeAll("TRIM(");
    try w.writeAll(enumText(@TypeOf(tr.mode), tr.mode, .{
        .both = "",
        .leading = "LEADING ",
        .trailing = "TRAILING ",
    }));
    if (tr.chars) |chars| {
        try writeExpr(w, ctx, chars, 0);
        try w.writeAll(" FROM ");
    }
    try writeExpr(w, ctx, tr.source, 0);
    try w.writeByte(')');
}

fn printPosition(w: *Writer, ctx: Ctx, p: Expr.Position) Writer.Error!void {
    try w.writeAll("POSITION(");
    try writeExpr(w, ctx, p.substring, 0);
    try w.writeAll(" IN ");
    try writeExpr(w, ctx, p.string, 0);
    try w.writeByte(')');
}

fn printOverlay(w: *Writer, ctx: Ctx, o: Expr.Overlay) Writer.Error!void {
    try w.writeAll("OVERLAY(");
    try writeExpr(w, ctx, o.string, 0);
    try w.writeAll(" PLACING ");
    try writeExpr(w, ctx, o.placing, 0);
    try w.writeAll(" FROM ");
    try writeExpr(w, ctx, o.from, 0);
    try printOptKeywordExpr(w, ctx, " FOR ", o.for_);
    try w.writeByte(')');
}

fn printArrayExpr(w: *Writer, ctx: Ctx, a: Expr.Array) Writer.Error!void {
    switch (a) {
        .elements => |items| try printDelimitedList(w, ctx, "ARRAY[", ']', items, printExpr),
        .query => |q| {
            try w.writeAll("ARRAY");
            try printParenQuery(w, ctx, q);
        },
    }
}

fn printSubscript(w: *Writer, ctx: Ctx, s: Expr.Subscript) Writer.Error!void {
    try writeExpr(w, ctx, s.base, 90);
    try w.writeByte('[');
    if (s.slice) |slice| {
        if (slice.lower) |lower| try writeExpr(w, ctx, lower, 0);
        try w.writeByte(':');
        if (slice.upper) |upper| try writeExpr(w, ctx, upper, 0);
    } else if (s.index) |index| {
        try writeExpr(w, ctx, index, 0);
    }
    try w.writeByte(']');
}

fn printFieldAccess(w: *Writer, ctx: Ctx, f: Expr.Field) Writer.Error!void {
    try writeExpr(w, ctx, f.base, 90);
    try w.writeByte('.');
    try printName(w, ctx, f.name);
}

fn printCollate(w: *Writer, ctx: Ctx, c: Expr.Collate) Writer.Error!void {
    try writeExpr(w, ctx, c.expr, 90);
    try w.writeAll(" COLLATE ");
    try printName(w, ctx, c.name);
}

fn printTypedLiteral(w: *Writer, ctx: Ctx, tl: Expr.TypedLiteral) Writer.Error!void {
    try printTypeName(w, ctx, &tl.type_name);
    try w.writeByte(' ');
    try printStringLiteral(w, tl.value);
}

fn printQuantified(w: *Writer, ctx: Ctx, q: Expr.Quantified) Writer.Error!void {
    try writeExpr(w, ctx, q.left, 31);
    try w.print(" {s} ", .{binaryOpText(q.op)});
    try w.writeAll(enumText(@TypeOf(q.quantifier), q.quantifier, .{
        .any = "ANY (",
        .some = "SOME (",
        .all = "ALL (",
    }));
    if (q.right.kind == .subquery) {
        try printQuery(w, ctx, q.right.kind.subquery);
    } else {
        try writeExpr(w, ctx, q.right, 0);
    }
    try w.writeByte(')');
}

pub fn printFunctionArg(w: *Writer, ctx: Ctx, arg: ast.FunctionCall.Arg) Writer.Error!void {
    switch (arg) {
        .expr => |e| try writeExpr(w, ctx, e, 0),
        .named => |n| {
            try printName(w, ctx, n.name);
            try w.writeAll(if (n.fat_arrow) " => " else " := ");
            try writeExpr(w, ctx, n.value, 0);
        },
    }
}

/// Print a function call.
pub fn printFunctionCall(w: *Writer, ctx: Ctx, call: *const ast.FunctionCall) Writer.Error!void {
    try printQualifiedName(w, ctx, call.name);
    try w.writeByte('(');
    if (call.star) {
        try w.writeByte('*');
    } else {
        if (call.distinct) try w.writeAll("DISTINCT ");
        try printCommaList(w, ctx, call.args, ", ", printFunctionArg);
        if (call.order_by.len > 0) {
            try w.writeByte(' ');
            try printOrderBy(w, ctx, call.order_by.constItems());
        }
    }
    try w.writeByte(')');
    if (call.within_group) |items| {
        try w.writeAll(" WITHIN GROUP (");
        try printOrderBy(w, ctx, items.constItems());
        try w.writeByte(')');
    }
    if (call.filter) |filter| {
        try w.writeAll(" FILTER (WHERE ");
        try writeExpr(w, ctx, filter, 0);
        try w.writeByte(')');
    }
    if (call.over) |*window| {
        try w.writeAll(" OVER ");
        try printWindow(w, ctx, window);
    }
}

/// Print a window specification (without the OVER keyword).
pub fn printWindow(w: *Writer, ctx: Ctx, window: *const ast.Window) Writer.Error!void {
    const bare = window.name != null and window.partition_by.len == 0 and
        window.order_by.len == 0 and window.frame == null;
    if (bare) {
        try printName(w, ctx, window.name.?);
        return;
    }
    try printWindowParen(w, ctx, window);
}

/// Print a window specification in parenthesized form.
pub fn printWindowParen(w: *Writer, ctx: Ctx, window: *const ast.Window) Writer.Error!void {
    try w.writeByte('(');
    var joiner: Joiner = .{};
    if (window.name) |name| {
        try joiner.next(w);
        try printName(w, ctx, name);
    }
    if (window.partition_by.len > 0) {
        try joiner.next(w);
        try w.writeAll("PARTITION BY ");
        try printCommaList(w, ctx, window.partition_by, ", ", printExpr);
    }
    if (window.order_by.len > 0) {
        try joiner.next(w);
        try printOrderBy(w, ctx, window.order_by.constItems());
    }
    if (window.frame) |frame| {
        try joiner.next(w);
        try printFrame(w, ctx, &frame);
    }
    try w.writeByte(')');
}

pub fn printFrame(w: *Writer, ctx: Ctx, frame: *const ast.Window.Frame) Writer.Error!void {
    try w.writeAll(enumText(@TypeOf(frame.unit), frame.unit, .{
        .rows = "ROWS ",
        .range = "RANGE ",
        .groups = "GROUPS ",
    }));
    if (frame.end) |end| {
        try w.writeAll("BETWEEN ");
        try printFrameBound(w, ctx, &frame.start);
        try w.writeAll(" AND ");
        try printFrameBound(w, ctx, &end);
    } else {
        try printFrameBound(w, ctx, &frame.start);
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

pub fn printFrameBound(w: *Writer, ctx: Ctx, bound: *const ast.Window.Bound) Writer.Error!void {
    switch (bound.*) {
        .unbounded_preceding => try w.writeAll("UNBOUNDED PRECEDING"),
        .unbounded_following => try w.writeAll("UNBOUNDED FOLLOWING"),
        .current_row => try w.writeAll("CURRENT ROW"),
        .preceding => |e| {
            try writeExpr(w, ctx, e, 0);
            try w.writeAll(" PRECEDING");
        },
        .following => |e| {
            try writeExpr(w, ctx, e, 0);
            try w.writeAll(" FOLLOWING");
        },
    }
}

/// Print an ORDER BY clause including the keywords.
pub fn printOrderItem(w: *Writer, ctx: Ctx, item: *const ast.OrderItem) Writer.Error!void {
    try writeExpr(w, ctx, item.expr, 0);
    try printOrderNulls(w, item.order, item.nulls);
}

pub fn printOrderBy(w: *Writer, ctx: Ctx, items: []const ast.OrderItem) Writer.Error!void {
    try w.writeAll("ORDER BY ");
    try printCommaList(w, ctx, items, ", ", printOrderItem);
}

pub fn printLimit(w: *Writer, ctx: Ctx, limit: ast.Limit) Writer.Error!void {
    if (limit.count) |count| {
        try w.writeAll(" LIMIT ");
        try writeExpr(w, ctx, count, 0);
    } else if (limit.offset == null) {
        try w.writeAll(" LIMIT ALL");
    }
    try printOptKeywordExpr(w, ctx, " OFFSET ", limit.offset);
}
