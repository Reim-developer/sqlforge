//! Expression validation: literals, operators, comparisons, CASE,
//! //! function calls, and window specifications.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const className = context_mod.className;
const isNullLiteral = context_mod.isNullLiteral;

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const TypeClass = model.TypeClass;
const Expr = ast.Expr;

const validDateLiteral = context_mod.validDateLiteral;
const joinClasses = context_mod.joinClasses;
const numericJoin = context_mod.numericJoin;
const BuiltinFn = context_mod.BuiltinFn;
const lookupBuiltin = context_mod.lookupBuiltin;
const Scope = context_mod.Scope;
const Binding = context_mod.Binding;
const ExprInfo = context_mod.ExprInfo;
const ExprCtx = context_mod.ExprCtx;
const CheckError = context_mod.CheckError;

pub fn checkDateLiteral(self: anytype, span: Span, info: ExprInfo) CheckError!void {
    if (!self.dialect.strict_types) return;
    const lit = info.literal orelse return;
    if (!lit.is_string) return;
    if (!validDateLiteral(lit.text)) {
        try self.fail(span, .invalid_literal, lit.text, "invalid datetime literal: '{s}'", .{lit.text});
    }
}

pub fn literalInfo(self: anytype, lit: ast.Literal) ExprInfo {
    return switch (lit) {
        .null => .{ .class = .any, .nullable = true, .literal = .{ .class = .any, .is_null = true } },
        .true_, .false_ => .{ .class = .boolean, .nullable = false, .literal = .{ .class = .boolean } },
        .number => |text| .{
            .class = self.dialect.class_of_number_literal(text),
            .nullable = false,
            .literal = .{ .class = self.dialect.class_of_number_literal(text), .text = text },
        },
        .string => |text| .{
            .class = .text,
            .nullable = false,
            .literal = .{ .class = .text, .text = text, .is_string = true },
        },
        .blob => .{ .class = .blob, .nullable = false, .literal = .{ .class = .blob } },
        .bit_string => .{ .class = .blob, .nullable = false, .literal = .{ .class = .blob } },
        .current_date => .{
            .class = .datetime,
            .nullable = false,
            .literal = .{ .class = .datetime },
        },
        .current_time => .{
            .class = .datetime,
            .nullable = false,
            .literal = .{ .class = .datetime },
        },
        .current_timestamp => .{
            .class = .datetime,
            .nullable = false,
            .literal = .{ .class = .datetime },
        },
        .current_user, .session_user => .{
            .class = .text,
            .nullable = false,
            .literal = .{ .class = .text },
        },
    };
}

/// Build an info of the given class and nullability
/// with the references of every operand merged in.
pub fn mergedInfo(self: anytype, class: TypeClass, nullable: bool, operands: anytype) CheckError!ExprInfo {
    var info: ExprInfo = .{ .class = class, .nullable = nullable };
    inline for (operands) |operand| {
        try info.mergeRefs(self.alloc, operand);
    }
    return info;
}

pub fn knownExtractField(field: []const u8) bool {
    const fields = [_][]const u8{
        "year",   "month",      "day",          "hour",         "minute",   "second",        "epoch",
        "dow",    "doy",        "quarter",      "week",         "isodow",   "isoyear",       "century",
        "decade", "millennium", "microseconds", "milliseconds", "timezone", "timezone_hour", "timezone_minute",
    };
    for (fields) |f| {
        if (std.ascii.eqlIgnoreCase(f, field)) return true;
    }
    return false;
}

/// Combine a non-comparison binary frame with its
/// evaluated operands.
pub fn combineBinary(self: anytype, expr: *const Expr, b: Expr.Binary, a: ExprInfo, r: ExprInfo) CheckError!ExprInfo {
    var info = try mergedInfo(self, .any, a.nullable or r.nullable, .{ a, r });
    switch (b.op) {
        .and_, .or_ => {
            try self.checkBooleanOperand(expr.span, a, "AND/OR");
            try self.checkBooleanOperand(expr.span, r, "AND/OR");
            info.class = .boolean;
        },
        .add, .sub, .mul, .div, .mod => {
            if (self.dialect.strict_types and
                ((a.class == .datetime and r.class == .integer) or
                    (r.class == .datetime and a.class == .integer and b.op == .add)))
            {
                info.class = .datetime;
            } else if (self.dialect.strict_types and a.class == .datetime and r.class == .datetime and b.op == .sub) {
                info.class = .integer;
            } else {
                const ac = try self.numericOperand(expr.span, a);
                const rc = try self.numericOperand(expr.span, r);
                info.class = if (ac == .any or rc == .any) .any else numericJoin(ac, rc);
                if (b.op == .div and ac == .integer and rc == .integer) info.class = .integer;
            }
        },
        .pow => {
            _ = try self.numericOperand(expr.span, a);
            _ = try self.numericOperand(expr.span, r);
            info.class = .real;
        },
        .bit_and, .bit_or, .shift_left, .shift_right => {
            info.class = .integer;
        },
        .concat => {
            info.class = .text;
        },
        .json_arrow => info.class = .any,
        .json_arrow_text => info.class = .text,
        .json_path => info.class = .any,
        .json_path_text => info.class = .text,
        .contains, .contained_by, .key_exists, .key_exists_any, .key_exists_all => {
            info.class = .boolean;
        },
        .regex_match, .regex_imatch, .regex_not_match, .regex_not_imatch, .starts_with, .at_at => {
            if (self.dialect.strict_types) {
                if (r.class != .text and r.class != .any and !r.is_param and !isNullLiteral(r)) {
                    try self.fail(expr.span, .type_mismatch, "", "pattern operand must be text, found {s}", .{className(r.class)});
                }
            }
            info.class = .boolean;
        },
        .custom => {
            try self.noteUnchecked(expr.span, "custom operator");
            info.class = .any;
        },
        .eq, .ne, .lt, .le, .gt, .ge => unreachable,
    }
    return info;
}

pub fn joinCaseResult(self: anytype, span: Span, current: ?TypeClass, res: ExprInfo) CheckError!?TypeClass {
    if (isNullLiteral(res)) return current;
    const cur = current orelse return res.class;
    if (joinClasses(self.dialect, cur, res.class)) |joined| return joined;
    try self.fail(span, .type_mismatch, "", "CASE branches have incompatible types: {s} and {s}", .{
        className(cur), className(res.class),
    });
    return .any;
}

/// REGEXP and MATCH carry prepare-time rules in
/// SQLite: REGEXP calls a user function a vanilla
/// connection does not provide, and MATCH is valid
/// only against a full-text table or one of its
/// columns.
pub fn checkLikeOperator(self: anytype, span: Span, op: @TypeOf(@as(ast.Expr.Like, undefined).op), left: ExprInfo, scope: *Scope) CheckError!void {
    _ = left;
    _ = scope;
    switch (op) {
        .regexp => {
            if (!self.dialect.strict_types and self.options.unknown_functions == .@"error") {
                try self.fail(span, .unknown_function, "REGEXP", "no such function: REGEXP", .{});
            } else {
                try self.noteUnchecked(span, "REGEXP operator");
            }
        },
        .match => {
            // MATCH calls the match() function, which a
            // vanilla connection registers for FTS3/FTS4
            // compatibility: prepare accepts it against
            // any operand.
        },
        else => {},
    }
}
