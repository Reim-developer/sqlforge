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
    return switch (algo) {
        .rollback => "ROLLBACK",
        .abort => "ABORT",
        .fail => "FAIL",
        .ignore => "IGNORE",
        .replace => "REPLACE",
    };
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
        .query => |q| {
            try w.writeByte('(');
            try printQuery(w, interner, q);
            try w.writeByte(')');
        },
        .default => try w.writeAll("DEFAULT"),
    }
}

pub fn printAssignments(w: *Writer, interner: *const Interner, assignments: []const ast.Assignment) Writer.Error!void {
    try printCommaList(w, interner, assignments, ", ", printAssignment);
}

pub fn printIndexedColumn(w: *Writer, interner: *const Interner, col: *const ast.IndexedColumn) Writer.Error!void {
    switch (col.kind) {
        .column => |name| try printName(w, interner, name),
        .expr => |e| {
            try w.writeByte('(');
            try writeExpr(w, interner, e, 0);
            try w.writeByte(')');
        },
    }
    if (col.collate) |name| {
        try w.writeAll(" COLLATE ");
        try printName(w, interner, name);
    }
    if (col.opclass) |opclass| {
        try w.writeByte(' ');
        try printQualifiedName(w, interner, opclass);
    }
    if (col.order) |order| {
        try w.writeAll(switch (order) {
            .asc => " ASC",
            .desc => " DESC",
        });
    }
    if (col.nulls) |nulls| {
        try w.writeAll(switch (nulls) {
            .first => " NULLS FIRST",
            .last => " NULLS LAST",
        });
    }
}

pub fn printFkAction(w: *Writer, action: ast.ForeignKey.Action) Writer.Error!void {
    try w.writeAll(switch (action) {
        .cascade => "CASCADE",
        .restrict => "RESTRICT",
        .set_null => "SET NULL",
        .set_default => "SET DEFAULT",
        .no_action => "NO ACTION",
    });
}

pub fn printForeignKey(w: *Writer, interner: *const Interner, fk: *const ast.ForeignKey) Writer.Error!void {
    try printQualifiedName(w, interner, fk.table);
    if (fk.columns.len > 0) {
        try w.writeAll(" (");
        try printCommaList(w, interner, fk.columns, ", ", printName);
        try w.writeByte(')');
    }
    if (fk.on_delete) |action| {
        try w.writeAll(" ON DELETE ");
        try printFkAction(w, action);
    }
    if (fk.on_update) |action| {
        try w.writeAll(" ON UPDATE ");
        try printFkAction(w, action);
    }
    if (fk.match) |m| {
        try w.writeAll(switch (m) {
            .full => " MATCH FULL",
            .partial => " MATCH PARTIAL",
            .simple => " MATCH SIMPLE",
        });
    }
    if (fk.deferrable) |d| {
        try w.writeAll(" DEFERRABLE");
        if (d.initially_deferred) try w.writeAll(" INITIALLY DEFERRED");
    }
}

