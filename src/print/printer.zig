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
const dialect_mod = @import("dialect");
const Interner = interner_mod.Interner;

/// Printing context: the interner plus the dialect
/// mode whose precedence and spellings the output
/// targets. Printing an AST in the mode it was parsed
/// in keeps parse/print/parse stable.
pub const Ctx = struct {
    interner: *const Interner,
    mode: dialect_mod.Mode,
    /// Allocator for printer frame-stack spill
    /// chunks (machine.zig). The allocating print
    /// APIs pass their allocator; writer-only entry
    /// points use the page allocator. Chunks are
    /// freed when the outermost print entry returns.
    alloc: std.mem.Allocator = std.heap.page_allocator,
    /// Internal: the printer frame stack, set by
    /// the outermost machine entry point. Null
    /// outside a machine run. The pointer is opaque
    /// outside the printer; consumers never set it.
    frames: ?*anyopaque = null,
    /// Comment trivia to emit at statement
    /// boundaries, in source order. Null (the
    /// default) prints canonical SQL without
    /// comments.
    comments: ?[]const lexer.Comment = null,
    /// Line-start index of the parsed source, used
    /// to tell whether a comment trails a statement
    /// on its last line. Required when `comments`
    /// is set.
    line_starts: []const u32 = &.{},
};

const expr_mod = @import("expr.zig");
const machine_mod = @import("machine.zig");
const query_mod = @import("query.zig");
const stmt_mod = @import("stmt.zig");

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

/// One scan of a name text: whether it prints bare
/// as identifier characters, and whether it has the
/// shape of a keyword (letters and underscores
/// only), the only shape `classifyKeyword` can
/// match. Names with digits, `$`, or non-ASCII
/// bytes skip the keyword probe entirely. The
/// flags are recomputed per print rather than
/// cached on the interner entry: the interner sits
/// below the lexer in the module graph, and the
/// reserved verdict is mode-relative, so an entry
/// cache would need the keyword identity stored
/// across that boundary for one saved scan.
const NameShape = struct {
    bare_text: bool,
    keyword_shape: bool,
};

fn nameShape(text: []const u8) NameShape {
    if (text.len == 0) return .{ .bare_text = false, .keyword_shape = false };
    const first = text[0];
    var shape: NameShape = .{
        .bare_text = std.ascii.isAlphabetic(first) or first == '_' or first >= 0x80,
        .keyword_shape = std.ascii.isAlphabetic(first) or first == '_',
    };
    for (text[1..]) |c| {
        if (!(std.ascii.isAlphanumeric(c) or c == '_' or c == '$' or c >= 0x80)) {
            shape.bare_text = false;
        }
        if (!(std.ascii.isAlphabetic(c) or c == '_')) {
            shape.keyword_shape = false;
        }
        if (!shape.bare_text and !shape.keyword_shape) break;
    }
    return shape;
}

fn isBareIdentText(text: []const u8) bool {
    return nameShape(text).bare_text;
}

fn isBareIdent(mode: dialect_mod.Mode, text: []const u8) bool {
    const shape = nameShape(text);
    if (!shape.bare_text) return false;
    if (shape.keyword_shape) {
        if (lexer.classifyKeyword(text)) |kw| {
            return !isHardReservedForMode(mode, kw);
        }
    }
    return true;
}

/// The keyword a name text classifies as, or null
/// when the text cannot be one. The shape gate
/// keeps the keyword probe off names carrying
/// digits, `$`, or non-ASCII bytes.
fn nameKeyword(text: []const u8) ?lexer.Keyword {
    if (!nameShape(text).keyword_shape) return null;
    return lexer.classifyKeyword(text);
}

/// Names that must be quoted to re-parse as identifiers:
/// the dialect descriptor's hard-reserved table (the
/// single source, on Desc) plus construct and
/// position-sensitive keywords (CAST, TRUE, RAISE, join
/// kinds, collation-reserved words such as INDEXED and
/// OUTER) whose bare form would re-parse as something
/// else in some name position. The printer set is the
/// base set union the extras below; the comptime
/// assertion proves the base set is a subset, so a
/// base-set addition can never silently lose its
/// quoting. The base is mode-relative: `isBareIdent`
/// checks it against the printing mode.
fn isHardReservedForMode(mode: dialect_mod.Mode, kw: lexer.Keyword) bool {
    // Col-name keywords quote too: bare, they would
    // not re-parse as a function or type name
    // (CREATE FUNCTION "bigint" (...)).
    return dialect_mod.hardReservedForMode(mode, kw) or
        dialect_mod.colNameKeywordForMode(mode, kw) or
        isPrinterExtra(kw);
}

