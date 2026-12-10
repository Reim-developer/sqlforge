//! Statement printing: DML, DDL, transactions, and
//! utility statements.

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
const enumText = printer_core.enumText;
const Joiner = printer_core.Joiner;
const printParenList = printer_core.printParenList;
const printOptParenList = printer_core.printOptParenList;
const printOptKeywordExpr = printer_core.printOptKeywordExpr;
const printOptKeywordList = printer_core.printOptKeywordList;
const printOptKeywordName = printer_core.printOptKeywordName;
const printOptKeywordQualifiedName = printer_core.printOptKeywordQualifiedName;
const printParenExpr = printer_core.printParenExpr;
const printParenQuery = printer_core.printParenQuery;
const printKeywordParenExpr = printer_core.printKeywordParenExpr;
const printOrderNulls = printer_core.printOrderNulls;
const printOptBehavior = printer_core.printOptBehavior;
const printOrderLimit = printer_core.printOrderLimit;
const printOptWith = printer_core.printOptWith;
const printOptOrConflict = printer_core.printOptOrConflict;
const printOptOnConflict = printer_core.printOptOnConflict;
const printReturning = printer_core.printReturning;
const printCreateHead = printer_core.printCreateHead;
const printStringLiteral = expr_mod.printStringLiteral;
const writeExpr = expr_mod.writeExpr;
const printExpr = expr_mod.printExpr;
const printFunctionCall = expr_mod.printFunctionCall;
const printOrderBy = expr_mod.printOrderBy;
const printLimit = expr_mod.printLimit;
const printWindow = expr_mod.printWindow;
const printQuery = query_mod.printQuery;
const printValues = query_mod.printValues;
const printSelectList = query_mod.printSelectList;
const printTableExpr = query_mod.printTableExpr;
const printTableAlias = query_mod.printTableAlias;
const printWithPrefix = query_mod.printWithPrefix;

pub fn conflictAlgoText(algo: ast.ConflictAlgo) []const u8 {
    return enumText(ast.ConflictAlgo, algo, .{
        .rollback = "ROLLBACK",
        .abort = "ABORT",
        .fail = "FAIL",
        .ignore = "IGNORE",
        .replace = "REPLACE",
    });
}

pub fn printAssignment(w: *Writer, interner: *const Interner, a: *const ast.Assignment) Writer.Error!void {
    if (a.columns.len == 1) {
        try printName(w, interner, a.columns.constItems()[0]);
    } else {
        try w.writeByte('(');
        try printCommaList(w, interner, a.columns, ", ", printName);
        try w.writeByte(')');
    }
    try w.writeAll(" = ");
    switch (a.value) {
        .expr => |e| try writeExpr(w, interner, e, 0),
        .query => |q| try printParenQuery(w, interner, q),
        .default => try w.writeAll("DEFAULT"),
    }
}

pub fn printAssignments(w: *Writer, interner: *const Interner, assignments: []const ast.Assignment) Writer.Error!void {
    try printCommaList(w, interner, assignments, ", ", printAssignment);
}

pub fn printIndexedColumn(w: *Writer, interner: *const Interner, col: *const ast.IndexedColumn) Writer.Error!void {
    switch (col.kind) {
        .column => |name| try printName(w, interner, name),
        .expr => |e| try printParenExpr(w, interner, e),
    }
    try printOptKeywordName(w, interner, " COLLATE ", col.collate);
    try printOptKeywordQualifiedName(w, interner, " ", col.opclass);
    try printOrderNulls(w, col.order, col.nulls);
}

pub fn printFkAction(w: *Writer, action: ast.ForeignKey.Action) Writer.Error!void {
    try w.writeAll(enumText(ast.ForeignKey.Action, action, .{
        .cascade = "CASCADE",
        .restrict = "RESTRICT",
        .set_null = "SET NULL",
        .set_default = "SET DEFAULT",
        .no_action = "NO ACTION",
    }));
}

