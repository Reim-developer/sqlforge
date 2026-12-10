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

pub const expr_mod = @import("expr.zig");
pub const query_mod = @import("query.zig");
pub const stmt_mod = @import("stmt.zig");

pub const printExpr = expr_mod.printExpr;
pub const printFunctionCall = expr_mod.printFunctionCall;
pub const printWindow = expr_mod.printWindow;
pub const printOrderBy = expr_mod.printOrderBy;
pub const printQuery = query_mod.printQuery;
pub const printSelectList = query_mod.printSelectList;
pub const printTableExpr = query_mod.printTableExpr;
pub const printStatement = stmt_mod.printStatement;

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

/// Print items separated by `sep`, delegating each item to
/// `printFn`, which takes (writer, interner, item) with the item
/// by value or by const pointer as its signature declares.
/// `items` is a slice or a small vector.
pub fn printCommaList(w: *Writer, interner: *const Interner, items: anytype, sep: []const u8, comptime printFn: anytype) Writer.Error!void {
    const list = if (comptime @typeInfo(@TypeOf(items)) == .@"struct") items.constItems() else items;
    for (list, 0..) |*item, i| {
        if (i > 0) try w.writeAll(sep);
        const Param = @typeInfo(@TypeOf(printFn)).@"fn".param_types[2].?;
        if (Param == *const @TypeOf(item.*)) {
            try printFn(w, interner, item);
        } else {
            try printFn(w, interner, item.*);
        }
    }
}

/// Print a dotted name.
pub fn printQualifiedName(w: *Writer, interner: *const Interner, qn: ast.QualifiedName) Writer.Error!void {
    try printCommaList(w, interner, qn.parts, ".", printName);
}

/// Canonical operator spellings, indexed by operator tag.
/// Custom operators print their stored text.
/// Print a type name.
fn printTypeParam(w: *Writer, _: *const Interner, p: i64) Writer.Error!void {
    try w.print("{d}", .{p});
}

pub fn printTypeName(w: *Writer, interner: *const Interner, ty: *const ast.TypeName) Writer.Error!void {
    try printCommaList(w, interner, ty.names, " ", printName);
    if (ty.params.len > 0) {
        try w.writeByte('(');
        try printCommaList(w, interner, ty.params, ", ", printTypeParam);
        try w.writeByte(')');
    }
    for (ty.array_dims.constItems()) |dim| {
        try w.writeByte('[');
        if (dim) |d| try w.print("{d}", .{d});
        try w.writeByte(']');
    }
}

/// Print all statements separated by semicolons.
pub fn printStatements(w: *Writer, interner: *const Interner, stmts: []const ast.Statement) Writer.Error!void {
    for (stmts) |*stmt| {
        try printStatement(w, interner, stmt);
        try w.writeAll(";\n");
    }
}
