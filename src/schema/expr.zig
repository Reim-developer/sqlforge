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

pub fn checkExpr(self: anytype, expr: *const Expr, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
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
            info.class = .boolean;
            info.nullable = false;
            info.literal = null;
            info.col_ref = null;
            return info;
        },
        .is_truth => |t| {
            var info = try self.checkExpr(t.expr, scope, ectx);
            try self.checkBooleanOperand(expr.span, info, "IS TRUE/FALSE");
            info.class = .boolean;
            info.nullable = false;
            info.literal = null;
            info.col_ref = null;
            return info;
        },
        .is_distinct_from => |d| {
            const a = try self.checkExpr(d.left, scope, ectx);
            const b = try self.checkExpr(d.right, scope, ectx);
            try self.checkComparison(expr.span, a, b);
            var info: ExprInfo = .{ .class = .boolean, .nullable = false };
            try info.mergeRefs(self.alloc, a);
            try info.mergeRefs(self.alloc, b);
            return info;
        },
        .between => |b| {
            const v = try self.checkExpr(b.expr, scope, ectx);
            const lo = try self.checkExpr(b.low, scope, ectx);
            const hi = try self.checkExpr(b.high, scope, ectx);
            try self.checkComparison(expr.span, v, lo);
            try self.checkComparison(expr.span, v, hi);
            var info: ExprInfo = .{
                .class = .boolean,
                .nullable = v.nullable or lo.nullable or hi.nullable,
            };
            try info.mergeRefs(self.alloc, v);
            try info.mergeRefs(self.alloc, lo);
            try info.mergeRefs(self.alloc, hi);
            return info;
        },
        .in_ => |in| return self.checkIn(expr, in, scope, ectx),
        .like => |like| {
            const v = try self.checkExpr(like.expr, scope, ectx);
            const pat = try self.checkExpr(like.pattern, scope, ectx);
            var info: ExprInfo = .{
                .class = .boolean,
                .nullable = v.nullable or pat.nullable,
            };
            try info.mergeRefs(self.alloc, v);
            try info.mergeRefs(self.alloc, pat);
            if (like.escape) |esc| {
                const e = try self.checkExpr(esc, scope, ectx);
                try info.mergeRefs(self.alloc, e);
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
            info.class = try self.typeNameClass(c.type_name);
            info.literal = null;
            info.col_ref = null;
            return info;
        },
        .function_call => |*call| return self.checkFunctionCall(expr.span, call, scope, ectx),
        .extract => |e| {
            var info = try self.checkExpr(e.source, scope, ectx);
            if (self.dialect.strict_types) {
                const field = self.nameText(e.field);
                if (!knownExtractField(field)) {
                    try self.fail(expr.span, .constraint_violation, field, "unknown EXTRACT field: {s}", .{field});
                }
                if (info.class != .datetime and info.class != .any and !info.is_param and !isNullLiteral(info)) {
                    try self.fail(expr.span, .type_mismatch, "", "EXTRACT source must be datetime, found {s}", .{className(info.class)});
                }
            } else {
                try self.noteUnchecked(expr.span, "EXTRACT");
            }
            info.class = .numeric;
            info.literal = null;
            info.col_ref = null;
            return info;
        },
        .substring => |s| {
            var info = try self.checkExpr(s.string, scope, ectx);
            if (s.from) |f| {
                const fi = try self.checkExpr(f, scope, ectx);
                try info.mergeRefs(self.alloc, fi);
            }
            if (s.for_) |f| {
                const fi = try self.checkExpr(f, scope, ectx);
                try info.mergeRefs(self.alloc, fi);
            }
            info.class = .text;
            info.literal = null;
            info.col_ref = null;
            return info;
        },
        .trim => |t| {
            var info = try self.checkExpr(t.source, scope, ectx);
            if (t.chars) |c| {
                const ci = try self.checkExpr(c, scope, ectx);
                try info.mergeRefs(self.alloc, ci);
            }
            info.class = .text;
            info.literal = null;
            info.col_ref = null;
            return info;
        },
        .position => |p| {
            var info = try self.checkExpr(p.substring, scope, ectx);
            const b = try self.checkExpr(p.string, scope, ectx);
            try info.mergeRefs(self.alloc, b);
            info.class = .integer;
            info.literal = null;
            info.col_ref = null;
            return info;
        },
        .overlay => |o| {
            var info = try self.checkExpr(o.string, scope, ectx);
            const p = try self.checkExpr(o.placing, scope, ectx);
            try info.mergeRefs(self.alloc, p);
            const f = try self.checkExpr(o.from, scope, ectx);
            try info.mergeRefs(self.alloc, f);
            if (o.for_) |fo| {
                const fi = try self.checkExpr(fo, scope, ectx);
                try info.mergeRefs(self.alloc, fi);
            }
            info.class = .text;
            info.literal = null;
            info.col_ref = null;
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
                const ei = try self.checkExpr(e, scope, ectx);
                try info.mergeRefs(self.alloc, ei);
            }
            return info;
        },
        .array => |a| {
            var info: ExprInfo = .{ .class = .any, .nullable = false };
            switch (a) {
                .elements => |elems| {
                    for (elems.constItems()) |e| {
                        const ei = try self.checkExpr(e, scope, ectx);
                        try info.mergeRefs(self.alloc, ei);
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
            if (s.index) |idx| {
                const ii = try self.checkExpr(idx, scope, ectx);
                try info.mergeRefs(self.alloc, ii);
            }
            if (s.slice) |sl| {
                if (sl.lower) |lo| {
                    const li = try self.checkExpr(lo, scope, ectx);
                    try info.mergeRefs(self.alloc, li);
                }
                if (sl.upper) |hi| {
                    const hi_i = try self.checkExpr(hi, scope, ectx);
                    try info.mergeRefs(self.alloc, hi_i);
                }
            }
            info.class = .any;
            info.literal = null;
            info.col_ref = null;
            return info;
        },
        .field => |f| {
            var info = try self.checkExpr(f.base, scope, ectx);
            try self.noteUnchecked(expr.span, "composite field access");
            info.class = .any;
            info.literal = null;
            info.col_ref = null;
            return info;
        },
        .collate => |c| {
            var info = try self.checkExpr(c.expr, scope, ectx);
            const cname = self.nameText(c.name);
            if (!self.dialect.strict_types) {
                const known = std.ascii.eqlIgnoreCase(cname, "binary") or
                    std.ascii.eqlIgnoreCase(cname, "nocase") or
                    std.ascii.eqlIgnoreCase(cname, "rtrim");
                if (!known) {
                    try self.fail(expr.span, .constraint_violation, cname, "no such collation sequence: {s}", .{cname});
                }
            } else {
                try self.noteUnchecked(expr.span, "collation name");
            }
            info.literal = null;
            info.col_ref = null;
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
            var info: ExprInfo = .{ .class = .boolean, .nullable = a.nullable };
            try info.mergeRefs(self.alloc, a);
            if (q.right.kind == .subquery) {
                const outcome = try self.checkQuery(q.right.kind.subquery, scope);
                info.has_subquery = true;
                if (outcome.cols.len != 1) {
                    try self.fail(expr.span, .subquery_arity, "", "quantified subquery returns {d} columns, expected 1", .{outcome.cols.len});
                } else {
                    try self.checkComparison(expr.span, a, .{ .class = outcome.cols[0].class, .nullable = outcome.cols[0].nullable });
                }
            } else {
                const b = try self.checkExpr(q.right, scope, ectx);
                try info.mergeRefs(self.alloc, b);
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
    info.literal = null;
    info.col_ref = null;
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
    var info: ExprInfo = .{ .nullable = a.nullable or r.nullable };
    try info.mergeRefs(self.alloc, a);
    try info.mergeRefs(self.alloc, r);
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
            const xi = try self.checkExpr(x, scope, ectx);
            const yi = try self.checkExpr(y, scope, ectx);
            try info.mergeRefs(self.alloc, xi);
            try info.mergeRefs(self.alloc, yi);
            info.nullable = info.nullable or xi.nullable or yi.nullable;
            try self.checkComparison(expr.span, xi, yi);
        }
        for (le[n..]) |x| {
            const xi = try self.checkExpr(x, scope, ectx);
            try info.mergeRefs(self.alloc, xi);
        }
        for (re[n..]) |y| {
            const yi = try self.checkExpr(y, scope, ectx);
            try info.mergeRefs(self.alloc, yi);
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
                const xi = try self.checkExpr(x, scope, ectx);
                try info.mergeRefs(self.alloc, xi);
                try self.checkComparison(expr.span, xi, .{ .class = col.class, .nullable = col.nullable });
            }
            info.nullable = true;
            return info;
        }
        const ri = try self.checkExpr(row_expr, scope, ectx);
        const oi = try self.checkExpr(other_expr, scope, ectx);
        try info.mergeRefs(self.alloc, ri);
        try info.mergeRefs(self.alloc, oi);
        try self.fail(expr.span, .arity_mismatch, "", "row value compared with scalar value", .{});
        return info;
    }
    const a = try self.checkExpr(b.left, scope, ectx);
    const r = try self.checkExpr(b.right, scope, ectx);
    try info.mergeRefs(self.alloc, a);
    try info.mergeRefs(self.alloc, r);
    info.nullable = a.nullable or r.nullable;
    try self.checkComparison(expr.span, a, r);
    return info;
}

pub fn checkIn(self: anytype, expr: *const Expr, in: Expr.In, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    var info: ExprInfo = .{ .class = .boolean, .nullable = false };
    const lhs_is_row = in.expr.kind == .row;
    const lhs_arity: usize = if (lhs_is_row) in.expr.kind.row.len else 1;
    var lhs_infos: SmallVector(ExprInfo, 4) = .{};
    if (lhs_is_row) {
        for (in.expr.kind.row.constItems()) |e| {
            const ei = try self.checkExpr(e, scope, ectx);
            try info.mergeRefs(self.alloc, ei);
            info.nullable = info.nullable or ei.nullable;
            try lhs_infos.append(self.alloc, ei);
        }
    } else {
        const li = try self.checkExpr(in.expr, scope, ectx);
        try info.mergeRefs(self.alloc, li);
        info.nullable = li.nullable;
        try lhs_infos.append(self.alloc, li);
    }
    switch (in.source) {
        .list => |elems| {
            for (elems.constItems()) |e| {
                if (lhs_is_row) {
                    if (e.kind != .row or e.kind.row.len != lhs_arity) {
                        try self.fail(e.span, .arity_mismatch, "", "IN list element arity mismatch", .{});
                        const ei = try self.checkExpr(e, scope, ectx);
                        try info.mergeRefs(self.alloc, ei);
                        continue;
                    }
                    for (e.kind.row.constItems(), lhs_infos.constItems()) |x, li| {
                        const xi = try self.checkExpr(x, scope, ectx);
                        try info.mergeRefs(self.alloc, xi);
                        info.nullable = info.nullable or xi.nullable;
                        try self.checkComparison(expr.span, li, xi);
                    }
                } else {
                    const ei = try self.checkExpr(e, scope, ectx);
                    try info.mergeRefs(self.alloc, ei);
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
    if (c.operand) |op| {
        operand = try self.checkExpr(op, scope, ectx);
        try info.mergeRefs(self.alloc, operand.?);
        info.nullable = info.nullable or operand.?.nullable;
    }
    var result_class: ?TypeClass = null;
    for (c.whens.constItems()) |when| {
        const cond = try self.checkExpr(when.condition, scope, ectx);
        try info.mergeRefs(self.alloc, cond);
        if (operand) |op| {
            try self.checkComparison(expr.span, op, cond);
        } else {
            try self.checkBooleanOperand(expr.span, cond, "WHEN");
        }
        const res = try self.checkExpr(when.result, scope, ectx);
        try info.mergeRefs(self.alloc, res);
        info.nullable = info.nullable or res.nullable;
        result_class = try self.joinCaseResult(expr.span, result_class, res);
    }
    if (c.else_) |e| {
        const res = try self.checkExpr(e, scope, ectx);
        try info.mergeRefs(self.alloc, res);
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
        const ai = try self.checkExpr(arg_expr, scope, arg_ectx);
        try info.mergeRefs(self.alloc, ai);
        try arg_infos.append(self.alloc, ai);
    }
    for (call.order_by.constItems()) |term| {
        const ti = try self.checkExpr(term.expr, scope, arg_ectx);
        try info.mergeRefs(self.alloc, ti);
    }
    if (call.filter) |filter_expr| {
        const fi = try self.checkExpr(filter_expr, scope, row_ectx);
        try info.mergeRefs(self.alloc, fi);
        try self.checkBooleanOperand(span, fi, "FILTER");
        if (!is_aggregate) {
            try self.fail(span, .aggregate_misuse, name_text, "FILTER requires an aggregate function: {s}", .{name_text});
        }
    }
    if (call.within_group) |wg| {
        for (wg.constItems()) |term| {
            const ti = try self.checkExpr(term.expr, scope, row_ectx);
            try info.mergeRefs(self.alloc, ti);
        }
        if (!is_aggregate) {
            try self.fail(span, .aggregate_misuse, name_text, "WITHIN GROUP requires an aggregate function: {s}", .{name_text});
        }
    }

    if (builtin) |f| {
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
    } else {
        switch (self.options.unknown_functions) {
            .unchecked => try self.noteUnchecked(span, "unknown function"),
            .@"error" => try self.fail(span, .unknown_function, name_text, "no such function: {s}", .{name_text}),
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

pub fn checkWindowSpec(self: anytype, window: ast.Window, scope: *Scope) CheckError!ExprInfo {
    if (window.name != null and window.partition_by.len == 0 and
        window.order_by.len == 0 and window.frame == null)
    {
        try self.noteUnchecked(window.span, "named window reference");
    }
    // Window specification expressions are evaluated after
    // grouping: aggregates are permitted, window functions
    // are not. Their column references and aggregate
    // presence feed the enclosing query's grouping checks.
    const ectx: ExprCtx = .{ .allow_agg = true, .allow_window = false };
    var info: ExprInfo = .{ .class = .any, .nullable = true };
    for (window.partition_by.constItems()) |e| {
        const ei = try self.checkExpr(e, scope, ectx);
        try info.mergeRefs(self.alloc, ei);
    }
    for (window.order_by.constItems()) |term| {
        const ei = try self.checkExpr(term.expr, scope, ectx);
        try info.mergeRefs(self.alloc, ei);
    }
    if (window.frame) |frame| {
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