pub fn printColumnConstraint(w: *Writer, interner: *const Interner, c: *const ast.ColumnConstraint) Writer.Error!void {
    if (c.name) |name| {
        try w.writeAll("CONSTRAINT ");
        try printName(w, interner, name);
        try w.writeByte(' ');
    }
    switch (c.kind) {
        .primary_key => |pk| {
            try w.writeAll("PRIMARY KEY");
            if (pk.order) |order| {
                try w.writeAll(switch (order) {
                    .asc => " ASC",
                    .desc => " DESC",
                });
            }
            if (pk.conflict) |algo| try w.print(" ON CONFLICT {s}", .{conflictAlgoText(algo)});
            if (pk.autoincrement) try w.writeAll(" AUTOINCREMENT");
        },
        .not_null => |nn| {
            try w.writeAll("NOT NULL");
            if (nn.conflict) |algo| try w.print(" ON CONFLICT {s}", .{conflictAlgoText(algo)});
        },
        .null_ => try w.writeAll("NULL"),
        .unique => |uq| {
            try w.writeAll("UNIQUE");
            if (uq.conflict) |algo| try w.print(" ON CONFLICT {s}", .{conflictAlgoText(algo)});
        },
        .check => |e| {
            try w.writeAll("CHECK (");
            try writeExpr(w, interner, e, 0);
            try w.writeByte(')');
        },
        .default => |e| {
            try w.writeAll("DEFAULT ");
            try writeExpr(w, interner, e, 0);
        },
        .references => |*fk| {
            try w.writeAll("REFERENCES ");
            try printForeignKey(w, interner, fk);
        },
        .collate => |name| {
            try w.writeAll("COLLATE ");
            try printName(w, interner, name);
        },
        .generated => |g| {
            switch (g) {
                .stored => |e| {
                    try w.writeAll("GENERATED ALWAYS AS (");
                    try writeExpr(w, interner, e, 0);
                    try w.writeAll(") STORED");
                },
                .virtual => |e| {
                    try w.writeAll("GENERATED ALWAYS AS (");
                    try writeExpr(w, interner, e, 0);
                    try w.writeAll(") VIRTUAL");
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
    }
}

pub fn printColumnDef(w: *Writer, interner: *const Interner, def: *const ast.ColumnDef) Writer.Error!void {
    try printName(w, interner, def.name);
    if (def.type_name) |*ty| {
        try w.writeByte(' ');
        try printTypeName(w, interner, ty);
    }
    for (def.constraints.constItems()) |*c| {
        try w.writeByte(' ');
        try printColumnConstraint(w, interner, c);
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
            try w.writeAll("PRIMARY KEY (");
            try printCommaList(w, interner, key.columns, ", ", printIndexedColumn);
            try w.writeByte(')');
            if (key.conflict) |algo| try w.print(" ON CONFLICT {s}", .{conflictAlgoText(algo)});
        },
        .unique => |*key| {
            try w.writeAll("UNIQUE (");
            try printCommaList(w, interner, key.columns, ", ", printIndexedColumn);
            try w.writeByte(')');
            if (key.conflict) |algo| try w.print(" ON CONFLICT {s}", .{conflictAlgoText(algo)});
        },
        .check => |e| {
            try w.writeAll("CHECK (");
            try writeExpr(w, interner, e, 0);
            try w.writeByte(')');
        },
        .foreign_key => |*fkc| {
            try w.writeAll("FOREIGN KEY (");
            try printCommaList(w, interner, fkc.columns, ", ", printName);
            try w.writeAll(") REFERENCES ");
            try printForeignKey(w, interner, &fkc.fk);
        },
    }
}

/// Print one statement (without a trailing semicolon).
pub fn printStatement(w: *Writer, interner: *const Interner, stmt: *const ast.Statement) Writer.Error!void {
    switch (stmt.kind) {
        .query => |q| try printQuery(w, interner, q),
        .insert => |*ins| {
            if (ins.with) |with| {
                try printWithPrefix(w, interner, &with);
            }
            try w.writeAll(if (ins.replace) "REPLACE" else "INSERT");
            if (ins.or_conflict) |algo| try w.print(" OR {s}", .{conflictAlgoText(algo)});
            try w.writeAll(" INTO ");
            try printQualifiedName(w, interner, ins.table);
            if (ins.alias) |alias| {
                try w.writeAll(" AS ");
                try printName(w, interner, alias);
            }
            if (ins.columns.len > 0) {
                try w.writeAll(" (");
                try printCommaList(w, interner, ins.columns, ", ", printName);
                try w.writeByte(')');
            }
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
                        try w.writeAll(" ON CONSTRAINT ");
                        try printName(w, interner, name);
                    } else if (target.columns.len > 0) {
                        try w.writeAll(" (");
                        try printCommaList(w, interner, target.columns, ", ", printIndexedColumn);
                        try w.writeByte(')');
                    }
                    if (target.where) |where| {
                        try w.writeAll(" WHERE ");
                        try writeExpr(w, interner, where, 0);
                    }
                }
                switch (oc.action) {
                    .nothing => try w.writeAll(" DO NOTHING"),
                    .update => |*ua| {
                        try w.writeAll(" DO UPDATE SET ");
                        try printAssignments(w, interner, ua.assignments.constItems());
                        if (ua.where) |where| {
                            try w.writeAll(" WHERE ");
                            try writeExpr(w, interner, where, 0);
                        }
                    },
                }
            }
            if (ins.returning.len > 0) {
                try w.writeAll(" RETURNING ");
                try printSelectList(w, interner, ins.returning.constItems());
            }
        },
        .update => |*upd| {
            if (upd.with) |with| try printWithPrefix(w, interner, &with);
            try w.writeAll("UPDATE");
            if (upd.or_conflict) |algo| try w.print(" OR {s}", .{conflictAlgoText(algo)});
            try w.writeByte(' ');
            try printTableRef(w, interner, &upd.table);
            try w.writeAll(" SET ");
            try printAssignments(w, interner, upd.assignments.constItems());
            if (upd.from.len > 0) {
                try w.writeAll(" FROM ");
                try printCommaList(w, interner, upd.from, ", ", printTableExpr);
            }
            if (upd.where) |where| {
                try w.writeAll(" WHERE ");
                try writeExpr(w, interner, where, 0);
            }
            if (upd.returning.len > 0) {
                try w.writeAll(" RETURNING ");
                try printSelectList(w, interner, upd.returning.constItems());
            }
            if (upd.order_by.len > 0) {
                try w.writeByte(' ');
                try printOrderBy(w, interner, upd.order_by.constItems());
            }
            if (upd.limit) |limit| try printLimit(w, interner, limit);
        },
        .delete => |*del| {
            if (del.with) |with| try printWithPrefix(w, interner, &with);
            try w.writeAll("DELETE FROM ");
            try printTableRef(w, interner, &del.table);
            if (del.using.len > 0) {
                try w.writeAll(" USING ");
                try printCommaList(w, interner, del.using, ", ", printTableExpr);
            }
            if (del.where) |where| {
                try w.writeAll(" WHERE ");
                try writeExpr(w, interner, where, 0);
            }
            if (del.returning.len > 0) {
                try w.writeAll(" RETURNING ");
                try printSelectList(w, interner, del.returning.constItems());
            }
            if (del.order_by.len > 0) {
                try w.writeByte(' ');
                try printOrderBy(w, interner, del.order_by.constItems());
            }
            if (del.limit) |limit| try printLimit(w, interner, limit);
        },
        .create_table => |*ct| {
            try w.writeAll("CREATE ");
            if (ct.temp) try w.writeAll("TEMP ");
            try w.writeAll("TABLE ");
            if (ct.if_not_exists) try w.writeAll("IF NOT EXISTS ");
            try printQualifiedName(w, interner, ct.name);
            if (ct.as_query) |q| {
                if (ct.as_columns.len > 0) {
                    try w.writeAll(" (");
                    try printCommaList(w, interner, ct.as_columns, ", ", printName);
                    try w.writeByte(')');
                }
                try w.writeAll(" AS ");
                try printQuery(w, interner, q);
            } else {
                try w.writeAll(" (");
                var first = true;
                for (ct.columns.constItems()) |*def| {
                    if (!first) try w.writeAll(", ");
                    try printColumnDef(w, interner, def);
                    first = false;
                }
                for (ct.constraints.constItems()) |*c| {
                    if (!first) try w.writeAll(", ");
                    try printTableConstraint(w, interner, c);
                    first = false;
                }
                try w.writeByte(')');
                var opts: usize = 0;
                if (ct.without_rowid) {
                    try w.writeAll(" WITHOUT ROWID");
                    opts += 1;
                }
                if (ct.strict) {
                    if (opts > 0) try w.writeByte(',');
                    try w.writeAll(" STRICT");
                    opts += 1;
                }
                if (ct.on_commit) |oc| {
                    if (opts > 0) try w.writeByte(',');
                    try w.writeAll(switch (oc) {
                        .preserve_rows => " ON COMMIT PRESERVE ROWS",
                        .delete_rows => " ON COMMIT DELETE ROWS",
                        .drop => " ON COMMIT DROP",
                    });
                    opts += 1;
                }
                if (ct.tablespace) |ts| {
                    if (opts > 0) try w.writeByte(',');
                    try w.writeAll(" TABLESPACE ");
                    try printName(w, interner, ts);
                }
            }
        },
        .create_index => |*ci| {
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
            if (ci.method) |method| {
                try w.writeAll(" USING ");
                try printName(w, interner, method);
            }
            try w.writeAll(" (");
            try printCommaList(w, interner, ci.columns, ", ", printIndexedColumn);
            try w.writeByte(')');
            if (ci.include.len > 0) {
                try w.writeAll(" INCLUDE (");
                try printCommaList(w, interner, ci.include, ", ", printName);
                try w.writeByte(')');
            }
            if (ci.where) |where| {
                try w.writeAll(" WHERE ");
                try writeExpr(w, interner, where, 0);
            }
        },
        .create_view => |*cv| {
            try w.writeAll("CREATE ");
            if (cv.temp) try w.writeAll("TEMP ");
            try w.writeAll("VIEW ");
            if (cv.if_not_exists) try w.writeAll("IF NOT EXISTS ");
            try printQualifiedName(w, interner, cv.name);
            if (cv.columns.len > 0) {
                try w.writeAll(" (");
                try printCommaList(w, interner, cv.columns, ", ", printName);
                try w.writeByte(')');
            }
            try w.writeAll(" AS ");
            try printQuery(w, interner, cv.query);
        },
        .create_trigger => |*ct| {
            try w.writeAll("CREATE ");
            if (ct.temp) try w.writeAll("TEMP ");
            try w.writeAll("TRIGGER ");
            if (ct.if_not_exists) try w.writeAll("IF NOT EXISTS ");
            try printQualifiedName(w, interner, ct.name);
            try w.writeAll(switch (ct.timing) {
                .before => " BEFORE ",
                .after => " AFTER ",
                .instead_of => " INSTEAD OF ",
            });
            try printCommaList(w, interner, ct.events, " OR ", printTriggerEvent);
            try w.writeAll(" ON ");
            try printQualifiedName(w, interner, ct.table);
            if (ct.for_each) |fe| {
                try w.writeAll(switch (fe) {
                    .row => " FOR EACH ROW",
                    .statement => " FOR EACH STATEMENT",
                });
            }
            if (ct.when) |when| {
                try w.writeAll(" WHEN ");
                try writeExpr(w, interner, when, 0);
            }
            switch (ct.body) {
                .statements => |stmts| {
                    try w.writeAll(" BEGIN ");
                    try printCommaList(w, interner, stmts, " ", printBodyStatement);
                    try w.writeAll(" END");
                },
                .execute => |*ex| {
                    try w.writeAll(if (ex.procedure) " EXECUTE PROCEDURE " else " EXECUTE FUNCTION ");
                    try printQualifiedName(w, interner, ex.name);
                    try w.writeByte('(');
                    try printCommaList(w, interner, ex.args, ", ", printExpr);
                    try w.writeByte(')');
                },
            }
        },
        .drop => |*d| {
            try w.writeAll("DROP ");
            try w.writeAll(switch (d.kind) {
                .table => "TABLE ",
                .index => "INDEX ",
                .view => "VIEW ",
                .trigger => "TRIGGER ",
            });
            if (d.if_exists) try w.writeAll("IF EXISTS ");
            try printCommaList(w, interner, d.names, ", ", printQualifiedName);
            if (d.on_table) |table| {
                try w.writeAll(" ON ");
                try printQualifiedName(w, interner, table);
            }
            if (d.behavior) |behavior| {
                try w.writeAll(switch (behavior) {
                    .cascade => " CASCADE",
                    .restrict => " RESTRICT",
                });
            }
        },
        .alter_table => |*at| {
            try w.writeAll("ALTER TABLE ");
            if (at.if_exists) try w.writeAll("IF EXISTS ");
            try printQualifiedName(w, interner, at.name);
            try w.writeByte(' ');
            try printCommaList(w, interner, at.actions, ", ", printAlterAction);
        },
        .begin => |*b| {
            try w.writeAll("BEGIN");
            if (b.mode) |mode| {
                try w.writeAll(switch (mode) {
                    .deferred => " DEFERRED",
                    .immediate => " IMMEDIATE",
                    .exclusive => " EXCLUSIVE",
                });
            }
            const has_modes = b.isolation != null or b.access != null or b.deferrable != null;
            if (has_modes) {
                try w.writeAll(" TRANSACTION");
                var first = true;
                if (b.isolation) |iso| {
                    try w.writeAll(switch (iso) {
                        .read_uncommitted => " ISOLATION LEVEL READ UNCOMMITTED",
                        .read_committed => " ISOLATION LEVEL READ COMMITTED",
                        .repeatable_read => " ISOLATION LEVEL REPEATABLE READ",
                        .serializable => " ISOLATION LEVEL SERIALIZABLE",
                    });
                    first = false;
                }
                if (b.access) |access| {
                    if (!first) try w.writeByte(',');
                    try w.writeAll(switch (access) {
                        .read_only => " READ ONLY",
                        .read_write => " READ WRITE",
                    });
                    first = false;
                }
                if (b.deferrable) |d| {
                    if (!first) try w.writeByte(',');
                    try w.writeAll(if (d) " DEFERRABLE" else " NOT DEFERRABLE");
                }
            }
        },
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
        .explain => |*ex| {
            try w.writeAll("EXPLAIN");
            if (ex.query_plan) try w.writeAll(" QUERY PLAN");
            if (ex.analyze) try w.writeAll(" ANALYZE");
            if (ex.options.len > 0) {
                try w.writeAll(" (");
                try printCommaList(w, interner, ex.options, ", ", printExplainOption);
                try w.writeByte(')');
            }
            try w.writeByte(' ');
            try printStatement(w, interner, ex.statement);
        },
        .pragma => |*p| {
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
                .paren => |e| {
                    try w.writeByte('(');
                    try writeExpr(w, interner, e, 0);
                    try w.writeByte(')');
                },
            }
        },
        .vacuum => |*v| {
            try w.writeAll("VACUUM");
            if (v.schema) |schema| {
                try w.writeByte(' ');
                try printName(w, interner, schema);
            }
            if (v.into) |into| {
                try w.writeAll(" INTO ");
                try printStringLiteral(w, into);
            }
        },
        .analyze => |*a| {
            try w.writeAll("ANALYZE");
            if (a.name) |name| {
                try w.writeByte(' ');
                try printQualifiedName(w, interner, name);
            }
        },
        .reindex => |*r| {
            try w.writeAll("REINDEX");
            if (r.name) |name| {
                try w.writeByte(' ');
                try printQualifiedName(w, interner, name);
            }
        },
        .attach => |*a| {
            try w.writeAll("ATTACH ");
            try writeExpr(w, interner, a.expr, 0);
            try w.writeAll(" AS ");
            try printName(w, interner, a.name);
            if (a.key) |key| {
                try w.writeAll(" KEY ");
                try writeExpr(w, interner, key, 0);
            }
        },
        .detach => |name| {
            try w.writeAll("DETACH ");
            try printName(w, interner, name);
        },
    }
}

pub fn printTriggerEvent(w: *Writer, interner: *const Interner, event: *const ast.CreateTrigger.Event) Writer.Error!void {
    switch (event.*) {
        .insert => try w.writeAll("INSERT"),
        .delete => try w.writeAll("DELETE"),
        .update => |cols| {
            try w.writeAll("UPDATE");
            if (cols.len > 0) {
                try w.writeAll(" OF ");
                try printCommaList(w, interner, cols, ", ", printName);
            }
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
            if (dc.behavior) |behavior| {
                try w.writeAll(switch (behavior) {
                    .cascade => " CASCADE",
                    .restrict => " RESTRICT",
                });
            }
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
                    if (st.using) |using| {
                        try w.writeAll(" USING ");
                        try writeExpr(w, interner, using, 0);
                    }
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
            if (dc.behavior) |behavior| {
                try w.writeAll(switch (behavior) {
                    .cascade => " CASCADE",
                    .restrict => " RESTRICT",
                });
            }
        },
    }
}
