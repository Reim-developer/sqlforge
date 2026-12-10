//! Canonical SQL printing: AST to text.
//!
//! Printing is precedence-aware: parentheses are emitted exactly
//! where re-parsing would otherwise regroup the tree, so
//! parse/print/parse yields a structurally equal AST.

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const interner_mod = @import("interner");
const mem = @import("mem");
const Interner = interner_mod.Interner;

const Writer = std.Io.Writer;
const Expr = ast.Expr;

fn isBareIdent(text: []const u8) bool {
    if (text.len == 0) return false;
    const first = text[0];
    if (!(std.ascii.isAlphabetic(first) or first == '_' or first >= 0x80)) return false;
    for (text[1..]) |c| {
        if (!(std.ascii.isAlphanumeric(c) or c == '_' or c == '$' or c >= 0x80)) return false;
    }
    if (lexer.classifyKeyword(text)) |kw| {
        return !isHardReserved(kw);
    }
    return true;
}

/// Mirror of the parser's hard-reserved set: names that must be
/// quoted to re-parse as identifiers.
fn isHardReserved(kw: lexer.Keyword) bool {
    return switch (kw) {
        .select,
        .from,
        .where,
        .having,
        .and_,
        .or_,
        .not,
        .as,
        .on,
        .using,
        .join,
        .inner,
        .left,
        .right,
        .full,
        .cross,
        .natural,
        .case,
        .when,
        .then,
        .else_,
        .end,
        .between,
        .in_,
        .is,
        .like,
        .ilike,
        .glob,
        .regexp,
        .match,
        .similar,
        .exists,
        .distinct,
        .all,
        .union_,
        .intersect,
        .except,
        .with,
        .recursive,
        .values,
        .into,
        .returning,
        .fetch,
        .window,
        .over,
        .partition,
        .filter,
        .collate,
        .escape,
        .asc,
        .desc,
        .nulls,
        .first,
        .last,
        .next,
        .only,
        .preceding,
        .following,
        .unbounded,
        .exclude,
        .ties,
        .others,
        .groups,
        .range,
        .rows,
        .within,
        .materialized,
        .isnull,
        .notnull,
        .true_,
        .false_,
        .null,
        .unknown,
        .current_date,
        .current_time,
        .current_timestamp,
        .current_user,
        .session_user,
        .cast,
        .insert,
        .update,
        .delete,
        .create,
        .drop,
        .alter,
        .begin,
        .commit,
        .rollback,
        .savepoint,
        .release,
        .explain,
        .pragma,
        .vacuum,
        .analyze,
        .reindex,
        .attach,
        .detach,
        .replace,
        .do,
        .nothing,
        .conflict,
        => true,
        else => false,
    };
}

/// Print an identifier, quoting it when a bare form would not
/// re-parse as the same identifier.
pub fn printName(w: *Writer, interner: *const Interner, name: ast.Name) Writer.Error!void {
    const text = interner.str(name.id);
    if (isBareIdent(text)) {
        try w.writeAll(text);
        return;
    }
    try w.writeByte('"');
    for (text) |c| {
        if (c == '"') try w.writeByte('"');
        try w.writeByte(c);
    }
    try w.writeByte('"');
}

/// Print a dotted name.
pub fn printQualifiedName(w: *Writer, interner: *const Interner, qn: ast.QualifiedName) Writer.Error!void {
    for (qn.parts.constItems(), 0..) |part, i| {
        if (i > 0) try w.writeByte('.');
        try printName(w, interner, part);
    }
}

fn printStringLiteral(w: *Writer, value: []const u8) Writer.Error!void {
    try w.writeByte('\'');
    for (value) |c| {
        if (c == '\'') try w.writeByte('\'');
        try w.writeByte(c);
    }
    try w.writeByte('\'');
}