pub fn printForeignKey(w: *Writer, interner: *const Interner, fk: *const ast.ForeignKey) Writer.Error!void {
    try printQualifiedName(w, interner, fk.table);
    try printOptParenList(w, interner, " (", fk.columns, printName);
    if (fk.on_delete) |action| {
        try w.writeAll(" ON DELETE ");
        try printFkAction(w, action);
    }
    if (fk.on_update) |action| {
        try w.writeAll(" ON UPDATE ");
        try printFkAction(w, action);
    }
    if (fk.match) |m| {
        try w.writeAll(enumText(@TypeOf(m), m, .{
            .full = " MATCH FULL",
            .partial = " MATCH PARTIAL",
            .simple = " MATCH SIMPLE",
        }));
    }
    if (fk.deferrable) |d| {
        try w.writeAll(" DEFERRABLE");
        if (d.initially_deferred) try w.writeAll(" INITIALLY DEFERRED");
    }
}

pub fn printColumnConstraint(w: *Writer, interner: *const Interner, c: *const ast.ColumnConstraint, is_first: bool) Writer.Error!void {
    if (c.name) |name| {
        try w.writeAll("CONSTRAINT ");
        try printName(w, interner, name);
        try w.writeByte(' ');
    }
    switch (c.kind) {
        .primary_key => |pk| {
            try w.writeAll("PRIMARY KEY");
            if (pk.order) |order| {
                try w.writeAll(enumText(@TypeOf(order), order, .{ .asc = " ASC", .desc = " DESC" }));
            }
            try printOptOnConflict(w, pk.conflict);
            if (pk.autoincrement) try w.writeAll(" AUTOINCREMENT");
        },
        .not_null => |nn| {
            try w.writeAll("NOT NULL");
            try printOptOnConflict(w, nn.conflict);
        },
        .null_ => try w.writeAll("NULL"),
        .unique => |uq| {
            try w.writeAll("UNIQUE");
            try printOptOnConflict(w, uq.conflict);
        },
        .check => |e| try printKeywordParenExpr(w, interner, "CHECK (", e),
        .default => |e| {
            // Column defaults re-parse only as a literal, a
            // signed number literal, or a parenthesized expression.
            try w.writeAll("DEFAULT ");
            const bare = switch (e.kind) {
                .literal => true,
                .unary => |u| (u.op == .neg or u.op == .pos) and
                    u.expr.kind == .literal and u.expr.kind.literal == .number,
                else => false,
            };
            if (bare) {
                try writeExpr(w, interner, e, 0);
            } else {
                try w.writeByte('(');
                try writeExpr(w, interner, e, 0);
                try w.writeByte(')');
            }
        },
        .references => |*fk| {
            try w.writeAll("REFERENCES ");
            try printForeignKey(w, interner, fk);
        },
        .collate => |name| try printOptKeywordName(w, interner, "COLLATE ", name),
        .generated => |g| {
            // The GENERATED form re-parses only as the
            // first, unnamed constraint; elsewhere the
            // AS short form is required.
            const long_form = c.name == null and is_first;
            switch (g) {
                .stored => |e| {
                    try printKeywordParenExpr(w, interner, if (long_form) "GENERATED ALWAYS AS (" else "AS (", e);
                    try w.writeAll(" STORED");
                },
                .virtual => |e| {
                    try printKeywordParenExpr(w, interner, if (long_form) "GENERATED ALWAYS AS (" else "AS (", e);
                    try w.writeAll(" VIRTUAL");
                },
                .identity_always => |opts| {
                    try w.writeAll("GENERATED ALWAYS AS IDENTITY");
                    if (opts) |raw| try w.print(" ({s})", .{raw});
                },
                .identity_by_default => |opts| {
                    try w.writeAll("GENERATED BY DEFAULT AS IDENTITY");
                    if (opts) |raw| try w.print(" ({s})", .{raw});
                },
            }
        },
        .deferrable => |d| {
            if (d.not_deferrable) try w.writeAll("NOT ");
            try w.writeAll("DEFERRABLE");
            if (d.initially) |deferred| {
                try w.writeAll(if (deferred) " INITIALLY DEFERRED" else " INITIALLY IMMEDIATE");
            }
        },
    }
}

