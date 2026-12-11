//! Type-compatibility rules: comparison, assignment,
//! boolean, and numeric operand checking, plus grouped
//! reference validation.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const expr_mod = @import("expr.zig");

const Span = span_mod.Span;
const TypeClass = model.TypeClass;
const Expr = ast.Expr;

const ColInfo = context_mod.ColInfo;
const ExprInfo = context_mod.ExprInfo;
const GroupCtx = context_mod.GroupCtx;
const CheckError = context_mod.CheckError;
const className = context_mod.className;
const isNullLiteral = context_mod.isNullLiteral;
const parsesAsNumber = context_mod.parsesAsNumber;
const parsesAsBool = context_mod.parsesAsBool;
const SmallVector = mem.SmallVector;

pub const checkDateLiteral = expr_mod.checkDateLiteral;

pub fn compareCompat(self: anytype, a: ExprInfo, b: ExprInfo) bool {
    // Affinity dialects (SQLite) accept every comparison
    // at prepare time: operand classes only drive the
    // runtime conversion, never a prepare rejection.
    if (!self.dialect.strict_types) return true;
    const d = self.dialect;
    if (a.class == .any or b.class == .any) return true;
    if (a.is_param or b.is_param) return true;
    if (isNullLiteral(a) or isNullLiteral(b)) return true;
    if (a.class == b.class) return true;
    if (a.class.isNumericFamily() and b.class.isNumericFamily()) return true;
    const a_texty = a.class == .text or a.class == .datetime;
    const b_texty = b.class == .text or b.class == .datetime;
    if (a_texty and b_texty) {
        if (a.literal != null or b.literal != null) return true;
        return !d.strict_types;
    }
    if ((a.class.isNumericFamily() and b_texty) or (b.class.isNumericFamily() and a_texty)) {
        const lit_side = if (a_texty) a else b;
        if (lit_side.literal) |lit| {
            if (lit.is_string) return parsesAsNumber(lit.text);
        }
        return false;
    }
    if (a.class == .boolean or b.class == .boolean) {
        const other = if (a.class == .boolean) b else a;
        if (other.class.isNumericFamily()) return !d.strict_types;
        if (other.literal) |lit| {
            if (lit.is_string) return parsesAsBool(lit.text);
        }
        return false;
    }
    return false;
}

pub fn checkComparison(self: anytype, span: Span, a: ExprInfo, b: ExprInfo) CheckError!void {
    try self.validateCollationUse(a);
    try self.validateCollationUse(b);
    if (a.class == .datetime) try self.checkDateLiteral(span, b);
    if (b.class == .datetime) try self.checkDateLiteral(span, a);
    if (!self.compareCompat(a, b)) {
        try self.fail(span, .type_mismatch, "", "cannot compare {s} with {s}", .{
            className(a.class), className(b.class),
        });
    }
}

/// Validate an explicit COLLATE at a point where the
/// collation is used. SQLite resolves collation names
/// only at use sites (comparisons, ORDER BY, GROUP BY,
/// DISTINCT, indexed columns); a COLLATE expression
/// whose collation is never used is accepted with any
/// name. Records the collation resolution exactly
/// once per use.
pub fn validateCollationUse(self: anytype, info: ExprInfo) CheckError!void {
    const cname = info.collation orelse return;
    for (self.validated_collations.constItems()) |span| {
        if (span.start == info.collation_span.start and span.len == info.collation_span.len) return;
    }
    try self.validated_collations.append(self.alloc, info.collation_span);
    if (self.dialect.strict_types) {
        try self.noteUnchecked(info.collation_span, "collation name");
        try self.recordResolution(info.collation_span, .collation, .unchecked, "", "", 0);
        return;
    }
    const known = std.ascii.eqlIgnoreCase(cname, "binary") or
        std.ascii.eqlIgnoreCase(cname, "nocase") or
        std.ascii.eqlIgnoreCase(cname, "rtrim");
    if (!known) {
        try self.fail(info.collation_span, .constraint_violation, cname, "no such collation sequence: {s}", .{cname});
        try self.recordResolution(info.collation_span, .collation, .unresolved, "", "", 0);
    } else {
        try self.recordResolution(info.collation_span, .collation, .resolved, cname, "", 0);
    }
}

pub fn assignCompat(self: anytype, target: TypeClass, src: ExprInfo, strict_table: bool) bool {
    // Affinity dialects (SQLite, STRICT tables included)
    // accept every assignment at prepare time; datatype
    // enforcement is an execution-time failure, not a
    // prepare rejection, so it is not modeled here.
    if (!self.dialect.strict_types) return true;
    const d = self.dialect;
    if (isNullLiteral(src)) return true;
    if (src.class == .any or target == .any or src.is_param) return true;
    if (src.class == target) return true;
    if (src.class.isNumericFamily() and target.isNumericFamily()) return true;
    if (target == .blob or src.class == .blob) return false;
    if (target == .boolean and src.class == .integer) return true;
    if (target == .integer and src.class == .boolean) return true;
    if ((target == .text and src.class == .datetime) or
        (target == .datetime and src.class == .text)) return true;
    if (target == .text and src.class.isNumericFamily()) return true;
    if (target == .text and src.class == .boolean) return true;
    if (target.isNumericFamily() and src.class == .text) {
        if (src.literal) |lit| {
            if (lit.is_string) return parsesAsNumber(lit.text);
        }
        return !d.strict_types and !strict_table;
    }
    if (target == .boolean and src.class == .text) {
        if (src.literal) |lit| {
            if (lit.is_string) return parsesAsBool(lit.text);
        }
        return !d.strict_types;
    }
    return false;
}

