//! Query printing: SELECT cores, set operations,
//! CTEs, VALUES, and table expressions.

const std = @import("std");
const ast = @import("ast");
const interner_mod = @import("interner");
const mem = @import("mem");
const printer_core = @import("printer.zig");
const Ctx = printer_core.Ctx;
const expr_mod = @import("expr.zig");
const query_mod = @import("query.zig");
const stmt_mod = @import("stmt.zig");

const Writer = std.Io.Writer;
const Interner = interner_mod.Interner;
const Expr = ast.Expr;

const printName = printer_core.printName;
const printQualifiedName = printer_core.printQualifiedName;
const printCommaList = printer_core.printCommaList;
const printTypeName = printer_core.printTypeName;
const enumText = printer_core.enumText;
const enumLookup = printer_core.enumLookup;
const printParenList = printer_core.printParenList;
const printOptParenList = printer_core.printOptParenList;
const printOptKeywordExpr = printer_core.printOptKeywordExpr;
const printOptKeywordList = printer_core.printOptKeywordList;
const printParenQuery = printer_core.printParenQuery;
const printOrderLimit = printer_core.printOrderLimit;
const printStringLiteral = expr_mod.printStringLiteral;
const writeExpr = expr_mod.writeExpr;
const printExpr = expr_mod.printExpr;
const printFunctionCall = expr_mod.printFunctionCall;
const printOrderBy = expr_mod.printOrderBy;
const printLimit = expr_mod.printLimit;
const printWindow = expr_mod.printWindow;
const printWindowParen = expr_mod.printWindowParen;
const printStatement = stmt_mod.printStatement;
const printTableRef = stmt_mod.printTableRef;
const printColumnDef = stmt_mod.printColumnDef;
const printTableConstraint = stmt_mod.printTableConstraint;
const printIndexedColumn = stmt_mod.printIndexedColumn;
const printAssignments = stmt_mod.printAssignments;

pub fn printCte(w: *Writer, ctx: Ctx, cte: *const ast.Cte) Writer.Error!void {
    try printName(w, ctx, cte.name);
    try printOptParenList(w, ctx, " (", cte.columns, printName);
    try w.writeAll(" AS ");
    if (cte.materialized) |m| {
        try w.writeAll(if (m) "MATERIALIZED " else "NOT MATERIALIZED ");
    }
    try w.writeByte('(');
    switch (cte.body) {
        .query => |q| try printQuery(w, ctx, q),
        .insert => |ins| try stmt_mod.printInsert(w, ctx, ins),
        .update => |upd| try stmt_mod.printUpdate(w, ctx, upd),
        .delete => |del| try stmt_mod.printDelete(w, ctx, del),
    }
    try w.writeByte(')');
}

/// Print a query.
pub fn printQuery(w: *Writer, ctx: Ctx, q: *const ast.Query) Writer.Error!void {
    if (q.with) |with| {
        try w.writeAll("WITH ");
        if (with.recursive) try w.writeAll("RECURSIVE ");
        try printCommaList(w, ctx, with.ctes, ", ", printCte);
        try w.writeByte(' ');
    }
    try printQueryBody(w, ctx, q.body, 0);
    try printOrderLimit(w, ctx, q.order_by.constItems(), q.limit);
}

pub fn setOpPrec(op: @FieldType(ast.QueryBody.SetOp, "op")) u8 {
    return enumLookup(@TypeOf(op), u8, op, .{
        .intersect = 2,
        .union_ = 1,
        .except = 1,
    });
}

pub fn printQueryBody(w: *Writer, ctx: Ctx, body: *const ast.QueryBody, ctx_prec: u8) Writer.Error!void {
    switch (body.kind) {
        .select => |*core| try printSelectCore(w, ctx, core),
        .values => |rows| try printValues(w, ctx, rows),
        .paren => |q| {
            // A SQLite compound arm carrying ORDER BY or
            // LIMIT prints in its source form, without
            // the wrapping parentheses.
            if (ctx.mode == .sqlite and ctx_prec > 0) {
                try printQuery(w, ctx, q);
            } else {
                try printParenQuery(w, ctx, q);
            }
        },
        .set_op => try printSetOpSpine(w, ctx, body, ctx_prec),
    }
}

