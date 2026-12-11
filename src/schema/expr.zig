//! Expression validation: literals, operators, comparisons, CASE,
//! //! function calls, and window specifications.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const check = @import("check.zig");
const className = check.className;
const isNullLiteral = check.isNullLiteral;

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const TypeClass = model.TypeClass;
const Expr = ast.Expr;

const validDateLiteral = check.validDateLiteral;
const joinClasses = check.joinClasses;
const numericJoin = check.numericJoin;
const BuiltinFn = check.BuiltinFn;
const lookupBuiltin = check.lookupBuiltin;
const Scope = check.Scope;
const Binding = check.Binding;
const ExprInfo = check.ExprInfo;
const ExprCtx = check.ExprCtx;
const CheckError = check.CheckError;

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

/// Check a child expression and merge its references
/// into `info`, returning the child info.
fn checkMerged(self: anytype, info: *ExprInfo, child: *const Expr, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    const child_info = try self.checkExpr(child, scope, ectx);
    try info.mergeRefs(self.alloc, child_info);
    return child_info;
}

/// Check an optional child expression, merging its
/// references into `info` when present.
fn checkOptMerged(self: anytype, info: *ExprInfo, child: ?*Expr, scope: *Scope, ectx: ExprCtx) CheckError!?ExprInfo {
    const c = child orelse return null;
    return try checkMerged(self, info, c, scope, ectx);
}

/// Build an info of the given class and nullability
/// with the references of every operand merged in.
fn mergedInfo(self: anytype, class: TypeClass, nullable: bool, operands: anytype) CheckError!ExprInfo {
    var info: ExprInfo = .{ .class = class, .nullable = nullable };
    inline for (operands) |operand| {
        try info.mergeRefs(self.alloc, operand);
    }
    return info;
}

/// The child a left-spine form evaluates first, or
/// null for forms whose children are all bounded by
/// the parser's nesting budget. Spine forms build
/// left-deep trees through the parser's infix and
/// postfix loops, so checking them by recursion
/// would recurse once per link.
fn spineChild(expr: *const Expr) ?*const Expr {
    return switch (expr.kind) {
        .binary => |b| b.left,
        .is_null => |n| n.expr,
        .is_truth => |n| n.expr,
        .is_distinct_from => |n| n.left,
        .between => |b| b.expr,
        .in_ => |n| n.expr,
        .like => |l| l.expr,
        .cast => |c| c.expr,
        .collate => |c| c.expr,
        .subscript => |s| s.base,
        .field => |f| f.base,
        .quantified => |q| q.left,
        else => null,
    };
}

/// Check a left-spine expression iteratively: collect
/// the spine frames, check the leftmost operand, then
/// unwind combining each frame with its remaining
/// operands. Evaluation order matches the recursive
/// form (leftmost first, then frame operands in
/// unwind order), so diagnostics keep their order.
/// Remaining operands recurse through checkExpr, but
/// their depth is bounded by the parser's nesting
/// budget: a deep right subtree needs parentheses.
fn checkSpine(self: anytype, expr: *const Expr, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    var frames: SmallVector(*const Expr, 16) = .{};
    defer frames.deinit(self.alloc);
    var cur: *const Expr = expr;
    while (spineChild(cur)) |child| {
        try frames.append(self.alloc, cur);
        cur = child;
    }
    var a = try self.checkExpr(cur, scope, ectx);
    var i = frames.len;
    while (i > 0) {
        i -= 1;
        const frame = frames.constItems()[i];
        a = try combineSpineFrame(self, frame, a, scope, ectx);
    }
    return a;
}

