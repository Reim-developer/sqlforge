//! Type-compatibility rules: comparison, assignment,
//! boolean, cast, function-argument, and numeric operand
//! checking, plus grouped reference validation.
//!
//! Each rule reads its own Dialect field, so the SQLite
//! affinity behavior and the PostgreSQL prepare-stage
//! behavior are decided independently per surface.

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
const literalValidForClass = context_mod.literalValidForClass;
const SmallVector = mem.SmallVector;

pub const checkDateLiteral = expr_mod.checkDateLiteral;

fn stringLiteral(info: ExprInfo) ?[]const u8 {
    if (info.literal) |lit| {
        if (lit.is_string) return lit.text;
    }
    return null;
}

/// True when a string literal is valid input for
/// the user type or domain an expression carries;
/// true when it carries none.
fn userLiteralOk(self: anytype, info: ExprInfo, text: []const u8) bool {
    if (info.type_key.len == 0) return true;
    const ty = self.findTypeIn(info.type_key, info.type_schema_key, false) orelse return true;
    return self.userTypeLiteralValid(ty, text);
}

fn sameUserType(a: ExprInfo, b: ExprInfo) bool {
    return a.type_key.len > 0 and std.mem.eql(u8, a.type_key, b.type_key) and
        std.mem.eql(u8, a.type_schema_key, b.type_schema_key);
}

/// Element classes of two arrays are compatible when
/// either is unknown, they are equal, or both are in the
/// numeric family.
fn elementCompat(a: TypeClass, b: TypeClass) bool {
    if (a == .any or b == .any) return true;
    if (a == b) return true;
    return a.isNumericFamily() and b.isNumericFamily();
}

pub fn compareCompat(self: anytype, a: ExprInfo, b: ExprInfo) bool {
    // Affinity dialects (SQLite) accept every comparison
    // at prepare time: operand classes only drive the
    // runtime conversion, never a prepare rejection.
    if (self.dialect.comparison_typing == .affinity) return true;
    if (a.class == .any or b.class == .any) return true;
    if (a.is_param or b.is_param) return true;
    if (isNullLiteral(a) or isNullLiteral(b)) return true;
    // An unknown string literal coerces to the other
    // side's type; its input syntax is validated at
    // prepare time.
    if (sameUserType(a, b)) return true;
    if (stringLiteral(a)) |text| {
        if (!userLiteralOk(self, b, text)) return false;
        if (b.class != .text) return literalValidForClass(b.class, text, b.element_class);
    }
    if (stringLiteral(b)) |text| {
        if (!userLiteralOk(self, a, text)) return false;
        if (a.class != .text) return literalValidForClass(a.class, text, a.element_class);
    }
    if (a.class == .array and b.class == .array) {
        return elementCompat(a.element_class, b.element_class);
    }
    if (a.class == b.class) return true;
    if (a.class.isNumericFamily() and b.class.isNumericFamily()) return true;
    return false;
}

