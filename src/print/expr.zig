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
        .unary => |u| {
            switch (u.op) {
                .neg => try w.writeByte('-'),
                .pos => try w.writeByte('+'),
                .not_ => try w.writeAll("NOT "),
                .bit_not => try w.writeByte('~'),
                .abs => try w.writeByte('@'),
                .sqrt => try w.writeAll("|/"),
                .cbrt => try w.writeAll("||/"),
            }
            try writeExpr(w, interner, u.expr, if (u.op == .not_) 25 else 86);
        },
        .binary => |b| {
            const bp = b.op.bindingPower();
            if (b.op == .pow) {
                try writeExpr(w, interner, b.left, bp + 1);
                try w.print(" {s} ", .{binaryOpText(b.op)});
                try writeExpr(w, interner, b.right, bp);
            } else {
                try writeExpr(w, interner, b.left, bp);
                try w.print(" {s} ", .{binaryOpText(b.op)});
                try writeExpr(w, interner, b.right, bp + 1);
            }
        },
        .is_null => |n| {
            try writeExpr(w, interner, n.expr, 31);
            try w.writeAll(if (n.negated) " IS NOT NULL" else " IS NULL");
        },
        .is_truth => |n| {
            try writeExpr(w, interner, n.expr, 31);
            try w.writeAll(if (n.negated) " IS NOT " else " IS ");
            try w.writeAll(switch (n.value) {
                .true_ => "TRUE",
                .false_ => "FALSE",
                .unknown => "UNKNOWN",
            });
        },
        .is_distinct_from => |n| {
            try writeExpr(w, interner, n.left, 31);
            try w.writeAll(if (n.negated) " IS NOT DISTINCT FROM " else " IS DISTINCT FROM ");
            try writeExpr(w, interner, n.right, 31);
        },
        .between => |b| {
            try writeExpr(w, interner, b.expr, 31);
            try w.writeAll(if (b.negated) " NOT BETWEEN " else " BETWEEN ");
            try writeExpr(w, interner, b.low, 31);
            try w.writeAll(" AND ");
            try writeExpr(w, interner, b.high, 31);
        },
        .in_ => |n| {
            try writeExpr(w, interner, n.expr, 31);
            try w.writeAll(if (n.negated) " NOT IN " else " IN ");
            switch (n.source) {
                .list => |items| {
                    try w.writeByte('(');
                    try printCommaList(w, interner, items, ", ", printExpr);
                    try w.writeByte(')');
                },
                .query => |q| {
                    try w.writeByte('(');
                    try printQuery(w, interner, q);
                    try w.writeByte(')');
                },
                .table => |qn| try printQualifiedName(w, interner, qn),
                .table_function => |call| try printFunctionCall(w, interner, &call),
            }
        },
        .like => |l| {
            try writeExpr(w, interner, l.expr, 31);
            if (l.negated) try w.writeAll(" NOT");
            try w.writeAll(switch (l.op) {
                .like => " LIKE ",
                .ilike => " ILIKE ",
                .glob => " GLOB ",
                .regexp => " REGEXP ",
                .match => " MATCH ",
                .similar => " SIMILAR TO ",
            });
            try writeExpr(w, interner, l.pattern, 31);
            if (l.escape) |esc| {
                try w.writeAll(" ESCAPE ");
                try writeExpr(w, interner, esc, 31);
            }
        },
        .case_ => |c| {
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
            if (c.else_) |els| {
                try w.writeAll(" ELSE ");
                try writeExpr(w, interner, els, 0);
            }
            try w.writeAll(" END");
        },
        .cast => |c| {
            try w.writeAll("CAST(");
            try writeExpr(w, interner, c.expr, 0);
            try w.writeAll(" AS ");
            try printTypeName(w, interner, &c.type_name);
            try w.writeByte(')');
        },
        .function_call => |*call| try printFunctionCall(w, interner, call),
        .extract => |x| {
            try w.writeAll("EXTRACT(");
            try printName(w, interner, x.field);
            try w.writeAll(" FROM ");
            try writeExpr(w, interner, x.source, 0);
            try w.writeByte(')');
        },
        .substring => |s| {
            try w.writeAll("SUBSTRING(");
            try writeExpr(w, interner, s.string, 0);
            if (s.from) |from| {
                try w.writeAll(" FROM ");
                try writeExpr(w, interner, from, 0);
            }
            if (s.for_) |for_| {
                try w.writeAll(" FOR ");
                try writeExpr(w, interner, for_, 0);
            }
            try w.writeByte(')');
        },
        .trim => |t| {
            try w.writeAll("TRIM(");
            switch (t.mode) {
                .both => {},
                .leading => try w.writeAll("LEADING "),
                .trailing => try w.writeAll("TRAILING "),
            }
            if (t.chars) |chars| {
                try writeExpr(w, interner, chars, 0);
                try w.writeAll(" FROM ");
            }
            try writeExpr(w, interner, t.source, 0);
            try w.writeByte(')');
        },
        .position => |p| {
            try w.writeAll("POSITION(");
            try writeExpr(w, interner, p.substring, 0);
            try w.writeAll(" IN ");
            try writeExpr(w, interner, p.string, 0);
            try w.writeByte(')');
        },
        .overlay => |o| {
            try w.writeAll("OVERLAY(");
            try writeExpr(w, interner, o.string, 0);
            try w.writeAll(" PLACING ");
            try writeExpr(w, interner, o.placing, 0);
            try w.writeAll(" FROM ");
            try writeExpr(w, interner, o.from, 0);
            if (o.for_) |for_| {
                try w.writeAll(" FOR ");
                try writeExpr(w, interner, for_, 0);
            }
            try w.writeByte(')');
        },
        .subquery => |q| {
            try w.writeByte('(');
            try printQuery(w, interner, q);
            try w.writeByte(')');
        },
        .exists => |q| {
            try w.writeAll("EXISTS (");
            try printQuery(w, interner, q);
            try w.writeByte(')');
        },
        .row => |items| {
            try w.writeByte('(');
            try printCommaList(w, interner, items, ", ", printExpr);
            try w.writeByte(')');
        },
        .array => |a| {
            switch (a) {
                .elements => |items| {
                    try w.writeAll("ARRAY[");
                    try printCommaList(w, interner, items, ", ", printExpr);
                    try w.writeByte(']');
                },
                .query => |q| {
                    try w.writeAll("ARRAY(");
                    try printQuery(w, interner, q);
                    try w.writeByte(')');
                },
            }
        },
        .subscript => |s| {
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
        },
        .field => |f| {
            try writeExpr(w, interner, f.base, 90);
            try w.writeByte('.');
            try printName(w, interner, f.name);
        },
        .collate => |c| {
            try writeExpr(w, interner, c.expr, 90);
            try w.writeAll(" COLLATE ");
            try printName(w, interner, c.name);
        },
        .typed_literal => |t| {
            try printTypeName(w, interner, &t.type_name);
            try w.writeByte(' ');
            try printStringLiteral(w, t.value);
        },
        .quantified => |q| {
            try writeExpr(w, interner, q.left, 31);
            try w.print(" {s} ", .{binaryOpText(q.op)});
            try w.writeAll(switch (q.quantifier) {
                .any => "ANY (",
                .some => "SOME (",
                .all => "ALL (",
            });
            if (q.right.kind == .subquery) {
                try printQuery(w, interner, q.right.kind.subquery);
            } else {
                try writeExpr(w, interner, q.right, 0);
            }
            try w.writeByte(')');
        },
    }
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
    try w.writeByte('(');
    var first = true;
    if (window.name) |name| {
        try printName(w, interner, name);
        first = false;
    }
    if (window.partition_by.len > 0) {
        if (!first) try w.writeByte(' ');
        try w.writeAll("PARTITION BY ");
        try printCommaList(w, interner, window.partition_by, ", ", printExpr);
        first = false;
    }
    if (window.order_by.len > 0) {
        if (!first) try w.writeByte(' ');
        try printOrderBy(w, interner, window.order_by.constItems());
        first = false;
    }
    if (window.frame) |frame| {
        if (!first) try w.writeByte(' ');
        try printFrame(w, interner, &frame);
    }
    try w.writeByte(')');
}