fn combineSpineFrame(self: anytype, frame: *const Expr, a_in: ExprInfo, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    var a = a_in;
    switch (frame.kind) {
        .binary => |b| {
            switch (b.op) {
                .eq, .ne, .lt, .le, .gt, .ge => return combineComparison(self, frame, b, a, scope, ectx),
                else => {},
            }
            const r = try self.checkExpr(b.right, scope, ectx);
            return combineBinary(self, frame, b, a, r);
        },
        .is_null => {
            a.reclassify(.boolean);
            a.nullable = false;
            return a;
        },
        .is_truth => {
            try self.checkBooleanOperand(frame.span, a, "IS TRUE/FALSE");
            a.reclassify(.boolean);
            a.nullable = false;
            return a;
        },
        .is_distinct_from => |d| {
            const b = try self.checkExpr(d.right, scope, ectx);
            try self.checkComparison(frame.span, a, b);
            return try mergedInfo(self, .boolean, false, .{ a, b });
        },
        .between => |b| {
            const lo = try self.checkExpr(b.low, scope, ectx);
            const hi = try self.checkExpr(b.high, scope, ectx);
            try self.checkComparison(frame.span, a, lo);
            try self.checkComparison(frame.span, a, hi);
            return try mergedInfo(self, .boolean, a.nullable or lo.nullable or hi.nullable, .{ a, lo, hi });
        },
        .in_ => |in| {
            // A row left operand keeps the row path;
            // its elements are bounded by the parser's
            // nesting budget.
            if (in.expr.kind == .row) return self.checkIn(frame, in, scope, ectx);
            return checkInCore(self, frame, in, scope, ectx, a);
        },
        .like => |like| {
            try self.checkLikeOperator(frame.span, like.op, a, scope);
            const pat = try self.checkExpr(like.pattern, scope, ectx);
            var info = try mergedInfo(self, .boolean, a.nullable or pat.nullable, .{ a, pat });
            if (try checkOptMerged(self, &info, like.escape, scope, ectx)) |e| {
                info.nullable = info.nullable or e.nullable;
            }
            if (self.dialect.strict_types) {
                if (pat.class != .text and pat.class != .any and !pat.is_param and !isNullLiteral(pat)) {
                    try self.fail(frame.span, .type_mismatch, "", "LIKE pattern must be text, found {s}", .{className(pat.class)});
                }
                if (a.class != .text and a.class != .any and !a.is_param and !isNullLiteral(a)) {
                    try self.fail(frame.span, .type_mismatch, "", "LIKE operand must be text, found {s}", .{className(a.class)});
                }
            }
            return info;
        },
        .cast => |c| {
            a.reclassify(try self.typeNameClass(c.type_name));
            return a;
        },
        .collate => |c| {
            // The collation name is validated only
            // where the collation is used (see
            // validateCollationUse); a bare COLLATE
            // expression accepts any name.
            a.clearValue();
            a.collation = self.nameText(c.name);
            a.collation_span = c.name.span;
            return a;
        },
        .subscript => |s| {
            _ = try checkOptMerged(self, &a, s.index, scope, ectx);
            if (s.slice) |sl| {
                _ = try checkOptMerged(self, &a, sl.lower, scope, ectx);
                _ = try checkOptMerged(self, &a, sl.upper, scope, ectx);
            }
            a.reclassify(.any);
            return a;
        },
        .field => {
            try self.noteUnchecked(frame.span, "composite field access");
            a.reclassify(.any);
            return a;
        },
        .quantified => |q| {
            var info = try mergedInfo(self, .boolean, a.nullable, .{a});
            if (q.right.kind == .subquery) {
                const outcome = try self.checkQuery(q.right.kind.subquery, scope);
                info.has_subquery = true;
                if (outcome.cols.len != 1) {
                    try self.fail(frame.span, .subquery_arity, "", "quantified subquery returns {d} columns, expected 1", .{outcome.cols.len});
                } else {
                    try self.checkComparison(frame.span, a, .{ .class = outcome.cols[0].class, .nullable = outcome.cols[0].nullable });
                }
            } else {
                const b = try checkMerged(self, &info, q.right, scope, ectx);
                info.nullable = info.nullable or b.nullable;
                try self.checkComparison(frame.span, a, b);
            }
            return info;
        },
        else => unreachable,
    }
}

/// Combine a comparison frame with its evaluated
/// left operand. A row on the left keeps the
/// row-comparison path; a row on the right is the
/// row-versus-scalar arity error.
fn combineComparison(self: anytype, expr: *const Expr, b: Expr.Binary, a: ExprInfo, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    if (b.left.kind == .row) {
        return self.checkComparisonExpr(expr, b, scope, ectx);
    }
    var info: ExprInfo = .{ .class = .boolean, .nullable = false };
    try info.mergeRefs(self.alloc, a);
    if (b.right.kind == .row) {
        _ = try checkMerged(self, &info, b.right, scope, ectx);
        try self.fail(expr.span, .arity_mismatch, "", "row value compared with scalar value", .{});
        return info;
    }
    const r = try checkMerged(self, &info, b.right, scope, ectx);
    info.nullable = a.nullable or r.nullable;
    try self.checkComparison(expr.span, a, r);
    return info;
}