pub fn printColumnDef(w: *Writer, interner: *const Interner, def: *const ast.ColumnDef) Writer.Error!void {
    try printName(w, interner, def.name);
    if (def.type_name) |*ty| {
        try w.writeByte(' ');
        try printTypeName(w, interner, ty);
    }
    for (def.constraints.constItems(), 0..) |*c, i| {
        try w.writeByte(' ');
        try printColumnConstraint(w, interner, c, i == 0);
    }
}

pub fn printTableConstraint(w: *Writer, interner: *const Interner, c: *const ast.TableConstraint) Writer.Error!void {
    if (c.name) |name| {
        try w.writeAll("CONSTRAINT ");
        try printName(w, interner, name);
        try w.writeByte(' ');
    }
    switch (c.kind) {
        .primary_key => |*key| {
            try printParenList(w, interner, "PRIMARY KEY (", key.columns, printIndexedColumn);
            try printOptOnConflict(w, key.conflict);
        },
        .unique => |*key| {
            try printParenList(w, interner, "UNIQUE (", key.columns, printIndexedColumn);
            try printOptOnConflict(w, key.conflict);
        },
        .check => |*check| {
            try printKeywordParenExpr(w, interner, "CHECK (", check.expr);
            try printOptOnConflict(w, check.conflict);
        },
        .foreign_key => |*fkc| {
            try printParenList(w, interner, "FOREIGN KEY (", fkc.columns, printName);
            try w.writeAll(" REFERENCES ");
            try printForeignKey(w, interner, &fkc.fk);
        },
    }
}

/// Print one statement (without a trailing semicolon).
pub fn printStatement(w: *Writer, interner: *const Interner, stmt: *const ast.Statement) Writer.Error!void {
    switch (stmt.kind) {
        .query => |q| try printQuery(w, interner, q),
        .insert => |*ins| try printInsert(w, interner, ins),
        .update => |*upd| try printUpdate(w, interner, upd),
        .delete => |*del| try printDelete(w, interner, del),
        .create_table => |*ct| try printCreateTable(w, interner, ct),
        .create_index => |*ci| try printCreateIndex(w, interner, ci),
        .create_view => |*cv| try printCreateView(w, interner, cv),
        .create_virtual_table => |*vt| try printCreateVirtualTable(w, interner, vt),
        .create_trigger => |*ct| try printCreateTrigger(w, interner, ct),
        .drop => |*d| try printDrop(w, interner, d),
        .alter_table => |*at| try printAlterTable(w, interner, at),
        .begin => |*b| try printBegin(w, interner, b),
        .commit => |*c| {
            try w.writeAll("COMMIT");
            if (c.chain) try w.writeAll(" AND CHAIN");
        },
        .rollback => |*r| {
            try w.writeAll("ROLLBACK");
            if (r.to_savepoint) |name| {
                try w.writeAll(" TO SAVEPOINT ");
                try printName(w, interner, name);
            }
            if (r.chain) try w.writeAll(" AND CHAIN");
        },
        .savepoint => |name| {
            try w.writeAll("SAVEPOINT ");
            try printName(w, interner, name);
        },
        .release => |name| {
            try w.writeAll("RELEASE ");
            try printName(w, interner, name);
        },
        .explain => |*ex| try printExplain(w, interner, ex),
        .pragma => |*p| try printPragma(w, interner, p),
        .vacuum => |*v| try printVacuum(w, interner, v),
        .analyze => |*a| {
            try w.writeAll("ANALYZE");
            try printOptKeywordQualifiedName(w, interner, " ", a.name);
        },
        .reindex => |*r| {
            try w.writeAll("REINDEX");
            try printOptKeywordQualifiedName(w, interner, " ", r.name);
        },
        .attach => |*a| try printAttach(w, interner, a),
        .detach => |name| {
            try w.writeAll("DETACH ");
            try printName(w, interner, name);
        },
    }
}