/// Print a set-operation chain. Chains build
/// left-deep trees of unbounded length; the spine is
/// printed in chunks so stack use grows with
/// spine/64, not spine. Parenthesization matches the
/// recursive formulation exactly: a node is wrapped
/// when its precedence is below the context
/// precedence it was reached with (the external
/// context for the outermost node, the parent node's
/// precedence for each deeper node).
fn printSetOpSpine(w: *Writer, ctx: Ctx, body: *const ast.QueryBody, ctx_prec: u8) Writer.Error!void {
    var buf: [64]*const ast.QueryBody = undefined;
    var wrapped: [64]bool = undefined;
    var n: usize = 0;
    var cur = body;
    var prec_ctx = ctx_prec;
    while (cur.kind == .set_op and n < buf.len) {
        const prec = setOpPrec(cur.kind.set_op.op);
        buf[n] = cur;
        wrapped[n] = prec < prec_ctx;
        prec_ctx = prec;
        n += 1;
        cur = cur.kind.set_op.left;
    }
    for (wrapped[0..n]) |wrap| {
        if (wrap) try w.writeByte('(');
    }
    try printQueryBody(w, ctx, cur, prec_ctx);
    var i = n;
    while (i > 0) {
        i -= 1;
        const so = &buf[i].kind.set_op;
        const prec = setOpPrec(so.op);
        try w.writeAll(enumText(@TypeOf(so.op), so.op, .{
            .union_ = " UNION",
            .intersect = " INTERSECT",
            .except = " EXCEPT",
        }));
        if (so.all) try w.writeAll(" ALL");
        try w.writeByte(' ');
        try printQueryBody(w, ctx, so.right, prec + 1);
        if (wrapped[i]) try w.writeByte(')');
    }
}

pub fn printValuesRow(w: *Writer, ctx: Ctx, row: *const mem.SmallVector(*Expr, 4)) Writer.Error!void {
    try printParenList(w, ctx, "(", row.*, printExpr);
}

pub fn printValues(w: *Writer, ctx: Ctx, rows: []const mem.SmallVector(*Expr, 4)) Writer.Error!void {
    try w.writeAll("VALUES ");
    try printCommaList(w, ctx, rows, ", ", printValuesRow);
}

pub fn printSelectCore(w: *Writer, ctx: Ctx, core: *const ast.SelectCore) Writer.Error!void {
    try w.writeAll("SELECT ");
    switch (core.distinct) {
        .all => {},
        .distinct => try w.writeAll("DISTINCT "),
        .distinct_on => |exprs| {
            try printParenList(w, ctx, "DISTINCT ON (", exprs, printExpr);
            try w.writeByte(' ');
        },
    }
    try printSelectList(w, ctx, core.items.constItems());
    if (core.into) |into| {
        try w.writeAll(" INTO ");
        if (into.temp) try w.writeAll("TEMP ");
        if (into.unlogged) try w.writeAll("UNLOGGED ");
        try w.writeAll("TABLE ");
        try printQualifiedName(w, ctx, into.name);
    }
    try printOptKeywordList(w, ctx, " FROM ", core.from, printTableExpr);
    try printOptKeywordExpr(w, ctx, " WHERE ", core.where);
    try printOptKeywordList(w, ctx, " GROUP BY ", core.group_by, printGroupItem);
    try printOptKeywordExpr(w, ctx, " HAVING ", core.having);
    try printOptKeywordList(w, ctx, " WINDOW ", core.windows, printWindowDef);
}

pub fn printWindowDef(w: *Writer, ctx: Ctx, def: *const ast.WindowDef) Writer.Error!void {
    try printName(w, ctx, def.name);
    try w.writeAll(" AS ");
    // A WINDOW definition always prints parenthesized;
    // the bare-name form belongs to OVER references.
    try printWindowParen(w, ctx, &def.window);
}

pub fn printGroupItem(w: *Writer, ctx: Ctx, item: *const ast.GroupItem) Writer.Error!void {
    switch (item.*) {
        .expr => |e| try writeExpr(w, ctx, e, 0),
        .rollup => |exprs| try printParenList(w, ctx, "ROLLUP (", exprs, printExpr),
        .cube => |exprs| try printParenList(w, ctx, "CUBE (", exprs, printExpr),
        .grouping_sets => |items| try printParenList(w, ctx, "GROUPING SETS (", items, printGroupItem),
        .empty => try w.writeAll("()"),
    }
}