pub fn checkAssignable(self: anytype, span: Span, target: *const ColInfo, src: ExprInfo, strict_table: bool) CheckError!void {
    // NOT NULL is enforced at execution in both shipped
    // dialects, never at prepare time, so a NULL source
    // is not a checker rejection.
    if (!self.assignCompat(target.class, src, strict_table)) {
        try self.fail(span, .type_mismatch, target.name, "cannot assign {s} to {s} column: {s}", .{
            className(src.class), className(target.class), target.name,
        });
    }
    if (target.class == .datetime) try self.checkDateLiteral(span, src);
}

pub fn booleanOk(self: anytype, info: ExprInfo) bool {
    if (!self.dialect.strict_types) return true;
    return info.class == .boolean or info.class == .any or info.is_param or isNullLiteral(info);
}

pub fn checkBooleanOperand(self: anytype, span: Span, info: ExprInfo, what: []const u8) CheckError!void {
    if (!self.booleanOk(info)) {
        try self.fail(span, .type_mismatch, "", "{s} operand must be boolean, found {s}", .{
            what, className(info.class),
        });
    }
}

/// Numeric operand rule for arithmetic: returns the
/// effective class after dialect conversions.
pub fn numericOperand(self: anytype, span: Span, info: ExprInfo) CheckError!TypeClass {
    switch (info.class) {
        .integer, .real, .numeric => return info.class,
        .any => return .any,
        .boolean => {
            if (self.dialect.strict_types) {
                try self.fail(span, .type_mismatch, "", "boolean operand in arithmetic", .{});
            }
            return .integer;
        },
        .text => {
            if (info.literal) |lit| {
                if (lit.is_string and parsesAsNumber(lit.text)) return .real;
            }
            if (self.dialect.strict_types) {
                try self.fail(span, .type_mismatch, "", "text operand in arithmetic", .{});
            }
            return .real;
        },
        .datetime => {
            if (self.dialect.strict_types) {
                try self.fail(span, .type_mismatch, "", "datetime operand in arithmetic", .{});
                return .any;
            }
            return .real;
        },
        .blob => {
            // SQLite coerces blobs numerically at
            // runtime; strict dialects reject them.
            if (self.dialect.strict_types) {
                try self.fail(span, .type_mismatch, "", "blob operand in arithmetic", .{});
                return .any;
            }
            return .real;
        },
    }
}

// -- expression checking ----------------------------------------

pub const literalInfo = expr_mod.literalInfo;

// -- grouping validation -----------------------------------------

/// Structural key for GROUP BY expression matching:
/// the source slice with whitespace removed and ASCII
/// lowercased.
pub fn exprKey(self: anytype, expr: *const Expr) CheckError![]const u8 {
    const slice = expr.span.slice(self.source);
    var out: SmallVector(u8, 32) = .{};
    for (slice) |c| {
        if (c == ' ' or c == '\t' or c == '\n' or c == '\r') continue;
        try out.append(self.alloc, std.ascii.toLower(c));
    }
    return self.finish(u8, 32, &out);
}

/// Validate one expression's refs against the group
/// set. Non-strict dialects allow bare columns.
pub fn checkGrouped(self: anytype, expr: *const Expr, info: ExprInfo, group: *const GroupCtx, what: []const u8) CheckError!void {
    if (!self.dialect.strict_types) return;
    if (group.hasExprKey(try self.exprKey(expr))) return;
    try self.checkGroupedRefs(expr.span, info, group, what);
}

pub fn checkGroupedRefs(self: anytype, span: Span, info: ExprInfo, group: *const GroupCtx, what: []const u8) CheckError!void {
    if (!self.dialect.strict_types) return;
    for (info.refs.constItems()) |ref| {
        if (ref.in_agg) continue;
        if (!group.hasCol(ref.resolved)) {
            try self.fail(span, .ungrouped_column, ref.resolved.display, "column {s} must appear in GROUP BY or be used in an aggregate ({s})", .{ ref.resolved.display, what });
            return;
        }
    }
}

pub fn checkNoAggWindow(self: anytype, span: Span, info: ExprInfo, what: []const u8) CheckError!void {
    if (info.has_agg) {
        try self.fail(span, .aggregate_misuse, "", "aggregate function not allowed in {s}", .{what});
    }
    if (info.has_window) {
        try self.fail(span, .aggregate_misuse, "", "window function not allowed in {s}", .{what});
    }
}

// -- query checking ----------------------------------------------