pub fn printInsert(w: *Writer, interner: *const Interner, ins: *const ast.Insert) Writer.Error!void {
    try printOptWith(w, interner, ins.with);
    try w.writeAll(if (ins.replace) "REPLACE" else "INSERT");
    try printOptOrConflict(w, ins.or_conflict);
    try w.writeAll(" INTO ");
    try printQualifiedName(w, interner, ins.table);
    try printOptKeywordName(w, interner, " AS ", ins.alias);
    try printOptParenList(w, interner, " (", ins.columns, printName);
    try w.writeByte(' ');
    switch (ins.source) {
        .values => |rows| try printValues(w, interner, rows),
        .query => |q| try printQuery(w, interner, q),
        .default_values => try w.writeAll("DEFAULT VALUES"),
    }
    if (ins.on_conflict) |*oc| {
        try w.writeAll(" ON CONFLICT");
        if (oc.target) |*target| {
            if (target.constraint_name) |name| {
                try printOptKeywordName(w, interner, " ON CONSTRAINT ", name);
            } else {
                try printOptParenList(w, interner, " (", target.columns, printIndexedColumn);
            }
            try printOptKeywordExpr(w, interner, " WHERE ", target.where);
        }
        switch (oc.action) {
            .nothing => try w.writeAll(" DO NOTHING"),
            .update => |*ua| {
                try w.writeAll(" DO UPDATE SET ");
                try printAssignments(w, interner, ua.assignments.constItems());
                try printOptKeywordExpr(w, interner, " WHERE ", ua.where);
            },
        }
    }
    try printReturning(w, interner, ins.returning.constItems());
}

pub fn printUpdate(w: *Writer, interner: *const Interner, upd: *const ast.Update) Writer.Error!void {
    try printOptWith(w, interner, upd.with);
    try w.writeAll("UPDATE");
    try printOptOrConflict(w, upd.or_conflict);
    try w.writeByte(' ');
    try printTableRef(w, interner, &upd.table);
    try w.writeAll(" SET ");
    try printAssignments(w, interner, upd.assignments.constItems());
    try printOptKeywordList(w, interner, " FROM ", upd.from, printTableExpr);
    try printOptKeywordExpr(w, interner, " WHERE ", upd.where);
    try printReturning(w, interner, upd.returning.constItems());
    try printOrderLimit(w, interner, upd.order_by.constItems(), upd.limit);
}

pub fn printDelete(w: *Writer, interner: *const Interner, del: *const ast.Delete) Writer.Error!void {
    try printOptWith(w, interner, del.with);
    try w.writeAll("DELETE FROM ");
    try printTableRef(w, interner, &del.table);
    try printOptKeywordList(w, interner, " USING ", del.using, printTableExpr);
    try printOptKeywordExpr(w, interner, " WHERE ", del.where);
    try printReturning(w, interner, del.returning.constItems());
    try printOrderLimit(w, interner, del.order_by.constItems(), del.limit);
}

fn printCreateTable(w: *Writer, interner: *const Interner, ct: *const ast.CreateTable) Writer.Error!void {
    try printCreateHead(w, ct.temp, "TABLE ", ct.if_not_exists);
    try printQualifiedName(w, interner, ct.name);
    if (ct.as_query) |q| {
        try printOptParenList(w, interner, " (", ct.as_columns, printName);
        try w.writeAll(" AS ");
        try printQuery(w, interner, q);
    } else {
        try w.writeAll(" (");
        var joiner: Joiner = .{ .sep = ", " };
        for (ct.columns.constItems()) |*def| {
            try joiner.next(w);
            try printColumnDef(w, interner, def);
        }
        for (ct.constraints.constItems()) |*c| {
            try joiner.next(w);
            try printTableConstraint(w, interner, c);
        }
        try w.writeByte(')');
        var opts: Joiner = .{ .sep = "," };
        if (ct.without_rowid) {
            try opts.next(w);
            try w.writeAll(" WITHOUT ROWID");
        }
        if (ct.strict) {
            try opts.next(w);
            try w.writeAll(" STRICT");
        }
        if (ct.on_commit) |oc| {
            try opts.next(w);
            try w.writeAll(enumText(@TypeOf(oc), oc, .{
                .preserve_rows = " ON COMMIT PRESERVE ROWS",
                .delete_rows = " ON COMMIT DELETE ROWS",
                .drop = " ON COMMIT DROP",
            }));
        }
        if (ct.tablespace) |ts| {
            try opts.next(w);
            try printOptKeywordName(w, interner, " TABLESPACE ", ts);
        }
    }
}