/// Print a select list.
pub fn printSelectItem(w: *Writer, ctx: Ctx, item: *const ast.SelectItem) Writer.Error!void {
    switch (item.kind) {
        .star => try w.writeByte('*'),
        .qualified_star => |qn| {
            try printQualifiedName(w, ctx, qn);
            try w.writeAll(".*");
        },
        .expr => |ae| {
            try writeExpr(w, ctx, ae.expr, 0);
            if (ae.alias) |alias| {
                try w.writeAll(" AS ");
                try printName(w, ctx, alias);
            }
        },
    }
}

pub fn printSelectList(w: *Writer, ctx: Ctx, items: []const ast.SelectItem) Writer.Error!void {
    try printCommaList(w, ctx, items, ", ", printSelectItem);
}

pub fn printTableAlias(w: *Writer, ctx: Ctx, alias: ast.TableAlias) Writer.Error!void {
    try w.writeAll(" AS ");
    try printName(w, ctx, alias.name);
    try printOptParenList(w, ctx, " (", alias.columns, printName);
}

/// Print a table expression.
pub fn printTableExpr(w: *Writer, ctx: Ctx, t: *const ast.TableExpr) Writer.Error!void {
    if (t.lateral) try w.writeAll("LATERAL ");
    switch (t.kind) {
        .table => |*ref| try printTableRef(w, ctx, ref),
        .subquery => |*sq| {
            try printParenQuery(w, ctx, sq.query);
            if (sq.alias) |alias| try printTableAlias(w, ctx, alias);
        },
        .function => |*f| {
            try printFunctionCall(w, ctx, &f.call);
            if (f.with_ordinality) try w.writeAll(" WITH ORDINALITY");
            if (f.alias) |alias| try printTableAlias(w, ctx, alias);
        },
        .values => |*v| {
            try printValues(w, ctx, v.rows);
            if (v.alias) |alias| try printTableAlias(w, ctx, alias);
        },
        .join => try printJoinSpine(w, ctx, t),
        .paren => |*p| {
            try w.writeByte('(');
            try printTableExpr(w, ctx, p.inner);
            try w.writeByte(')');
            if (p.alias) |alias| try printTableAlias(w, ctx, alias);
        },
    }
}

/// Print a join chain. Chains build left-deep trees
/// of unbounded length; the spine is printed in
/// chunks so stack use grows with spine/64, not
/// spine. Output matches the recursive formulation:
/// leftmost operand first, then each join from
/// innermost to outermost.
fn printJoinSpine(w: *Writer, ctx: Ctx, t: *const ast.TableExpr) Writer.Error!void {
    var buf: [64]*const ast.TableExpr = undefined;
    var n: usize = 0;
    var cur = t;
    while (cur.kind == .join and n < buf.len) {
        buf[n] = cur;
        n += 1;
        cur = cur.kind.join.left;
    }
    try printTableExpr(w, ctx, cur);
    var i = n;
    while (i > 0) {
        i -= 1;
        const j = &buf[i].kind.join;
        try w.writeByte(' ');
        if (j.natural) try w.writeAll("NATURAL ");
        try w.writeAll(enumText(@TypeOf(j.kind), j.kind, .{
            .cross = "CROSS JOIN ",
            .inner = "JOIN ",
            .left = "LEFT JOIN ",
            .right = "RIGHT JOIN ",
            .full = "FULL JOIN ",
        }));
        try printTableExpr(w, ctx, j.right);
        if (j.constraint) |constraint| {
            switch (constraint) {
                .on => |e| try printOptKeywordExpr(w, ctx, " ON ", e),
                .using => |cols| try printParenList(w, ctx, " USING (", cols, printName),
            }
        }
    }
}

pub fn printWithPrefix(w: *Writer, ctx: Ctx, with: *const ast.With) Writer.Error!void {
    try w.writeAll("WITH ");
    if (with.recursive) try w.writeAll("RECURSIVE ");
    try printCommaList(w, ctx, with.ctes, ", ", printCte);
    try w.writeByte(' ');
}