pub fn printFrame(w: *Writer, interner: *const Interner, frame: *const ast.Window.Frame) Writer.Error!void {
    try w.writeAll(switch (frame.unit) {
        .rows => "ROWS ",
        .range => "RANGE ",
        .groups => "GROUPS ",
    });
    if (frame.end) |end| {
        try w.writeAll("BETWEEN ");
        try printFrameBound(w, interner, &frame.start);
        try w.writeAll(" AND ");
        try printFrameBound(w, interner, &end);
    } else {
        try printFrameBound(w, interner, &frame.start);
    }
    if (frame.exclude) |exclude| {
        try w.writeAll(switch (exclude) {
            .current_row => " EXCLUDE CURRENT ROW",
            .group => " EXCLUDE GROUP",
            .ties => " EXCLUDE TIES",
            .no_others => " EXCLUDE NO OTHERS",
        });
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
    if (item.order) |order| {
        try w.writeAll(switch (order) {
            .asc => " ASC",
            .desc => " DESC",
        });
    }
    if (item.nulls) |nulls| {
        try w.writeAll(switch (nulls) {
            .first => " NULLS FIRST",
            .last => " NULLS LAST",
        });
    }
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
    if (limit.offset) |offset| {
        try w.writeAll(" OFFSET ");
        try writeExpr(w, interner, offset, 0);
    }
}