fn printCreateIndex(w: *Writer, interner: *const Interner, ci: *const ast.CreateIndex) Writer.Error!void {
    try w.writeAll("CREATE ");
    if (ci.unique) try w.writeAll("UNIQUE ");
    try w.writeAll("INDEX ");
    if (ci.if_not_exists) try w.writeAll("IF NOT EXISTS ");
    if (ci.name) |name| {
        try printQualifiedName(w, interner, name);
        try w.writeByte(' ');
    }
    try w.writeAll("ON ");
    try printQualifiedName(w, interner, ci.table);
    try printOptKeywordName(w, interner, " USING ", ci.method);
    try printParenList(w, interner, " (", ci.columns, printIndexedColumn);
    try printOptParenList(w, interner, " INCLUDE (", ci.include, printName);
    try printOptKeywordExpr(w, interner, " WHERE ", ci.where);
}

fn printCreateView(w: *Writer, interner: *const Interner, cv: *const ast.CreateView) Writer.Error!void {
    try printCreateHead(w, cv.temp, "VIEW ", cv.if_not_exists);
    try printQualifiedName(w, interner, cv.name);
    try printOptParenList(w, interner, " (", cv.columns, printName);
    try w.writeAll(" AS ");
    try printQuery(w, interner, cv.query);
}

fn printCreateVirtualTable(w: *Writer, interner: *const Interner, vt: *const ast.CreateVirtualTable) Writer.Error!void {
    try w.writeAll("CREATE VIRTUAL TABLE ");
    if (vt.if_not_exists) try w.writeAll("IF NOT EXISTS ");
    try printQualifiedName(w, interner, vt.name);
    try w.writeAll(" USING ");
    try printName(w, interner, vt.module);
    if (vt.args_present) {
        try w.writeByte('(');
        for (vt.args.constItems(), 0..) |arg, i| {
            if (i > 0) try w.writeAll(", ");
            try w.writeAll(arg.text);
        }
        try w.writeByte(')');
    }
}

fn printCreateTrigger(w: *Writer, interner: *const Interner, ct: *const ast.CreateTrigger) Writer.Error!void {
    try printCreateHead(w, ct.temp, "TRIGGER ", ct.if_not_exists);
    try printQualifiedName(w, interner, ct.name);
    try w.writeAll(enumText(@TypeOf(ct.timing), ct.timing, .{
        .before = " BEFORE ",
        .after = " AFTER ",
        .instead_of = " INSTEAD OF ",
    }));
    try printCommaList(w, interner, ct.events, " OR ", printTriggerEvent);
    try w.writeAll(" ON ");
    try printQualifiedName(w, interner, ct.table);
    if (ct.for_each) |fe| {
        try w.writeAll(enumText(@TypeOf(fe), fe, .{
            .row = " FOR EACH ROW",
            .statement = " FOR EACH STATEMENT",
        }));
    }
    try printOptKeywordExpr(w, interner, " WHEN ", ct.when);
    switch (ct.body) {
        .statements => |stmts| {
            try w.writeAll(" BEGIN ");
            try printCommaList(w, interner, stmts, " ", printBodyStatement);
            try w.writeAll(" END");
        },
        .execute => |*ex| {
            try w.writeAll(if (ex.procedure) " EXECUTE PROCEDURE " else " EXECUTE FUNCTION ");
            try printQualifiedName(w, interner, ex.name);
            try printParenList(w, interner, "(", ex.args, printExpr);
        },
    }
}

