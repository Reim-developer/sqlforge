//! Query printing: SELECT cores, set operations,
//! CTEs, VALUES, and table expressions.

const std = @import("std");
const ast = @import("ast");
const interner_mod = @import("interner");
const mem = @import("mem");
const printer_core = @import("printer.zig");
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
const printStringLiteral = expr_mod.printStringLiteral;
const writeExpr = expr_mod.writeExpr;
const printExpr = expr_mod.printExpr;
const printFunctionCall = expr_mod.printFunctionCall;
const printOrderBy = expr_mod.printOrderBy;
const printLimit = expr_mod.printLimit;
const printWindow = expr_mod.printWindow;
const printStatement = stmt_mod.printStatement;
const printTableRef = stmt_mod.printTableRef;
const printColumnDef = stmt_mod.printColumnDef;
const printTableConstraint = stmt_mod.printTableConstraint;
const printIndexedColumn = stmt_mod.printIndexedColumn;
const printAssignments = stmt_mod.printAssignments;

pub fn printCte(w: *Writer, interner: *const Interner, cte: *const ast.Cte) Writer.Error!void {
    try printName(w, interner, cte.name);
    if (cte.columns.len > 0) {
        try w.writeAll(" (");
        try printCommaList(w, interner, cte.columns, ", ", printName);
        try w.writeByte(')');
    }
    try w.writeAll(" AS ");
    if (cte.materialized) |m| {
        try w.writeAll(if (m) "MATERIALIZED " else "NOT MATERIALIZED ");
    }
    try w.writeByte('(');
    try printQuery(w, interner, cte.query);
    try w.writeByte(')');
}

/// Print a query.
pub fn printQuery(w: *Writer, interner: *const Interner, q: *const ast.Query) Writer.Error!void {
    if (q.with) |with| {
        try w.writeAll("WITH ");
        if (with.recursive) try w.writeAll("RECURSIVE ");
        try printCommaList(w, interner, with.ctes, ", ", printCte);
        try w.writeByte(' ');
    }
    try printQueryBody(w, interner, q.body, 0);
    if (q.order_by.len > 0) {
        try w.writeByte(' ');
        try printOrderBy(w, interner, q.order_by.constItems());
    }
    if (q.limit) |limit| try printLimit(w, interner, limit);
}

pub fn setOpPrec(op: @FieldType(ast.QueryBody.SetOp, "op")) u8 {
    return switch (op) {
        .intersect => 2,
        .union_, .except => 1,
    };
}

pub fn printQueryBody(w: *Writer, interner: *const Interner, body: *const ast.QueryBody, ctx_prec: u8) Writer.Error!void {
    switch (body.kind) {
        .select => |*core| try printSelectCore(w, interner, core),
        .values => |rows| try printValues(w, interner, rows),
        .paren => |q| {
            try w.writeByte('(');
            try printQuery(w, interner, q);
            try w.writeByte(')');
        },
        .set_op => |*so| {
            const prec = setOpPrec(so.op);
            if (prec < ctx_prec) {
                try w.writeByte('(');
                try printSetOp(w, interner, so);
                try w.writeByte(')');
                return;
            }
            try printSetOp(w, interner, so);
        },
    }
}

pub fn printSetOp(w: *Writer, interner: *const Interner, so: *const ast.QueryBody.SetOp) Writer.Error!void {
    const prec = setOpPrec(so.op);
    try printQueryBody(w, interner, so.left, prec);
    try w.writeAll(switch (so.op) {
        .union_ => " UNION",
        .intersect => " INTERSECT",
        .except => " EXCEPT",
    });
    if (so.all) try w.writeAll(" ALL");
    try w.writeByte(' ');
    try printQueryBody(w, interner, so.right, prec + 1);
}

pub fn printValuesRow(w: *Writer, interner: *const Interner, row: *const mem.SmallVector(*Expr, 4)) Writer.Error!void {
    try w.writeByte('(');
    try printCommaList(w, interner, row.*, ", ", printExpr);
    try w.writeByte(')');
}

pub fn printValues(w: *Writer, interner: *const Interner, rows: []const mem.SmallVector(*Expr, 4)) Writer.Error!void {
    try w.writeAll("VALUES ");
    try printCommaList(w, interner, rows, ", ", printValuesRow);
}

pub fn printSelectCore(w: *Writer, interner: *const Interner, core: *const ast.SelectCore) Writer.Error!void {
    try w.writeAll("SELECT ");
    switch (core.distinct) {
        .all => {},
        .distinct => try w.writeAll("DISTINCT "),
        .distinct_on => |exprs| {
            try w.writeAll("DISTINCT ON (");
            try printCommaList(w, interner, exprs, ", ", printExpr);
            try w.writeAll(") ");
        },
    }
    try printSelectList(w, interner, core.items.constItems());
    if (core.from.len > 0) {
        try w.writeAll(" FROM ");
        try printCommaList(w, interner, core.from, ", ", printTableExpr);
    }
    if (core.where) |where| {
        try w.writeAll(" WHERE ");
        try writeExpr(w, interner, where, 0);
    }
    if (core.group_by.len > 0) {
        try w.writeAll(" GROUP BY ");
        try printCommaList(w, interner, core.group_by, ", ", printGroupItem);
    }
    if (core.having) |having| {
        try w.writeAll(" HAVING ");
        try writeExpr(w, interner, having, 0);
    }
    if (core.windows.len > 0) {
        try w.writeAll(" WINDOW ");
        try printCommaList(w, interner, core.windows, ", ", printWindowDef);
    }
}