pub fn checkComparison(self: anytype, span: Span, a: ExprInfo, b: ExprInfo) CheckError!void {
    try self.validateCollationUse(a);
    try self.validateCollationUse(b);
    if (self.dialect.literal_validation_strict) {
        if (stringLiteral(a)) |text| {
            if (!userLiteralOk(self, b, text)) {
                try self.fail(span, .invalid_literal, text, "invalid input syntax for {s}: \"{s}\"", .{
                    b.declared, text,
                });
                return;
            }
        }
        if (stringLiteral(b)) |text| {
            if (!userLiteralOk(self, a, text)) {
                try self.fail(span, .invalid_literal, text, "invalid input syntax for {s}: \"{s}\"", .{
                    a.declared, text,
                });
                return;
            }
        }
        if (stringLiteral(a)) |text| {
            if (b.class != .text and b.class != .any and
                !literalValidForClass(b.class, text, b.element_class))
            {
                try self.fail(span, .invalid_literal, text, "invalid input syntax for {s}: \"{s}\"", .{
                    className(b.class), text,
                });
                return;
            }
        }
        if (stringLiteral(b)) |text| {
            if (a.class != .text and a.class != .any and
                !literalValidForClass(a.class, text, a.element_class))
            {
                try self.fail(span, .invalid_literal, text, "invalid input syntax for {s}: \"{s}\"", .{
                    className(a.class), text,
                });
                return;
            }
        }
    }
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
/// name. PostgreSQL resolves the name where written
/// (see validateCollationImmediate), so the use site
/// has nothing left to check. Records the collation
/// resolution exactly once per use.
pub fn validateCollationUse(self: anytype, info: ExprInfo) CheckError!void {
    if (self.dialect.collation_mode == .pg_catalog_immediate) return;
    const cname = info.collation orelse return;
    for (self.validated_collations.constItems()) |span| {
        if (span.start == info.collation_span.start and span.len == info.collation_span.len) return;
    }
    try self.validated_collations.append(self.alloc, info.collation_span);
    if (!self.dialect.isKnownCollation(cname)) {
        try self.fail(info.collation_span, .unknown_collation, cname, "no such collation sequence: {s}", .{cname});
        try self.recordResolution(info.collation_span, .collation, .unresolved, "", "", 0);
    } else {
        try self.recordResolution(info.collation_span, .collation, .resolved, cname, "", 0);
    }
}

/// Validate a collation name where written
/// (PostgreSQL): the name resolves immediately
/// against the modeled user collations and the
/// catalog collation set. A schema-qualified name
/// resolves in that schema; an unqualified name
/// resolves in the search path schemas, then
/// pg_catalog. An unquoted name folds to the
/// match key first; a quoted name keeps its case.
pub fn validateCollationImmediate(self: anytype, span: Span, collation: ast.CollationName) CheckError!void {
    if (self.dialect.collation_mode != .pg_catalog_immediate) return;
    const name = self.nameText(collation.name);
    const key = try self.nameKey(collation.name);
    const known = blk: {
        if (collation.schema) |schema| {
            const schema_key = try self.nameKey(schema);
            if (std.mem.eql(u8, schema_key, "pg_catalog")) {
                break :blk self.dialect.isKnownCollation(key);
            }
            break :blk self.findCollation(self.relationSchemaKey(schema_key), key) != null;
        }
        if (self.findCollation("", key) != null) break :blk true;
        break :blk self.dialect.isKnownCollation(key);
    };
    if (!known) {
        try self.fail(span, .unknown_collation, name, "collation does not exist: {s}", .{name});
        try self.recordResolution(span, .collation, .unresolved, "", "", 0);
    } else {
        try self.recordResolution(span, .collation, .resolved, key, "", 0);
    }
}

pub fn assignCompat(self: anytype, target: TypeClass, src: ExprInfo, strict_table: bool) bool {
    return self.assignCompatElem(target, .any, src, strict_table);
}

/// Assignment compatibility with the target element
/// class for array targets.
pub fn assignCompatElem(self: anytype, target: TypeClass, target_element: TypeClass, src: ExprInfo, strict_table: bool) bool {
    _ = strict_table;
    // Affinity dialects (SQLite, STRICT tables included)
    // accept every assignment at prepare time; datatype
    // enforcement is an execution-time failure, not a
    // prepare rejection, so it is not modeled here.
    if (self.dialect.assignment_typing == .affinity) return true;
    if (isNullLiteral(src)) return true;
    if (src.class == .any or target == .any or src.is_param) return true;
    // An unknown string literal coerces to the target
    // type; its input syntax is validated at prepare.
    if (stringLiteral(src)) |text| {
        return literalValidForClass(target, text, target_element);
    }
    if (target == .array and src.class == .array) {
        return elementCompat(target_element, src.element_class);
    }
    if (src.class == target) return true;
    if (src.class.isNumericFamily() and target.isNumericFamily()) return true;
    // Money and the numeric family assign to each
    // other, although they do not compare.
    if ((target == .money and src.class.isNumericFamily()) or
        (src.class == .money and target.isNumericFamily())) return true;
    // Every modeled class has an assignment cast to
    // text; the reverse holds only for literals.
    if (target == .text) return true;
    return false;
}

pub fn checkAssignable(self: anytype, span: Span, target: *const ColInfo, src: ExprInfo, strict_table: bool) CheckError!void {
    // NOT NULL is enforced at execution in both shipped
    // dialects, never at prepare time, so a NULL source
    // or an omitted column is not a checker rejection.
    if (self.dialect.literal_validation_strict) {
        if (stringLiteral(src)) |text| {
            if (target.type_key.len > 0) {
                if (self.findTypeIn(target.type_key, target.type_schema_key, false)) |ty| {
                    if (!self.userTypeLiteralValid(ty, text)) {
                        try self.fail(span, .invalid_literal, text, "invalid input syntax for {s}: \"{s}\"", .{
                            target.declared, text,
                        });
                        return;
                    }
                }
            }
            if (target.class != .text and target.class != .any and
                !literalValidForClass(target.class, text, target.element_class))
            {
                try self.fail(span, .invalid_literal, text, "invalid input syntax for {s}: \"{s}\"", .{
                    className(target.class), text,
                });
                return;
            }
        }
    }
    const same_type = target.type_key.len > 0 and
        std.mem.eql(u8, target.type_key, src.type_key) and
        std.mem.eql(u8, target.type_schema_key, src.type_schema_key);
    if (!same_type and !self.assignCompatElem(target.class, target.element_class, src, strict_table)) {
        try self.fail(span, .type_mismatch, target.name, "cannot assign {s} to {s} column: {s}", .{
            className(src.class), className(target.class), target.name,
        });
    }
}

/// Join a new result class into an accumulated one (CASE
/// branches, set-operation arms, VALUES rows, coalesce
/// arguments), validating string literals against the
/// typed side and failing when the classes cannot join
/// under strict typing. `cur_literal` is the accumulated
/// side's string-literal text when it is a lone literal.
pub fn checkJoinPair(
    self: anytype,
    span: Span,
    cur: TypeClass,
    cur_literal: ?[]const u8,
    res: ExprInfo,
) CheckError!TypeClass {
    if (self.dialect.comparison_typing == .strict) {
        if (stringLiteral(res)) |text| {
            if (cur != .text and cur != .any) {
                if (!literalValidForClass(cur, text, .any)) {
                    try self.fail(span, .invalid_literal, text, "invalid input syntax for {s}: \"{s}\"", .{
                        className(cur), text,
                    });
                }
                return cur;
            }
        }
        if (cur_literal) |text| {
            if (res.class != .text and res.class != .any and !isNullLiteral(res)) {
                if (!literalValidForClass(res.class, text, res.element_class)) {
                    try self.fail(span, .invalid_literal, text, "invalid input syntax for {s}: \"{s}\"", .{
                        className(res.class), text,
                    });
                }
                return res.class;
            }
        }
    }
    if (context_mod.joinClasses(self.dialect, cur, res.class)) |joined| return joined;
    try self.fail(span, .type_mismatch, "", "types {s} and {s} cannot be matched", .{
        className(cur), className(res.class),
    });
    return .any;
}

/// Function-argument compatibility under strict typing:
/// the argument must be implicitly castable to the
/// parameter class. String literals adapt, subject to
/// input-syntax validation.
pub fn argCompat(self: anytype, param: TypeClass, param_element: TypeClass, arg: ExprInfo) bool {
    if (param == .any) return true;
    if (arg.class == .any or arg.is_param or isNullLiteral(arg)) return true;
    if (stringLiteral(arg)) |text| {
        return literalValidForClass(param, text, param_element);
    }
    // A user-typed value (enum, composite, range)
    // has no implicit cast to a catalog type, so it
    // matches no catalog parameter class: length of
    // an enum rejects although length(point) exists.
    // A domain value casts implicitly to its base
    // type, so it keeps the base class behavior.
    if (arg.type_key.len > 0) {
        const ty = self.findTypeIn(arg.type_key, arg.type_schema_key, false);
        if (ty == null or ty.?.kind != .domain) return false;
    }
    if (param == .array and arg.class == .array) {
        return elementCompat(param_element, arg.element_class);
    }
    if (arg.class == param) return true;
    // Numeric implicit casts run one way:
    // integer to numeric and real, numeric to
    // real. Numeric or real arguments never match
    // an integer parameter (round(numeric,
    // numeric) does not exist), and a real
    // argument never matches a numeric parameter
    // (round(double precision, integer) does not
    // exist).
    if (arg.class == .integer and param.isNumericFamily()) return true;
    if (arg.class == .numeric and param == .real) return true;
    if ((param == .money and arg.class.isNumericFamily()) or
        (arg.class == .money and param.isNumericFamily())) return true;
    return false;
}

/// Explicit CAST compatibility under strict typing.
/// The matrix is deliberately narrow: it rejects the
/// cross-family casts PostgreSQL does not provide
/// (numeric/boolean to datetime or interval,
/// real/numeric/boolean to bytea, real/numeric to
/// boolean) and keeps the rest permissive. Integer
/// and uuid cast to and from bytea, as PostgreSQL
/// 19.0 provides.
pub fn castCompat(self: anytype, src: ExprInfo, target: TypeClass, target_element: TypeClass) bool {
    return castCompatDeclared(self, src, target, target_element, "");
}

/// Cast compatibility with the target declared type,
/// for datetime subtype rules (time does not cast to
/// date or timestamp; date does not cast to time).
pub fn castCompatDeclared(self: anytype, src: ExprInfo, target: TypeClass, target_element: TypeClass, target_declared: []const u8) bool {
    if (self.dialect.cast_typing == .affinity) return true;
    if (isNullLiteral(src) or src.is_param) return true;
    if (src.class == .any or target == .any) return true;
    if (stringLiteral(src)) |text| {
        return literalValidForClass(target, text, target_element);
    }
    if (src.class == .datetime and target == .datetime and
        src.declared.len > 0 and target_declared.len > 0)
    {
        const src_time = isTimeDeclared(src.declared);
        const target_time = isTimeDeclared(target_declared);
        const src_date = std.mem.eql(u8, src.declared, "date");
        if (src_time and !target_time) return false;
        if (src_date and target_time) return false;
    }
    // Only integer (not bigint or smallint) casts
    // to boolean among the numeric types.
    if (target_declared.len > 0 and
        std.mem.eql(u8, target_declared, "boolean") and
        src.class == .integer and src.declared.len > 0 and
        !std.mem.eql(u8, src.declared, "int") and
        !std.mem.eql(u8, src.declared, "integer"))
    {
        return false;
    }
    // Boolean casts only to boolean, integer (not
    // bigint, smallint, or numeric), and text-family
    // types in PostgreSQL.
    if (src.class == .boolean and target_declared.len > 0) {
        const allowed = [_][]const u8{
            "boolean",           "int",  "integer",   "text",   "varchar",
            "character varying", "char", "character", "bpchar", "name",
        };
        for (allowed) |name| {
            if (std.mem.eql(u8, target_declared, name)) return true;
        }
        return false;
    }
    return classCastCompat(src.class, target);
}

fn isTimeDeclared(declared: []const u8) bool {
    return std.mem.eql(u8, declared, "time") or
        std.mem.eql(u8, declared, "timetz") or
        std.mem.startsWith(u8, declared, "time with") or
        std.mem.startsWith(u8, declared, "time without");
}

/// Automatic cast compatibility for ALTER COLUMN TYPE
/// without USING: assignment casts only, narrower than
/// explicit casts (text to integer rejects, integer to
/// text accepts).
pub fn autoCastCompat(self: anytype, src_class: TypeClass, src_declared: []const u8, target: TypeClass, target_declared: []const u8) bool {
    _ = self;
    if (src_class == target) {
        if (src_class == .datetime and src_declared.len > 0 and target_declared.len > 0) {
            const src_time = isTimeDeclared(src_declared);
            const target_time = isTimeDeclared(target_declared);
            if (src_time != target_time) return false;
            if (std.mem.eql(u8, src_declared, "date") and target_time) return false;
        }
        return true;
    }
    if (src_class.isNumericFamily() and target.isNumericFamily()) return true;
    if (src_class == .money and target.isNumericFamily()) return true;
    if (target == .money and src_class.isNumericFamily()) return true;
    if (target == .text) return true;
    return false;
}

fn classCastCompat(src: TypeClass, target: TypeClass) bool {
    if (src == target) return true;
    if (src.isNumericFamily() and target.isNumericFamily()) return true;
    if (target == .text) return true;
    if (src == .text) return true;
    if (target == .money) return src.isNumericFamily();
    if (src == .money) return target.isNumericFamily() or target == .json;
    return switch (src) {
        .boolean => target == .integer or target == .json,
        .integer => target == .boolean or target == .json or
            target == .money or target == .blob,
        .real, .numeric => target == .json or target == .money,
        .datetime, .interval => target == .json,
        .json => target.isNumericFamily() or target == .boolean or
            target == .json,
        .uuid => target == .blob,
        .blob => target == .integer or target == .uuid,
        .array, .other, .money => false,
        .text, .any => true,
    };
}

pub fn booleanOk(self: anytype, info: ExprInfo) bool {
    if (!self.dialect.boolean_operands_strict) return true;
    if (info.class == .boolean or info.class == .any or info.is_param) return true;
    if (isNullLiteral(info)) return true;
    if (stringLiteral(info)) |text| return parsesAsBool(text);
    return false;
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
    const strict = self.dialect.operator_typing == .strict;
    switch (info.class) {
        .integer, .real, .numeric => return info.class,
        .any => return .any,
        .boolean => {
            if (strict) {
                try self.fail(span, .type_mismatch, "", "boolean operand in arithmetic", .{});
            }
            return .integer;
        },
        .text => {
            if (info.literal) |lit| {
                if (lit.is_string and parsesAsNumber(lit.text)) {
                    return if (context_mod.parsesAsIntegerLiteral(lit.text)) .integer else .numeric;
                }
            }
            if (strict) {
                try self.fail(span, .type_mismatch, "", "text operand in arithmetic", .{});
            }
            return .real;
        },
        .datetime, .interval, .json, .uuid, .array, .other, .money => {
            if (strict) {
                try self.fail(span, .type_mismatch, "", "{s} operand in arithmetic", .{className(info.class)});
                return .any;
            }
            return .real;
        },
        .blob => {
            // SQLite coerces blobs numerically at
            // runtime; strict dialects reject them.
            if (strict) {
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
/// set. Dialects without grouped-column requirements
/// allow bare columns.
pub fn checkGrouped(self: anytype, expr: *const Expr, info: ExprInfo, group: *const GroupCtx, what: []const u8) CheckError!void {
    if (!self.dialect.grouped_columns_required) return;
    if (group.hasExprKey(try self.exprKey(expr))) return;
    try self.checkGroupedRefs(expr.span, info, group, what);
}

pub fn checkGroupedRefs(self: anytype, span: Span, info: ExprInfo, group: *const GroupCtx, what: []const u8) CheckError!void {
    if (!self.dialect.grouped_columns_required) return;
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

/// Validate a MySQL character set name where
/// written (column, table, database, SET NAMES):
/// the name resolves against the server catalog.
pub fn validateMysqlCharset(
    self: anytype,
    span: Span,
    name: []const u8,
) CheckError!void {
    if (self.dialect.collation_mode != .mysql_catalog) return;
    if (std.ascii.eqlIgnoreCase(name, "default")) return;
    if (!self.dialect.isKnownCharset(name)) {
        try self.fail(span, .unknown_collation, name, "unknown character set: {s}", .{name});
    }
}

/// Validate a MySQL collation name where written,
/// and that it belongs to `charset` when both are
/// written.
pub fn validateMysqlCollation(
    self: anytype,
    span: Span,
    name: []const u8,
    charset: ?[]const u8,
) CheckError!void {
    if (self.dialect.collation_mode != .mysql_catalog) return;
    if (std.ascii.eqlIgnoreCase(name, "default")) return;
    if (!self.dialect.isKnownCollation(name)) {
        try self.fail(span, .unknown_collation, name, "unknown collation: {s}", .{name});
        return;
    }
    if (charset) |cs| {
        if (std.ascii.eqlIgnoreCase(cs, "default")) return;
        if (self.dialect.collationCharset(name)) |owner| {
            if (!std.ascii.eqlIgnoreCase(owner, cs)) {
                try self.fail(span, .unknown_collation, name, "collation {s} is not valid for character set {s}", .{ name, cs });
            }
        }
    }
}