fn printDrop(w: *Writer, interner: *const Interner, d: *const ast.Drop) Writer.Error!void {
    try w.writeAll("DROP ");
    try w.writeAll(enumText(@TypeOf(d.kind), d.kind, .{
        .table = "TABLE ",
        .index = "INDEX ",
        .view = "VIEW ",
        .trigger = "TRIGGER ",
    }));
    if (d.if_exists) try w.writeAll("IF EXISTS ");
    try printCommaList(w, interner, d.names, ", ", printQualifiedName);
    try printOptKeywordQualifiedName(w, interner, " ON ", d.on_table);
    try printOptBehavior(w, d.behavior);
}

fn printAlterTable(w: *Writer, interner: *const Interner, at: *const ast.AlterTable) Writer.Error!void {
    try w.writeAll("ALTER TABLE ");
    if (at.if_exists) try w.writeAll("IF EXISTS ");
    try printQualifiedName(w, interner, at.name);
    try w.writeByte(' ');
    try printCommaList(w, interner, at.actions, ", ", printAlterAction);
}

fn printBegin(w: *Writer, _: *const Interner, b: *const ast.Begin) Writer.Error!void {
    try w.writeAll("BEGIN");
    if (b.mode) |mode| {
        try w.writeAll(enumText(@TypeOf(mode), mode, .{
            .deferred = " DEFERRED",
            .immediate = " IMMEDIATE",
            .exclusive = " EXCLUSIVE",
        }));
    }
    const has_modes = b.isolation != null or b.access != null or b.deferrable != null;
    if (has_modes) {
        try w.writeAll(" TRANSACTION");
        var joiner: Joiner = .{ .sep = "," };
        if (b.isolation) |iso| {
            try joiner.next(w);
            try w.writeAll(enumText(@TypeOf(iso), iso, .{
                .read_uncommitted = " ISOLATION LEVEL READ UNCOMMITTED",
                .read_committed = " ISOLATION LEVEL READ COMMITTED",
                .repeatable_read = " ISOLATION LEVEL REPEATABLE READ",
                .serializable = " ISOLATION LEVEL SERIALIZABLE",
            }));
        }
        if (b.access) |access| {
            try joiner.next(w);
            try w.writeAll(enumText(@TypeOf(access), access, .{
                .read_only = " READ ONLY",
                .read_write = " READ WRITE",
            }));
        }
        if (b.deferrable) |d| {
            try joiner.next(w);
            try w.writeAll(if (d) " DEFERRABLE" else " NOT DEFERRABLE");
        }
    }
}

fn printExplain(w: *Writer, interner: *const Interner, ex: *const ast.Explain) Writer.Error!void {
    try w.writeAll("EXPLAIN");
    if (ex.query_plan) try w.writeAll(" QUERY PLAN");
    if (ex.analyze) try w.writeAll(" ANALYZE");
    try printOptParenList(w, interner, " (", ex.options, printExplainOption);
    try w.writeByte(' ');
    try printStatement(w, interner, ex.statement);
}

fn printPragma(w: *Writer, interner: *const Interner, p: *const ast.Pragma) Writer.Error!void {
    try w.writeAll("PRAGMA ");
    if (p.schema) |schema| {
        try printName(w, interner, schema);
        try w.writeByte('.');
    }
    try printName(w, interner, p.name);
    switch (p.arg) {
        .none => {},
        .eq => |e| {
            try w.writeByte('=');
            try writeExpr(w, interner, e, 0);
        },
        .paren => |e| try printParenExpr(w, interner, e),
    }
}

fn printVacuum(w: *Writer, interner: *const Interner, v: *const ast.Statement.Vacuum) Writer.Error!void {
    try w.writeAll("VACUUM");
    if (v.schema) |schema| {
        try w.writeByte(' ');
        try printName(w, interner, schema);
    }
    if (v.into) |into| {
        try w.writeAll(" INTO ");
        try writeExpr(w, interner, into, 0);
    }
}

