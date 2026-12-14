//! Expression validation: literals, operators, comparisons, CASE,
//! //! function calls, and window specifications.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const pg_catalog = @import("pg_catalog.zig");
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

/// True when a catalog operator operand type
/// (internal pg_type name) can accept a value of
/// the modeled class. Adaptable values (unknown
/// literals, parameters, NULL, any) accept every
/// operand type, as PostgreSQL resolves them
/// against the operator.
fn operatorOperandOk(side: []const u8, info: ExprInfo) bool {
    if (operandAdaptable(info)) return true;
    if (std.mem.eql(u8, side, "anyarray") or
        std.mem.eql(u8, side, "anynonarray") or
        std.mem.eql(u8, side, "anyelement") or
        std.mem.eql(u8, side, "anycompatible") or
        std.mem.eql(u8, side, "anycompatiblearray"))
    {
        return info.class == .array or std.mem.eql(u8, side, "anyelement") or
            std.mem.eql(u8, side, "anycompatible");
    }
    if (side.len > 1 and side[0] == '_') {
        // Array type: _int4 and friends.
        if (info.class != .array) return false;
        if (info.element_class == .any) return true;
        return operatorOperandOk(side[1..], .{ .class = info.element_class });
    }
    const candidates: []const []const u8 = switch (info.class) {
        .integer => &.{ "int2", "int4", "int8", "oid", "xid", "cid" },
        .numeric => &.{"numeric"},
        .real => &.{ "float4", "float8" },
        .text => &.{ "text", "bpchar", "varchar", "name", "char" },
        .boolean => &.{"bool"},
        .datetime => &.{ "date", "time", "timetz", "timestamp", "timestamptz" },
        .interval => &.{"interval"},
        .json => &.{ "json", "jsonb" },
        .blob => &.{"bytea"},
        .money => &.{"money"},
        .uuid => &.{"uuid"},
        else => &.{},
    };
    for (candidates) |candidate| {
        if (std.mem.eql(u8, side, candidate)) return true;
    }
    // Numeric and text families cross-match: the
    // catalog carries the cross-type operators, and
    // the class lattice does not split them.
    if (info.class.isNumericFamily()) {
        for ([_][]const u8{ "int2", "int4", "int8", "numeric", "float4", "float8", "money" }) |name| {
            if (std.mem.eql(u8, side, name)) return true;
        }
    }
    if (info.class == .text) {
        for ([_][]const u8{ "text", "bpchar", "varchar", "name", "char" }) |name| {
            if (std.mem.eql(u8, side, name)) return true;
        }
    }
    return false;
}

/// The result class of a resolved operator, by
/// operator text: comparisons and pattern matches
/// are boolean, arithmetic joins the operand
/// classes, concatenation is text or array, and
/// the rest is any.
fn operatorResultClass(text: []const u8, left: ?ExprInfo, right: ExprInfo) TypeClass {
    const boolean_ops = [_][]const u8{
        "=",  "<>",  "!=",  "<",    ">",   "<=",  ">=", "~",  "~*", "!~", "!~*",
        "~~", "~~*", "!~~", "!~~*", "@>",  "<@",  "?",  "?|", "?&", "@?", "@@",
        "^@", "&&",  "<->", "===",  "!==", "||=",
    };
    for (boolean_ops) |op| {
        if (std.mem.eql(u8, text, op)) return .boolean;
    }
    if (std.mem.eql(u8, text, "||")) {
        if ((left != null and left.?.class == .array) or right.class == .array)
            return .array;
        return .text;
    }
    if (std.mem.eql(u8, text, "+") or std.mem.eql(u8, text, "-") or
        std.mem.eql(u8, text, "*") or std.mem.eql(u8, text, "/") or
        std.mem.eql(u8, text, "%") or std.mem.eql(u8, text, "@") or
        std.mem.eql(u8, text, "^"))
    {
        if (left) |l| {
            if (l.class == .datetime or right.class == .datetime) return .datetime;
            if (l.class == .interval or right.class == .interval) return .interval;
            if (l.class.isNumericFamily() and right.class.isNumericFamily())
                return numericJoin(l.class, right.class);
            return .any;
        }
        return right.class;
    }
    if (std.mem.eql(u8, text, "->") or std.mem.eql(u8, text, "#>"))
        return .json;
    if (std.mem.eql(u8, text, "->>") or std.mem.eql(u8, text, "#>>"))
        return .text;
    return .any;
}