comptime {
    for (@typeInfo(lexer.Keyword).@"enum".field_names) |field_name| {
        const kw = @field(lexer.Keyword, field_name);
        if (dialect_mod.hardReservedForMode(.sqlite, kw) and !isHardReservedForMode(.sqlite, kw)) {
            @compileError("printer quoting set must contain the parser hard-reserved set: " ++ field_name);
        }
    }
}

/// Position-sensitive keywords beyond the parser's
/// hard-reserved set whose bare form does not re-parse
/// as an identifier in every name position.
fn isPrinterExtra(kw: lexer.Keyword) bool {
    return switch (kw) {
        .inner,
        .left,
        .right,
        .full,
        .cross,
        .natural,
        .outer,
        .like,
        .ilike,
        .glob,
        .regexp,
        .match,
        .similar,
        .with,
        .recursive,
        .fetch,
        .window,
        .over,
        .partition,
        .filter,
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
        .true_,
        .false_,
        .unknown,
        .current_date,
        .current_time,
        .current_timestamp,
        .current_user,
        .session_user,
        .cast,
        .begin,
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
        .raise,
        .indexed,
        .conflict,
        .end,
        => true,
        else => false,
    };
}

/// Print an identifier, quoting it when a bare form would not
/// re-parse as the same identifier.
pub fn printName(w: *Writer, ctx: Ctx, name: ast.Name) Writer.Error!void {
    const text = ctx.interner.str(name.id);
    // The empty name comes from a string literal
    // (SET ROLE '', LANGUAGE ''). PostgreSQL
    // rejects an empty quoted identifier, so the
    // string form prints there; SQLite accepts ""
    // and keeps it.
    if (text.len == 0 and ctx.mode == .postgres) {
        try w.writeAll("''");
        return;
    }
    if (isBareIdent(ctx.mode, text)) {
        try w.writeAll(text);
        return;
    }
    try printNameQuoted(w, ctx, name);
}

/// Print an identifier always quoted, for positions
/// where the bare form would re-parse as a different
/// construct (a generic base-type option named like
/// a recognized option, as in "INPUT").
pub fn printNameQuoted(w: *Writer, ctx: Ctx, name: ast.Name) Writer.Error!void {
    try writeQuoted(w, ctx.interner.str(name.id), if (ctx.mode == .mysql) '`' else '"');
}

/// Print text between quote bytes, doubling each
/// embedded quote. The runs between quotes go out
/// as single writes; the common no-quote text is
/// one write between the delimiters.
pub fn writeQuoted(w: *Writer, text: []const u8, quote: u8) Writer.Error!void {
    try w.writeByte(quote);
    var rest = text;
    while (std.mem.indexOfScalar(u8, rest, quote)) |i| {
        try w.writeAll(rest[0 .. i + 1]);
        try w.writeByte(quote);
        rest = rest[i + 1 ..];
    }
    try w.writeAll(rest);
    try w.writeByte(quote);
}

/// Print items separated by `sep`, delegating each item to
/// `printFn`, which takes (writer, ctx, item) with the item
/// by value or by const pointer as its signature declares.
/// `items` is a slice or a small vector.
pub fn printCommaList(w: *Writer, ctx: Ctx, items: anytype, sep: []const u8, comptime printFn: anytype) Writer.Error!void {
    const list = if (comptime @typeInfo(@TypeOf(items)) == .@"struct") items.constItems() else items;
    for (list, 0..) |*item, i| {
        if (i > 0) try w.writeAll(sep);
        const Param = @typeInfo(@TypeOf(printFn)).@"fn".param_types[2].?;
        if (Param == *const @TypeOf(item.*)) {
            try printFn(w, ctx, item);
        } else {
            try printFn(w, ctx, item.*);
        }
    }
}

/// Comptime dispatch table from an enum tag to a value.
/// The table literal must name every tag; a missing tag
/// is a compile error.
pub fn enumLookup(comptime E: type, comptime V: type, value: E, comptime values: anytype) V {
    const info = @typeInfo(E).@"enum";
    const table = comptime blk: {
        var t: [info.field_names.len]V = undefined;
        for (info.field_names, 0..) |name, i| t[i] = @field(values, name);
        break :blk t;
    };
    const sequential = comptime blk: {
        for (info.field_values, 0..) |v, i| {
            if (v != i) break :blk false;
        }
        break :blk true;
    };
    if (sequential) return table[@backingInt(value)];
    inline for (info.field_values, 0..) |v, i| {
        if (@backingInt(value) == v) return table[i];
    }
    unreachable;
}

