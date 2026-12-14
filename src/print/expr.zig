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
const query_mod = @import("query.zig");
const stmt_mod = @import("stmt.zig");
const machine_mod = @import("machine.zig");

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

pub fn printStringLiteral(w: *Writer, ctx: Ctx, value: []const u8) Writer.Error!void {
    if (ctx.mode != .mysql) {
        try printer_core.writeQuoted(w, value, '\'');
        return;
    }
    try w.writeByte('\'');
    for (value) |c| {
        switch (c) {
            '\\' => try w.writeAll("\\\\"),
            '\'' => try w.writeAll("\\'"),
            0 => try w.writeAll("\\0"),
            0x1a => try w.writeAll("\\Z"),
            else => try w.writeByte(c),
        }
    }
    try w.writeByte('\'');
}

pub fn printLiteral(w: *Writer, ctx: Ctx, lit: ast.Literal) Writer.Error!void {
    switch (lit) {
        .null => try w.writeAll("NULL"),
        .true_ => try w.writeAll("TRUE"),
        .false_ => try w.writeAll("FALSE"),
        .number => |n| try w.writeAll(n),
        .string => |s| try printStringLiteral(w, ctx, s),
        .blob => |b| {
            try w.writeAll("X'");
            // Hex through a digit table: two buffered
            // byte writes per byte instead of a
            // formatted print per byte.
            const digits = "0123456789ABCDEF";
            for (b) |byte| {
                try w.writeByte(digits[byte >> 4]);
                try w.writeByte(digits[byte & 0x0f]);
            }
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
        .user => try w.writeAll("USER"),
        .current_schema => try w.writeAll("CURRENT_SCHEMA"),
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
            .qualified => "",
            .int_div => "DIV",
            .bit_xor => "^",
            .xor => "XOR",
            .null_safe_eq => "<=>",
            .assign => ":=",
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
        .unary => |u| if (u.op == .not_)
            ast.bp.not_operand
        else if (u.op == .qualified or u.op == .custom)
            ast.bp.comparison
        else
            dialect_mod.unaryMinusBpForMode(ctx.mode),
        .is_null, .is_truth, .is_distinct_from, .between, .in_, .like, .quantified, .overlaps, .is_json => ast.bp.comparison,
        .at_time_zone => ast.bp.at_time_zone,
        // A whole-row value prints bare; a field or
        // subscript base parenthesizes it through
        // the postfix context, as PostgreSQL
        // requires `(t.*).a`.
        .row_star => 89,
        .expand => 89,
        else => ast.bp.primary,
    };
}

/// Print an expression. Expression printing runs
/// on the printer frame machine (machine.zig), so
/// call-stack use is constant in expression height
/// and subquery nesting.
pub fn printExpr(w: *Writer, ctx: Ctx, e: *const Expr) Writer.Error!void {
    try machine_mod.printExpr(w, ctx, e);
}

pub fn writeExpr(w: *Writer, ctx: Ctx, e: *const Expr, ctx_bp: u8) Writer.Error!void {
    try machine_mod.writeExpr(w, ctx, e, ctx_bp);
}

pub fn printFunctionArg(w: *Writer, ctx: Ctx, arg: ast.FunctionCall.Arg) Writer.Error!void {
    try machine_mod.printFunctionArg(w, ctx, arg);
}

/// Print a function call.
pub fn printFunctionCall(w: *Writer, ctx: Ctx, call: *const ast.FunctionCall) Writer.Error!void {
    try machine_mod.printFunctionCall(w, ctx, call);
}

/// Print a window specification (without the OVER keyword).
pub fn printWindow(w: *Writer, ctx: Ctx, window: *const ast.Window) Writer.Error!void {
    try machine_mod.printWindow(w, ctx, window);
}

/// Print a window specification in parenthesized form.
pub fn printWindowParen(w: *Writer, ctx: Ctx, window: *const ast.Window) Writer.Error!void {
    try machine_mod.printWindowParen(w, ctx, window);
}

/// Print an ORDER BY clause including the keywords.
pub fn printOrderBy(w: *Writer, ctx: Ctx, items: []const ast.OrderItem) Writer.Error!void {
    try machine_mod.printOrderBy(w, ctx, items);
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

pub fn printLimit(w: *Writer, ctx: Ctx, limit: ast.Limit) Writer.Error!void {
    if (limit.count) |count| {
        try w.writeAll(" LIMIT ");
        try writeExpr(w, ctx, count, 0);
    } else if (limit.offset == null) {
        try w.writeAll(" LIMIT ALL");
    }
    try printOptKeywordExpr(w, ctx, " OFFSET ", limit.offset);
}