/// Resolve an OPERATOR(schema.op) or custom
/// operator against the catalog and the modeled
/// user operators. An unknown schema and an
/// operator with no matching operand types
/// reject, as in PostgreSQL. Returns the result
/// class.
pub fn resolveOperator(
    self: anytype,
    span: Span,
    op: ast.OperatorName,
    left: ?ExprInfo,
    right: ExprInfo,
) CheckError!TypeClass {
    const schema_key = if (op.schema) |schema|
        try self.nameKey(schema)
    else
        "";
    if (op.schema != null and !self.knownSchema(schema_key) and
        !self.dialect.isCatalogSchema(schema_key))
    {
        try self.fail(op.span, .unknown_schema, self.nameText(op.schema.?), "schema does not exist: {s}", .{self.nameText(op.schema.?)});
        return .any;
    }
    const catalog_scope = op.schema == null or
        std.mem.eql(u8, schema_key, "pg_catalog");
    const user_scope = op.schema == null or
        !std.mem.eql(u8, schema_key, "pg_catalog");
    var found = false;
    if (catalog_scope) {
        for (pg_catalog.lookupOperators(op.text)) |candidate| {
            if (left) |l| {
                if (candidate.left.len == 0) continue;
                if (!operatorOperandOk(candidate.left, l)) continue;
            } else if (candidate.left.len != 0) continue;
            if (!operatorOperandOk(candidate.right, right)) continue;
            found = true;
            break;
        }
    }
    if (!found and user_scope) {
        for (self.operators) |candidate| {
            if (!std.mem.eql(u8, candidate.text, op.text)) continue;
            if (op.schema != null and
                !std.mem.eql(u8, candidate.schema_key, schema_key) and
                !(candidate.schema_key.len == 0 and
                    std.mem.eql(u8, schema_key, self.dialect.main_schema))) continue;
            if (left) |l| {
                if (candidate.left_id.len == 0) continue;
                if (!operatorOperandOk(candidate.left_id, l)) continue;
            } else if (candidate.left_id.len != 0) continue;
            if (!operatorOperandOk(candidate.right_id, right)) continue;
            found = true;
            break;
        }
    }
    if (!found) {
        try self.fail(span, .type_mismatch, op.text, "operator does not exist: {s}", .{op.text});
        return .any;
    }
    // A string literal operand adapts to the other
    // side and is validated against its class.
    if (left) |l| {
        if (isStringLiteral(l) and !isStringLiteral(right) and
            right.class != .text and right.class != .any and !right.is_param)
        {
            if (!context_mod.literalValidForClass(right.class, l.literal.?.text, right.element_class)) {
                try self.fail(span, .invalid_literal, l.literal.?.text, "invalid input syntax for {s}: \"{s}\"", .{ className(right.class), l.literal.?.text });
            }
        }
        if (isStringLiteral(right) and !isStringLiteral(l) and
            l.class != .text and l.class != .any and !l.is_param)
        {
            if (!context_mod.literalValidForClass(l.class, right.literal.?.text, l.element_class)) {
                try self.fail(span, .invalid_literal, right.literal.?.text, "invalid input syntax for {s}: \"{s}\"", .{ className(l.class), right.literal.?.text });
            }
        }
    }
    return operatorResultClass(op.text, left, right);
}

