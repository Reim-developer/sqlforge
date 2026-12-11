//! Query printing: SELECT cores, set operations,
//! CTEs, VALUES, and table expressions. Printing
//! runs on the printer frame machine (machine.zig),
//! so call-stack use is constant in query nesting
//! depth; the entry points here delegate to it.

const std = @import("std");
const ast = @import("ast");
const interner_mod = @import("interner");
const mem = @import("mem");
const printer_core = @import("printer.zig");
const Ctx = printer_core.Ctx;
const expr_mod = @import("expr.zig");
const machine_mod = @import("machine.zig");

const Writer = std.Io.Writer;
const Interner = interner_mod.Interner;
const Expr = ast.Expr;

const printName = printer_core.printName;
const printQualifiedName = printer_core.printQualifiedName;
const printParenList = printer_core.printParenList;
const printOptParenList = printer_core.printOptParenList;
const printExpr = expr_mod.printExpr;
const writeExpr = expr_mod.writeExpr;
const printWindowParen = expr_mod.printWindowParen;

pub fn printCte(w: *Writer, ctx: Ctx, cte: *const ast.Cte) Writer.Error!void {
    try machine_mod.printCte(w, ctx, cte);
}

/// Print a query.
pub fn printQuery(w: *Writer, ctx: Ctx, q: *const ast.Query) Writer.Error!void {
    try machine_mod.printQuery(w, ctx, q);
}

pub fn setOpPrec(op: @FieldType(ast.QueryBody.SetOp, "op")) u8 {
    return machine_mod.setOpPrec(op);
}

pub fn printQueryBody(w: *Writer, ctx: Ctx, body: *const ast.QueryBody, ctx_prec: u8) Writer.Error!void {
    try machine_mod.printQueryBody(w, ctx, body, ctx_prec);
}

pub fn printValuesRow(w: *Writer, ctx: Ctx, row: *const mem.SmallVector(*Expr, 4)) Writer.Error!void {
    try printParenList(w, ctx, "(", row.*, printExpr);
}

pub fn printValues(w: *Writer, ctx: Ctx, rows: []const mem.SmallVector(*Expr, 4)) Writer.Error!void {
    try machine_mod.printValues(w, ctx, rows);
}

pub fn printSelectCore(w: *Writer, ctx: Ctx, core: *const ast.SelectCore) Writer.Error!void {
    try machine_mod.printSelectCore(w, ctx, core);
}

pub fn printWindowDef(w: *Writer, ctx: Ctx, def: *const ast.WindowDef) Writer.Error!void {
    try printName(w, ctx, def.name);
    try w.writeAll(" AS ");
    // A WINDOW definition always prints parenthesized;
    // the bare-name form belongs to OVER references.
    try printWindowParen(w, ctx, &def.window);
}

pub fn printGroupItem(w: *Writer, ctx: Ctx, item: *const ast.GroupItem) Writer.Error!void {
    try machine_mod.printGroupItem(w, ctx, item);
}

/// Print a select item.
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
    try machine_mod.printSelectList(w, ctx, items);
}

pub fn printTableAlias(w: *Writer, ctx: Ctx, alias: ast.TableAlias) Writer.Error!void {
    try w.writeAll(" AS ");
    try printName(w, ctx, alias.name);
    try printOptParenList(w, ctx, " (", alias.columns, printName);
}

/// Print a table expression.
pub fn printTableExpr(w: *Writer, ctx: Ctx, t: *const ast.TableExpr) Writer.Error!void {
    try machine_mod.printTableExpr(w, ctx, t);
}

pub fn printWithPrefix(w: *Writer, ctx: Ctx, with: *const ast.With) Writer.Error!void {
    try machine_mod.printWithPrefix(w, ctx, with);
}