/// Comptime dispatch table from an enum tag to its
/// canonical text.
pub fn enumText(comptime E: type, value: E, comptime texts: anytype) []const u8 {
    return enumLookup(E, []const u8, value, texts);
}

/// Joiner emits a separator before every part after the
/// first. Used for clauses assembled from optional parts.
pub const Joiner = struct {
    first: bool = true,
    sep: []const u8 = " ",

    pub fn next(self: *Joiner, w: *Writer) Writer.Error!void {
        if (!self.first) try w.writeAll(self.sep);
        self.first = false;
    }
};

/// Print a delimited comma list: open, list, close.
pub fn printDelimitedList(w: *Writer, ctx: Ctx, open: []const u8, close: u8, items: anytype, comptime printFn: anytype) Writer.Error!void {
    try w.writeAll(open);
    try printCommaList(w, ctx, items, ", ", printFn);
    try w.writeByte(close);
}

/// Print a parenthesized comma list: prefix, list, ")".
/// The prefix carries the opening parenthesis and any
/// keyword before it.
pub fn printParenList(w: *Writer, ctx: Ctx, prefix: []const u8, items: anytype, comptime printFn: anytype) Writer.Error!void {
    try printDelimitedList(w, ctx, prefix, ')', items, printFn);
}

/// Print a parenthesized comma list when non-empty.
pub fn printOptParenList(w: *Writer, ctx: Ctx, prefix: []const u8, items: anytype, comptime printFn: anytype) Writer.Error!void {
    const list = if (comptime @typeInfo(@TypeOf(items)) == .@"struct") items.constItems() else items;
    if (list.len == 0) return;
    try printParenList(w, ctx, prefix, items, printFn);
}

/// Print a keyword and a value when present. The
/// keyword text carries its own spacing. `printFn`
/// prints the unwrapped value.
pub fn printOptKeyword(w: *Writer, ctx: Ctx, keyword: []const u8, opt: anytype, comptime printFn: anytype) Writer.Error!void {
    if (opt) |value| {
        try w.writeAll(keyword);
        try printFn(w, ctx, value);
    }
}

fn printExprValue(w: *Writer, ctx: Ctx, e: *const Expr) Writer.Error!void {
    try expr_mod.writeExpr(w, ctx, e, 0);
}

/// Print a keyword and an expression when present.
pub fn printOptKeywordExpr(w: *Writer, ctx: Ctx, keyword: []const u8, opt: ?*const Expr) Writer.Error!void {
    try printOptKeyword(w, ctx, keyword, opt, printExprValue);
}

/// Print a keyword and a comma list when non-empty.
pub fn printOptKeywordList(w: *Writer, ctx: Ctx, keyword: []const u8, items: anytype, comptime printFn: anytype) Writer.Error!void {
    const list = if (comptime @typeInfo(@TypeOf(items)) == .@"struct") items.constItems() else items;
    if (list.len == 0) return;
    try w.writeAll(keyword);
    try printCommaList(w, ctx, items, ", ", printFn);
}

/// Print a keyword and a name when present.
pub fn printOptKeywordName(w: *Writer, ctx: Ctx, keyword: []const u8, opt: ?ast.Name) Writer.Error!void {
    try printOptKeyword(w, ctx, keyword, opt, printName);
}

/// Print a collation name, schema-qualified when
/// written that way.
pub fn printCollationName(w: *Writer, ctx: Ctx, c: ast.CollationName) Writer.Error!void {
    if (c.schema) |schema| {
        try printName(w, ctx, schema);
        try w.writeAll(".");
    }
    try printName(w, ctx, c.name);
}

/// Print a keyword and a collation name when present.
pub fn printOptKeywordCollation(w: *Writer, ctx: Ctx, keyword: []const u8, opt: ?ast.CollationName) Writer.Error!void {
    try printOptKeyword(w, ctx, keyword, opt, printCollationName);
}

/// Print a keyword and a qualified name when present.
pub fn printOptKeywordQualifiedName(w: *Writer, ctx: Ctx, keyword: []const u8, opt: ?ast.QualifiedName) Writer.Error!void {
    try printOptKeyword(w, ctx, keyword, opt, printQualifiedName);
}

/// Print a parenthesized expression.
pub fn printParenExpr(w: *Writer, ctx: Ctx, e: *const Expr) Writer.Error!void {
    try w.writeByte('(');
    try expr_mod.writeExpr(w, ctx, e, 0);
    try w.writeByte(')');
}