/// Combine a non-comparison binary frame with its
/// evaluated operands.
pub fn combineBinary(self: anytype, expr: *const Expr, b: Expr.Binary, a: ExprInfo, r: ExprInfo) CheckError!ExprInfo {
    var info = try mergedInfo(self, .any, a.nullable or r.nullable, .{ a, r });
    const strict = self.dialect.operator_typing == .strict;
    switch (b.op) {
        .and_, .or_, .xor => {
            try self.checkBooleanOperand(expr.span, a, "AND/OR");
            try self.checkBooleanOperand(expr.span, r, "AND/OR");
            info.class = .boolean;
        },
        .add, .sub, .mul, .div, .mod, .int_div => {
            // Two unknown operands do not resolve:
            // NULL, a string literal, and a parameter
            // are all unknown-typed, and PostgreSQL
            // rejects every pairing except two
            // parameters, which take the preferred
            // numeric type. A typed operand resolves
            // the unknown side instead.
            const a_unknown = isNullLiteral(a) or isStringLiteral(a) or a.is_param;
            const r_unknown = isNullLiteral(r) or isStringLiteral(r) or r.is_param;
            if (strict and a_unknown and r_unknown and
                !(a.is_param and r.is_param))
            {
                try self.fail(expr.span, .type_mismatch, "", "operator is not unique: unknown and unknown", .{});
            }
            if (strict and b.op == .sub and
                ((a.class == .json and
                    (r.class == .text or
                        // jsonb - integer deletes an array
                        // element; there is no bigint form.
                        (r.class == .integer and
                            !std.mem.eql(u8, r.declared, "bigint")) or
                        r.class == .array or operandAdaptable(r))) or
                    (isNullLiteral(a) and
                        ((r.class == .text and !isStringLiteral(r)) or
                            r.class == .array))))
            {
                // jsonb key/index deletion; an unknown
                // left operand adapts to jsonb.
                info.class = .json;
            } else if (strict and (a.class == .money or r.class == .money)) {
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
                // PostgreSQL has no real modulo
                // operator: float8 % integer and
                // integer % unknown resolved to
                // float8 both reject.
                if (strict and b.op == .mod and
                    (ac == .real or rc == .real))
                {
                    try self.fail(expr.span, .type_mismatch, "", "no modulo operator for real operands", .{});
                }
                // A NULL literal adapts to the other
                // operand: NULL / 1 is integer, and a
                // boolean context rejects it.
                info.class = if (ac == .any and isNullLiteral(a) and rc != .any)
                    rc
                else if (rc == .any and isNullLiteral(r) and ac != .any)
                    ac
                else if (ac == .any or rc == .any)
                    .any
                else
                    numericJoin(ac, rc);
                if ((b.op == .div or b.op == .int_div) and ac == .integer and rc == .integer) info.class = .integer;
                if (b.op == .int_div) info.class = .integer;
                if (info.class == .integer) {
                    // bigint/smallint identity survives
                    // arithmetic for cast rules.
                    for ([_]ExprInfo{ a, r }) |side| {
                        if (std.mem.eql(u8, side.declared, "bigint") or
                            std.mem.eql(u8, side.declared, "smallint"))
                        {
                            info.declared = side.declared;
                        }
                    }
                }
            }
        },
        .pow => {
            _ = try self.numericOperand(expr.span, a);
            _ = try self.numericOperand(expr.span, r);
            info.class = .real;
        },
        .bit_and, .bit_or, .shift_left, .shift_right, .bit_xor => {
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
                // JSON concatenation: both sides json,
                // with an unknown literal coerced to
                // json and validated. boolean || jsonb
                // has no operator.
                if (a.class == .json or r.class == .json) {
                    // A typed text side makes it text
                    // concatenation; an unknown literal
                    // coerces to json instead.
                    var text_result = false;
                    for ([_]ExprInfo{ a, r }) |side| {
                        if (side.class == .json or isNullLiteral(side) or
                            side.is_param or side.class == .any) continue;
                        if (isStringLiteral(side)) {
                            if (!context_mod.literalValidForClass(.json, side.literal.?.text, .any)) {
                                try self.fail(expr.span, .invalid_literal, side.literal.?.text, "invalid input syntax for json: \"{s}\"", .{side.literal.?.text});
                            }
                            continue;
                        }
                        if (side.class == .text) {
                            text_result = true;
                            continue;
                        }
                        try self.fail(expr.span, .type_mismatch, "", "no concatenation operator for {s} and {s}", .{
                            className(a.class), className(r.class),
                        });
                    }
                    info.class = if (text_result) .text else .json;
                    return info;
                }
                if (a.class == .array or r.class == .array) {
                    const other = if (a.class == .array) r else a;
                    const elem = if (a.class == .array) a.element_class else r.element_class;
                    // An unknown literal coerces to the
                    // array type itself, not to an
                    // element: 'a' || text[] is a
                    // malformed array literal.
                    if (isStringLiteral(other)) {
                        if (!context_mod.literalValidForClass(.array, other.literal.?.text, elem)) {
                            try self.fail(expr.span, .invalid_literal, other.literal.?.text, "malformed array literal: \"{s}\"", .{other.literal.?.text});
                        }
                    } else if (other.class != .array and other.class != elem and
                        !isNullLiteral(other) and !other.is_param and
                        other.class != .any)
                    {
                        try self.fail(expr.span, .type_mismatch, "", "no concatenation operator for {s} and {s}", .{
                            className(a.class), className(r.class),
                        });
                    }
                    info.class = .array;
                    info.element_class = if (a.class == .array) a.element_class else r.element_class;
                    return info;
                }
                // Text concatenation needs a text or
                // unknown side: integer || integer and
                // boolean || boolean have no operator,
                // while boolean || text resolves
                // through the anyelement form.
                const a_texty = a.class == .text or operandAdaptable(a);
                const r_texty = r.class == .text or operandAdaptable(r);
                if (!a_texty and !r_texty) {
                    try self.fail(expr.span, .type_mismatch, "", "no concatenation operator for {s} and {s}", .{
                        className(a.class), className(r.class),
                    });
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
        .custom => |text| {
            if (strict) {
                info.class = try self.resolveOperator(expr.span, .{
                    .span = expr.span,
                    .text = text,
                }, a, r);
            } else {
                try self.noteUnchecked(expr.span, "custom operator");
                info.class = .any;
            }
        },
        .qualified => |op| {
            info.class = try self.resolveOperator(expr.span, op.*, a, r);
        },
        .null_safe_eq => {
            info.class = .boolean;
            info.nullable = false;
        },
        .assign => {
            info.class = r.class;
            info.nullable = r.nullable;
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
        // date - date is integer; every other datetime
        // pair subtracts to interval. An undeclared
        // side keeps the benefit of the doubt.
        const a_date = std.mem.eql(u8, a.declared, "date");
        const r_date = std.mem.eql(u8, r.declared, "date");
        info.class = if (a_date and r_date)
            .integer
        else if (a.declared.len == 0 or r.declared.len == 0)
            .any
        else
            .interval;
        return true;
    }
    if (add_sub and ((a_dt and r.class == .integer) or
        (r_dt and a.class == .integer and op == .add)))
    {
        // date +/- integer only; timestamp and
        // timestamptz have no integer operator. An
        // undeclared datetime result keeps the
        // benefit of the doubt.
        const dt = if (a_dt) a else r;
        if (dt.declared.len == 0 or
            std.mem.eql(u8, dt.declared, "date"))
        {
            info.class = .datetime;
            return true;
        }
    }
    if ((op == .mul or op == .div) and
        ((a_iv and r.class.isNumericFamily()) or
            (r_iv and a.class.isNumericFamily() and op == .mul)))
    {
        info.class = .interval;
        return true;
    }
    if (add_sub and (isNullLiteral(a) or isNullLiteral(r))) {
        // An unknown NULL beside a date under
        // addition is ambiguous between the integer
        // and interval operators. Beside a
        // timestamp it resolves to interval, and
        // subtraction resolves it to the datetime
        // type itself: date - unknown is integer,
        // timestamptz - unknown is interval.
        if (a_iv or r_iv) {
            info.class = .interval;
            return true;
        }
        const dt = if (a_dt) a else r;
        const is_date = std.mem.eql(u8, dt.declared, "date");
        if (op == .add) {
            if (is_date) {
                try self.fail(expr.span, .type_mismatch, "", "operator is not unique: date and unknown", .{});
                info.class = .any;
                return true;
            }
            info.class = .datetime;
            info.declared = dt.declared;
            return true;
        }
        info.class = if (is_date) .integer else .interval;
        return true;
    }
    if (add_sub and (operandAdaptable(a) or operandAdaptable(r))) {
        // An unknown operand beside a date under
        // addition is ambiguous between the integer
        // and interval operators. Otherwise a
        // literal or parameter adapts to the typed
        // side, and a string literal is validated
        // against the type it coerces to: interval
        // beside a datetime under addition and
        // beside an interval, datetime beside a
        // datetime under subtraction.
        const dt = if (a_dt) a else r;
        if (op == .add and (a_dt or r_dt) and
            std.mem.eql(u8, dt.declared, "date"))
        {
            try self.fail(expr.span, .type_mismatch, "", "operator is not unique: date and unknown", .{});
            info.class = .any;
            return true;
        }
        for ([_]ExprInfo{ a, r }) |side| {
            if (!isStringLiteral(side)) continue;
            const target: TypeClass = if (a_dt or r_dt)
                (if (op == .sub) .datetime else .interval)
            else
                .interval;
            if (!context_mod.literalValidForClass(target, side.literal.?.text, .any)) {
                try self.fail(expr.span, .invalid_literal, side.literal.?.text, "invalid input syntax for {s}: \"{s}\"", .{
                    className(target), side.literal.?.text,
                });
            }
        }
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