fn printLiteral(w: *Writer, lit: ast.Literal) Writer.Error!void {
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

fn printParameter(w: *Writer, interner: *const Interner, param: ast.Parameter) Writer.Error!void {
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

/// Canonical operator spellings, indexed by operator tag.
/// Custom operators print their stored text.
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

fn binaryOpText(op: ast.BinaryOp) []const u8 {
    if (op == .custom) return op.custom;
    return binary_op_texts[@backingInt(std.meta.activeTag(op))];
}

fn exprBp(e: *const Expr) u8 {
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

fn writeExpr(w: *Writer, interner: *const Interner, e: *const Expr, ctx_bp: u8) Writer.Error!void {
    if (exprBp(e) < ctx_bp) {
        try w.writeByte('(');
        try writeExprInner(w, interner, e);
        try w.writeByte(')');
        return;
    }
    try writeExprInner(w, interner, e);
}

fn writeExprInner(w: *Writer, interner: *const Interner, e: *const Expr) Writer.Error!void {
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
                    for (items.constItems(), 0..) |item, i| {
                        if (i > 0) try w.writeAll(", ");
                        try writeExpr(w, interner, item, 0);
                    }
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
            for (items.constItems(), 0..) |item, i| {
                if (i > 0) try w.writeAll(", ");
                try writeExpr(w, interner, item, 0);
            }
            try w.writeByte(')');
        },
        .array => |a| {
            switch (a) {
                .elements => |items| {
                    try w.writeAll("ARRAY[");
                    for (items.constItems(), 0..) |item, i| {
                        if (i > 0) try w.writeAll(", ");
                        try writeExpr(w, interner, item, 0);
                    }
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

/// Print a type name.
pub fn printTypeName(w: *Writer, interner: *const Interner, ty: *const ast.TypeName) Writer.Error!void {
    for (ty.names.constItems(), 0..) |name, i| {
        if (i > 0) try w.writeByte(' ');
        try printName(w, interner, name);
    }
    if (ty.params.len > 0) {
        try w.writeByte('(');
        for (ty.params.constItems(), 0..) |p, i| {
            if (i > 0) try w.writeAll(", ");
            try w.print("{d}", .{p});
        }
        try w.writeByte(')');
    }
    for (ty.array_dims.constItems()) |dim| {
        try w.writeByte('[');
        if (dim) |d| try w.print("{d}", .{d});
        try w.writeByte(']');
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
        for (call.args.constItems(), 0..) |arg, i| {
            if (i > 0) try w.writeAll(", ");
            switch (arg) {
                .expr => |e| try writeExpr(w, interner, e, 0),
                .named => |n| {
                    try printName(w, interner, n.name);
                    try w.writeAll(if (n.fat_arrow) " => " else " := ");
                    try writeExpr(w, interner, n.value, 0);
                },
            }
        }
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
        for (window.partition_by.constItems(), 0..) |e, i| {
            if (i > 0) try w.writeAll(", ");
            try writeExpr(w, interner, e, 0);
        }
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

fn printFrame(w: *Writer, interner: *const Interner, frame: *const ast.Window.Frame) Writer.Error!void {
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

fn printFrameBound(w: *Writer, interner: *const Interner, bound: *const ast.Window.Bound) Writer.Error!void {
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
pub fn printOrderBy(w: *Writer, interner: *const Interner, items: []const ast.OrderItem) Writer.Error!void {
    try w.writeAll("ORDER BY ");
    for (items, 0..) |*item, i| {
        if (i > 0) try w.writeAll(", ");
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
}

fn printLimit(w: *Writer, interner: *const Interner, limit: ast.Limit) Writer.Error!void {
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

/// Print a query.
pub fn printQuery(w: *Writer, interner: *const Interner, q: *const ast.Query) Writer.Error!void {
    if (q.with) |with| {
        try w.writeAll("WITH ");
        if (with.recursive) try w.writeAll("RECURSIVE ");
        for (with.ctes.constItems(), 0..) |*cte, i| {
            if (i > 0) try w.writeAll(", ");
            try printName(w, interner, cte.name);
            if (cte.columns.len > 0) {
                try w.writeAll(" (");
                for (cte.columns.constItems(), 0..) |col, j| {
                    if (j > 0) try w.writeAll(", ");
                    try printName(w, interner, col);
                }
                try w.writeByte(')');
            }
            try w.writeAll(" AS ");
            if (cte.materialized) |m| {
                try w.writeAll(if (m) "MATERIALIZED " else "NOT MATERIALIZED ");
            }
            try w.writeByte('(');
            try printQuery(w, interner, cte.query);
            try w.writeByte(')');
        }
        try w.writeByte(' ');
    }
    try printQueryBody(w, interner, q.body, 0);
    if (q.order_by.len > 0) {
        try w.writeByte(' ');
        try printOrderBy(w, interner, q.order_by.constItems());
    }
    if (q.limit) |limit| try printLimit(w, interner, limit);
}

fn setOpPrec(op: @FieldType(ast.QueryBody.SetOp, "op")) u8 {
    return switch (op) {
        .intersect => 2,
        .union_, .except => 1,
    };
}

fn printQueryBody(w: *Writer, interner: *const Interner, body: *const ast.QueryBody, ctx_prec: u8) Writer.Error!void {
    switch (body.kind) {
        .select => |*core| try printSelectCore(w, interner, core),
        .values => |rows| try printValues(w, interner, rows),
        .paren => |q| {
            try w.writeByte('(');
            try printQuery(w, interner, q);
            try w.writeByte(')');
        },
        .set_op => |*so| {
            const prec = setOpPrec(so.op);
            if (prec < ctx_prec) {
                try w.writeByte('(');
                try printSetOp(w, interner, so);
                try w.writeByte(')');
                return;
            }
            try printSetOp(w, interner, so);
        },
    }
}

fn printSetOp(w: *Writer, interner: *const Interner, so: *const ast.QueryBody.SetOp) Writer.Error!void {
    const prec = setOpPrec(so.op);
    try printQueryBody(w, interner, so.left, prec);
    try w.writeAll(switch (so.op) {
        .union_ => " UNION",
        .intersect => " INTERSECT",
        .except => " EXCEPT",
    });
    if (so.all) try w.writeAll(" ALL");
    try w.writeByte(' ');
    try printQueryBody(w, interner, so.right, prec + 1);
}

fn printValues(w: *Writer, interner: *const Interner, rows: []const mem.SmallVector(*Expr, 4)) Writer.Error!void {
    try w.writeAll("VALUES ");
    for (rows, 0..) |row, i| {
        if (i > 0) try w.writeAll(", ");
        try w.writeByte('(');
        for (row.constItems(), 0..) |e, j| {
            if (j > 0) try w.writeAll(", ");
            try writeExpr(w, interner, e, 0);
        }
        try w.writeByte(')');
    }
}

fn printSelectCore(w: *Writer, interner: *const Interner, core: *const ast.SelectCore) Writer.Error!void {
    try w.writeAll("SELECT ");
    switch (core.distinct) {
        .all => {},
        .distinct => try w.writeAll("DISTINCT "),
        .distinct_on => |exprs| {
            try w.writeAll("DISTINCT ON (");
            for (exprs.constItems(), 0..) |e, i| {
                if (i > 0) try w.writeAll(", ");
                try writeExpr(w, interner, e, 0);
            }
            try w.writeAll(") ");
        },
    }
    try printSelectList(w, interner, core.items.constItems());
    if (core.from.len > 0) {
        try w.writeAll(" FROM ");
        for (core.from.constItems(), 0..) |*t, i| {
            if (i > 0) try w.writeAll(", ");
            try printTableExpr(w, interner, t);
        }
    }
    if (core.where) |where| {
        try w.writeAll(" WHERE ");
        try writeExpr(w, interner, where, 0);
    }
    if (core.group_by.len > 0) {
        try w.writeAll(" GROUP BY ");
        for (core.group_by.constItems(), 0..) |*item, i| {
            if (i > 0) try w.writeAll(", ");
            try printGroupItem(w, interner, item);
        }
    }
    if (core.having) |having| {
        try w.writeAll(" HAVING ");
        try writeExpr(w, interner, having, 0);
    }
    if (core.windows.len > 0) {
        try w.writeAll(" WINDOW ");
        for (core.windows.constItems(), 0..) |*def, i| {
            if (i > 0) try w.writeAll(", ");
            try printName(w, interner, def.name);
            try w.writeAll(" AS ");
            try printWindow(w, interner, &def.window);
        }
    }
}

fn printGroupItem(w: *Writer, interner: *const Interner, item: *const ast.GroupItem) Writer.Error!void {
    switch (item.*) {
        .expr => |e| try writeExpr(w, interner, e, 0),
        .rollup => |exprs| {
            try w.writeAll("ROLLUP (");
            for (exprs.constItems(), 0..) |e, i| {
                if (i > 0) try w.writeAll(", ");
                try writeExpr(w, interner, e, 0);
            }
            try w.writeByte(')');
        },
        .cube => |exprs| {
            try w.writeAll("CUBE (");
            for (exprs.constItems(), 0..) |e, i| {
                if (i > 0) try w.writeAll(", ");
                try writeExpr(w, interner, e, 0);
            }
            try w.writeByte(')');
        },
        .grouping_sets => |items| {
            try w.writeAll("GROUPING SETS (");
            for (items, 0..) |*sub, i| {
                if (i > 0) try w.writeAll(", ");
                try printGroupItem(w, interner, sub);
            }
            try w.writeByte(')');
        },
        .empty => try w.writeAll("()"),
    }
}

/// Print a select list.
pub fn printSelectList(w: *Writer, interner: *const Interner, items: []const ast.SelectItem) Writer.Error!void {
    for (items, 0..) |*item, i| {
        if (i > 0) try w.writeAll(", ");
        switch (item.kind) {
            .star => try w.writeByte('*'),
            .qualified_star => |qn| {
                try printQualifiedName(w, interner, qn);
                try w.writeAll(".*");
            },
            .expr => |ae| {
                try writeExpr(w, interner, ae.expr, 0);
                if (ae.alias) |alias| {
                    try w.writeAll(" AS ");
                    try printName(w, interner, alias);
                }
            },
        }
    }
}

fn printTableAlias(w: *Writer, interner: *const Interner, alias: ast.TableAlias) Writer.Error!void {
    try w.writeAll(" AS ");
    try printName(w, interner, alias.name);
    if (alias.columns.len > 0) {
        try w.writeAll(" (");
        for (alias.columns.constItems(), 0..) |col, i| {
            if (i > 0) try w.writeAll(", ");
            try printName(w, interner, col);
        }
        try w.writeByte(')');
    }
}

/// Print a table expression.
pub fn printTableExpr(w: *Writer, interner: *const Interner, t: *const ast.TableExpr) Writer.Error!void {
    if (t.lateral) try w.writeAll("LATERAL ");
    switch (t.kind) {
        .table => |*ref| {
            try printQualifiedName(w, interner, ref.name);
            if (ref.alias) |alias| try printTableAlias(w, interner, alias);
            if (ref.indexed_by) |idx| {
                try w.writeAll(" INDEXED BY ");
                try printName(w, interner, idx);
            } else if (ref.not_indexed) {
                try w.writeAll(" NOT INDEXED");
            }
        },
        .subquery => |*sq| {
            try w.writeByte('(');
            try printQuery(w, interner, sq.query);
            try w.writeByte(')');
            if (sq.alias) |alias| try printTableAlias(w, interner, alias);
        },
        .function => |*f| {
            try printFunctionCall(w, interner, &f.call);
            if (f.with_ordinality) try w.writeAll(" WITH ORDINALITY");
            if (f.alias) |alias| try printTableAlias(w, interner, alias);
        },
        .values => |*v| {
            try printValues(w, interner, v.rows);
            if (v.alias) |alias| try printTableAlias(w, interner, alias);
        },
        .join => |*j| {
            try printTableExpr(w, interner, j.left);
            try w.writeByte(' ');
            if (j.natural) try w.writeAll("NATURAL ");
            try w.writeAll(switch (j.kind) {
                .cross => "CROSS JOIN ",
                .inner => "JOIN ",
                .left => "LEFT JOIN ",
                .right => "RIGHT JOIN ",
                .full => "FULL JOIN ",
            });
            try printTableExpr(w, interner, j.right);
            if (j.constraint) |constraint| {
                switch (constraint) {
                    .on => |e| {
                        try w.writeAll(" ON ");
                        try writeExpr(w, interner, e, 0);
                    },
                    .using => |cols| {
                        try w.writeAll(" USING (");
                        for (cols.constItems(), 0..) |col, i| {
                            if (i > 0) try w.writeAll(", ");
                            try printName(w, interner, col);
                        }
                        try w.writeByte(')');
                    },
                }
            }
        },
        .paren => |inner| {
            try w.writeByte('(');
            try printTableExpr(w, interner, inner);
            try w.writeByte(')');
        },
    }
}

fn conflictAlgoText(algo: ast.ConflictAlgo) []const u8 {
    return switch (algo) {
        .rollback => "ROLLBACK",
        .abort => "ABORT",
        .fail => "FAIL",
        .ignore => "IGNORE",
        .replace => "REPLACE",
    };
}

fn printAssignments(w: *Writer, interner: *const Interner, assignments: []const ast.Assignment) Writer.Error!void {
    for (assignments, 0..) |*a, i| {
        if (i > 0) try w.writeAll(", ");
        if (a.columns.len == 1) {
            try printName(w, interner, a.columns.constItems()[0]);
        } else {
            try w.writeByte('(');
            for (a.columns.constItems(), 0..) |col, j| {
                if (j > 0) try w.writeAll(", ");
                try printName(w, interner, col);
            }
            try w.writeByte(')');
        }
        try w.writeAll(" = ");
        switch (a.value) {
            .expr => |e| try writeExpr(w, interner, e, 0),
            .query => |q| {
                try w.writeByte('(');
                try printQuery(w, interner, q);
                try w.writeByte(')');
            },
            .default => try w.writeAll("DEFAULT"),
        }
    }
}

fn printIndexedColumn(w: *Writer, interner: *const Interner, col: *const ast.IndexedColumn) Writer.Error!void {
    switch (col.kind) {
        .column => |name| try printName(w, interner, name),
        .expr => |e| {
            try w.writeByte('(');
            try writeExpr(w, interner, e, 0);
            try w.writeByte(')');
        },
    }
    if (col.collate) |name| {
        try w.writeAll(" COLLATE ");
        try printName(w, interner, name);
    }
    if (col.opclass) |opclass| {
        try w.writeByte(' ');
        try printQualifiedName(w, interner, opclass);
    }
    if (col.order) |order| {
        try w.writeAll(switch (order) {
            .asc => " ASC",
            .desc => " DESC",
        });
    }
    if (col.nulls) |nulls| {
        try w.writeAll(switch (nulls) {
            .first => " NULLS FIRST",
            .last => " NULLS LAST",
        });
    }
}

fn printFkAction(w: *Writer, action: ast.ForeignKey.Action) Writer.Error!void {
    try w.writeAll(switch (action) {
        .cascade => "CASCADE",
        .restrict => "RESTRICT",
        .set_null => "SET NULL",
        .set_default => "SET DEFAULT",
        .no_action => "NO ACTION",
    });
}

fn printForeignKey(w: *Writer, interner: *const Interner, fk: *const ast.ForeignKey) Writer.Error!void {
    try printQualifiedName(w, interner, fk.table);
    if (fk.columns.len > 0) {
        try w.writeAll(" (");
        for (fk.columns.constItems(), 0..) |col, i| {
            if (i > 0) try w.writeAll(", ");
            try printName(w, interner, col);
        }
        try w.writeByte(')');
    }
    if (fk.on_delete) |action| {
        try w.writeAll(" ON DELETE ");
        try printFkAction(w, action);
    }
    if (fk.on_update) |action| {
        try w.writeAll(" ON UPDATE ");
        try printFkAction(w, action);
    }
    if (fk.match) |m| {
        try w.writeAll(switch (m) {
            .full => " MATCH FULL",
            .partial => " MATCH PARTIAL",
            .simple => " MATCH SIMPLE",
        });
    }
    if (fk.deferrable) |d| {
        try w.writeAll(" DEFERRABLE");
        if (d.initially_deferred) try w.writeAll(" INITIALLY DEFERRED");
    }
}

fn printColumnConstraint(w: *Writer, interner: *const Interner, c: *const ast.ColumnConstraint) Writer.Error!void {
    if (c.name) |name| {
        try w.writeAll("CONSTRAINT ");
        try printName(w, interner, name);
        try w.writeByte(' ');
    }
    switch (c.kind) {
        .primary_key => |pk| {
            try w.writeAll("PRIMARY KEY");
            if (pk.order) |order| {
                try w.writeAll(switch (order) {
                    .asc => " ASC",
                    .desc => " DESC",
                });
            }
            if (pk.conflict) |algo| try w.print(" ON CONFLICT {s}", .{conflictAlgoText(algo)});
            if (pk.autoincrement) try w.writeAll(" AUTOINCREMENT");
        },
        .not_null => |nn| {
            try w.writeAll("NOT NULL");
            if (nn.conflict) |algo| try w.print(" ON CONFLICT {s}", .{conflictAlgoText(algo)});
        },
        .null_ => try w.writeAll("NULL"),
        .unique => |uq| {
            try w.writeAll("UNIQUE");
            if (uq.conflict) |algo| try w.print(" ON CONFLICT {s}", .{conflictAlgoText(algo)});
        },
        .check => |e| {
            try w.writeAll("CHECK (");
            try writeExpr(w, interner, e, 0);
            try w.writeByte(')');
        },
        .default => |e| {
            try w.writeAll("DEFAULT ");
            try writeExpr(w, interner, e, 0);
        },
        .references => |*fk| {
            try w.writeAll("REFERENCES ");
            try printForeignKey(w, interner, fk);
        },
        .collate => |name| {
            try w.writeAll("COLLATE ");
            try printName(w, interner, name);
        },
        .generated => |g| {
            switch (g) {
                .stored => |e| {
                    try w.writeAll("GENERATED ALWAYS AS (");
                    try writeExpr(w, interner, e, 0);
                    try w.writeAll(") STORED");
                },
                .virtual => |e| {
                    try w.writeAll("GENERATED ALWAYS AS (");
                    try writeExpr(w, interner, e, 0);
                    try w.writeAll(") VIRTUAL");
                },
                .identity_always => |opts| {
                    try w.writeAll("GENERATED ALWAYS AS IDENTITY");
                    if (opts) |raw| try w.print(" ({s})", .{raw});
                },
                .identity_by_default => |opts| {
                    try w.writeAll("GENERATED BY DEFAULT AS IDENTITY");
                    if (opts) |raw| try w.print(" ({s})", .{raw});
                },
            }
        },
    }
}

fn printColumnDef(w: *Writer, interner: *const Interner, def: *const ast.ColumnDef) Writer.Error!void {
    try printName(w, interner, def.name);
    if (def.type_name) |*ty| {
        try w.writeByte(' ');
        try printTypeName(w, interner, ty);
    }
    for (def.constraints.constItems()) |*c| {
        try w.writeByte(' ');
        try printColumnConstraint(w, interner, c);
    }
}

fn printTableConstraint(w: *Writer, interner: *const Interner, c: *const ast.TableConstraint) Writer.Error!void {
    if (c.name) |name| {
        try w.writeAll("CONSTRAINT ");
        try printName(w, interner, name);
        try w.writeByte(' ');
    }
    switch (c.kind) {
        .primary_key => |*key| {
            try w.writeAll("PRIMARY KEY (");
            for (key.columns.constItems(), 0..) |*col, i| {
                if (i > 0) try w.writeAll(", ");
                try printIndexedColumn(w, interner, col);
            }
            try w.writeByte(')');
            if (key.conflict) |algo| try w.print(" ON CONFLICT {s}", .{conflictAlgoText(algo)});
        },
        .unique => |*key| {
            try w.writeAll("UNIQUE (");
            for (key.columns.constItems(), 0..) |*col, i| {
                if (i > 0) try w.writeAll(", ");
                try printIndexedColumn(w, interner, col);
            }
            try w.writeByte(')');
            if (key.conflict) |algo| try w.print(" ON CONFLICT {s}", .{conflictAlgoText(algo)});
        },
        .check => |e| {
            try w.writeAll("CHECK (");
            try writeExpr(w, interner, e, 0);
            try w.writeByte(')');
        },
        .foreign_key => |*fkc| {
            try w.writeAll("FOREIGN KEY (");
            for (fkc.columns.constItems(), 0..) |col, i| {
                if (i > 0) try w.writeAll(", ");
                try printName(w, interner, col);
            }
            try w.writeAll(") REFERENCES ");
            try printForeignKey(w, interner, &fkc.fk);
        },
    }
}

/// Print one statement (without a trailing semicolon).
pub fn printStatement(w: *Writer, interner: *const Interner, stmt: *const ast.Statement) Writer.Error!void {
    switch (stmt.kind) {
        .query => |q| try printQuery(w, interner, q),
        .insert => |*ins| {
            if (ins.with) |with| {
                try printWithPrefix(w, interner, &with);
            }
            try w.writeAll(if (ins.replace) "REPLACE" else "INSERT");
            if (ins.or_conflict) |algo| try w.print(" OR {s}", .{conflictAlgoText(algo)});
            try w.writeAll(" INTO ");
            try printQualifiedName(w, interner, ins.table);
            if (ins.alias) |alias| {
                try w.writeAll(" AS ");
                try printName(w, interner, alias);
            }
            if (ins.columns.len > 0) {
                try w.writeAll(" (");
                for (ins.columns.constItems(), 0..) |col, i| {
                    if (i > 0) try w.writeAll(", ");
                    try printName(w, interner, col);
                }
                try w.writeByte(')');
            }
            try w.writeByte(' ');
            switch (ins.source) {
                .values => |rows| try printValues(w, interner, rows),
                .query => |q| try printQuery(w, interner, q),
                .default_values => try w.writeAll("DEFAULT VALUES"),
            }
            if (ins.on_conflict) |*oc| {
                try w.writeAll(" ON CONFLICT");
                if (oc.target) |*target| {
                    if (target.constraint_name) |name| {
                        try w.writeAll(" ON CONSTRAINT ");
                        try printName(w, interner, name);
                    } else if (target.columns.len > 0) {
                        try w.writeAll(" (");
                        for (target.columns.constItems(), 0..) |*col, i| {
                            if (i > 0) try w.writeAll(", ");
                            try printIndexedColumn(w, interner, col);
                        }
                        try w.writeByte(')');
                    }
                    if (target.where) |where| {
                        try w.writeAll(" WHERE ");
                        try writeExpr(w, interner, where, 0);
                    }
                }
                switch (oc.action) {
                    .nothing => try w.writeAll(" DO NOTHING"),
                    .update => |*ua| {
                        try w.writeAll(" DO UPDATE SET ");
                        try printAssignments(w, interner, ua.assignments.constItems());
                        if (ua.where) |where| {
                            try w.writeAll(" WHERE ");
                            try writeExpr(w, interner, where, 0);
                        }
                    },
                }
            }
            if (ins.returning.len > 0) {
                try w.writeAll(" RETURNING ");
                try printSelectList(w, interner, ins.returning.constItems());
            }
        },
        .update => |*upd| {
            if (upd.with) |with| try printWithPrefix(w, interner, &with);
            try w.writeAll("UPDATE");
            if (upd.or_conflict) |algo| try w.print(" OR {s}", .{conflictAlgoText(algo)});
            try w.writeByte(' ');
            try printTableRef(w, interner, &upd.table);
            try w.writeAll(" SET ");
            try printAssignments(w, interner, upd.assignments.constItems());
            if (upd.from.len > 0) {
                try w.writeAll(" FROM ");
                for (upd.from.constItems(), 0..) |*t, i| {
                    if (i > 0) try w.writeAll(", ");
                    try printTableExpr(w, interner, t);
                }
            }
            if (upd.where) |where| {
                try w.writeAll(" WHERE ");
                try writeExpr(w, interner, where, 0);
            }
            if (upd.returning.len > 0) {
                try w.writeAll(" RETURNING ");
                try printSelectList(w, interner, upd.returning.constItems());
            }
            if (upd.order_by.len > 0) {
                try w.writeByte(' ');
                try printOrderBy(w, interner, upd.order_by.constItems());
            }
            if (upd.limit) |limit| try printLimit(w, interner, limit);
        },
        .delete => |*del| {
            if (del.with) |with| try printWithPrefix(w, interner, &with);
            try w.writeAll("DELETE FROM ");
            try printTableRef(w, interner, &del.table);
            if (del.using.len > 0) {
                try w.writeAll(" USING ");
                for (del.using.constItems(), 0..) |*t, i| {
                    if (i > 0) try w.writeAll(", ");
                    try printTableExpr(w, interner, t);
                }
            }
            if (del.where) |where| {
                try w.writeAll(" WHERE ");
                try writeExpr(w, interner, where, 0);
            }
            if (del.returning.len > 0) {
                try w.writeAll(" RETURNING ");
                try printSelectList(w, interner, del.returning.constItems());
            }
            if (del.order_by.len > 0) {
                try w.writeByte(' ');
                try printOrderBy(w, interner, del.order_by.constItems());
            }
            if (del.limit) |limit| try printLimit(w, interner, limit);
        },
        .create_table => |*ct| {
            try w.writeAll("CREATE ");
            if (ct.temp) try w.writeAll("TEMP ");
            try w.writeAll("TABLE ");
            if (ct.if_not_exists) try w.writeAll("IF NOT EXISTS ");
            try printQualifiedName(w, interner, ct.name);
            if (ct.as_query) |q| {
                if (ct.as_columns.len > 0) {
                    try w.writeAll(" (");
                    for (ct.as_columns.constItems(), 0..) |col, i| {
                        if (i > 0) try w.writeAll(", ");
                        try printName(w, interner, col);
                    }
                    try w.writeByte(')');
                }
                try w.writeAll(" AS ");
                try printQuery(w, interner, q);
            } else {
                try w.writeAll(" (");
                var first = true;
                for (ct.columns.constItems()) |*def| {
                    if (!first) try w.writeAll(", ");
                    try printColumnDef(w, interner, def);
                    first = false;
                }
                for (ct.constraints.constItems()) |*c| {
                    if (!first) try w.writeAll(", ");
                    try printTableConstraint(w, interner, c);
                    first = false;
                }
                try w.writeByte(')');
                var opts: usize = 0;
                if (ct.without_rowid) {
                    try w.writeAll(" WITHOUT ROWID");
                    opts += 1;
                }
                if (ct.strict) {
                    if (opts > 0) try w.writeByte(',');
                    try w.writeAll(" STRICT");
                    opts += 1;
                }
                if (ct.on_commit) |oc| {
                    if (opts > 0) try w.writeByte(',');
                    try w.writeAll(switch (oc) {
                        .preserve_rows => " ON COMMIT PRESERVE ROWS",
                        .delete_rows => " ON COMMIT DELETE ROWS",
                        .drop => " ON COMMIT DROP",
                    });
                    opts += 1;
                }
                if (ct.tablespace) |ts| {
                    if (opts > 0) try w.writeByte(',');
                    try w.writeAll(" TABLESPACE ");
                    try printName(w, interner, ts);
                }
            }
        },
        .create_index => |*ci| {
            try w.writeAll("CREATE ");
            if (ci.unique) try w.writeAll("UNIQUE ");
            try w.writeAll("INDEX ");
            if (ci.if_not_exists) try w.writeAll("IF NOT EXISTS ");
            if (ci.name) |name| {
                try printQualifiedName(w, interner, name);
                try w.writeByte(' ');
            }
            try w.writeAll("ON ");
            try printQualifiedName(w, interner, ci.table);
            if (ci.method) |method| {
                try w.writeAll(" USING ");
                try printName(w, interner, method);
            }
            try w.writeAll(" (");
            for (ci.columns.constItems(), 0..) |*col, i| {
                if (i > 0) try w.writeAll(", ");
                try printIndexedColumn(w, interner, col);
            }
            try w.writeByte(')');
            if (ci.include.len > 0) {
                try w.writeAll(" INCLUDE (");
                for (ci.include.constItems(), 0..) |col, i| {
                    if (i > 0) try w.writeAll(", ");
                    try printName(w, interner, col);
                }
                try w.writeByte(')');
            }
            if (ci.where) |where| {
                try w.writeAll(" WHERE ");
                try writeExpr(w, interner, where, 0);
            }
        },
        .create_view => |*cv| {
            try w.writeAll("CREATE ");
            if (cv.temp) try w.writeAll("TEMP ");
            try w.writeAll("VIEW ");
            if (cv.if_not_exists) try w.writeAll("IF NOT EXISTS ");
            try printQualifiedName(w, interner, cv.name);
            if (cv.columns.len > 0) {
                try w.writeAll(" (");
                for (cv.columns.constItems(), 0..) |col, i| {
                    if (i > 0) try w.writeAll(", ");
                    try printName(w, interner, col);
                }
                try w.writeByte(')');
            }
            try w.writeAll(" AS ");
            try printQuery(w, interner, cv.query);
        },
        .create_trigger => |*ct| {
            try w.writeAll("CREATE ");
            if (ct.temp) try w.writeAll("TEMP ");
            try w.writeAll("TRIGGER ");
            if (ct.if_not_exists) try w.writeAll("IF NOT EXISTS ");
            try printQualifiedName(w, interner, ct.name);
            try w.writeAll(switch (ct.timing) {
                .before => " BEFORE ",
                .after => " AFTER ",
                .instead_of => " INSTEAD OF ",
            });
            for (ct.events.constItems(), 0..) |*event, i| {
                if (i > 0) try w.writeAll(" OR ");
                switch (event.*) {
                    .insert => try w.writeAll("INSERT"),
                    .delete => try w.writeAll("DELETE"),
                    .update => |cols| {
                        try w.writeAll("UPDATE");
                        if (cols.len > 0) {
                            try w.writeAll(" OF ");
                            for (cols.constItems(), 0..) |col, j| {
                                if (j > 0) try w.writeAll(", ");
                                try printName(w, interner, col);
                            }
                        }
                    },
                }
            }
            try w.writeAll(" ON ");
            try printQualifiedName(w, interner, ct.table);
            if (ct.for_each) |fe| {
                try w.writeAll(switch (fe) {
                    .row => " FOR EACH ROW",
                    .statement => " FOR EACH STATEMENT",
                });
            }
            if (ct.when) |when| {
                try w.writeAll(" WHEN ");
                try writeExpr(w, interner, when, 0);
            }
            switch (ct.body) {
                .statements => |stmts| {
                    try w.writeAll(" BEGIN ");
                    for (stmts, 0..) |*s, i| {
                        if (i > 0) try w.writeByte(' ');
                        try printStatement(w, interner, s);
                        try w.writeByte(';');
                    }
                    try w.writeAll(" END");
                },
                .execute => |*ex| {
                    try w.writeAll(if (ex.procedure) " EXECUTE PROCEDURE " else " EXECUTE FUNCTION ");
                    try printQualifiedName(w, interner, ex.name);
                    try w.writeByte('(');
                    for (ex.args.constItems(), 0..) |e, i| {
                        if (i > 0) try w.writeAll(", ");
                        try writeExpr(w, interner, e, 0);
                    }
                    try w.writeByte(')');
                },
            }
        },
        .drop => |*d| {
            try w.writeAll("DROP ");
            try w.writeAll(switch (d.kind) {
                .table => "TABLE ",
                .index => "INDEX ",
                .view => "VIEW ",
                .trigger => "TRIGGER ",
            });
            if (d.if_exists) try w.writeAll("IF EXISTS ");
            for (d.names.constItems(), 0..) |*name, i| {
                if (i > 0) try w.writeAll(", ");
                try printQualifiedName(w, interner, name.*);
            }
            if (d.on_table) |table| {
                try w.writeAll(" ON ");
                try printQualifiedName(w, interner, table);
            }
            if (d.behavior) |behavior| {
                try w.writeAll(switch (behavior) {
                    .cascade => " CASCADE",
                    .restrict => " RESTRICT",
                });
            }
        },
        .alter_table => |*at| {
            try w.writeAll("ALTER TABLE ");
            if (at.if_exists) try w.writeAll("IF EXISTS ");
            try printQualifiedName(w, interner, at.name);
            try w.writeByte(' ');
            for (at.actions.constItems(), 0..) |*action, i| {
                if (i > 0) try w.writeAll(", ");
                try printAlterAction(w, interner, action);
            }
        },
        .begin => |*b| {
            try w.writeAll("BEGIN");
            if (b.mode) |mode| {
                try w.writeAll(switch (mode) {
                    .deferred => " DEFERRED",
                    .immediate => " IMMEDIATE",
                    .exclusive => " EXCLUSIVE",
                });
            }
            const has_modes = b.isolation != null or b.access != null or b.deferrable != null;
            if (has_modes) {
                try w.writeAll(" TRANSACTION");
                var first = true;
                if (b.isolation) |iso| {
                    try w.writeAll(switch (iso) {
                        .read_uncommitted => " ISOLATION LEVEL READ UNCOMMITTED",
                        .read_committed => " ISOLATION LEVEL READ COMMITTED",
                        .repeatable_read => " ISOLATION LEVEL REPEATABLE READ",
                        .serializable => " ISOLATION LEVEL SERIALIZABLE",
                    });
                    first = false;
                }
                if (b.access) |access| {
                    if (!first) try w.writeByte(',');
                    try w.writeAll(switch (access) {
                        .read_only => " READ ONLY",
                        .read_write => " READ WRITE",
                    });
                    first = false;
                }
                if (b.deferrable) |d| {
                    if (!first) try w.writeByte(',');
                    try w.writeAll(if (d) " DEFERRABLE" else " NOT DEFERRABLE");
                }
            }
        },
        .commit => |*c| {
            try w.writeAll("COMMIT");
            if (c.chain) try w.writeAll(" AND CHAIN");
        },
        .rollback => |*r| {
            try w.writeAll("ROLLBACK");
            if (r.to_savepoint) |name| {
                try w.writeAll(" TO SAVEPOINT ");
                try printName(w, interner, name);
            }
            if (r.chain) try w.writeAll(" AND CHAIN");
        },
        .savepoint => |name| {
            try w.writeAll("SAVEPOINT ");
            try printName(w, interner, name);
        },
        .release => |name| {
            try w.writeAll("RELEASE ");
            try printName(w, interner, name);
        },
        .explain => |*ex| {
            try w.writeAll("EXPLAIN");
            if (ex.query_plan) try w.writeAll(" QUERY PLAN");
            if (ex.analyze) try w.writeAll(" ANALYZE");
            if (ex.options.len > 0) {
                try w.writeAll(" (");
                for (ex.options.constItems(), 0..) |*opt, i| {
                    if (i > 0) try w.writeAll(", ");
                    try printName(w, interner, opt.name);
                    if (opt.value) |value| {
                        try w.writeByte(' ');
                        try w.writeAll(value);
                    }
                }
                try w.writeByte(')');
            }
            try w.writeByte(' ');
            try printStatement(w, interner, ex.statement);
        },
        .pragma => |*p| {
            try w.writeAll("PRAGMA ");
            if (p.schema) |schema| {
                try printName(w, interner, schema);
                try w.writeByte('.');
            }
            try printName(w, interner, p.name);
            switch (p.arg) {
                .none => {},
                .eq => |e| {
                    try w.writeByte('=');
                    try writeExpr(w, interner, e, 0);
                },
                .paren => |e| {
                    try w.writeByte('(');
                    try writeExpr(w, interner, e, 0);
                    try w.writeByte(')');
                },
            }
        },
        .vacuum => |*v| {
            try w.writeAll("VACUUM");
            if (v.schema) |schema| {
                try w.writeByte(' ');
                try printName(w, interner, schema);
            }
            if (v.into) |into| {
                try w.writeAll(" INTO ");
                try printStringLiteral(w, into);
            }
        },
        .analyze => |*a| {
            try w.writeAll("ANALYZE");
            if (a.name) |name| {
                try w.writeByte(' ');
                try printQualifiedName(w, interner, name);
            }
        },
        .reindex => |*r| {
            try w.writeAll("REINDEX");
            if (r.name) |name| {
                try w.writeByte(' ');
                try printQualifiedName(w, interner, name);
            }
        },
        .attach => |*a| {
            try w.writeAll("ATTACH ");
            try writeExpr(w, interner, a.expr, 0);
            try w.writeAll(" AS ");
            try printName(w, interner, a.name);
            if (a.key) |key| {
                try w.writeAll(" KEY ");
                try writeExpr(w, interner, key, 0);
            }
        },
        .detach => |name| {
            try w.writeAll("DETACH ");
            try printName(w, interner, name);
        },
    }
}

fn printWithPrefix(w: *Writer, interner: *const Interner, with: *const ast.With) Writer.Error!void {
    try w.writeAll("WITH ");
    if (with.recursive) try w.writeAll("RECURSIVE ");
    for (with.ctes.constItems(), 0..) |*cte, i| {
        if (i > 0) try w.writeAll(", ");
        try printName(w, interner, cte.name);
        if (cte.columns.len > 0) {
            try w.writeAll(" (");
            for (cte.columns.constItems(), 0..) |col, j| {
                if (j > 0) try w.writeAll(", ");
                try printName(w, interner, col);
            }
            try w.writeByte(')');
        }
        try w.writeAll(" AS ");
        if (cte.materialized) |m| {
            try w.writeAll(if (m) "MATERIALIZED " else "NOT MATERIALIZED ");
        }
        try w.writeByte('(');
        try printQuery(w, interner, cte.query);
        try w.writeByte(')');
    }
    try w.writeByte(' ');
}

fn printTableRef(w: *Writer, interner: *const Interner, ref: *const ast.TableExpr.TableRef) Writer.Error!void {
    try printQualifiedName(w, interner, ref.name);
    if (ref.alias) |alias| try printTableAlias(w, interner, alias);
    if (ref.indexed_by) |idx| {
        try w.writeAll(" INDEXED BY ");
        try printName(w, interner, idx);
    } else if (ref.not_indexed) {
        try w.writeAll(" NOT INDEXED");
    }
}

fn printAlterAction(w: *Writer, interner: *const Interner, action: *const ast.AlterTable.Action) Writer.Error!void {
    switch (action.*) {
        .add_column => |*ac| {
            try w.writeAll("ADD COLUMN ");
            if (ac.if_not_exists) try w.writeAll("IF NOT EXISTS ");
            try printColumnDef(w, interner, &ac.column);
        },
        .drop_column => |*dc| {
            try w.writeAll("DROP COLUMN ");
            if (dc.if_exists) try w.writeAll("IF EXISTS ");
            try printName(w, interner, dc.name);
            if (dc.behavior) |behavior| {
                try w.writeAll(switch (behavior) {
                    .cascade => " CASCADE",
                    .restrict => " RESTRICT",
                });
            }
        },
        .rename_to => |name| {
            try w.writeAll("RENAME TO ");
            try printName(w, interner, name);
        },
        .rename_column => |*rc| {
            try w.writeAll("RENAME COLUMN ");
            try printName(w, interner, rc.from);
            try w.writeAll(" TO ");
            try printName(w, interner, rc.to);
        },
        .alter_column => |*ac| {
            try w.writeAll("ALTER COLUMN ");
            try printName(w, interner, ac.name);
            switch (ac.action) {
                .set_type => |*st| {
                    try w.writeAll(" SET DATA TYPE ");
                    try printTypeName(w, interner, &st.type_name);
                    if (st.using) |using| {
                        try w.writeAll(" USING ");
                        try writeExpr(w, interner, using, 0);
                    }
                },
                .set_default => |e| {
                    try w.writeAll(" SET DEFAULT ");
                    try writeExpr(w, interner, e, 0);
                },
                .drop_default => try w.writeAll(" DROP DEFAULT"),
                .set_not_null => try w.writeAll(" SET NOT NULL"),
                .drop_not_null => try w.writeAll(" DROP NOT NULL"),
            }
        },
        .add_constraint => |*c| {
            try w.writeAll("ADD ");
            try printTableConstraint(w, interner, c);
        },
        .drop_constraint => |*dc| {
            try w.writeAll("DROP CONSTRAINT ");
            if (dc.if_exists) try w.writeAll("IF EXISTS ");
            try printName(w, interner, dc.name);
            if (dc.behavior) |behavior| {
                try w.writeAll(switch (behavior) {
                    .cascade => " CASCADE",
                    .restrict => " RESTRICT",
                });
            }
        },
    }
}

/// Print all statements separated by semicolons.
pub fn printStatements(w: *Writer, interner: *const Interner, stmts: []const ast.Statement) Writer.Error!void {
    for (stmts) |*stmt| {
        try printStatement(w, interner, stmt);
        try w.writeAll(";\n");
    }
}