/// Print a parenthesized query.
pub fn printParenQuery(w: *Writer, ctx: Ctx, q: *const ast.Query) Writer.Error!void {
    try machine_mod.printParenQuery(w, ctx, q);
}

/// Print the sort-order and nulls-order suffixes shared
/// by ORDER BY items and indexed columns.
pub fn printTableAlias(w: *Writer, ctx: Ctx, alias: ast.TableAlias) Writer.Error!void {
    try w.writeAll(" AS ");
    try printName(w, ctx, alias.name);
    if (alias.columns.len > 0) {
        try w.writeAll(" (");
        for (alias.columns.constItems(), 0..) |col, i| {
            if (i > 0) try w.writeAll(", ");
            try printName(w, ctx, col);
            if (i < alias.column_types.len) {
                if (alias.column_types[i]) |ty| {
                    try w.writeByte(' ');
                    try printTypeName(w, ctx, &ty);
                }
            }
        }
        try w.writeByte(')');
    }
}

/// Print an ordering suffix: " ASC" or " DESC" when
/// `order` is present, then " NULLS FIRST" or
/// " NULLS LAST" when `nulls` is present. Each
/// argument is an optional enum with those variant
/// names; a null argument writes nothing. The
/// leading spaces are part of the output.
pub fn printOrderNulls(w: *Writer, order: anytype, nulls: anytype) Writer.Error!void {
    if (order) |o| try w.writeAll(enumText(@TypeOf(o), o, .{ .asc = " ASC", .desc = " DESC" }));
    if (nulls) |n| try w.writeAll(enumText(@TypeOf(n), n, .{ .first = " NULLS FIRST", .last = " NULLS LAST" }));
}

/// Print an order item's full suffix: the USING
/// operator when present, then NULLS ordering;
/// otherwise ASC/DESC, then NULLS ordering. A
/// schema-qualified operator prints in the
/// OPERATOR(...) wrapper; a bare operator prints
/// as written. Indexed columns keep the plain
/// sort/nulls suffix above.
pub fn printOrderSuffix(w: *Writer, ctx: Ctx, item: ast.OrderItem) Writer.Error!void {
    const op = item.using_op orelse {
        try printOrderNulls(w, item.order, item.nulls);
        return;
    };
    try w.writeAll(" USING ");
    if (op.schema) |schema| {
        try w.writeAll("OPERATOR(");
        try printName(w, ctx, schema);
        try w.writeByte('.');
        try w.writeAll(op.text);
        try w.writeByte(')');
    } else {
        try w.writeAll(op.text);
    }
    try printOrderNulls(w, @as(?enum { asc, desc }, null), item.nulls);
}

/// Print a DROP behavior suffix when present.
pub fn printOptBehavior(w: *Writer, behavior: anytype) Writer.Error!void {
    if (behavior) |b| try w.writeAll(enumText(@TypeOf(b), b, .{ .cascade = " CASCADE", .restrict = " RESTRICT" }));
}

/// Print an ORDER BY clause (with its leading space)
/// when the item list is non-empty.
pub fn printOptOrderBy(w: *Writer, ctx: Ctx, items: []const ast.OrderItem) Writer.Error!void {
    if (items.len == 0) return;
    try w.writeByte(' ');
    try expr_mod.printOrderBy(w, ctx, items);
}

/// Print the trailing ORDER BY and LIMIT clauses of a
/// query or DML statement.
pub fn printOrderLimit(w: *Writer, ctx: Ctx, order_by: []const ast.OrderItem, limit: ?ast.Limit) Writer.Error!void {
    try printOptOrderBy(w, ctx, order_by);
    if (limit) |l| try expr_mod.printLimit(w, ctx, l);
}

/// Print a keyword-led parenthesized expression:
/// prefix, expression, ")".
pub fn printKeywordParenExpr(w: *Writer, ctx: Ctx, prefix: []const u8, e: *const Expr) Writer.Error!void {
    try w.writeAll(prefix);
    try expr_mod.writeExpr(w, ctx, e, 0);
    try w.writeByte(')');
}

/// Print a WITH prefix when present.
pub fn printOptWith(w: *Writer, ctx: Ctx, opt: ?ast.With) Writer.Error!void {
    if (opt) |with| try query_mod.printWithPrefix(w, ctx, &with);
}