pub fn checkExpr(self: anytype, expr: *const Expr, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    if (spineChild(expr) != null) return checkSpine(self, expr, scope, ectx);
    switch (expr.kind) {
        .literal => |lit| return self.literalInfo(lit),
        .parameter => return .{ .class = .any, .nullable = true, .is_param = true },
        .default => return .{ .class = .any, .nullable = true },
        .column => |qn| {
            var info = try self.resolveColumn(scope, qn, ectx.alias_mode) orelse
                return .{ .class = .any, .nullable = true };
            if (ectx.in_agg_arg) {
                for (info.refs.items()) |*r| r.in_agg = true;
            }
            return info;
        },
        .unary => |u| return self.checkUnary(expr, u, scope, ectx),
        .binary => |b| return self.checkBinary(expr, b, scope, ectx),
        .is_null => |n| {
            var info = try self.checkExpr(n.expr, scope, ectx);
            info.reclassify(.boolean);
            info.nullable = false;
            return info;
        },
        .is_truth => |t| {
            var info = try self.checkExpr(t.expr, scope, ectx);
            try self.checkBooleanOperand(expr.span, info, "IS TRUE/FALSE");
            info.reclassify(.boolean);
            info.nullable = false;
            return info;
        },
        .is_distinct_from => |d| {
            const a = try self.checkExpr(d.left, scope, ectx);
            const b = try self.checkExpr(d.right, scope, ectx);
            try self.checkComparison(expr.span, a, b);
            return try mergedInfo(self, .boolean, false, .{ a, b });
        },
        .between => |b| {
            const v = try self.checkExpr(b.expr, scope, ectx);
            const lo = try self.checkExpr(b.low, scope, ectx);
            const hi = try self.checkExpr(b.high, scope, ectx);
            try self.checkComparison(expr.span, v, lo);
            try self.checkComparison(expr.span, v, hi);
            return try mergedInfo(self, .boolean, v.nullable or lo.nullable or hi.nullable, .{ v, lo, hi });
        },
        .in_ => |in| return self.checkIn(expr, in, scope, ectx),
        .like => |like| {
            const v = try self.checkExpr(like.expr, scope, ectx);
            try self.checkLikeOperator(expr.span, like.op, v, scope);
            const pat = try self.checkExpr(like.pattern, scope, ectx);
            var info = try mergedInfo(self, .boolean, v.nullable or pat.nullable, .{ v, pat });
            if (try checkOptMerged(self, &info, like.escape, scope, ectx)) |e| {
                info.nullable = info.nullable or e.nullable;
            }
            if (self.dialect.strict_types) {
                if (pat.class != .text and pat.class != .any and !pat.is_param and !isNullLiteral(pat)) {
                    try self.fail(expr.span, .type_mismatch, "", "LIKE pattern must be text, found {s}", .{className(pat.class)});
                }
                if (v.class != .text and v.class != .any and !v.is_param and !isNullLiteral(v)) {
                    try self.fail(expr.span, .type_mismatch, "", "LIKE operand must be text, found {s}", .{className(v.class)});
                }
            }
            return info;
        },
        .case_ => |c| return self.checkCase(expr, c, scope, ectx),
        .cast => |c| {
            var info = try self.checkExpr(c.expr, scope, ectx);
            info.reclassify(try self.typeNameClass(c.type_name));
            return info;
        },
        .function_call => |*call| return self.checkFunctionCall(expr.span, call, scope, ectx),
        .extract => |e| {
            var info = try self.checkExpr(e.source, scope, ectx);
            if (self.dialect.strict_types) {
                const field = self.nameText(e.field);
                if (!knownExtractField(field)) {
                    try self.fail(expr.span, .constraint_violation, field, "unknown EXTRACT field: {s}", .{field});
                    try self.recordResolution(e.field.span, .extract_field, .unresolved, "", "", 0);
                } else {
                    try self.recordResolution(e.field.span, .extract_field, .resolved, field, "", 0);
                }
                if (info.class != .datetime and info.class != .any and !info.is_param and !isNullLiteral(info)) {
                    try self.fail(expr.span, .type_mismatch, "", "EXTRACT source must be datetime, found {s}", .{className(info.class)});
                }
            } else {
                try self.noteUnchecked(expr.span, "EXTRACT");
                try self.recordResolution(e.field.span, .extract_field, .unchecked, "", "", 0);
            }
            info.reclassify(.numeric);
            return info;
        },
        .substring => |s| {
            var info = try self.checkExpr(s.string, scope, ectx);
            _ = try checkOptMerged(self, &info, s.from, scope, ectx);
            _ = try checkOptMerged(self, &info, s.for_, scope, ectx);
            info.reclassify(.text);
            return info;
        },
        .trim => |t| {
            var info = try self.checkExpr(t.source, scope, ectx);
            _ = try checkOptMerged(self, &info, t.chars, scope, ectx);
            info.reclassify(.text);
            return info;
        },
        .position => |p| {
            var info = try self.checkExpr(p.substring, scope, ectx);
            _ = try checkMerged(self, &info, p.string, scope, ectx);
            info.reclassify(.integer);
            return info;
        },
        .overlay => |o| {
            var info = try self.checkExpr(o.string, scope, ectx);
            _ = try checkMerged(self, &info, o.placing, scope, ectx);
            _ = try checkMerged(self, &info, o.from, scope, ectx);
            _ = try checkOptMerged(self, &info, o.for_, scope, ectx);
            info.reclassify(.text);
            return info;
        },
        .subquery => |q| {
            const outcome = try self.checkQuery(q, scope);
            var info: ExprInfo = .{ .has_subquery = true };
            if (outcome.cols.len != 1) {
                if (self.dialect.scalar_subquery_multi_col_error) {
                    try self.fail(expr.span, .subquery_arity, "", "scalar subquery returns {d} columns, expected 1", .{outcome.cols.len});
                } else {
                    try self.noteUnchecked(expr.span, "multi-column scalar subquery");
                }
            }
            if (outcome.cols.len > 0) {
                info.class = outcome.cols[0].class;
                info.nullable = true;
            }
            return info;
        },
        .exists => |q| {
            _ = try self.checkQuery(q, scope);
            return .{ .class = .boolean, .nullable = false, .has_subquery = true };
        },
        .row => |elems| {
            var info: ExprInfo = .{ .class = .any, .nullable = false };
            for (elems.constItems()) |e| {
                _ = try checkMerged(self, &info, e, scope, ectx);
            }
            return info;
        },
        .array => |a| {
            var info: ExprInfo = .{ .class = .any, .nullable = false };
            switch (a) {
                .elements => |elems| {
                    for (elems.constItems()) |e| {
                        _ = try checkMerged(self, &info, e, scope, ectx);
                    }
                },
                .query => |q| {
                    _ = try self.checkQuery(q, scope);
                    info.has_subquery = true;
                },
            }
            try self.noteUnchecked(expr.span, "array value type");
            return info;
        },
        .subscript => |s| {
            var info = try self.checkExpr(s.base, scope, ectx);
            _ = try checkOptMerged(self, &info, s.index, scope, ectx);
            if (s.slice) |sl| {
                _ = try checkOptMerged(self, &info, sl.lower, scope, ectx);
                _ = try checkOptMerged(self, &info, sl.upper, scope, ectx);
            }
            info.reclassify(.any);
            return info;
        },
        .field => |f| {
            var info = try self.checkExpr(f.base, scope, ectx);
            try self.noteUnchecked(expr.span, "composite field access");
            try self.recordResolution(f.name.span, .field, .unchecked, "", "", 0);
            info.reclassify(.any);
            return info;
        },
        .collate => |c| {
            var info = try self.checkExpr(c.expr, scope, ectx);
            info.collation = self.nameText(c.name);
            info.collation_span = c.name.span;
            info.clearValue();
            return info;
        },
        .typed_literal => |t| {
            const class = try self.typeNameClass(t.type_name);
            if (class == .datetime) {
                try self.checkDateLiteral(expr.span, .{
                    .class = .text,
                    .literal = .{ .class = .text, .text = t.value, .is_string = true },
                });
            }
            return .{
                .class = class,
                .nullable = false,
                .literal = .{ .class = class, .text = t.value, .is_string = class == .text },
            };
        },
        .quantified => |q| {
            const a = try self.checkExpr(q.left, scope, ectx);
            var info = try mergedInfo(self, .boolean, a.nullable, .{a});
            if (q.right.kind == .subquery) {
                const outcome = try self.checkQuery(q.right.kind.subquery, scope);
                info.has_subquery = true;
                if (outcome.cols.len != 1) {
                    try self.fail(expr.span, .subquery_arity, "", "quantified subquery returns {d} columns, expected 1", .{outcome.cols.len});
                } else {
                    try self.checkComparison(expr.span, a, .{ .class = outcome.cols[0].class, .nullable = outcome.cols[0].nullable });
                }
            } else {
                const b = try checkMerged(self, &info, q.right, scope, ectx);
                info.nullable = info.nullable or b.nullable;
                try self.checkComparison(expr.span, a, b);
            }
            return info;
        },
    }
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

pub fn checkUnary(self: anytype, expr: *const Expr, u: Expr.Unary, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    var info = try self.checkExpr(u.expr, scope, ectx);
    info.clearValue();
    switch (u.op) {
        .neg, .pos => {
            info.class = try self.numericOperand(expr.span, info);
        },
        .not_ => {
            try self.checkBooleanOperand(expr.span, info, "NOT");
            info.class = .boolean;
        },
        .bit_not => {
            info.class = .integer;
        },
        .abs => {
            info.class = try self.numericOperand(expr.span, info);
        },
        .sqrt, .cbrt => {
            _ = try self.numericOperand(expr.span, info);
            info.class = .real;
        },
    }
    return info;
}

pub fn checkBinary(self: anytype, expr: *const Expr, b: Expr.Binary, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    switch (b.op) {
        .eq, .ne, .lt, .le, .gt, .ge => {
            return self.checkComparisonExpr(expr, b, scope, ectx);
        },
        else => {},
    }
    const a = try self.checkExpr(b.left, scope, ectx);
    const r = try self.checkExpr(b.right, scope, ectx);
    return combineBinary(self, expr, b, a, r);
}

/// Combine a non-comparison binary frame with its
/// evaluated operands.
fn combineBinary(self: anytype, expr: *const Expr, b: Expr.Binary, a: ExprInfo, r: ExprInfo) CheckError!ExprInfo {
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

pub fn checkComparisonExpr(self: anytype, expr: *const Expr, b: Expr.Binary, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    var info: ExprInfo = .{ .class = .boolean, .nullable = false };
    const left_row = b.left.kind == .row;
    const right_row = b.right.kind == .row;
    if (left_row and right_row) {
        const le = b.left.kind.row.constItems();
        const re = b.right.kind.row.constItems();
        if (le.len != re.len) {
            try self.fail(expr.span, .arity_mismatch, "", "row comparison arity mismatch: {d} vs {d}", .{ le.len, re.len });
        }
        const n = @min(le.len, re.len);
        for (le[0..n], re[0..n]) |x, y| {
            const xi = try checkMerged(self, &info, x, scope, ectx);
            const yi = try checkMerged(self, &info, y, scope, ectx);
            info.nullable = info.nullable or xi.nullable or yi.nullable;
            try self.checkComparison(expr.span, xi, yi);
        }
        for (le[n..]) |x| {
            _ = try checkMerged(self, &info, x, scope, ectx);
        }
        for (re[n..]) |y| {
            _ = try checkMerged(self, &info, y, scope, ectx);
        }
        return info;
    }
    if (left_row != right_row) {
        const row_expr = if (left_row) b.left else b.right;
        const other_expr = if (left_row) b.right else b.left;
        if (other_expr.kind == .subquery) {
            const outcome = try self.checkQuery(other_expr.kind.subquery, scope);
            info.has_subquery = true;
            const row_len = row_expr.kind.row.len;
            if (outcome.cols.len != row_len) {
                try self.fail(expr.span, .arity_mismatch, "", "row comparison arity mismatch: {d} vs {d}", .{ row_len, outcome.cols.len });
            }
            const n = @min(row_len, outcome.cols.len);
            for (row_expr.kind.row.constItems()[0..n], outcome.cols[0..n]) |x, col| {
                const xi = try checkMerged(self, &info, x, scope, ectx);
                try self.checkComparison(expr.span, xi, .{ .class = col.class, .nullable = col.nullable });
            }
            info.nullable = true;
            return info;
        }
        _ = try checkMerged(self, &info, row_expr, scope, ectx);
        _ = try checkMerged(self, &info, other_expr, scope, ectx);
        try self.fail(expr.span, .arity_mismatch, "", "row value compared with scalar value", .{});
        return info;
    }
    const a = try checkMerged(self, &info, b.left, scope, ectx);
    const r = try checkMerged(self, &info, b.right, scope, ectx);
    info.nullable = a.nullable or r.nullable;
    try self.checkComparison(expr.span, a, r);
    return info;
}

pub fn checkIn(self: anytype, expr: *const Expr, in: Expr.In, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    return checkInCore(self, expr, in, scope, ectx, null);
}

/// IN checking with the left operand optionally
/// pre-evaluated by the spine walker. A pre-evaluated
/// left operand is a scalar result (a row left
/// operand stops the spine), so the row path only
/// runs when no override is given.
fn checkInCore(self: anytype, expr: *const Expr, in: Expr.In, scope: *Scope, ectx: ExprCtx, lhs_override: ?ExprInfo) CheckError!ExprInfo {
    var info: ExprInfo = .{ .class = .boolean, .nullable = false };
    const lhs_is_row = lhs_override == null and in.expr.kind == .row;
    const lhs_arity: usize = if (lhs_is_row) in.expr.kind.row.len else 1;
    var lhs_infos: SmallVector(ExprInfo, 4) = .{};
    if (lhs_override) |li| {
        try info.mergeRefs(self.alloc, li);
        info.nullable = li.nullable;
        try lhs_infos.append(self.alloc, li);
    } else if (lhs_is_row) {
        for (in.expr.kind.row.constItems()) |e| {
            const ei = try checkMerged(self, &info, e, scope, ectx);
            info.nullable = info.nullable or ei.nullable;
            try lhs_infos.append(self.alloc, ei);
        }
    } else {
        const li = try checkMerged(self, &info, in.expr, scope, ectx);
        info.nullable = li.nullable;
        try lhs_infos.append(self.alloc, li);
    }
    switch (in.source) {
        .list => |elems| {
            for (elems.constItems()) |e| {
                if (lhs_is_row) {
                    if (e.kind != .row or e.kind.row.len != lhs_arity) {
                        try self.fail(e.span, .arity_mismatch, "", "IN list element arity mismatch", .{});
                        _ = try checkMerged(self, &info, e, scope, ectx);
                        continue;
                    }
                    for (e.kind.row.constItems(), lhs_infos.constItems()) |x, li| {
                        const xi = try checkMerged(self, &info, x, scope, ectx);
                        info.nullable = info.nullable or xi.nullable;
                        try self.checkComparison(expr.span, li, xi);
                    }
                } else {
                    const ei = try checkMerged(self, &info, e, scope, ectx);
                    info.nullable = info.nullable or ei.nullable;
                    try self.checkComparison(expr.span, lhs_infos.constItems()[0], ei);
                }
            }
        },
        .query => |q| {
            const outcome = try self.checkQuery(q, scope);
            info.has_subquery = true;
            if (outcome.cols.len != lhs_arity) {
                try self.fail(expr.span, .arity_mismatch, "", "IN subquery returns {d} columns, expected {d}", .{ outcome.cols.len, lhs_arity });
            } else {
                for (outcome.cols, lhs_infos.constItems()) |col, li| {
                    try self.checkComparison(expr.span, li, .{ .class = col.class, .nullable = col.nullable });
                }
            }
        },
        .table => |qn| {
            if (try self.resolveTable(qn)) |table| {
                if (table.columns.len != lhs_arity) {
                    try self.fail(expr.span, .arity_mismatch, "", "IN table has {d} columns, expected {d}", .{ table.columns.len, lhs_arity });
                } else {
                    for (table.columns, lhs_infos.constItems()) |col, li| {
                        try self.checkComparison(expr.span, li, .{ .class = col.class, .nullable = col.nullable });
                    }
                }
            }
        },
        .table_function => |*call| {
            _ = try self.checkFunctionCall(expr.span, call, scope, ectx);
            try self.noteUnchecked(expr.span, "IN table function");
        },
    }
    return info;
}

pub fn checkCase(self: anytype, expr: *const Expr, c: Expr.Case, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    var info: ExprInfo = .{ .class = .any, .nullable = c.else_ == null };
    var operand: ?ExprInfo = null;
    if (try checkOptMerged(self, &info, c.operand, scope, ectx)) |op| {
        operand = op;
        info.nullable = info.nullable or op.nullable;
    }
    var result_class: ?TypeClass = null;
    for (c.whens.constItems()) |when| {
        const cond = try checkMerged(self, &info, when.condition, scope, ectx);
        if (operand) |op| {
            try self.checkComparison(expr.span, op, cond);
        } else {
            try self.checkBooleanOperand(expr.span, cond, "WHEN");
        }
        const res = try checkMerged(self, &info, when.result, scope, ectx);
        info.nullable = info.nullable or res.nullable;
        result_class = try self.joinCaseResult(expr.span, result_class, res);
    }
    if (try checkOptMerged(self, &info, c.else_, scope, ectx)) |res| {
        info.nullable = info.nullable or res.nullable;
        result_class = try self.joinCaseResult(expr.span, result_class, res);
    }
    info.class = result_class orelse .any;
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

pub fn checkFunctionCall(self: anytype, span: Span, call: *const ast.FunctionCall, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    const name_parts = call.name.parts.constItems();
    const name_text = self.nameText(name_parts[name_parts.len - 1]);
    var lower_buf: [128]u8 = undefined;
    const lower = std.ascii.lowerString(&lower_buf, name_text);
    const fn_name = try self.alloc.dupe(u8, lower);

    var qualified_known = true;
    if (name_parts.len > 1) {
        const schema_key = try self.nameKey(name_parts[name_parts.len - 2]);
        qualified_known = self.dialect.isKnownSchema(schema_key) or
            std.mem.eql(u8, schema_key, "pg_catalog");
        if (!qualified_known) {
            try self.noteUnchecked(span, "schema-qualified function");
        }
    }
    const builtin = if (qualified_known) lookupBuiltin(fn_name, self.dialect) else null;

    const arg_count = call.args.len;
    const is_aggregate = if (builtin) |f|
        f.aggregate and (!f.minmax or arg_count == 1 or self.dialect.strict_types)
    else
        false;

    var info: ExprInfo = .{ .class = .any, .nullable = true };
    var arg_infos: SmallVector(ExprInfo, 4) = .{};
    // Argument contexts follow SQL evaluation order. A plain
    // aggregate's arguments are row-level inputs: aggregates
    // and window functions are forbidden inside them. A
    // window call's arguments are evaluated after grouping,
    // so aggregates are permitted but window functions are
    // not. A scalar call's arguments inherit the surrounding
    // context, so `coalesce(max(x), 0)` is legal wherever
    // `max(x)` is.
    const arg_ectx: ExprCtx = if (call.over != null) .{
        .allow_agg = ectx.allow_agg,
        .allow_window = false,
        .in_agg_arg = ectx.in_agg_arg,
        .alias_mode = ectx.alias_mode,
    } else if (is_aggregate) .{
        .allow_agg = false,
        .allow_window = false,
        .in_agg_arg = true,
        .alias_mode = ectx.alias_mode,
    } else .{
        .allow_agg = ectx.allow_agg,
        .allow_window = ectx.allow_window,
        .in_agg_arg = ectx.in_agg_arg,
        .alias_mode = ectx.alias_mode,
    };
    // FILTER and WITHIN GROUP expressions are row-level
    // inputs even on window aggregates.
    const row_ectx: ExprCtx = .{
        .allow_agg = false,
        .allow_window = false,
        .in_agg_arg = true,
        .alias_mode = ectx.alias_mode,
    };
    if (call.star) {
        if (!std.mem.eql(u8, fn_name, "count")) {
            try self.fail(span, .function_arity, name_text, "star argument is only valid for count: {s}", .{name_text});
        }
    }
    for (call.args.constItems()) |arg| {
        const arg_expr = switch (arg) {
            .expr => |e| e,
            .named => |n| blk: {
                try self.noteUnchecked(span, "named function argument");
                break :blk n.value;
            },
        };
        const ai = try checkMerged(self, &info, arg_expr, scope, arg_ectx);
        try arg_infos.append(self.alloc, ai);
    }
    for (call.order_by.constItems()) |term| {
        _ = try checkMerged(self, &info, term.expr, scope, arg_ectx);
    }
    if (call.filter) |filter_expr| {
        const fi = try checkMerged(self, &info, filter_expr, scope, row_ectx);
        try self.checkBooleanOperand(span, fi, "FILTER");
        if (!is_aggregate) {
            try self.fail(span, .aggregate_misuse, name_text, "FILTER requires an aggregate function: {s}", .{name_text});
        }
    }
    if (call.within_group) |wg| {
        for (wg.constItems()) |term| {
            _ = try checkMerged(self, &info, term.expr, scope, row_ectx);
        }
        if (!is_aggregate) {
            try self.fail(span, .aggregate_misuse, name_text, "WITHIN GROUP requires an aggregate function: {s}", .{name_text});
        }
    }

    if (builtin) |f| {
        try self.recordResolution(call.name.span, .function, .resolved, name_text, "", 0);
        if (!call.star) {
            if (arg_count < f.min_args or (f.max_args != null and arg_count > f.max_args.?)) {
                try self.fail(span, .function_arity, name_text, "wrong number of arguments to function {s}: {d}", .{ name_text, arg_count });
            }
        }
        if (call.distinct and !is_aggregate and self.dialect.strict_types) {
            // SQLite accepts DISTINCT in any function
            // call (a no-op for scalar functions).
            try self.fail(span, .aggregate_misuse, name_text, "DISTINCT requires an aggregate function: {s}", .{name_text});
        }
        info.class = self.fnReturnClass(f, arg_infos.constItems());
        info.nullable = self.fnNullable(f, arg_infos.constItems());
        // min/max compare their arguments, and DISTINCT
        // aggregates deduplicate them: argument
        // collations are used at those points.
        if (f.minmax or (call.distinct and is_aggregate)) {
            for (arg_infos.constItems()) |ai| {
                try self.validateCollationUse(ai);
            }
        }
    } else {
        switch (self.options.unknown_functions) {
            .unchecked => {
                try self.noteUnchecked(span, "unknown function");
                try self.recordResolution(call.name.span, .function, .unchecked, "", "", 0);
            },
            .@"error" => {
                try self.fail(call.name.span, .unknown_function, name_text, "no such function: {s}", .{name_text});
                try self.recordResolution(call.name.span, .function, .unresolved, "", "", 0);
            },
        }
        info.class = .any;
        info.nullable = true;
    }

    if (call.over) |window| {
        const wi = try self.checkWindowSpec(window, scope);
        try info.mergeRefs(self.alloc, wi);
        info.has_window = true;
        // A window aggregate does not itself make the query
        // an aggregate query, but aggregates inside its
        // arguments or window specification do; mergeRefs
        // has already propagated those.
        if (builtin) |f| {
            if (!f.aggregate and !f.window_only) {
                try self.fail(span, .aggregate_misuse, name_text, "OVER requires an aggregate or window function: {s}", .{name_text});
            }
        }
    } else if (builtin) |f| {
        if (f.window_only) {
            try self.fail(span, .aggregate_misuse, name_text, "window function requires OVER: {s}", .{name_text});
        }
        if (is_aggregate) {
            info.has_agg = true;
            if (!ectx.allow_agg) {
                if (ectx.in_agg_arg) {
                    try self.fail(span, .aggregate_misuse, name_text, "nested aggregate function: {s}", .{name_text});
                } else {
                    try self.fail(span, .aggregate_misuse, name_text, "aggregate function not allowed here: {s}", .{name_text});
                }
            }
        }
    }
    if (info.has_window and !ectx.allow_window) {
        try self.fail(span, .aggregate_misuse, name_text, "window function not allowed here: {s}", .{name_text});
    }
    return info;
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

pub fn checkWindowSpec(self: anytype, window: ast.Window, scope: *Scope) CheckError!ExprInfo {
    var def_info: ?ExprInfo = null;
    if (window.name) |wname| {
        const wkey = try self.nameKey(wname);
        var found: ?*const check.WindowDefEntry = null;
        for (self.window_defs) |*entry| {
            if (std.mem.eql(u8, entry.key, wkey)) found = entry;
        }
        if (found) |entry| {
            try self.recordResolution(wname.span, .window, .resolved, entry.name, "", 0);
            def_info = entry.info;
            if (window.partition_by.len > 0 and entry.has_partition) {
                try self.fail(window.span, .constraint_violation, entry.name, "cannot override PARTITION BY clause of window: {s}", .{entry.name});
            }
            if (window.order_by.len > 0 and entry.has_order) {
                try self.fail(window.span, .constraint_violation, entry.name, "cannot override ORDER BY clause of window: {s}", .{entry.name});
            }
            if (window.frame != null and entry.has_frame) {
                try self.fail(window.span, .constraint_violation, entry.name, "cannot override frame specification of window: {s}", .{entry.name});
            }
        } else {
            try self.fail(wname.span, .constraint_violation, self.nameText(wname), "no such window: {s}", .{self.nameText(wname)});
            try self.recordResolution(wname.span, .window, .unresolved, "", "", 0);
        }
    }
    // Window specification expressions are evaluated after
    // grouping: aggregates are permitted, window functions
    // are not. Their column references and aggregate
    // presence feed the enclosing query's grouping checks.
    const ectx: ExprCtx = .{ .allow_agg = true, .allow_window = false };
    var info: ExprInfo = .{ .class = .any, .nullable = true };
    if (def_info) |di| {
        try info.mergeRefs(self.alloc, di);
    }
    for (window.partition_by.constItems()) |e| {
        const ei = try self.checkExpr(e, scope, ectx);
        try self.validateCollationUse(ei);
        try info.mergeRefs(self.alloc, ei);
    }
    for (window.order_by.constItems()) |term| {
        const ei = try self.checkExpr(term.expr, scope, ectx);
        try self.validateCollationUse(ei);
        try info.mergeRefs(self.alloc, ei);
    }
    if (window.frame) |frame| {
        // RANGE with an offset bound requires exactly
        // one ORDER BY expression in SQLite.
        if (frame.unit == .range and window.order_by.len != 1) {
            const has_offset = switch (frame.start) {
                .preceding, .following => true,
                else => if (frame.end) |end| switch (end) {
                    .preceding, .following => true,
                    else => false,
                } else false,
            };
            if (has_offset) {
                try self.fail(window.span, .constraint_violation, "", "RANGE with offset PRECEDING/FOLLOWING requires one ORDER BY expression", .{});
            }
        }
        const si = try self.checkFrameBound(frame.start, scope, ectx);
        try info.mergeRefs(self.alloc, si);
        if (frame.end) |end| {
            const ei = try self.checkFrameBound(end, scope, ectx);
            try info.mergeRefs(self.alloc, ei);
        }
        if (frame.exclude != null) {
            try self.noteUnchecked(window.span, "window frame exclusion");
        }
    }
    return info;
}

pub fn checkFrameBound(self: anytype, bound: ast.Window.Bound, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    switch (bound) {
        .preceding, .following => |e| {
            return self.checkExpr(e, scope, ectx);
        },
        else => return .{ .class = .any, .nullable = true },
    }
}
