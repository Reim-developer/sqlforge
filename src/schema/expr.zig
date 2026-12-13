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
    if (!self.dialect.literal_validation_strict) return;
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
        .bit_string => .{ .class = .other, .nullable = false, .literal = .{ .class = .other } },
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
        .current_user, .session_user, .user, .current_schema => .{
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

fn isStringLiteral(info: ExprInfo) bool {
    if (info.literal) |lit| return lit.is_string;
    return false;
}

/// Under strict operator typing, an operand of a class
/// with no such operator is a prepare rejection. String
/// literals, parameters, NULL, and any-class values
/// adapt.
fn operandAdaptable(info: ExprInfo) bool {
    return info.class == .any or info.is_param or isNullLiteral(info) or isStringLiteral(info);
}

/// Combine a non-comparison binary frame with its
/// evaluated operands.
pub fn combineBinary(self: anytype, expr: *const Expr, b: Expr.Binary, a: ExprInfo, r: ExprInfo) CheckError!ExprInfo {
    var info = try mergedInfo(self, .any, a.nullable or r.nullable, .{ a, r });
    const strict = self.dialect.operator_typing == .strict;
    switch (b.op) {
        .and_, .or_ => {
            try self.checkBooleanOperand(expr.span, a, "AND/OR");
            try self.checkBooleanOperand(expr.span, r, "AND/OR");
            info.class = .boolean;
        },
        .add, .sub, .mul, .div, .mod => {
            if (strict and (a.class == .money or r.class == .money)) {
                const ok = ((b.op == .add or b.op == .sub) and a.class == .money and r.class == .money) or
                    (b.op == .mul and ((a.class == .money and r.class.isNumericFamily()) or
                        (r.class == .money and a.class.isNumericFamily()))) or
                    (b.op == .div and a.class == .money and r.class.isNumericFamily());
                if (!ok and !operandAdaptable(a) and !operandAdaptable(r)) {
                    try self.fail(expr.span, .type_mismatch, "", "no arithmetic operator for {s} and {s}", .{
                        className(a.class), className(r.class),
                    });
                }
                info.class = .money;
            } else if (strict and try self.combineDatetimeArithmetic(expr, b.op, a, r, &info)) {
                // class set by the helper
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
            if (strict) {
                // Integer and bit-string operands; boolean
                // AND/OR use the boolean operators.
                for ([_]ExprInfo{ a, r }) |side| {
                    if (side.class != .integer and side.class != .other and !operandAdaptable(side)) {
                        try self.fail(expr.span, .type_mismatch, "", "bit operator operand must be integer, found {s}", .{className(side.class)});
                    }
                }
            }
            info.class = .integer;
        },
        .concat => {
            if (strict) {
                // Concatenation needs a text, array, or
                // adaptable side; integer || integer has
                // no operator.
                const a_ok = a.class == .text or a.class == .array or operandAdaptable(a);
                const r_ok = r.class == .text or r.class == .array or operandAdaptable(r);
                if (!a_ok and !r_ok) {
                    try self.fail(expr.span, .type_mismatch, "", "no concatenation operator for {s} and {s}", .{
                        className(a.class), className(r.class),
                    });
                }
                if (a.class == .array or r.class == .array) {
                    info.class = .array;
                    info.element_class = if (a.class == .array) a.element_class else r.element_class;
                    return info;
                }
            }
            info.class = .text;
        },
        .json_arrow, .json_path => {
            if (strict) try self.checkJsonOperand(expr.span, a);
            info.class = .json;
        },
        .json_arrow_text, .json_path_text => {
            if (strict) try self.checkJsonOperand(expr.span, a);
            info.class = .text;
        },
        .contains, .contained_by => {
            if (strict) {
                const pair_ok = (a.class == .json and (r.class == .json or isStringLiteral(r))) or
                    (a.class == .array and r.class == .array) or
                    operandAdaptable(a) or operandAdaptable(r);
                if (!pair_ok) {
                    try self.fail(expr.span, .type_mismatch, "", "containment operands must both be json or both be arrays, found {s} and {s}", .{
                        className(a.class), className(r.class),
                    });
                }
            }
            info.class = .boolean;
        },
        .key_exists, .key_exists_any, .key_exists_all => {
            if (strict) try self.checkJsonOperand(expr.span, a);
            info.class = .boolean;
        },
        .regex_match, .regex_imatch, .regex_not_match, .regex_not_imatch, .starts_with, .at_at => {
            if (strict) {
                if (a.class != .text and !operandAdaptable(a)) {
                    try self.fail(expr.span, .type_mismatch, "", "pattern match operand must be text, found {s}", .{className(a.class)});
                }
                if (r.class != .text and !operandAdaptable(r)) {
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

/// Datetime and interval arithmetic under strict
/// typing. Returns true when the operand pair is a
/// datetime/interval form (valid or rejected here);
/// false lets the numeric path decide.
pub fn combineDatetimeArithmetic(self: anytype, expr: *const Expr, op: @TypeOf(@as(Expr.Binary, undefined).op), a: ExprInfo, r: ExprInfo, info: *ExprInfo) CheckError!bool {
    const a_dt = a.class == .datetime;
    const r_dt = r.class == .datetime;
    const a_iv = a.class == .interval;
    const r_iv = r.class == .interval;
    if (!a_dt and !r_dt and !a_iv and !r_iv) return false;
    const add_sub = op == .add or op == .sub;
    if (add_sub and ((a_dt and r_iv) or (a_iv and r_dt and op == .add))) {
        info.class = .datetime;
        return true;
    }
    if (add_sub and a_iv and r_iv) {
        info.class = .interval;
        return true;
    }
    if (op == .sub and a_dt and r_dt) {
        // date - date is integer; timestamp - timestamp
        // is interval. The class lattice does not split
        // datetime subtypes, so the result is any.
        info.class = .any;
        return true;
    }
    if (add_sub and ((a_dt and r.class == .integer) or
        (r_dt and a.class == .integer and op == .add)))
    {
        // date +/- integer; timestamp + integer has no
        // operator, but the lattice does not split them.
        info.class = .datetime;
        return true;
    }
    if ((op == .mul or op == .div) and
        ((a_iv and r.class.isNumericFamily()) or
            (r_iv and a.class.isNumericFamily() and op == .mul)))
    {
        info.class = .interval;
        return true;
    }
    if (operandAdaptable(a) or operandAdaptable(r)) {
        // A literal or parameter adapts to the typed
        // side: date + '1 day', interval + $1.
        info.class = if (a_dt or r_dt) .datetime else .interval;
        return true;
    }
    try self.fail(expr.span, .type_mismatch, "", "no arithmetic operator for {s} and {s}", .{
        className(a.class), className(r.class),
    });
    info.class = .any;
    return true;
}

/// The base of a JSON operator must be json (or an
/// adaptable literal/parameter).
pub fn checkJsonOperand(self: anytype, span: Span, info: ExprInfo) CheckError!void {
    if (info.class == .json or operandAdaptable(info)) return;
    try self.fail(span, .type_mismatch, "", "json operator operand must be json, found {s}", .{className(info.class)});
}

pub fn joinCaseResult(self: anytype, span: Span, current: ?TypeClass, res: ExprInfo) CheckError!?TypeClass {
    if (isNullLiteral(res)) return current;
    const cur = current orelse return res.class;
    return try self.checkJoinPair(span, cur, null, res);
}

/// REGEXP and MATCH carry prepare-time rules in
/// SQLite: REGEXP calls a user function a vanilla
/// connection does not provide, and MATCH is valid
/// only against a full-text table or one of its
/// columns. Under PostgreSQL, REGEXP is the built-in
/// pattern operator family and LIKE operands must be
/// text; the pattern side is checked by the caller.
pub fn checkLikeOperator(self: anytype, span: Span, op: @TypeOf(@as(ast.Expr.Like, undefined).op), left: ExprInfo, scope: *Scope) CheckError!void {
    _ = scope;
    switch (op) {
        .regexp => {
            if (self.dialect.regexp_mode == .user_function and self.options.unknown_functions == .@"error") {
                try self.fail(span, .unknown_function, "REGEXP", "no such function: REGEXP", .{});
            } else if (self.dialect.regexp_mode == .user_function) {
                try self.noteUnchecked(span, "REGEXP operator");
            } else {
                try self.checkTextOperand(span, left, "REGEXP");
            }
        },
        .like, .ilike, .similar => {
            if (self.dialect.operator_typing == .strict) {
                try self.checkTextOperand(span, left, "LIKE");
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

/// A LIKE-family operand must be text under strict
/// operator typing.
pub fn checkTextOperand(self: anytype, span: Span, info: ExprInfo, what: []const u8) CheckError!void {
    if (info.class == .text or operandAdaptable(info)) return;
    try self.fail(span, .type_mismatch, "", "{s} operand must be text, found {s}", .{
        what, className(info.class),
    });
}