/// Print an OR conflict-algorithm suffix when present.
pub fn printOptOrConflict(w: *Writer, opt: ?ast.ConflictAlgo) Writer.Error!void {
    if (opt) |algo| try w.print(" OR {s}", .{stmt_mod.conflictAlgoText(algo)});
}

/// Print an ON CONFLICT suffix when present.
pub fn printOptOnConflict(w: *Writer, opt: ?ast.ConflictAlgo) Writer.Error!void {
    if (opt) |algo| try w.print(" ON CONFLICT {s}", .{stmt_mod.conflictAlgoText(algo)});
}

/// Print a RETURNING clause when the list is non-empty.
pub fn printReturning(w: *Writer, ctx: Ctx, returning: ast.Returning) Writer.Error!void {
    if (returning.items.len == 0) return;
    try w.writeAll(" RETURNING ");
    if (returning.aliases.len > 0) {
        try w.writeAll("WITH (");
        for (returning.aliases.constItems(), 0..) |alias, i| {
            if (i > 0) try w.writeAll(", ");
            try w.writeAll(if (alias.old) "OLD AS " else "NEW AS ");
            try printName(w, ctx, alias.name);
        }
        try w.writeAll(") ");
    }
    try query_mod.printSelectList(w, ctx, returning.items.constItems());
}

/// Print a CREATE head: CREATE [OR REPLACE]
/// [TEMP] kind [IF NOT EXISTS]. The kind text
/// carries its trailing space.
pub fn printCreateHead(w: *Writer, or_replace: bool, temp: bool, kind: []const u8, if_not_exists: bool) Writer.Error!void {
    try w.writeAll("CREATE ");
    if (or_replace) try w.writeAll("OR REPLACE ");
    if (temp) try w.writeAll("TEMP ");
    try w.writeAll(kind);
    if (if_not_exists) try w.writeAll("IF NOT EXISTS ");
}

/// Print a dotted name.
pub fn printQualifiedName(w: *Writer, ctx: Ctx, qn: ast.QualifiedName) Writer.Error!void {
    try printCommaList(w, ctx, qn.parts, ".", printName);
}

/// Print one type-name parameter (an integer literal
/// such as a length or precision).
fn printTypeParam(w: *Writer, _: Ctx, p: i64) Writer.Error!void {
    try w.print("{d}", .{p});
}

/// Print one type-name word. A keyword that stands
/// as a type name prints bare (INT, BINARY, SETOF
/// in an argument type); a keyword that would not
/// re-parse as a typename quotes: hard-reserved
/// and reserved keywords (SQLite ON, PostgreSQL
/// SELECT), col-name keywords that are not type
/// names (BETWEEN, SETOF outside an argument
/// type), and join keywords (LEFT).
fn printTypeNameWord(w: *Writer, ctx: Ctx, name: ast.Name, bare_setof: bool) Writer.Error!void {
    const text = ctx.interner.str(name.id);
    if (nameKeyword(text)) |kw| {
        const bare = !dialect_mod.joinKeywordForMode(ctx.mode, kw) and
            (dialect_mod.typeNameKeywordForMode(ctx.mode, kw) or
                dialect_mod.typeWordForMode(ctx.mode, kw) or
                (kw == .setof and bare_setof) or
                (!dialect_mod.hardReservedForMode(ctx.mode, kw) and
                    !dialect_mod.reservedKeywordForMode(ctx.mode, kw) and
                    !dialect_mod.colNameKeywordForMode(ctx.mode, kw) and
                    !isPrinterExtra(kw)));
        if (bare and isBareIdentText(text)) {
            try w.writeAll(text);
            return;
        }
    }
    try printName(w, ctx, name);
}

/// Print a type name: its name parts separated by
/// spaces, the parenthesized parameters when
/// present, and one bracket pair per array
/// dimension (with the dimension length when the
/// source carried one).
pub fn printTypeName(w: *Writer, ctx: Ctx, ty: *const ast.TypeName) Writer.Error!void {
    try printTypeNameImpl(w, ctx, ty, false);
}

/// Print a function argument type name. SETOF
/// prints bare here: the quoted form does not
/// parse as an argument type (f("setof" int)).
pub fn printArgTypeName(w: *Writer, ctx: Ctx, ty: *const ast.TypeName) Writer.Error!void {
    try printTypeNameImpl(w, ctx, ty, true);
}