fn printAttach(w: *Writer, interner: *const Interner, a: *const ast.Statement.Attach) Writer.Error!void {
    try w.writeAll("ATTACH ");
    try writeExpr(w, interner, a.expr, 0);
    try w.writeAll(" AS ");
    try printName(w, interner, a.name);
    try printOptKeywordExpr(w, interner, " KEY ", a.key);
}

pub fn printTriggerEvent(w: *Writer, interner: *const Interner, event: *const ast.CreateTrigger.Event) Writer.Error!void {
    switch (event.*) {
        .insert => try w.writeAll("INSERT"),
        .delete => try w.writeAll("DELETE"),
        .update => |cols| {
            try w.writeAll("UPDATE");
            try printOptKeywordList(w, interner, " OF ", cols, printName);
        },
    }
}

pub fn printBodyStatement(w: *Writer, interner: *const Interner, stmt: *const ast.Statement) Writer.Error!void {
    try printStatement(w, interner, stmt);
    try w.writeByte(';');
}

pub fn printExplainOption(w: *Writer, interner: *const Interner, opt: *const ast.Explain.Option) Writer.Error!void {
    try printName(w, interner, opt.name);
    if (opt.value) |value| {
        try w.writeByte(' ');
        try w.writeAll(value);
    }
}

pub fn printTableRef(w: *Writer, interner: *const Interner, ref: *const ast.TableExpr.TableRef) Writer.Error!void {
    try printQualifiedName(w, interner, ref.name);
    if (ref.alias) |alias| try printTableAlias(w, interner, alias);
    if (ref.indexed_by) |idx| {
        try w.writeAll(" INDEXED BY ");
        try printName(w, interner, idx);
    } else if (ref.not_indexed) {
        try w.writeAll(" NOT INDEXED");
    }
}

pub fn printAlterAction(w: *Writer, interner: *const Interner, action: *const ast.AlterTable.Action) Writer.Error!void {
    switch (action.*) {
        .add_column => |*ac| {
            try w.writeAll("ADD COLUMN ");
            if (ac.if_not_exists) try w.writeAll("IF NOT EXISTS ");
            try printColumnDef(w, interner, &ac.column);
        },
        .drop_column => |*dc| {
            try w.writeAll("DROP COLUMN ");
            if (dc.if_exists) try w.writeAll("IF EXISTS ");
            try printName(w, interner, dc.name);
            try printOptBehavior(w, dc.behavior);
        },
        .rename_to => |name| {
            try w.writeAll("RENAME TO ");
            try printName(w, interner, name);
        },
        .rename_column => |*rc| {
            try w.writeAll("RENAME COLUMN ");
            try printName(w, interner, rc.from);
            try w.writeAll(" TO ");
            try printName(w, interner, rc.to);
        },
        .alter_column => |*ac| {
            try w.writeAll("ALTER COLUMN ");
            try printName(w, interner, ac.name);
            switch (ac.action) {
                .set_type => |*st| {
                    try w.writeAll(" SET DATA TYPE ");
                    try printTypeName(w, interner, &st.type_name);
                    try printOptKeywordExpr(w, interner, " USING ", st.using);
                },
                .set_default => |e| {
                    try w.writeAll(" SET DEFAULT ");
                    try writeExpr(w, interner, e, 0);
                },
                .drop_default => try w.writeAll(" DROP DEFAULT"),
                .set_not_null => try w.writeAll(" SET NOT NULL"),
                .drop_not_null => try w.writeAll(" DROP NOT NULL"),
            }
        },
        .add_constraint => |*c| {
            try w.writeAll("ADD ");
            try printTableConstraint(w, interner, c);
        },
        .drop_constraint => |*dc| {
            try w.writeAll("DROP CONSTRAINT ");
            if (dc.if_exists) try w.writeAll("IF EXISTS ");
            try printName(w, interner, dc.name);
            try printOptBehavior(w, dc.behavior);
        },
    }
}