pub fn printWindowDef(w: *Writer, interner: *const Interner, def: *const ast.WindowDef) Writer.Error!void {
    try printName(w, interner, def.name);
    try w.writeAll(" AS ");
    try printWindow(w, interner, &def.window);
}

pub fn printGroupItem(w: *Writer, interner: *const Interner, item: *const ast.GroupItem) Writer.Error!void {
    switch (item.*) {
        .expr => |e| try writeExpr(w, interner, e, 0),
        .rollup => |exprs| {
            try w.writeAll("ROLLUP (");
            try printCommaList(w, interner, exprs, ", ", printExpr);
            try w.writeByte(')');
        },
        .cube => |exprs| {
            try w.writeAll("CUBE (");
            try printCommaList(w, interner, exprs, ", ", printExpr);
            try w.writeByte(')');
        },
        .grouping_sets => |items| {
            try w.writeAll("GROUPING SETS (");
            try printCommaList(w, interner, items, ", ", printGroupItem);
            try w.writeByte(')');
        },
        .empty => try w.writeAll("()"),
    }
}

/// Print a select list.
pub fn printSelectItem(w: *Writer, interner: *const Interner, item: *const ast.SelectItem) Writer.Error!void {
    switch (item.kind) {
        .star => try w.writeByte('*'),
        .qualified_star => |qn| {
            try printQualifiedName(w, interner, qn);
            try w.writeAll(".*");
        },
        .expr => |ae| {
            try writeExpr(w, interner, ae.expr, 0);
            if (ae.alias) |alias| {
                try w.writeAll(" AS ");
                try printName(w, interner, alias);
            }
        },
    }
}

pub fn printSelectList(w: *Writer, interner: *const Interner, items: []const ast.SelectItem) Writer.Error!void {
    try printCommaList(w, interner, items, ", ", printSelectItem);
}

pub fn printTableAlias(w: *Writer, interner: *const Interner, alias: ast.TableAlias) Writer.Error!void {
    try w.writeAll(" AS ");
    try printName(w, interner, alias.name);
    if (alias.columns.len > 0) {
        try w.writeAll(" (");
        try printCommaList(w, interner, alias.columns, ", ", printName);
        try w.writeByte(')');
    }
}

/// Print a table expression.
pub fn printTableExpr(w: *Writer, interner: *const Interner, t: *const ast.TableExpr) Writer.Error!void {
    if (t.lateral) try w.writeAll("LATERAL ");
    switch (t.kind) {
        .table => |*ref| {
            try printQualifiedName(w, interner, ref.name);
            if (ref.alias) |alias| try printTableAlias(w, interner, alias);
            if (ref.indexed_by) |idx| {
                try w.writeAll(" INDEXED BY ");
                try printName(w, interner, idx);
            } else if (ref.not_indexed) {
                try w.writeAll(" NOT INDEXED");
            }
        },
        .subquery => |*sq| {
            try w.writeByte('(');
            try printQuery(w, interner, sq.query);
            try w.writeByte(')');
            if (sq.alias) |alias| try printTableAlias(w, interner, alias);
        },
        .function => |*f| {
            try printFunctionCall(w, interner, &f.call);
            if (f.with_ordinality) try w.writeAll(" WITH ORDINALITY");
            if (f.alias) |alias| try printTableAlias(w, interner, alias);
        },
        .values => |*v| {
            try printValues(w, interner, v.rows);
            if (v.alias) |alias| try printTableAlias(w, interner, alias);
        },
        .join => |*j| {
            try printTableExpr(w, interner, j.left);
            try w.writeByte(' ');
            if (j.natural) try w.writeAll("NATURAL ");
            try w.writeAll(switch (j.kind) {
                .cross => "CROSS JOIN ",
                .inner => "JOIN ",
                .left => "LEFT JOIN ",
                .right => "RIGHT JOIN ",
                .full => "FULL JOIN ",
            });
            try printTableExpr(w, interner, j.right);
            if (j.constraint) |constraint| {
                switch (constraint) {
                    .on => |e| {
                        try w.writeAll(" ON ");
                        try writeExpr(w, interner, e, 0);
                    },
                    .using => |cols| {
                        try w.writeAll(" USING (");
                        try printCommaList(w, interner, cols, ", ", printName);
                        try w.writeByte(')');
                    },
                }
            }
        },
        .paren => |inner| {
            try w.writeByte('(');
            try printTableExpr(w, interner, inner);
            try w.writeByte(')');
        },
    }
}

pub fn printWithPrefix(w: *Writer, interner: *const Interner, with: *const ast.With) Writer.Error!void {
    try w.writeAll("WITH ");
    if (with.recursive) try w.writeAll("RECURSIVE ");
    try printCommaList(w, interner, with.ctes, ", ", printCte);
    try w.writeByte(' ');
}