/// Words that continue a multiword type name after
/// its first word, matching the parser gate in
/// parse/types.zig: DOUBLE PRECISION, TIMESTAMP
/// WITH TIME ZONE, INTERVAL YEAR TO MONTH, BIT
/// VARYING, NATIONAL CHARACTER.
fn isTypeContinuationWord(word: []const u8) bool {
    const words = [_][]const u8{
        "precision", "varying",   "with",   "without",
        "time",      "zone",      "year",   "month",
        "day",       "hour",      "minute", "second",
        "to",        "character",
    };
    for (words) |w| {
        if (std.ascii.eqlIgnoreCase(word, w)) return true;
    }
    return false;
}

fn printTypeNameImpl(w: *Writer, ctx: Ctx, ty: *const ast.TypeName, bare_setof: bool) Writer.Error!void {
    if (ty.anchored) {
        for (ty.names.constItems(), 0..) |name, i| {
            if (i > 0) try w.writeByte('.');
            try printName(w, ctx, name);
        }
        try w.writeAll("%TYPE");
        return;
    }
    for (ty.names.constItems(), 0..) |name, i| {
        if (i > 0) {
            // A word that cannot continue a multiword
            // type name was dot-qualified (schema.type):
            // print the dot, or the space form does
            // not re-parse in typed-literal, cast, and
            // PostgreSQL type positions, where only
            // multiword-type words continue the name.
            const text = ctx.interner.str(name.id);
            // SETOF type is a multiword form: the
            // word after SETOF is the element type,
            // never a qualification.
            const prev = ctx.interner.str(
                ty.names.constItems()[i - 1].id,
            );
            const space = isTypeContinuationWord(text) or
                (i == 1 and std.ascii.eqlIgnoreCase(prev, "setof"));
            try w.writeByte(if (space) ' ' else '.');
        }
        try printTypeNameWord(w, ctx, name, bare_setof);
        if (ty.params_at != null and ty.params_at.? == i + 1) {
            try printOptParenList(w, ctx, "(", ty.params, printTypeParam);
        }
    }
    if (ty.params_at == null) {
        try printOptParenList(w, ctx, "(", ty.params, printTypeParam);
    }
    if (ty.string_params.len > 0) {
        try w.writeByte('(');
        for (ty.string_params.constItems(), 0..) |value, i| {
            if (i > 0) try w.writeAll(", ");
            try writeQuoted(w, value, '\'');
        }
        try w.writeByte(')');
    }
    if (ty.unsigned) try w.writeAll(" UNSIGNED");
    if (ty.zerofill) try w.writeAll(" ZEROFILL");
    if (ty.binary) try w.writeAll(" BINARY");
    for (ty.array_dims.constItems()) |dim| {
        try w.writeByte('[');
        if (dim) |d| try w.print("{d}", .{d});
        try w.writeByte(']');
    }
}

/// Print all statements separated by semicolons.
/// When the context carries comment trivia, comments
/// print at statement boundaries: a comment before or
/// inside a statement prints ahead of it in source
/// order (one per line), and a comment on the same
/// line as the end of a statement prints after its
/// semicolon. Comments after the last statement print
/// after it, one per line.
pub fn printStatements(w: *Writer, ctx: Ctx, stmts: []const ast.Statement) Writer.Error!void {
    const comments = ctx.comments orelse {
        for (stmts) |*stmt| {
            try printStatement(w, ctx, stmt);
            try w.writeAll(";\n");
        }
        return;
    };
    var ci: usize = 0;
    for (stmts, 0..) |*stmt, si| {
        // Leading and interior comments of this
        // statement, in source order.
        while (ci < comments.len and comments[ci].span.start < stmt.span.end()) {
            try w.writeAll(comments[ci].text);
            try w.writeByte('\n');
            ci += 1;
        }
        try printStatement(w, ctx, stmt);
        try w.writeByte(';');
        // Trailing comments on the statement's last
        // line.
        const stmt_line = lineOf(ctx, stmt.span.end());
        while (ci < comments.len and lineOf(ctx, comments[ci].span.start) == stmt_line and
            (si + 1 >= stmts.len or comments[ci].span.start < stmts[si + 1].span.start))
        {
            try w.writeByte(' ');
            try w.writeAll(comments[ci].text);
            ci += 1;
            if (comments[ci - 1].kind == .line) break;
        }
        try w.writeByte('\n');
    }
    while (ci < comments.len) {
        try w.writeAll(comments[ci].text);
        try w.writeByte('\n');
        ci += 1;
    }
}

fn lineOf(ctx: Ctx, offset: u32) u32 {
    if (ctx.line_starts.len == 0) return 1;
    return @import("span").linebreak.lineColFromIndex(ctx.line_starts, offset).line;
}
