//! Statement printing: DML, DDL, transactions, and
//! utility statements.

const std = @import("std");
const ast = @import("ast");
const interner_mod = @import("interner");
const mem = @import("mem");
const printer_core = @import("printer.zig");
const Ctx = printer_core.Ctx;
const expr_mod = @import("expr.zig");
const query_mod = @import("query.zig");
const mysql_mod = @import("mysql.zig");

const Writer = std.Io.Writer;
const Interner = interner_mod.Interner;
const Expr = ast.Expr;

const printName = printer_core.printName;
const printNameQuoted = printer_core.printNameQuoted;
const printQualifiedName = printer_core.printQualifiedName;
const printCommaList = printer_core.printCommaList;
const printTypeName = printer_core.printTypeName;
const printArgTypeName = printer_core.printArgTypeName;
const enumText = printer_core.enumText;
const Joiner = printer_core.Joiner;
const printParenList = printer_core.printParenList;
const printOptParenList = printer_core.printOptParenList;
const printOptKeywordExpr = printer_core.printOptKeywordExpr;
const printOptKeywordList = printer_core.printOptKeywordList;
const printOptKeywordName = printer_core.printOptKeywordName;
const printOptKeywordCollation = printer_core.printOptKeywordCollation;
const printCollationName = printer_core.printCollationName;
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

/// True when the printed form of `e` starts with a
/// parenthesized subquery: the leftmost operand
/// through binary and postfix forms.
fn startsWithSubquery(e: *const ast.Expr) bool {
    var cur = e;
    while (true) {
        switch (cur.kind) {
            .subquery => return true,
            .binary => |b| cur = b.left,
            .is_distinct_from => |d| cur = d.left,
            .quantified => |q| cur = q.left,
            .overlaps => |o| cur = o.left,
            .is_null => |n| cur = n.expr,
            .is_truth => |n| cur = n.expr,
            .between => |b| cur = b.expr,
            .in_ => |n| cur = n.expr,
            .like => |l| cur = l.expr,
            .cast => |c| cur = c.expr,
            .collate => |c| cur = c.expr,
            .at_time_zone => |a| cur = a.expr,
            .is_json => |n| cur = n.expr,
            .subscript => |sub| cur = sub.base,
            .field => |fld| cur = fld.base,
            else => return false,
        }
    }
}

pub fn printAssignment(w: *Writer, ctx: Ctx, a: *const ast.Assignment) Writer.Error!void {
    if (a.columns.len == 1) {
        try printInsertTarget(w, ctx, &a.columns.constItems()[0]);
    } else {
        try w.writeByte('(');
        try printCommaList(w, ctx, a.columns, ", ", printInsertTarget);
        try w.writeByte(')');
    }
    try w.writeAll(" = ");
    switch (a.value) {
        .expr => |e| {
            // An expression value whose printed form
            // starts with a parenthesized subquery
            // prints wrapped in parentheses: the
            // bare form re-parses as the assignment
            // query value, leaving any operator tail
            // dangling.
            if (startsWithSubquery(e)) {
                try w.writeByte('(');
                try writeExpr(w, ctx, e, 0);
                try w.writeByte(')');
            } else {
                try writeExpr(w, ctx, e, 0);
            }
        },
        .query => |q| try printParenQuery(w, ctx, q),
        .default => try w.writeAll("DEFAULT"),
    }
}

pub fn printAssignments(w: *Writer, ctx: Ctx, assignments: []const ast.Assignment) Writer.Error!void {
    try printCommaList(w, ctx, assignments, ", ", printAssignment);
}

pub fn printMysqlOption(w: *Writer, ctx: Ctx, option: ast.MysqlOption) Writer.Error!void {
    const option_text = ctx.interner.str(option.name.id);
    // Option names are vocabulary, not identifiers:
    // print them bare even when a word is reserved
    // in identifier position (LOCK, COMMENT).
    try w.writeAll(option_text);
    const sep = if (option.no_equals or
        std.mem.indexOfScalar(u8, option_text, ' ') != null) " " else " = ";
    const row_value = option.value == .expr and option.value.expr.kind == .row;
    if (option.paren_value and !row_value) try w.writeAll(" (") else if (option.value != .none and !row_value) try w.writeAll(sep) else if (row_value) try w.writeByte(' ');
    switch (option.value) {
        .none => {},
        .name => |name| try printName(w, ctx, name),
        .string => |value| try printStringLiteral(w, ctx, value),
        .number => |value| try w.writeAll(value),
        .expr => |e| try writeExpr(w, ctx, e, 0),
    }
    if (option.paren_value and !row_value) try w.writeByte(')');
}

pub fn printMysqlOptions(w: *Writer, ctx: Ctx, options: []const ast.MysqlOption) Writer.Error!void {
    for (options) |option| {
        try w.writeByte(' ');
        try printMysqlOption(w, ctx, option);
    }
}

pub fn printIndexDef(w: *Writer, ctx: Ctx, def: *const ast.IndexDef) Writer.Error!void {
    try w.writeAll(enumText(@TypeOf(def.kind), def.kind, .{ .index = "INDEX", .unique = "UNIQUE INDEX", .fulltext = "FULLTEXT INDEX", .spatial = "SPATIAL INDEX" }));
    if (def.name) |name| {
        try w.writeByte(' ');
        try printName(w, ctx, name);
    }
    if (def.index_type) |name| {
        try w.writeAll(" USING ");
        try printName(w, ctx, name);
    }
    try printParenList(w, ctx, " (", def.columns, printIndexedColumn);
    try printMysqlOptions(w, ctx, def.options);
}

pub fn printIndexedColumn(w: *Writer, ctx: Ctx, col: *const ast.IndexedColumn) Writer.Error!void {
    switch (col.kind) {
        .column => |name| try printName(w, ctx, name),
        .expr => |e| try printParenExpr(w, ctx, e),
    }
    if (col.prefix_len) |n| try w.print("({d})", .{n});
    try printOptKeywordCollation(w, ctx, " COLLATE ", col.collate);
    try printOptKeywordQualifiedName(w, ctx, " ", col.opclass);
    if (col.opclass_params_present) {
        try printParenList(w, ctx, " (", col.opclass_params, printStorageParam);
    }
    try printOrderNulls(w, col.order, col.nulls);
}

pub fn printFkAction(w: *Writer, ctx: Ctx, action: ast.ForeignKey.Action) Writer.Error!void {
    try w.writeAll(enumText(ast.ForeignKey.Action.Kind, action.kind, .{
        .cascade = "CASCADE",
        .restrict = "RESTRICT",
        .set_null = "SET NULL",
        .set_default = "SET DEFAULT",
        .no_action = "NO ACTION",
    }));
    try printOptParenList(w, ctx, " (", action.columns, printName);
}

pub fn printForeignKey(w: *Writer, ctx: Ctx, fk: *const ast.ForeignKey) Writer.Error!void {
    try printQualifiedName(w, ctx, fk.table);
    try printOptParenList(w, ctx, " (", fk.columns, printName);
    if (fk.on_delete) |action| {
        try w.writeAll(" ON DELETE ");
        try printFkAction(w, ctx, action);
    }
    if (fk.on_update) |action| {
        try w.writeAll(" ON UPDATE ");
        try printFkAction(w, ctx, action);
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

/// Print NULLS [NOT] DISTINCT when written.
pub fn printNullsDistinct(w: *Writer, value: ?bool) Writer.Error!void {
    if (value) |not_distinct| {
        try w.writeAll(if (not_distinct)
            " NULLS NOT DISTINCT"
        else
            " NULLS DISTINCT");
    }
}

/// Print the INCLUDE / WITH / USING INDEX
/// TABLESPACE tail of an index constraint.
pub fn printConstraintIndexTail(
    w: *Writer,
    ctx: Ctx,
    include: anytype,
    storage_params: anytype,
    storage_present: bool,
    tablespace: ?ast.Name,
) Writer.Error!void {
    try printOptParenList(w, ctx, " INCLUDE (", include, printName);
    if (storage_present) {
        try printParenList(w, ctx, " WITH (", storage_params, printStorageParam);
    }
    try printOptKeywordName(w, ctx, " USING INDEX TABLESPACE ", tablespace);
}

/// Print the WITH / USING INDEX TABLESPACE tail
/// of a column PRIMARY KEY or UNIQUE constraint.
fn printColumnIndexTail(
    w: *Writer,
    ctx: Ctx,
    storage_params: anytype,
    storage_present: bool,
    tablespace: ?ast.Name,
) Writer.Error!void {
    var no_include: mem.SmallVector(ast.Name, 2) = .{};
    try printConstraintIndexTail(
        w,
        ctx,
        no_include,
        storage_params,
        storage_present,
        tablespace,
    );
    _ = &no_include;
}

pub fn printColumnConstraint(w: *Writer, ctx: Ctx, c: *const ast.ColumnConstraint, is_first: bool) Writer.Error!void {
    if (c.name) |name| {
        try w.writeAll("CONSTRAINT ");
        try printName(w, ctx, name);
        if (c.kind != .empty) try w.writeByte(' ');
    }
    switch (c.kind) {
        .primary_key => |pk| {
            try w.writeAll("PRIMARY KEY");
            if (pk.order) |order| {
                try w.writeAll(enumText(@TypeOf(order), order, .{ .asc = " ASC", .desc = " DESC" }));
            }
            try printOptOnConflict(w, pk.conflict);
            if (pk.autoincrement) try w.writeAll(" AUTOINCREMENT");
            try printColumnIndexTail(w, ctx, pk.storage_params, pk.storage_present, pk.tablespace);
        },
        .not_null => |nn| {
            try w.writeAll("NOT NULL");
            if (nn.no_inherit) try w.writeAll(" NO INHERIT");
            try printOptOnConflict(w, nn.conflict);
        },
        .null_ => try w.writeAll("NULL"),
        .unique => |uq| {
            try w.writeAll("UNIQUE");
            try printNullsDistinct(w, uq.nulls_not_distinct);
            try printOptOnConflict(w, uq.conflict);
            try printColumnIndexTail(w, ctx, uq.storage_params, uq.storage_present, uq.tablespace);
        },
        .check => |chk| {
            try printKeywordParenExpr(w, ctx, "CHECK (", chk.expr);
            if (chk.no_inherit) try w.writeAll(" NO INHERIT");
            try printEnforced(w, chk.enforced);
        },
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
                try writeExpr(w, ctx, e, 0);
            } else {
                try w.writeByte('(');
                try writeExpr(w, ctx, e, 0);
                try w.writeByte(')');
            }
        },
        .references => |*fk| {
            try w.writeAll("REFERENCES ");
            try printForeignKey(w, ctx, fk);
        },
        .empty => {},
        .collate => |name| try printOptKeywordCollation(w, ctx, "COLLATE ", name),
        .generated => |g| {
            // The GENERATED form re-parses only as the
            // first, unnamed constraint; elsewhere the
            // AS short form is required.
            const long_form = c.name == null and is_first;
            switch (g) {
                .stored => |e| {
                    try printKeywordParenExpr(w, ctx, if (long_form) "GENERATED ALWAYS AS (" else "AS (", e);
                    try w.writeAll(" STORED");
                },
                .virtual => |e| {
                    try printKeywordParenExpr(w, ctx, if (long_form) "GENERATED ALWAYS AS (" else "AS (", e);
                    try w.writeAll(" VIRTUAL");
                },
                .identity_always => |*opts| {
                    try w.writeAll("GENERATED ALWAYS AS IDENTITY");
                    if (opts.*) |*o| try printSequenceOptions(w, ctx, o);
                },
                .identity_by_default => |*opts| {
                    try w.writeAll("GENERATED BY DEFAULT AS IDENTITY");
                    if (opts.*) |*o| try printSequenceOptions(w, ctx, o);
                },
            }
        },
        .auto_increment => try w.writeAll("AUTO_INCREMENT"),
        .comment => |value| {
            try w.writeAll("COMMENT ");
            try printStringLiteral(w, ctx, value);
        },
        .character_set => |name| {
            try w.writeAll("CHARACTER SET ");
            try printName(w, ctx, name);
        },
        .on_update => |e| {
            try w.writeAll("ON UPDATE ");
            try writeExpr(w, ctx, e, 0);
        },
        .visibility => |visible| try w.writeAll(if (visible) "VISIBLE" else "INVISIBLE"),
        .srid => |n| try w.print("SRID {d}", .{n}),
        .key => |name| {
            try w.writeAll("KEY");
            if (name) |n| {
                try w.writeByte(' ');
                try printName(w, ctx, n);
            }
        },
        .unique_key => |name| {
            try w.writeAll("UNIQUE KEY");
            if (name) |n| {
                try w.writeByte(' ');
                try printName(w, ctx, n);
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

/// Print sequence options in canonical order. With
/// `set_prefix`, each option carries its SET keyword
/// (the ALTER COLUMN identity SET clause); RESTART
/// never takes SET. Without it, the options print
/// parenthesized (the IDENTITY clause form).
pub fn printSequenceOptions(w: *Writer, ctx: Ctx, opts: *const ast.SequenceOptions) Writer.Error!void {
    try w.writeAll(" (");
    try printSequenceOptionList(w, ctx, opts, false);
    try w.writeByte(')');
}

pub fn printSequenceOptionList(w: *Writer, ctx: Ctx, opts: *const ast.SequenceOptions, set_prefix: bool) Writer.Error!void {
    var joiner: Joiner = .{ .sep = " " };
    const prefix = if (set_prefix) "SET " else "";
    if (opts.increment) |v| {
        try joiner.next(w);
        try w.print("{s}INCREMENT BY {d}", .{ prefix, v });
    }
    if (opts.min_value) |maybe| {
        try joiner.next(w);
        if (maybe) |v| {
            try w.print("{s}MINVALUE {d}", .{ prefix, v });
        } else {
            try w.print("{s}NO MINVALUE", .{prefix});
        }
    }
    if (opts.max_value) |maybe| {
        try joiner.next(w);
        if (maybe) |v| {
            try w.print("{s}MAXVALUE {d}", .{ prefix, v });
        } else {
            try w.print("{s}NO MAXVALUE", .{prefix});
        }
    }
    if (opts.start) |v| {
        try joiner.next(w);
        try w.print("{s}START WITH {d}", .{ prefix, v });
    }
    if (opts.cache) |v| {
        try joiner.next(w);
        try w.print("{s}CACHE {d}", .{ prefix, v });
    }
    if (opts.cycle) |cycle| {
        try joiner.next(w);
        try w.print("{s}{s}", .{ prefix, if (cycle) "CYCLE" else "NO CYCLE" });
    }
    if (opts.owned_by) |owned| {
        try joiner.next(w);
        try w.print("{s}OWNED BY ", .{prefix});
        switch (owned) {
            .none => try w.writeAll("NONE"),
            .column => |qn| try printQualifiedName(w, ctx, qn),
        }
    }
    if (opts.sequence_name) |qn| {
        try joiner.next(w);
        try w.print("{s}SEQUENCE NAME ", .{prefix});
        try printQualifiedName(w, ctx, qn);
    }
    if (opts.restart) |maybe| {
        try joiner.next(w);
        if (maybe) |v| {
            try w.print("RESTART WITH {d}", .{v});
        } else {
            try w.writeAll("RESTART");
        }
    }
}

pub fn printColumnDef(w: *Writer, ctx: Ctx, def: *const ast.ColumnDef) Writer.Error!void {
    try printName(w, ctx, def.name);
    if (def.type_name) |*ty| {
        try w.writeByte(' ');
        try printTypeName(w, ctx, ty);
    }
    if (def.foreign_options_present) {
        try printParenList(w, ctx, " OPTIONS (", def.foreign_options, printFdwOption);
    }
    for (def.constraints.constItems(), 0..) |*c, i| {
        try w.writeByte(' ');
        try printColumnConstraint(w, ctx, c, i == 0);
    }
}

pub fn printTableConstraint(w: *Writer, ctx: Ctx, c: *const ast.TableConstraint) Writer.Error!void {
    if (c.name) |name| {
        try w.writeAll("CONSTRAINT ");
        try printName(w, ctx, name);
        if (c.kind != .empty) try w.writeByte(' ');
    }
    switch (c.kind) {
        .primary_key => |*key| {
            try w.writeAll("PRIMARY KEY");
            if (key.using_index) |idx| {
                try w.writeAll(" USING INDEX ");
                try printQualifiedName(w, ctx, idx);
            } else {
                try printParenList(w, ctx, " (", key.columns, printIndexedColumn);
                try printConstraintIndexTail(
                    w,
                    ctx,
                    key.include,
                    key.storage_params,
                    key.storage_present,
                    key.tablespace,
                );
            }
            try printOptOnConflict(w, key.conflict);
        },
        .unique => |*key| {
            try w.writeAll("UNIQUE");
            try printNullsDistinct(w, key.nulls_not_distinct);
            if (key.using_index) |idx| {
                try w.writeAll(" USING INDEX ");
                try printQualifiedName(w, ctx, idx);
            } else {
                try printParenList(w, ctx, " (", key.columns, printIndexedColumn);
                try printConstraintIndexTail(
                    w,
                    ctx,
                    key.include,
                    key.storage_params,
                    key.storage_present,
                    key.tablespace,
                );
            }
            try printOptOnConflict(w, key.conflict);
        },
        .check => |*check| {
            try printKeywordParenExpr(w, ctx, "CHECK (", check.expr);
            try printOptOnConflict(w, check.conflict);
        },
        .foreign_key => |*fkc| {
            try printParenList(w, ctx, "FOREIGN KEY (", fkc.columns, printName);
            try w.writeAll(" REFERENCES ");
            try printForeignKey(w, ctx, &fkc.fk);
        },
        .exclude => |*ex| {
            try w.writeAll("EXCLUDE");
            try printOptKeywordName(w, ctx, " USING ", ex.method);
            try printParenList(w, ctx, " (", ex.elements, printExcludeElement);
            try printConstraintIndexTail(
                w,
                ctx,
                ex.include,
                ex.storage_params,
                ex.storage_present,
                ex.tablespace,
            );
            if (ex.where) |where| {
                try printKeywordParenExpr(w, ctx, " WHERE (", where);
            }
        },
        .not_null => |name| {
            try w.writeAll("NOT NULL ");
            try printName(w, ctx, name);
        },
        .index => |def| try printIndexDef(w, ctx, def),
        .empty => {},
    }
    if (c.deferrable) |d| {
        if (d.not_deferrable) try w.writeAll(" NOT");
        try w.writeAll(" DEFERRABLE");
        if (d.initially) |deferred| {
            try w.writeAll(if (deferred)
                " INITIALLY DEFERRED"
            else
                " INITIALLY IMMEDIATE");
        }
    }
    if (c.not_valid) try w.writeAll(" NOT VALID");
    if (c.no_inherit) try w.writeAll(" NO INHERIT");
    try printEnforced(w, c.enforced);
}

/// Print an ENFORCED or NOT ENFORCED
/// constraint attribute when written.
fn printEnforced(w: *Writer, enforced: ?bool) Writer.Error!void {
    if (enforced) |value| {
        try w.writeAll(if (value) " ENFORCED" else " NOT ENFORCED");
    }
}

/// Print one EXCLUDE element.
pub fn printExcludeElement(
    w: *Writer,
    ctx: Ctx,
    element: *const ast.TableConstraint.Exclude.Element,
) Writer.Error!void {
    try printIndexedColumn(w, ctx, &element.column);
    try w.writeAll(" WITH ");
    try printOperatorName(w, ctx, element.op);
}

/// Print one statement (without a trailing semicolon).
pub fn printStatement(w: *Writer, ctx: Ctx, stmt: *const ast.Statement) Writer.Error!void {
    switch (stmt.kind) {
        .query => |q| try printQuery(w, ctx, q),
        .insert => |ins| try printInsert(w, ctx, ins),
        .update => |upd| try printUpdate(w, ctx, upd),
        .delete => |del| try printDelete(w, ctx, del),
        .merge => |m| try printMerge(w, ctx, m),
        .create_table => |ct| try printCreateTable(w, ctx, ct),
        .create_index => |*ci| try printCreateIndex(w, ctx, ci),
        .create_view => |*cv| try printCreateView(w, ctx, cv),
        .create_virtual_table => |*vt| try printCreateVirtualTable(w, ctx, vt),
        .create_trigger => |*ct| try printCreateTrigger(w, ctx, ct),
        .create_function => |cf| try printCreateFunction(w, ctx, cf),
        .create_type => |ct| try printCreateType(w, ctx, ct),
        .create_domain => |cd| try printCreateDomain(w, ctx, cd),
        .create_schema => |cs| try printCreateSchema(w, ctx, cs),
        .create_sequence => |cs| try printCreateSequence(w, ctx, cs),
        .create_extension => |ce| try printCreateExtension(w, ctx, ce),
        .create_operator_class => |oc| try printCreateOperatorClass(w, ctx, oc),
        .create_operator_family => |of| try printCreateOperatorFamily(w, ctx, of),
        .drop => |*d| try printDrop(w, ctx, d),
        .alter_table => |*at| try printAlterTable(w, ctx, at),
        .alter_index => |ai| try printAlterIndex(w, ctx, ai),
        .alter_sequence => |as| try printAlterSequence(w, ctx, as),
        .alter_type => |at| try printAlterType(w, ctx, at),
        .alter_domain => |ad| try printAlterDomain(w, ctx, ad),
        .alter_function => |af| try printAlterFunction(w, ctx, af),
        .begin => |*b| try printBegin(w, ctx, b),
        .commit => |*c| {
            try w.writeAll("COMMIT");
            if (c.name) |name| {
                try w.writeAll(" TRANSACTION ");
                try printName(w, ctx, name);
            }
            if (c.chain) try w.writeAll(" AND CHAIN");
            if (c.release) |release| {
                try w.writeAll(if (release) " RELEASE" else " NO RELEASE");
            }
        },
        .rollback => |*r| {
            try w.writeAll("ROLLBACK");
            if (r.name) |name| {
                try w.writeAll(" TRANSACTION ");
                try printName(w, ctx, name);
            }
            if (r.to_savepoint) |name| {
                try w.writeAll(" TO SAVEPOINT ");
                try printName(w, ctx, name);
            }
            if (r.chain) try w.writeAll(" AND CHAIN");
            if (r.release) |release| {
                try w.writeAll(if (release) " RELEASE" else " NO RELEASE");
            }
        },
        .savepoint => |name| {
            try w.writeAll("SAVEPOINT ");
            try printName(w, ctx, name);
        },
        .release => |name| {
            try w.writeAll(if (ctx.mode == .mysql)
                "RELEASE SAVEPOINT "
            else
                "RELEASE ");
            try printName(w, ctx, name);
        },
        .explain => |*ex| try printExplain(w, ctx, ex),
        .pragma => |*p| try printPragma(w, ctx, p),
        .vacuum => |*v| try printVacuum(w, ctx, v),
        .analyze => |*a| {
            try w.writeAll("ANALYZE");
            if (a.options.len != 0) {
                try w.writeByte(' ');
                try printOptionList(w, ctx, a.options.constItems());
            }
            if (a.tables.len != 0) {
                try w.writeByte(' ');
                try printMaintenanceTables(w, ctx, a.tables.constItems());
            }
            try printOptKeywordQualifiedName(w, ctx, " ", a.name);
        },
        .reindex => |*r| try printReindex(w, ctx, r),
        .attach => |*a| try printAttach(w, ctx, a),
        .detach => |e| {
            try w.writeAll("DETACH ");
            try writeExpr(w, ctx, e, 0);
        },
        .set_stmt => |set_stmt| try printSet(w, ctx, set_stmt),
        .show_stmt => |show_stmt| try printShow(w, ctx, show_stmt),
        .reset_stmt => |reset_stmt| try printReset(w, ctx, reset_stmt),
        .truncate => |truncate| try printTruncate(w, ctx, truncate),
        .prepare => |prepare| try printPrepare(w, ctx, prepare),
        .execute_stmt => |execute_stmt| try printExecute(w, ctx, execute_stmt),
        .deallocate => |deallocate| try printDeallocate(w, ctx, deallocate),
        .grant => |grant| try printGrant(w, ctx, grant),
        .comment => |comment| try printComment(w, ctx, comment),
        .create_rule => |create_rule| try printCreateRule(w, ctx, create_rule),
        .alter_rule => |alter_rule| try printAlterRule(w, ctx, alter_rule),
        .create_policy => |create_policy| try printCreatePolicy(w, ctx, create_policy),
        .alter_policy => |alter_policy| try printAlterPolicy(w, ctx, alter_policy),
        .create_role => |create_role| try printCreateRole(w, ctx, create_role),
        .alter_role => |alter_role| try printAlterRole(w, ctx, alter_role),
        .create_materialized_view => |v| try printCreateMaterializedView(w, ctx, v),
        .alter_materialized_view => |v| try printAlterMaterializedView(w, ctx, v),
        .refresh_materialized_view => |v| try printRefreshMaterializedView(w, ctx, v),
        .create_cast => |v| try printCreateCast(w, ctx, v),
        .create_operator => |v| try printCreateOperator(w, ctx, v),
        .alter_operator => |v| try printAlterOperator(w, ctx, v),
        .create_aggregate => |v| try printCreateAggregate(w, ctx, v),
        .alter_aggregate => |v| try printAlterAggregate(w, ctx, v),
        .create_publication => |v| try printCreatePublication(w, ctx, v),
        .alter_publication => |v| try printAlterPublication(w, ctx, v),
        .create_subscription => |v| try printCreateSubscription(w, ctx, v),
        .alter_subscription => |v| try printAlterSubscription(w, ctx, v),
        .create_foreign_data_wrapper => |v| try printCreateForeignDataWrapper(w, ctx, v),
        .alter_foreign_data_wrapper => |v| try printAlterForeignDataWrapper(w, ctx, v),
        .create_server => |v| try printCreateServer(w, ctx, v),
        .alter_server => |v| try printAlterServer(w, ctx, v),
        .create_user_mapping => |v| try printCreateUserMapping(w, ctx, v),
        .alter_user_mapping => |v| try printAlterUserMapping(w, ctx, v),
        .drop_user_mapping => |v| try printDropUserMapping(w, ctx, v),
        .create_foreign_table => |v| try printCreateForeignTable(w, ctx, v),
        .alter_foreign_table => |*v| try printAlterTableForm(w, ctx, v, true),
        .create_access_method => |v| try printCreateAccessMethod(w, ctx, v),
        .create_language => |v| try printCreateLanguage(w, ctx, v),
        .alter_language => |v| try printAlterLanguage(w, ctx, v),
        .create_tablespace => |v| try printCreateTablespace(w, ctx, v),
        .alter_tablespace => |v| try printAlterTablespace(w, ctx, v),
        .create_collation => |v| try printCreateCollation(w, ctx, v),
        .alter_collation => |v| try printAlterCollation(w, ctx, v),
        .create_conversion => |v| try printCreateConversion(w, ctx, v),
        .alter_conversion => |v| try printAlterConversion(w, ctx, v),
        .create_database => |v| try printCreateDatabase(w, ctx, v),
        .alter_database => |v| try printAlterDatabase(w, ctx, v),
        .alter_system => |v| try printAlterSystem(w, ctx, v),
        .create_event_trigger => |v| try printCreateEventTrigger(w, ctx, v),
        .alter_event_trigger => |v| try printAlterEventTrigger(w, ctx, v),
        .create_statistics => |v| try printCreateStatistics(w, ctx, v),
        .alter_statistics => |v| try printAlterStatistics(w, ctx, v),
        .alter_extension => |v| try printAlterExtension(w, ctx, v),
        .alter_operator_class => |v| try printAlterOperatorClass(w, ctx, v),
        .alter_schema => |v| try printAlterSchema(w, ctx, v),
        .create_text_search => |v| try printCreateTextSearch(w, ctx, v),
        .alter_text_search => |v| try printAlterTextSearch(w, ctx, v),
        .create_transform => |v| try printCreateTransform(w, ctx, v),
        .alter_trigger => |v| try printAlterTrigger(w, ctx, v),
        .alter_view => |v| try printAlterView(w, ctx, v),
        .alter_large_object => |v| try printAlterLargeObject(w, ctx, v),
        .alter_default_privileges => |v| try printAlterDefaultPrivileges(w, ctx, v),
        .utility => |v| try printUtility(w, ctx, v),
        .mysql_utility => |v| try mysql_mod.printMysqlUtility(w, ctx, v),
    }
}

/// Print one INSERT target with its indirection
/// path.
pub fn printInsertTarget(w: *Writer, ctx: Ctx, target: *const ast.InsertTarget) Writer.Error!void {
    try printName(w, ctx, target.name);
    for (target.path) |step| {
        switch (step) {
            .field => |field| {
                try w.writeByte('.');
                try printName(w, ctx, field);
            },
            .star => try w.writeAll(".*"),
            .subscript => |sub| {
                try w.writeByte('[');
                if (sub.lower) |lower| try writeExpr(w, ctx, lower, 0);
                if (sub.slice) {
                    try w.writeByte(':');
                    if (sub.upper) |upper| try writeExpr(w, ctx, upper, 0);
                }
                try w.writeByte(']');
            },
        }
    }
}

pub fn printInsert(w: *Writer, ctx: Ctx, ins: *const ast.Insert) Writer.Error!void {
    try printOptWith(w, ctx, ins.with);
    try w.writeAll(if (ins.replace) "REPLACE" else "INSERT");
    try w.writeAll(enumText(@TypeOf(ins.priority), ins.priority, .{ .none = "", .low = " LOW_PRIORITY", .high = " HIGH_PRIORITY", .delayed = " DELAYED" }));
    if (ins.ignore) try w.writeAll(" IGNORE");
    try printOptOrConflict(w, ins.or_conflict);
    try w.writeAll(" INTO ");
    try printQualifiedName(w, ctx, ins.table);
    try printOptKeywordName(w, ctx, " AS ", ins.alias);
    try printOptParenList(w, ctx, " (", ins.columns, printInsertTarget);
    try printOverriding(w, ins.overriding_system);
    try w.writeByte(' ');
    switch (ins.source) {
        .values => |rows| try printValues(w, ctx, rows),
        .query => |q| try printQuery(w, ctx, q),
        .default_values => try w.writeAll("DEFAULT VALUES"),
        .set => |set| {
            try w.writeAll("SET ");
            try printAssignments(w, ctx, set.assignments.constItems());
        },
    }
    if (ins.values_alias) |alias| {
        try w.writeAll(" AS ");
        try printName(w, ctx, alias);
    }
    if (ins.on_duplicate) |od| {
        try w.writeAll(" ON DUPLICATE KEY UPDATE ");
        try printAssignments(w, ctx, od.assignments.constItems());
    }
    for (ins.on_conflicts.constItems()) |*oc| {
        try w.writeAll(" ON CONFLICT");
        if (oc.target) |*target| {
            if (target.constraint_name) |name| {
                try printOptKeywordName(w, ctx, " ON CONSTRAINT ", name);
            } else {
                try printOptParenList(w, ctx, " (", target.columns, printIndexedColumn);
            }
            try printOptKeywordExpr(w, ctx, " WHERE ", target.where);
        }
        switch (oc.action) {
            .nothing => try w.writeAll(" DO NOTHING"),
            .update => |*ua| {
                try w.writeAll(" DO UPDATE SET ");
                try printAssignments(w, ctx, ua.assignments.constItems());
                try printOptKeywordExpr(w, ctx, " WHERE ", ua.where);
            },
        }
    }
    try printReturning(w, ctx, ins.returning);
}

pub fn printUpdate(w: *Writer, ctx: Ctx, upd: *const ast.Update) Writer.Error!void {
    try printOptWith(w, ctx, upd.with);
    try w.writeAll("UPDATE");
    if (upd.low_priority) try w.writeAll(" LOW_PRIORITY");
    if (upd.ignore) try w.writeAll(" IGNORE");
    try printOptOrConflict(w, upd.or_conflict);
    try w.writeByte(' ');
    if (upd.table_expr) |expr| try printTableExpr(w, ctx, expr) else try printTableRef(w, ctx, &upd.table);
    for (upd.extra_tables.constItems()) |*t| {
        try w.writeAll(", ");
        try printTableExpr(w, ctx, t);
    }
    try w.writeAll(" SET ");
    try printAssignments(w, ctx, upd.assignments.constItems());
    try printOptKeywordList(w, ctx, " FROM ", upd.from, printTableExpr);
    if (upd.current_of) |cursor| {
        try w.writeAll(" WHERE CURRENT OF ");
        try printName(w, ctx, cursor);
    } else {
        try printOptKeywordExpr(w, ctx, " WHERE ", upd.where);
    }
    try printReturning(w, ctx, upd.returning);
    try printOrderLimit(w, ctx, upd.order_by.constItems(), upd.limit);
}

pub fn printDelete(w: *Writer, ctx: Ctx, del: *const ast.Delete) Writer.Error!void {
    try printOptWith(w, ctx, del.with);
    try w.writeAll("DELETE");
    if (del.low_priority) try w.writeAll(" LOW_PRIORITY");
    if (del.quick) try w.writeAll(" QUICK");
    if (del.ignore) try w.writeAll(" IGNORE");
    try w.writeByte(' ');
    if (del.targets.len > 0) {
        for (del.targets.constItems(), 0..) |target, i| {
            if (i > 0) try w.writeAll(", ");
            try printQualifiedName(w, ctx, target);
        }
        try w.writeAll(" FROM ");
    } else try w.writeAll("FROM ");
    if (del.table_expr) |expr| try printTableExpr(w, ctx, expr) else try printTableRef(w, ctx, &del.table);
    for (del.extra_tables.constItems()) |*t| {
        try w.writeAll(", ");
        try printTableExpr(w, ctx, t);
    }
    try printOptKeywordList(w, ctx, " USING ", del.using, printTableExpr);
    if (del.current_of) |cursor| {
        try w.writeAll(" WHERE CURRENT OF ");
        try printName(w, ctx, cursor);
    } else {
        try printOptKeywordExpr(w, ctx, " WHERE ", del.where);
    }
    try printReturning(w, ctx, del.returning);
    try printOrderLimit(w, ctx, del.order_by.constItems(), del.limit);
}

/// Print an OVERRIDING SYSTEM/USER VALUE clause.
pub fn printOverriding(w: *Writer, overriding_system: ?bool) Writer.Error!void {
    if (overriding_system) |system| {
        try w.writeAll(if (system)
            " OVERRIDING SYSTEM VALUE"
        else
            " OVERRIDING USER VALUE");
    }
}

/// Print MERGE.
pub fn printMerge(w: *Writer, ctx: Ctx, merge: *const ast.Merge) Writer.Error!void {
    try printOptWith(w, ctx, merge.with);
    try w.writeAll("MERGE INTO ");
    try printTableRef(w, ctx, &merge.target);
    try w.writeAll(" USING ");
    try printTableExpr(w, ctx, &merge.source);
    try w.writeAll(" ON ");
    try writeExpr(w, ctx, merge.on, 0);
    for (merge.actions.constItems()) |*action| {
        try w.writeAll(" WHEN ");
        try w.writeAll(enumText(ast.Merge.Match, action.match, .{
            .matched = "MATCHED",
            .not_matched = "NOT MATCHED",
            .not_matched_by_source = "NOT MATCHED BY SOURCE",
            .not_matched_by_target = "NOT MATCHED BY TARGET",
        }));
        try printOptKeywordExpr(w, ctx, " AND ", action.condition);
        try w.writeAll(" THEN ");
        switch (action.action) {
            .do_nothing => try w.writeAll("DO NOTHING"),
            .update => |assignments| {
                try w.writeAll("UPDATE SET ");
                try printAssignments(w, ctx, assignments.constItems());
            },
            .delete => try w.writeAll("DELETE"),
            .insert => |*insert| {
                try w.writeAll("INSERT");
                try printOptParenList(w, ctx, " (", insert.columns, printInsertTarget);
                try printOverriding(w, insert.overriding_system);
                if (insert.default_values) {
                    try w.writeAll(" DEFAULT VALUES");
                } else {
                    try printParenList(w, ctx, " VALUES (", insert.values, printExpr);
                }
            },
        }
    }
    try printReturning(w, ctx, merge.returning);
}

/// Print SET.
pub fn printSet(w: *Writer, ctx: Ctx, stmt: *const ast.SetStmt) Writer.Error!void {
    try w.writeAll("SET ");
    switch (stmt.kind) {
        .session_characteristics => |modes| {
            try w.writeAll("SESSION CHARACTERISTICS AS TRANSACTION ");
            try printTransactionModes(w, modes);
            return;
        },
        else => {},
    }
    switch (stmt.scope) {
        .session => {},
        .local => try w.writeAll("LOCAL "),
        .transaction => try w.writeAll("TRANSACTION "),
    }
    switch (stmt.kind) {
        .parameter => |*clause| {
            // A parameter named like a scope or kind
            // starter (session, role, ...) prints
            // quoted, or re-parse reads the starter.
            const first = ctx.interner.str(
                clause.name.parts.constItems()[0].id,
            );
            const starter = for ([_][]const u8{
                "session", "local",       "transaction",
                "role",    "constraints", "schema",
                "names",   "time",
            }) |word| {
                if (std.ascii.eqlIgnoreCase(first, word))
                    break true;
            } else false;
            try printSetClauseBodyMode(w, ctx, clause, starter);
        },
        .role => |role| {
            try w.writeAll("ROLE ");
            if (role) |name| {
                try printName(w, ctx, name);
            } else {
                try w.writeAll("NONE");
            }
        },
        .session_authorization => |role| {
            try w.writeAll("SESSION AUTHORIZATION ");
            if (role) |name| {
                try printName(w, ctx, name);
            } else {
                try w.writeAll("DEFAULT");
            }
        },
        .constraints => |constraints| {
            try w.writeAll("CONSTRAINTS ");
            if (constraints.all) {
                try w.writeAll("ALL");
            } else {
                try printCommaList(w, ctx, constraints.names, ", ", printQualifiedName);
            }
            try w.writeAll(if (constraints.deferred) " DEFERRED" else " IMMEDIATE");
        },
        .transaction => |modes| {
            try w.writeAll("TRANSACTION ");
            try printTransactionModes(w, modes);
        },
        .session_characteristics => unreachable,
        .transaction_snapshot => |snapshot| {
            try w.writeAll("TRANSACTION SNAPSHOT ");
            try printStringLiteral(w, ctx, snapshot);
        },
        .time_zone => |time_zone| {
            try w.writeAll("TIME ZONE ");
            switch (time_zone) {
                .value => |*value| try printSetValue(w, ctx, value),
                .interval => |e| try writeExpr(w, ctx, e, 0),
                .local => try w.writeAll("LOCAL"),
                .default_ => try w.writeAll("DEFAULT"),
            }
        },
        .schema => |name| {
            try w.writeAll("SCHEMA ");
            try printStringLiteral(w, ctx, name);
        },
        .names => |encoding| {
            try w.writeAll("NAMES ");
            if (encoding) |name| {
                try printStringLiteral(w, ctx, name);
            } else {
                try w.writeAll("DEFAULT");
            }
        },
    }
}

/// Print transaction modes in canonical order.
pub fn printTransactionModes(w: *Writer, modes: ast.SetStmt.TransactionModes) Writer.Error!void {
    var joiner: Joiner = .{ .sep = ", " };
    if (modes.isolation) |isolation| {
        try joiner.next(w);
        try w.writeAll(enumText(@TypeOf(isolation), isolation, .{
            .read_uncommitted = "ISOLATION LEVEL READ UNCOMMITTED",
            .read_committed = "ISOLATION LEVEL READ COMMITTED",
            .repeatable_read = "ISOLATION LEVEL REPEATABLE READ",
            .serializable = "ISOLATION LEVEL SERIALIZABLE",
        }));
    }
    if (modes.access) |access| {
        try joiner.next(w);
        try w.writeAll(enumText(@TypeOf(access), access, .{
            .read_only = "READ ONLY",
            .read_write = "READ WRITE",
        }));
    }
    if (modes.deferrable) |deferrable| {
        try joiner.next(w);
        try w.writeAll(if (deferrable) "DEFERRABLE" else "NOT DEFERRABLE");
    }
}

/// Print SHOW.
pub fn printShow(w: *Writer, ctx: Ctx, stmt: *const ast.ShowStmt) Writer.Error!void {
    try w.writeAll("SHOW ");
    switch (stmt.kind) {
        .parameter => |name| try printQualifiedName(w, ctx, name),
        .all => try w.writeAll("ALL"),
        .time_zone => try w.writeAll("TIME ZONE"),
        .transaction_isolation_level => try w.writeAll("TRANSACTION ISOLATION LEVEL"),
        .session_authorization => try w.writeAll("SESSION AUTHORIZATION"),
        .role => try w.writeAll("ROLE"),
    }
}

/// Print RESET.
pub fn printReset(w: *Writer, ctx: Ctx, stmt: *const ast.ResetStmt) Writer.Error!void {
    try w.writeAll("RESET ");
    switch (stmt.kind) {
        .parameter => |name| try printQualifiedName(w, ctx, name),
        .all => try w.writeAll("ALL"),
        .time_zone => try w.writeAll("TIME ZONE"),
        .session_authorization => try w.writeAll("SESSION AUTHORIZATION"),
        .role => try w.writeAll("ROLE"),
    }
}

/// Print TRUNCATE.
pub fn printTruncate(w: *Writer, ctx: Ctx, stmt: *const ast.Truncate) Writer.Error!void {
    try w.writeAll("TRUNCATE TABLE ");
    try printCommaList(w, ctx, stmt.tables, ", ", printTableRef);
    if (stmt.restart_identity) |restart| {
        try w.writeAll(if (restart) " RESTART IDENTITY" else " CONTINUE IDENTITY");
    }
    try printOptBehavior(w, stmt.behavior);
}

/// Print PREPARE.
pub fn printPrepare(w: *Writer, ctx: Ctx, stmt: *const ast.Prepare) Writer.Error!void {
    try w.writeAll("PREPARE ");
    try printName(w, ctx, stmt.name);
    try printOptParenList(w, ctx, " (", stmt.param_types, printTypeName);
    try w.writeAll(" AS ");
    try printStatement(w, ctx, stmt.statement);
}

/// Print EXECUTE.
pub fn printExecute(w: *Writer, ctx: Ctx, stmt: *const ast.ExecuteStmt) Writer.Error!void {
    try w.writeAll("EXECUTE ");
    try printName(w, ctx, stmt.name);
    try printOptParenList(w, ctx, " (", stmt.args, printExpr);
}

/// Print DEALLOCATE.
pub fn printDeallocate(w: *Writer, ctx: Ctx, stmt: *const ast.Deallocate) Writer.Error!void {
    try w.writeAll("DEALLOCATE ");
    if (stmt.prepare_word) try w.writeAll("PREPARE ");
    if (stmt.name) |name| {
        try printName(w, ctx, name);
    } else {
        try w.writeAll("ALL");
    }
}

/// Print GRANT and REVOKE.
pub fn printGrant(w: *Writer, ctx: Ctx, stmt: *const ast.Grant) Writer.Error!void {
    try w.writeAll(if (stmt.revoke) "REVOKE " else "GRANT ");
    if (stmt.option_for) |kind| {
        try w.writeAll(switch (kind) {
            .grant => "GRANT OPTION FOR ",
            .admin => "ADMIN OPTION FOR ",
            .inherit => "INHERIT OPTION FOR ",
            .set => "SET OPTION FOR ",
        });
    }
    switch (stmt.kind) {
        .roles => |roles| try printCommaList(w, ctx, roles, ", ", printName),
        .privileges => |privileges| {
            if (privileges.all) |columns| {
                try w.writeAll("ALL");
                if (privileges.privileges_word) try w.writeAll(" PRIVILEGES");
                try printOptParenList(w, ctx, " (", columns, printName);
            } else {
                try printCommaList(w, ctx, privileges.list, ", ", printPrivilege);
            }
            try w.writeAll(" ON ");
            try printGrantTarget(w, ctx, privileges.target);
        },
    }
    try w.writeAll(if (stmt.revoke) " FROM " else " TO ");
    try printCommaList(w, ctx, stmt.grantees, ", ", printGrantee);
    if (stmt.with_option) {
        try w.writeAll(" WITH GRANT OPTION");
    }
    if (stmt.role_options.len > 0) {
        try w.writeAll(" WITH ");
        for (stmt.role_options.constItems(), 0..) |option, i| {
            if (i > 0) try w.writeAll(", ");
            try w.writeAll(switch (option.kind) {
                .admin => "ADMIN",
                .inherit => "INHERIT",
                .set => "SET",
            });
            try w.writeAll(if (option.value) |value|
                if (value) " TRUE" else " FALSE"
            else
                " OPTION");
        }
    }
    if (stmt.granted_by) |granted_by| {
        try w.writeAll(" GRANTED BY ");
        try printGrantee(w, ctx, &granted_by);
    }
    try printOptBehavior(w, stmt.behavior);
}

fn printPrivilege(w: *Writer, ctx: Ctx, privilege: *const ast.Grant.Privilege) Writer.Error!void {
    try printName(w, ctx, privilege.name);
    try printOptParenList(w, ctx, " (", privilege.columns, printName);
}

fn printGrantee(w: *Writer, ctx: Ctx, grantee: *const ast.Grant.Grantee) Writer.Error!void {
    if (grantee.group) try w.writeAll("GROUP ");
    switch (grantee.kind) {
        .role => |name| try printName(w, ctx, name),
        .public => try w.writeAll("PUBLIC"),
        .current_role => try w.writeAll("CURRENT_ROLE"),
        .current_user => try w.writeAll("CURRENT_USER"),
        .session_user => try w.writeAll("SESSION_USER"),
    }
}

fn printGrantTarget(w: *Writer, ctx: Ctx, target: ast.Grant.Target) Writer.Error!void {
    switch (target) {
        .table => |names| {
            try w.writeAll("TABLE ");
            try printCommaList(w, ctx, names, ", ", printQualifiedName);
        },
        .sequence => |names| {
            try w.writeAll("SEQUENCE ");
            try printCommaList(w, ctx, names, ", ", printQualifiedName);
        },
        .database => |names| {
            try w.writeAll("DATABASE ");
            try printCommaList(w, ctx, names, ", ", printName);
        },
        .domain => |names| {
            try w.writeAll("DOMAIN ");
            try printCommaList(w, ctx, names, ", ", printQualifiedName);
        },
        .foreign_data_wrapper => |names| {
            try w.writeAll("FOREIGN DATA WRAPPER ");
            try printCommaList(w, ctx, names, ", ", printName);
        },
        .foreign_server => |names| {
            try w.writeAll("FOREIGN SERVER ");
            try printCommaList(w, ctx, names, ", ", printName);
        },
        .function => |sigs| {
            try w.writeAll("FUNCTION ");
            try printCommaList(w, ctx, sigs, ", ", printGrantFunctionSignature);
        },
        .procedure => |sigs| {
            try w.writeAll("PROCEDURE ");
            try printCommaList(w, ctx, sigs, ", ", printGrantFunctionSignature);
        },
        .routine => |sigs| {
            try w.writeAll("ROUTINE ");
            try printCommaList(w, ctx, sigs, ", ", printGrantFunctionSignature);
        },
        .language => |names| {
            try w.writeAll("LANGUAGE ");
            try printCommaList(w, ctx, names, ", ", printName);
        },
        .large_object => |oids| {
            try w.writeAll("LARGE OBJECT ");
            var joiner: Joiner = .{ .sep = ", " };
            for (oids.constItems()) |oid| {
                try joiner.next(w);
                try w.writeAll(oid);
            }
        },
        .parameter => |names| {
            try w.writeAll("PARAMETER ");
            try printCommaList(w, ctx, names, ", ", printQualifiedName);
        },
        .schema => |names| {
            try w.writeAll("SCHEMA ");
            try printCommaList(w, ctx, names, ", ", printName);
        },
        .tablespace => |names| {
            try w.writeAll("TABLESPACE ");
            try printCommaList(w, ctx, names, ", ", printName);
        },
        .type => |names| {
            try w.writeAll("TYPE ");
            try printCommaList(w, ctx, names, ", ", printQualifiedName);
        },
        .all_tables_in_schema => |names| {
            try w.writeAll("ALL TABLES IN SCHEMA ");
            try printCommaList(w, ctx, names, ", ", printName);
        },
        .all_sequences_in_schema => |names| {
            try w.writeAll("ALL SEQUENCES IN SCHEMA ");
            try printCommaList(w, ctx, names, ", ", printName);
        },
        .all_functions_in_schema => |names| {
            try w.writeAll("ALL FUNCTIONS IN SCHEMA ");
            try printCommaList(w, ctx, names, ", ", printName);
        },
        .all_procedures_in_schema => |names| {
            try w.writeAll("ALL PROCEDURES IN SCHEMA ");
            try printCommaList(w, ctx, names, ", ", printName);
        },
        .all_routines_in_schema => |names| {
            try w.writeAll("ALL ROUTINES IN SCHEMA ");
            try printCommaList(w, ctx, names, ", ", printName);
        },
    }
}

fn printGrantFunctionSignature(w: *Writer, ctx: Ctx, sig: *const ast.Grant.FunctionSignature) Writer.Error!void {
    try printQualifiedName(w, ctx, sig.name);
    if (sig.args) |args| {
        try printParenList(w, ctx, " (", args, printTypeName);
    }
}

/// Print COMMENT ON.
pub fn printComment(w: *Writer, ctx: Ctx, stmt: *const ast.Comment) Writer.Error!void {
    try w.writeAll("COMMENT ON ");
    try printCommentTarget(w, ctx, stmt.target);
    try w.writeAll(" IS ");
    if (stmt.text) |text| {
        try printStringLiteral(w, ctx, text);
    } else {
        try w.writeAll("NULL");
    }
}

/// Print a COMMENT ON or SECURITY LABEL object.
pub fn printCommentTarget(w: *Writer, ctx: Ctx, target: ast.Comment.Target) Writer.Error!void {
    switch (target) {
        .access_method => |name| {
            try w.writeAll("ACCESS METHOD ");
            try printName(w, ctx, name);
        },
        .aggregate => |*sig| {
            try w.writeAll("AGGREGATE ");
            try printAggregateSignature(w, ctx, sig);
        },
        .cast => |cast| {
            try w.writeAll("CAST (");
            try printTypeName(w, ctx, &cast.source);
            try w.writeAll(" AS ");
            try printTypeName(w, ctx, &cast.target);
            try w.writeByte(')');
        },
        .collation => |name| {
            try w.writeAll("COLLATION ");
            try printQualifiedName(w, ctx, name);
        },
        .column => |name| {
            try w.writeAll("COLUMN ");
            try printQualifiedName(w, ctx, name);
        },
        .constraint_on_table => |named| try printNamedOnTable(w, ctx, "CONSTRAINT ", named),
        .constraint_on_domain => |named| {
            try w.writeAll("CONSTRAINT ");
            try printName(w, ctx, named.name);
            try w.writeAll(" ON DOMAIN ");
            try printQualifiedName(w, ctx, named.domain);
        },
        .conversion => |name| {
            try w.writeAll("CONVERSION ");
            try printQualifiedName(w, ctx, name);
        },
        .database => |name| {
            try w.writeAll("DATABASE ");
            try printName(w, ctx, name);
        },
        .domain => |name| {
            try w.writeAll("DOMAIN ");
            try printQualifiedName(w, ctx, name);
        },
        .event_trigger => |name| {
            try w.writeAll("EVENT TRIGGER ");
            try printName(w, ctx, name);
        },
        .extension => |name| {
            try w.writeAll("EXTENSION ");
            try printName(w, ctx, name);
        },
        .foreign_data_wrapper => |name| {
            try w.writeAll("FOREIGN DATA WRAPPER ");
            try printName(w, ctx, name);
        },
        .foreign_table => |name| {
            try w.writeAll("FOREIGN TABLE ");
            try printQualifiedName(w, ctx, name);
        },
        .function => |*sig| {
            try w.writeAll("FUNCTION ");
            try printFunctionSignature(w, ctx, sig);
        },
        .index => |name| {
            try w.writeAll("INDEX ");
            try printQualifiedName(w, ctx, name);
        },
        .language => |name| {
            try w.writeAll("LANGUAGE ");
            try printName(w, ctx, name);
        },
        .large_object => |oid| {
            try w.writeAll("LARGE OBJECT ");
            try w.writeAll(oid);
        },
        .materialized_view => |name| {
            try w.writeAll("MATERIALIZED VIEW ");
            try printQualifiedName(w, ctx, name);
        },
        .operator => |*sig| {
            try w.writeAll("OPERATOR ");
            try printOperatorSignature(w, ctx, sig);
        },
        .operator_class => |named| {
            try w.writeAll("OPERATOR CLASS ");
            try printQualifiedName(w, ctx, named.name);
            try w.writeAll(" USING ");
            try printName(w, ctx, named.method);
        },
        .operator_family => |named| {
            try w.writeAll("OPERATOR FAMILY ");
            try printQualifiedName(w, ctx, named.name);
            try w.writeAll(" USING ");
            try printName(w, ctx, named.method);
        },
        .policy_on_table => |named| try printNamedOnTable(w, ctx, "POLICY ", named),
        .procedure => |*sig| {
            try w.writeAll("PROCEDURE ");
            try printFunctionSignature(w, ctx, sig);
        },
        .publication => |name| {
            try w.writeAll("PUBLICATION ");
            try printName(w, ctx, name);
        },
        .role => |name| {
            try w.writeAll("ROLE ");
            try printName(w, ctx, name);
        },
        .routine => |*sig| {
            try w.writeAll("ROUTINE ");
            try printFunctionSignature(w, ctx, sig);
        },
        .rule_on_table => |named| try printNamedOnTable(w, ctx, "RULE ", named),
        .schema => |name| {
            try w.writeAll("SCHEMA ");
            try printName(w, ctx, name);
        },
        .sequence => |name| {
            try w.writeAll("SEQUENCE ");
            try printQualifiedName(w, ctx, name);
        },
        .server => |name| {
            try w.writeAll("SERVER ");
            try printName(w, ctx, name);
        },
        .statistics => |name| {
            try w.writeAll("STATISTICS ");
            try printQualifiedName(w, ctx, name);
        },
        .subscription => |name| {
            try w.writeAll("SUBSCRIPTION ");
            try printName(w, ctx, name);
        },
        .table => |name| {
            try w.writeAll("TABLE ");
            try printQualifiedName(w, ctx, name);
        },
        .tablespace => |name| {
            try w.writeAll("TABLESPACE ");
            try printName(w, ctx, name);
        },
        .text_search_configuration => |name| {
            try w.writeAll("TEXT SEARCH CONFIGURATION ");
            try printQualifiedName(w, ctx, name);
        },
        .text_search_dictionary => |name| {
            try w.writeAll("TEXT SEARCH DICTIONARY ");
            try printQualifiedName(w, ctx, name);
        },
        .text_search_parser => |name| {
            try w.writeAll("TEXT SEARCH PARSER ");
            try printQualifiedName(w, ctx, name);
        },
        .text_search_template => |name| {
            try w.writeAll("TEXT SEARCH TEMPLATE ");
            try printQualifiedName(w, ctx, name);
        },
        .transform => |transform| {
            try w.writeAll("TRANSFORM FOR ");
            try printTypeName(w, ctx, &transform.type_name);
            try w.writeAll(" LANGUAGE ");
            try printName(w, ctx, transform.language);
        },
        .trigger_on_table => |named| try printNamedOnTable(w, ctx, "TRIGGER ", named),
        .type => |name| {
            try w.writeAll("TYPE ");
            try printQualifiedName(w, ctx, name);
        },
        .view => |name| {
            try w.writeAll("VIEW ");
            try printQualifiedName(w, ctx, name);
        },
    }
}

fn printNamedOnTable(w: *Writer, ctx: Ctx, keyword: []const u8, named: ast.Comment.NamedOnTable) Writer.Error!void {
    try w.writeAll(keyword);
    try printName(w, ctx, named.name);
    try w.writeAll(" ON ");
    try printQualifiedName(w, ctx, named.table);
}

/// Print CREATE RULE.
pub fn printCreateRule(w: *Writer, ctx: Ctx, stmt: *const ast.CreateRule) Writer.Error!void {
    try w.writeAll("CREATE ");
    if (stmt.or_replace) try w.writeAll("OR REPLACE ");
    try w.writeAll("RULE ");
    try printName(w, ctx, stmt.name);
    try w.writeAll(" AS ON ");
    try w.writeAll(enumText(@TypeOf(stmt.event), stmt.event, .{
        .select = "SELECT",
        .insert = "INSERT",
        .update = "UPDATE",
        .delete = "DELETE",
    }));
    try w.writeAll(" TO ");
    try printQualifiedName(w, ctx, stmt.table);
    if (stmt.where) |where| {
        try w.writeAll(" WHERE ");
        try writeExpr(w, ctx, where, 0);
    }
    try w.writeAll(if (stmt.instead) " DO INSTEAD " else " DO ALSO ");
    if (stmt.actions.len == 0) {
        try w.writeAll("NOTHING");
    } else if (stmt.actions.len == 1) {
        try printRuleAction(w, ctx, &stmt.actions.constItems()[0]);
    } else {
        try w.writeByte('(');
        var joiner: Joiner = .{ .sep = "; " };
        for (stmt.actions.constItems()) |*action| {
            try joiner.next(w);
            try printRuleAction(w, ctx, action);
        }
        try w.writeByte(')');
    }
}

fn printRuleAction(w: *Writer, ctx: Ctx, action: *const ast.CreateRule.Action) Writer.Error!void {
    switch (action.*) {
        .statement => |inner| try printStatement(w, ctx, inner),
        .notify => |notify| {
            try w.writeAll("NOTIFY ");
            try printName(w, ctx, notify.channel);
            if (notify.payload) |payload| {
                try w.writeAll(", ");
                try printStringLiteral(w, ctx, payload);
            }
        },
    }
}

/// Print ALTER RULE.
pub fn printAlterRule(w: *Writer, ctx: Ctx, stmt: *const ast.AlterRule) Writer.Error!void {
    try w.writeAll("ALTER RULE ");
    try printName(w, ctx, stmt.name);
    try w.writeAll(" ON ");
    try printQualifiedName(w, ctx, stmt.table);
    try w.writeAll(" RENAME TO ");
    try printName(w, ctx, stmt.rename_to);
}

/// Print CREATE POLICY.
pub fn printCreatePolicy(w: *Writer, ctx: Ctx, stmt: *const ast.CreatePolicy) Writer.Error!void {
    try w.writeAll("CREATE POLICY ");
    try printName(w, ctx, stmt.name);
    try w.writeAll(" ON ");
    try printQualifiedName(w, ctx, stmt.table);
    if (stmt.permissive) |permissive| {
        try w.writeAll(if (permissive) " AS PERMISSIVE" else " AS RESTRICTIVE");
    }
    try w.writeAll(" FOR ");
    try w.writeAll(enumText(@TypeOf(stmt.command), stmt.command, .{
        .all = "ALL",
        .select = "SELECT",
        .insert = "INSERT",
        .update = "UPDATE",
        .delete = "DELETE",
    }));
    if (stmt.roles.len > 0) {
        try w.writeAll(" TO ");
        try printCommaList(w, ctx, stmt.roles, ", ", printGrantee);
    }
    if (stmt.using) |using| {
        try w.writeAll(" USING (");
        try writeExpr(w, ctx, using, 0);
        try w.writeByte(')');
    }
    if (stmt.with_check) |with_check| {
        try w.writeAll(" WITH CHECK (");
        try writeExpr(w, ctx, with_check, 0);
        try w.writeByte(')');
    }
}

/// Print ALTER POLICY.
pub fn printAlterPolicy(w: *Writer, ctx: Ctx, stmt: *const ast.AlterPolicy) Writer.Error!void {
    try w.writeAll("ALTER POLICY ");
    try printName(w, ctx, stmt.name);
    try w.writeAll(" ON ");
    try printQualifiedName(w, ctx, stmt.table);
    switch (stmt.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .alter => |alter| {
            if (alter.roles.len > 0) {
                try w.writeAll(" TO ");
                try printCommaList(w, ctx, alter.roles, ", ", printGrantee);
            }
            if (alter.using) |using| {
                try w.writeAll(" USING (");
                try writeExpr(w, ctx, using, 0);
                try w.writeByte(')');
            }
            if (alter.with_check) |with_check| {
                try w.writeAll(" WITH CHECK (");
                try writeExpr(w, ctx, with_check, 0);
                try w.writeByte(')');
            }
        },
    }
}

/// Print role options in canonical order.
pub fn printRoleOptions(w: *Writer, ctx: Ctx, options: *const ast.RoleOptions) Writer.Error!void {
    const flags = .{
        .{ options.superuser, " SUPERUSER", " NOSUPERUSER" },
        .{ options.createdb, " CREATEDB", " NOCREATEDB" },
        .{ options.createrole, " CREATEROLE", " NOCREATEROLE" },
        .{ options.inherit, " INHERIT", " NOINHERIT" },
        .{ options.login, " LOGIN", " NOLOGIN" },
        .{ options.replication, " REPLICATION", " NOREPLICATION" },
        .{ options.bypassrls, " BYPASSRLS", " NOBYPASSRLS" },
    };
    inline for (flags) |flag| {
        if (flag[0]) |value| {
            try w.writeAll(if (value) flag[1] else flag[2]);
        }
    }
    if (options.connection_limit) |limit| {
        try w.print(" CONNECTION LIMIT {d}", .{limit});
    }
    switch (options.password) {
        .unspecified => {},
        .null => try w.writeAll(" PASSWORD NULL"),
        .value => |value| {
            try w.writeAll(" PASSWORD ");
            try printStringLiteral(w, ctx, value);
        },
    }
    if (options.valid_until) |valid_until| {
        try w.writeAll(" VALID UNTIL ");
        try printStringLiteral(w, ctx, valid_until);
    }
    if (options.in_role.len > 0) {
        try w.writeAll(" IN ROLE ");
        try printCommaList(w, ctx, options.in_role, ", ", printName);
    }
    if (options.role_members.len > 0) {
        try w.writeAll(" ROLE ");
        try printCommaList(w, ctx, options.role_members, ", ", printName);
    }
    if (options.admin.len > 0) {
        try w.writeAll(" ADMIN ");
        try printCommaList(w, ctx, options.admin, ", ", printName);
    }
    if (options.sysid) |sysid| {
        try w.print(" SYSID {d}", .{sysid});
    }
}

/// Print CREATE ROLE, USER, and GROUP.
pub fn printCreateRole(w: *Writer, ctx: Ctx, stmt: *const ast.CreateRole) Writer.Error!void {
    try w.writeAll("CREATE ");
    try w.writeAll(enumText(@TypeOf(stmt.kind), stmt.kind, .{
        .role = "ROLE ",
        .user = "USER ",
        .group = "GROUP ",
        .publication = "PUBLICATION ",
        .subscription = "SUBSCRIPTION ",
        .foreign_data_wrapper = "FOREIGN DATA WRAPPER ",
        .server = "SERVER ",
        .foreign_table = "FOREIGN TABLE ",
        .access_method = "ACCESS METHOD ",
        .language = "LANGUAGE ",
        .tablespace = "TABLESPACE ",
        .collation = "COLLATION ",
        .conversion = "CONVERSION ",
        .database = "DATABASE ",
        .event_trigger = "EVENT TRIGGER ",
        .event = "EVENT ",
        .statistics = "STATISTICS ",
        .routine = "ROUTINE ",
        .text_search_configuration = "TEXT SEARCH CONFIGURATION ",
        .text_search_dictionary = "TEXT SEARCH DICTIONARY ",
        .text_search_parser = "TEXT SEARCH PARSER ",
        .text_search_template = "TEXT SEARCH TEMPLATE ",
        .transform = "TRANSFORM ",
    }));
    try printName(w, ctx, stmt.name);
    if (stmt.with_word) try w.writeAll(" WITH");
    try printRoleOptions(w, ctx, &stmt.options);
}

/// Print ALTER ROLE, USER, and GROUP.
pub fn printAlterRole(w: *Writer, ctx: Ctx, stmt: *const ast.AlterRole) Writer.Error!void {
    try w.writeAll("ALTER ");
    try w.writeAll(enumText(@TypeOf(stmt.kind), stmt.kind, .{
        .role = "ROLE ",
        .user = "USER ",
        .group = "GROUP ",
        .publication = "PUBLICATION ",
        .subscription = "SUBSCRIPTION ",
        .foreign_data_wrapper = "FOREIGN DATA WRAPPER ",
        .server = "SERVER ",
        .foreign_table = "FOREIGN TABLE ",
        .access_method = "ACCESS METHOD ",
        .language = "LANGUAGE ",
        .tablespace = "TABLESPACE ",
        .collation = "COLLATION ",
        .conversion = "CONVERSION ",
        .database = "DATABASE ",
        .event_trigger = "EVENT TRIGGER ",
        .event = "EVENT ",
        .statistics = "STATISTICS ",
        .routine = "ROUTINE ",
        .text_search_configuration = "TEXT SEARCH CONFIGURATION ",
        .text_search_dictionary = "TEXT SEARCH DICTIONARY ",
        .text_search_parser = "TEXT SEARCH PARSER ",
        .text_search_template = "TEXT SEARCH TEMPLATE ",
        .transform = "TRANSFORM ",
    }));
    if (stmt.name) |name| {
        try printName(w, ctx, name);
    } else {
        try w.writeAll("ALL");
    }
    switch (stmt.action) {
        .options => |options| {
            if (options.with_word) try w.writeAll(" WITH");
            try printRoleOptions(w, ctx, &options.options);
        },
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .set_parameter => |set_parameter| {
            if (set_parameter.database) |database| {
                try w.writeAll(" IN DATABASE ");
                try printName(w, ctx, database);
            }
            try w.writeAll(" SET ");
            try printSetClauseBody(w, ctx, &set_parameter.clause);
        },
        .reset_parameter => |reset_parameter| {
            if (reset_parameter.database) |database| {
                try w.writeAll(" IN DATABASE ");
                try printName(w, ctx, database);
            }
            try w.writeAll(" RESET ");
            if (reset_parameter.parameter) |parameter| {
                try printQualifiedName(w, ctx, parameter);
            } else {
                try w.writeAll("ALL");
            }
        },
        .add_user => |users| {
            try w.writeAll(" ADD USER ");
            try printCommaList(w, ctx, users, ", ", printName);
        },
        .drop_user => |users| {
            try w.writeAll(" DROP USER ");
            try printCommaList(w, ctx, users, ", ", printName);
        },
    }
}

/// Print the WITH [NO] DATA tail when written.
fn printWithData(w: *Writer, with_data: ?bool) Writer.Error!void {
    if (with_data) |data| {
        try w.writeAll(if (data) " WITH DATA" else " WITH NO DATA");
    }
}

/// Print CREATE MATERIALIZED VIEW.
pub fn printCreateMaterializedView(w: *Writer, ctx: Ctx, stmt: *const ast.CreateMaterializedView) Writer.Error!void {
    try w.writeAll(if (stmt.unlogged) "CREATE UNLOGGED MATERIALIZED VIEW " else "CREATE MATERIALIZED VIEW ");
    if (stmt.if_not_exists) try w.writeAll("IF NOT EXISTS ");
    try printQualifiedName(w, ctx, stmt.name);
    try printOptParenList(w, ctx, " (", stmt.columns, printName);
    try printOptKeywordName(w, ctx, " USING ", stmt.access_method);
    if (stmt.storage_present) {
        try printParenList(w, ctx, " WITH (", stmt.storage_params, printStorageParam);
    }
    try printOptKeywordName(w, ctx, " TABLESPACE ", stmt.tablespace);
    try w.writeAll(" AS ");
    try printQuery(w, ctx, stmt.query);
    try printWithData(w, stmt.with_data);
}

/// Print ALTER MATERIALIZED VIEW.
pub fn printAlterMaterializedView(w: *Writer, ctx: Ctx, stmt: *const ast.AlterMaterializedView) Writer.Error!void {
    try w.writeAll("ALTER MATERIALIZED VIEW ");
    if (stmt.all_in_tablespace) |tablespace| {
        try w.writeAll("ALL IN TABLESPACE ");
        try printName(w, ctx, tablespace);
        try printOptKeywordList(w, ctx, " OWNED BY ", stmt.owned_by, printName);
    } else {
        if (stmt.if_exists) try w.writeAll("IF EXISTS ");
        try printQualifiedName(w, ctx, stmt.name);
    }
    switch (stmt.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .set_schema => |name| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, name);
        },
        .owner_to => |name| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, name);
        },
        .alter_column => |alter_column| {
            try w.writeAll(" ALTER COLUMN ");
            try printName(w, ctx, alter_column.column);
            switch (alter_column.action) {
                .set_statistics => |value| try w.print(" SET STATISTICS {d}", .{value}),
                .set_options => |params| try printParenList(w, ctx, " SET (", params, printStorageParam),
                .reset_options => |names| try printParenList(w, ctx, " RESET (", names, printQualifiedName),
                .set_storage => |name| {
                    try w.writeAll(" SET STORAGE ");
                    try printName(w, ctx, name);
                },
            }
        },
        .cluster_on => |name| {
            try w.writeAll(" CLUSTER ON ");
            try printName(w, ctx, name);
        },
        .set_without_cluster => try w.writeAll(" SET WITHOUT CLUSTER"),
        .rename_column => |rename| {
            try w.writeAll(" RENAME COLUMN ");
            try printName(w, ctx, rename.from);
            try w.writeAll(" TO ");
            try printName(w, ctx, rename.to);
        },
        .set_storage_params => |params| try printParenList(w, ctx, " SET (", params, printStorageParam),
        .reset_storage_params => |names| try printParenList(w, ctx, " RESET (", names, printQualifiedName),
        .set_tablespace => |name| {
            try w.writeAll(" SET TABLESPACE ");
            try printName(w, ctx, name);
        },
        .set_access_method => |name| {
            try w.writeAll(" SET ACCESS METHOD ");
            try printName(w, ctx, name);
        },
        .depends_on_extension => |name| {
            try w.writeAll(" DEPENDS ON EXTENSION ");
            try printName(w, ctx, name);
        },
        .no_depends_on_extension => |name| {
            try w.writeAll(" NO DEPENDS ON EXTENSION ");
            try printName(w, ctx, name);
        },
    }
}

/// Print REFRESH MATERIALIZED VIEW.
pub fn printRefreshMaterializedView(w: *Writer, ctx: Ctx, stmt: *const ast.RefreshMaterializedView) Writer.Error!void {
    try w.writeAll("REFRESH MATERIALIZED VIEW ");
    if (stmt.concurrently) try w.writeAll("CONCURRENTLY ");
    try printQualifiedName(w, ctx, stmt.name);
    try printWithData(w, stmt.with_data);
}

/// Print CREATE CAST.
pub fn printCreateCast(w: *Writer, ctx: Ctx, stmt: *const ast.CreateCast) Writer.Error!void {
    try w.writeAll("CREATE CAST (");
    try printTypeName(w, ctx, &stmt.source);
    try w.writeAll(" AS ");
    try printTypeName(w, ctx, &stmt.target);
    try w.writeByte(')');
    switch (stmt.method) {
        .function => |sig| {
            try w.writeAll(" WITH FUNCTION ");
            try printGrantFunctionSignature(w, ctx, &sig);
        },
        .inout => try w.writeAll(" WITH INOUT"),
        .without_function => try w.writeAll(" WITHOUT FUNCTION"),
    }
    switch (stmt.context) {
        .explicit => {},
        .assignment => try w.writeAll(" AS ASSIGNMENT"),
        .implicit => try w.writeAll(" AS IMPLICIT"),
    }
}

/// Print CREATE OPERATOR.
pub fn printCreateOperator(w: *Writer, ctx: Ctx, stmt: *const ast.CreateOperator) Writer.Error!void {
    try w.writeAll("CREATE OPERATOR ");
    try printOperatorName(w, ctx, stmt.name);
    try w.writeAll(" (");
    var joiner: Joiner = .{ .sep = ", " };
    if (stmt.function) |function| {
        try joiner.next(w);
        try w.writeAll(if (stmt.procedure_word) "PROCEDURE = " else "FUNCTION = ");
        try printQualifiedName(w, ctx, function);
    }
    if (stmt.leftarg) |leftarg| {
        try joiner.next(w);
        try w.writeAll("LEFTARG = ");
        try printTypeName(w, ctx, &leftarg);
    }
    if (stmt.rightarg) |rightarg| {
        try joiner.next(w);
        try w.writeAll("RIGHTARG = ");
        try printTypeName(w, ctx, &rightarg);
    }
    if (stmt.commutator) |commutator| {
        try joiner.next(w);
        try w.writeAll("COMMUTATOR = ");
        try printOperatorName(w, ctx, commutator);
    }
    if (stmt.negator) |negator| {
        try joiner.next(w);
        try w.writeAll("NEGATOR = ");
        try printOperatorName(w, ctx, negator);
    }
    if (stmt.restrict) |restrict| {
        try joiner.next(w);
        try w.writeAll("RESTRICT = ");
        try printQualifiedName(w, ctx, restrict);
    }
    if (stmt.join) |join| {
        try joiner.next(w);
        try w.writeAll("JOIN = ");
        try printQualifiedName(w, ctx, join);
    }
    if (stmt.hashes) {
        try joiner.next(w);
        try w.writeAll("HASHES");
    }
    if (stmt.merges) {
        try joiner.next(w);
        try w.writeAll("MERGES");
    }
    try w.writeByte(')');
}

/// Print ALTER OPERATOR.
pub fn printAlterOperator(w: *Writer, ctx: Ctx, stmt: *const ast.AlterOperator) Writer.Error!void {
    try w.writeAll("ALTER OPERATOR ");
    try printOperatorSignature(w, ctx, &stmt.signature);
    switch (stmt.action) {
        .owner_to => |name| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, name);
        },
        .set_schema => |name| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, name);
        },
    }
}

/// Print CREATE AGGREGATE.
pub fn printCreateAggregate(w: *Writer, ctx: Ctx, stmt: *const ast.CreateAggregate) Writer.Error!void {
    try w.writeAll("CREATE ");
    if (stmt.or_replace) try w.writeAll("OR REPLACE ");
    try w.writeAll("AGGREGATE ");
    try printQualifiedName(w, ctx, stmt.name);
    try w.writeAll(" (");
    if (stmt.star) {
        try w.writeByte('*');
    } else {
        try printCommaList(w, ctx, stmt.args.direct, ", ", printFunctionArg);
        if (stmt.args.order_by_present) {
            if (stmt.args.direct.len > 0) try w.writeAll(" ");
            try w.writeAll("ORDER BY ");
            try printCommaList(w, ctx, stmt.args.ordered, ", ", printFunctionArg);
        }
    }
    try w.writeAll(") (");
    const options = &stmt.options;
    var joiner: Joiner = .{ .sep = ", " };
    if (options.sfunc) |v| {
        try joiner.next(w);
        try w.writeAll("SFUNC = ");
        try printQualifiedName(w, ctx, v);
    }
    if (options.stype) |v| {
        try joiner.next(w);
        try w.writeAll("STYPE = ");
        try printTypeName(w, ctx, &v);
    }
    if (options.sspace) |v| {
        try joiner.next(w);
        try w.print("SSPACE = {d}", .{v});
    }
    if (options.finalfunc) |v| {
        try joiner.next(w);
        try w.writeAll("FINALFUNC = ");
        try printQualifiedName(w, ctx, v);
    }
    if (options.finalfunc_extra) {
        try joiner.next(w);
        try w.writeAll("FINALFUNC_EXTRA");
    }
    if (options.finalfunc_modify) |v| {
        try joiner.next(w);
        try w.writeAll("FINALFUNC_MODIFY = ");
        try printName(w, ctx, v);
    }
    if (options.combinefunc) |v| {
        try joiner.next(w);
        try w.writeAll("COMBINEFUNC = ");
        try printQualifiedName(w, ctx, v);
    }
    if (options.serialfunc) |v| {
        try joiner.next(w);
        try w.writeAll("SERIALFUNC = ");
        try printQualifiedName(w, ctx, v);
    }
    if (options.deserialfunc) |v| {
        try joiner.next(w);
        try w.writeAll("DESERIALFUNC = ");
        try printQualifiedName(w, ctx, v);
    }
    if (options.initcond) |v| {
        try joiner.next(w);
        try w.writeAll("INITCOND = ");
        try printStringLiteral(w, ctx, v);
    }
    if (options.msfunc) |v| {
        try joiner.next(w);
        try w.writeAll("MSFUNC = ");
        try printQualifiedName(w, ctx, v);
    }
    if (options.minvfunc) |v| {
        try joiner.next(w);
        try w.writeAll("MINVFUNC = ");
        try printQualifiedName(w, ctx, v);
    }
    if (options.mstype) |v| {
        try joiner.next(w);
        try w.writeAll("MSTYPE = ");
        try printTypeName(w, ctx, &v);
    }
    if (options.msspace) |v| {
        try joiner.next(w);
        try w.print("MSSPACE = {d}", .{v});
    }
    if (options.mfinalfunc) |v| {
        try joiner.next(w);
        try w.writeAll("MFINALFUNC = ");
        try printQualifiedName(w, ctx, v);
    }
    if (options.mfinalfunc_extra) {
        try joiner.next(w);
        try w.writeAll("MFINALFUNC_EXTRA");
    }
    if (options.mfinalfunc_modify) |v| {
        try joiner.next(w);
        try w.writeAll("MFINALFUNC_MODIFY = ");
        try printName(w, ctx, v);
    }
    if (options.minitcond) |v| {
        try joiner.next(w);
        try w.writeAll("MINITCOND = ");
        try printStringLiteral(w, ctx, v);
    }
    if (options.sortop) |v| {
        try joiner.next(w);
        try w.writeAll("SORTOP = ");
        try printOperatorName(w, ctx, v);
    }
    if (options.parallel) |v| {
        try joiner.next(w);
        try w.writeAll("PARALLEL = ");
        try printName(w, ctx, v);
    }
    if (options.hypothetical) {
        try joiner.next(w);
        try w.writeAll("HYPOTHETICAL");
    }
    for (options.unknown) |opt| {
        try joiner.next(w);
        try printName(w, ctx, opt.name);
        if (opt.value) |value| {
            try w.writeAll(" = ");
            try w.writeAll(value);
        }
    }
    try w.writeByte(')');
}

/// Print ALTER AGGREGATE.
pub fn printAlterAggregate(w: *Writer, ctx: Ctx, stmt: *const ast.AlterAggregate) Writer.Error!void {
    try w.writeAll("ALTER AGGREGATE ");
    try printAggregateSignature(w, ctx, &stmt.signature);
    switch (stmt.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |name| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, name);
        },
        .set_schema => |name| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, name);
        },
    }
}

fn printCreateTable(w: *Writer, ctx: Ctx, ct: *const ast.CreateTable) Writer.Error!void {
    return printCreateTableForm(w, ctx, ct, false);
}

fn printCreateForeignTable(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.CreateForeignTable,
) Writer.Error!void {
    try printCreateTableForm(w, ctx, &v.table, true);
    try w.writeAll(" SERVER ");
    try printName(w, ctx, v.server);
    try printForeignOptions(w, ctx, v.options.constItems(), v.options_present);
}

fn printCreateTableForm(w: *Writer, ctx: Ctx, ct: *const ast.CreateTable, foreign: bool) Writer.Error!void {
    try w.writeAll("CREATE ");
    if (ct.temp) try w.writeAll(if (ctx.mode == .mysql) "TEMPORARY " else "TEMP ");
    if (ct.unlogged) try w.writeAll("UNLOGGED ");
    if (foreign) try w.writeAll("FOREIGN ");
    try w.writeAll("TABLE ");
    if (ct.if_not_exists) try w.writeAll("IF NOT EXISTS ");
    try printQualifiedName(w, ctx, ct.name);
    if (ct.partition_of) |po| {
        try w.writeAll(" PARTITION OF ");
        try printQualifiedName(w, ctx, po.parent);
        if (po.elements_present) {
            try w.writeAll(" (");
            var joiner: Joiner = .{ .sep = ", " };
            for (po.columns.constItems()) |*col| {
                try joiner.next(w);
                try printName(w, ctx, col.name);
                if (col.with_options) try w.writeAll(" WITH OPTIONS");
                for (col.constraints.constItems(), 0..) |*c, i| {
                    try w.writeByte(' ');
                    try printColumnConstraint(w, ctx, c, i == 0);
                }
            }
            for (po.constraints.constItems()) |*c| {
                try joiner.next(w);
                try printTableConstraint(w, ctx, c);
            }
            try w.writeByte(')');
        }
        try w.writeByte(' ');
        try printPartitionBound(w, ctx, &po.bound);
    } else if (ct.of_type) |of_type| {
        try w.writeAll(" OF ");
        try printQualifiedName(w, ctx, of_type.type_name);
        if (of_type.elements_present) {
            try w.writeAll(" (");
            var joiner: Joiner = .{ .sep = ", " };
            for (of_type.columns.constItems()) |*col| {
                try joiner.next(w);
                try printName(w, ctx, col.name);
                if (col.with_options) try w.writeAll(" WITH OPTIONS");
                for (col.constraints.constItems(), 0..) |*c, i| {
                    try w.writeByte(' ');
                    try printColumnConstraint(w, ctx, c, i == 0);
                }
            }
            for (of_type.constraints.constItems()) |*c| {
                try joiner.next(w);
                try printTableConstraint(w, ctx, c);
            }
            try w.writeByte(')');
        }
    } else if (ct.mysql_like) |like| {
        try w.writeAll(" LIKE ");
        try printQualifiedName(w, ctx, like);
        return;
    } else if (ct.as_execute) |execute_stmt| {
        try printOptParenList(w, ctx, " (", ct.as_columns, printName);
        try printPgTableTail(w, ctx, ct);
        try w.writeAll(" AS ");
        try printExecute(w, ctx, execute_stmt);
        try printWithData(w, ct.with_data);
        return;
    } else if (ct.as_query) |q| {
        try printOptParenList(w, ctx, " (", ct.as_columns, printName);
        try printPgTableTail(w, ctx, ct);
        try printMysqlOptions(w, ctx, ct.mysql_options);
        try w.writeAll(" AS ");
        try printQuery(w, ctx, q);
        try printWithData(w, ct.with_data);
        return;
    } else {
        // The parenthesized element list prints
        // even when empty: a tail clause after an
        // empty list has no other spelling, since
        // PostgreSQL rejects a tail with no list
        // and no AS query.
        try w.writeAll(" (");
        var joiner: Joiner = .{ .sep = ", " };
        for (ct.columns.constItems()) |*def| {
            try joiner.next(w);
            try printColumnDef(w, ctx, def);
        }
        for (ct.like_sources.constItems()) |*source| {
            try joiner.next(w);
            try w.writeAll("LIKE ");
            try printQualifiedName(w, ctx, source.name);
            for (source.options.constItems()) |option| {
                try w.writeAll(if (option.including) " INCLUDING " else " EXCLUDING ");
                try w.writeAll(enumText(@TypeOf(option.what), option.what, .{
                    .comments = "COMMENTS",
                    .constraints = "CONSTRAINTS",
                    .defaults = "DEFAULTS",
                    .generated = "GENERATED",
                    .identity = "IDENTITY",
                    .indexes = "INDEXES",
                    .statistics = "STATISTICS",
                    .storage = "STORAGE",
                    .all = "ALL",
                }));
            }
        }
        for (ct.constraints.constItems()) |*c| {
            try joiner.next(w);
            try printTableConstraint(w, ctx, c);
        }
        try w.writeByte(')');
    }
    // SQLite table options print comma-separated;
    // the PostgreSQL tail prints space-separated in
    // grammar order. The two never coexist.
    var opts: Joiner = .{ .sep = "," };
    if (ct.without_rowid) {
        try opts.next(w);
        try w.writeAll(" WITHOUT ROWID");
    }
    if (ct.strict) {
        try opts.next(w);
        try w.writeAll(" STRICT");
    }
    if (ct.without_rowid or ct.strict) {
        if (ct.on_commit) |oc| {
            try opts.next(w);
            try printOnCommit(w, oc);
        }
        if (ct.tablespace) |ts| {
            try opts.next(w);
            try printOptKeywordName(w, ctx, " TABLESPACE ", ts);
        }
        return;
    }
    if (foreign) {
        if (ct.inherits.len > 0) {
            try printParenList(w, ctx, " INHERITS (", ct.inherits, printQualifiedName);
        }
    } else {
        try printPgTableTail(w, ctx, ct);
        try printMysqlOptions(w, ctx, ct.mysql_options);
        try printMysqlOptions(w, ctx, ct.mysql_partition_options);
    }
}

fn printOnCommit(w: *Writer, oc: @FieldType(ast.CreateTable, "on_commit")) Writer.Error!void {
    try w.writeAll(enumText(@TypeOf(oc.?), oc.?, .{
        .preserve_rows = " ON COMMIT PRESERVE ROWS",
        .delete_rows = " ON COMMIT DELETE ROWS",
        .drop = " ON COMMIT DROP",
    }));
}

/// Print the PostgreSQL CREATE TABLE tail in grammar
/// order: INHERITS, PARTITION BY, USING, WITH or
/// WITHOUT OIDS, ON COMMIT, TABLESPACE.
fn printPgTableTail(w: *Writer, ctx: Ctx, ct: *const ast.CreateTable) Writer.Error!void {
    if (ct.inherits.len > 0) {
        try printParenList(w, ctx, " INHERITS (", ct.inherits, printQualifiedName);
    }
    if (ct.partition_by) |spec| {
        try w.writeAll(" PARTITION BY ");
        switch (spec.strategy) {
            .range => try w.writeAll("RANGE"),
            .list => try w.writeAll("LIST"),
            .hash => try w.writeAll("HASH"),
            .other => |name| try printName(w, ctx, name),
        }
        try printParenList(w, ctx, " (", spec.keys, printIndexedColumn);
    }
    try printOptKeywordName(w, ctx, " USING ", ct.access_method);
    if (ct.storage_present) {
        try printParenList(w, ctx, " WITH (", ct.storage_params, printStorageParam);
    } else if (ct.without_oids) {
        try w.writeAll(" WITHOUT OIDS");
    }
    if (ct.on_commit) |oc| try printOnCommit(w, oc);
    try printOptKeywordName(w, ctx, " TABLESPACE ", ct.tablespace);
}

pub fn printStorageParam(w: *Writer, ctx: Ctx, param: *const ast.StorageParam) Writer.Error!void {
    try printQualifiedName(w, ctx, param.name);
    if (param.value) |e| {
        try w.writeAll(" = ");
        try writeExpr(w, ctx, e, 0);
    }
}

pub fn printPartitionBound(w: *Writer, ctx: Ctx, bound: *const ast.PartitionBound) Writer.Error!void {
    switch (bound.*) {
        .default => try w.writeAll("DEFAULT"),
        .in_ => |values| {
            try printParenList(w, ctx, "FOR VALUES IN (", values, printExpr);
        },
        .range => |*range| {
            try printParenList(w, ctx, "FOR VALUES FROM (", range.from, printPartitionBoundItem);
            try printParenList(w, ctx, " TO (", range.to, printPartitionBoundItem);
        },
        .hash => |hash| {
            try w.print("FOR VALUES WITH (MODULUS {d}, REMAINDER {d})", .{ hash.modulus, hash.remainder });
        },
    }
}

pub fn printPartitionBoundItem(w: *Writer, ctx: Ctx, item: *const ast.PartitionBoundItem) Writer.Error!void {
    switch (item.*) {
        .minvalue => try w.writeAll("MINVALUE"),
        .maxvalue => try w.writeAll("MAXVALUE"),
        .expr => |e| {
            // A bare column named minvalue or
            // maxvalue (written quoted) prints
            // quoted and parenthesized: the bare
            // form re-parses as the bound keyword.
            if (e.kind == .column and e.kind.column.parts.len == 1) {
                const text = ctx.interner.str(e.kind.column.parts.constItems()[0].id);
                if (std.ascii.eqlIgnoreCase(text, "minvalue") or
                    std.ascii.eqlIgnoreCase(text, "maxvalue"))
                {
                    try w.writeByte('(');
                    try printer_core.writeQuoted(w, text, '"');
                    try w.writeByte(')');
                    return;
                }
            }
            try writeExpr(w, ctx, e, 0);
        },
    }
}

fn printCreateIndex(w: *Writer, ctx: Ctx, ci: *const ast.CreateIndex) Writer.Error!void {
    try w.writeAll("CREATE ");
    if (ci.unique) try w.writeAll("UNIQUE ");
    if (ci.kind == .fulltext) try w.writeAll("FULLTEXT ");
    if (ci.kind == .spatial) try w.writeAll("SPATIAL ");
    try w.writeAll("INDEX ");
    if (ci.concurrently) try w.writeAll("CONCURRENTLY ");
    if (ci.if_not_exists) try w.writeAll("IF NOT EXISTS ");
    if (ci.name) |name| {
        try printQualifiedName(w, ctx, name);
        try w.writeByte(' ');
    }
    try w.writeAll("ON ");
    if (ci.only) try w.writeAll("ONLY ");
    try printQualifiedName(w, ctx, ci.table);
    try printOptKeywordName(w, ctx, " USING ", ci.method);
    try printParenList(w, ctx, " (", ci.columns, printIndexedColumn);
    try printOptParenList(w, ctx, " INCLUDE (", ci.include, printName);
    try printNullsDistinct(w, ci.nulls_not_distinct);
    if (ci.storage_present) {
        try printParenList(w, ctx, " WITH (", ci.storage_params, printStorageParam);
    }
    try printOptKeywordName(w, ctx, " TABLESPACE ", ci.tablespace);
    try printOptKeywordExpr(w, ctx, " WHERE ", ci.where);
    try printMysqlOptions(w, ctx, ci.mysql_options);
}

pub fn printMysqlViewHeader(
    w: *Writer,
    ctx: Ctx,
    algorithm: ?ast.Name,
    definer: ?ast.MysqlAccount,
    sql_security: @FieldType(ast.CreateView, "sql_security"),
) Writer.Error!void {
    if (algorithm) |name| {
        try w.writeAll("ALGORITHM = ");
        try printName(w, ctx, name);
        try w.writeByte(' ');
    }
    if (definer) |account| {
        try w.writeAll("DEFINER = ");
        try mysql_mod.printMysqlAccount(w, ctx, account);
        try w.writeByte(' ');
    }
    if (sql_security) |security| {
        try w.writeAll(switch (security) {
            .definer => "SQL SECURITY DEFINER ",
            .invoker => "SQL SECURITY INVOKER ",
        });
    }
}

fn printCreateView(w: *Writer, ctx: Ctx, cv: *const ast.CreateView) Writer.Error!void {
    if (cv.algorithm != null or cv.definer != null or
        cv.sql_security != null)
    {
        try w.writeAll(if (cv.or_replace)
            "CREATE OR REPLACE "
        else
            "CREATE ");
        try printMysqlViewHeader(w, ctx, cv.algorithm, cv.definer, cv.sql_security);
        try w.writeAll("VIEW ");
    } else {
        try printCreateHead(w, cv.or_replace, cv.temp, if (cv.recursive) "RECURSIVE VIEW " else "VIEW ", cv.if_not_exists);
    }
    try printQualifiedName(w, ctx, cv.name);
    try printOptParenList(w, ctx, " (", cv.columns, printName);
    if (cv.storage_present) {
        try printParenList(w, ctx, " WITH (", cv.storage_params, printStorageParam);
    }
    try w.writeAll(" AS ");
    try printQuery(w, ctx, cv.query);
    if (cv.check_option) |check_option| {
        try w.writeAll(enumText(@TypeOf(check_option), check_option, .{
            .plain = " WITH CHECK OPTION",
            .local = " WITH LOCAL CHECK OPTION",
            .cascaded = " WITH CASCADED CHECK OPTION",
        }));
    }
}

fn printCreateVirtualTable(w: *Writer, ctx: Ctx, vt: *const ast.CreateVirtualTable) Writer.Error!void {
    try w.writeAll("CREATE VIRTUAL TABLE ");
    if (vt.if_not_exists) try w.writeAll("IF NOT EXISTS ");
    try printQualifiedName(w, ctx, vt.name);
    try w.writeAll(" USING ");
    try printName(w, ctx, vt.module);
    if (vt.args_present) {
        try w.writeByte('(');
        for (vt.args.constItems(), 0..) |arg, i| {
            if (i > 0) try w.writeAll(", ");
            try w.writeAll(arg.text);
        }
        try w.writeByte(')');
    }
}

fn printCreateTrigger(w: *Writer, ctx: Ctx, ct: *const ast.CreateTrigger) Writer.Error!void {
    try printCreateHead(w, ct.or_replace, ct.temp, "TRIGGER ", ct.if_not_exists);
    try printQualifiedName(w, ctx, ct.name);
    try w.writeAll(enumText(@TypeOf(ct.timing), ct.timing, .{
        .before = " BEFORE ",
        .after = " AFTER ",
        .instead_of = " INSTEAD OF ",
    }));
    try printCommaList(w, ctx, ct.events, " OR ", printTriggerEvent);
    try w.writeAll(" ON ");
    try printQualifiedName(w, ctx, ct.table);
    if (ct.referencing.len > 0) {
        try w.writeAll(" REFERENCING");
        for (ct.referencing.constItems()) |ref| {
            try w.writeAll(if (ref.old) " OLD" else " NEW");
            try w.writeAll(if (ref.row) " ROW AS " else " TABLE AS ");
            try printName(w, ctx, ref.name);
        }
    }
    if (ct.for_each) |fe| {
        try w.writeAll(enumText(@TypeOf(fe), fe, .{
            .row = " FOR EACH ROW",
            .statement = " FOR EACH STATEMENT",
        }));
    }
    try printOptKeywordExpr(w, ctx, " WHEN ", ct.when);
    switch (ct.body) {
        .statements => |stmts| {
            try w.writeAll(" BEGIN ");
            try printCommaList(w, ctx, stmts, " ", printBodyStatement);
            try w.writeAll(" END");
        },
        .execute => |*ex| {
            try w.writeAll(if (ex.procedure) " EXECUTE PROCEDURE " else " EXECUTE FUNCTION ");
            try printQualifiedName(w, ctx, ex.name);
            try printParenList(w, ctx, "(", ex.args, printExpr);
        },
    }
}

/// Print a function body string dollar-quoted,
/// choosing a tag the body does not contain.
fn printBodyString(w: *Writer, ctx: Ctx, body: []const u8) Writer.Error!void {
    const tags = [_][]const u8{ "$$", "$body$", "$sqlforge$" };
    for (tags) |tag| {
        if (std.mem.indexOf(u8, body, tag) == null) {
            try w.writeAll(tag);
            try w.writeAll(body);
            try w.writeAll(tag);
            return;
        }
    }
    // A body containing every tag still prints as
    // a plain string literal.
    try printStringLiteral(w, ctx, body);
}

pub fn printFunctionArg(w: *Writer, ctx: Ctx, arg: *const ast.FunctionArg) Writer.Error!void {
    try w.writeAll(enumText(@TypeOf(arg.mode), arg.mode, .{
        .in = "",
        .out = "OUT ",
        .inout = "INOUT ",
        .variadic = "VARIADIC ",
    }));
    if (arg.name) |name| {
        try printName(w, ctx, name);
        try w.writeByte(' ');
    }
    try printArgTypeName(w, ctx, &arg.type_name);
    if (arg.default) |e| {
        try w.writeAll(" DEFAULT ");
        try writeExpr(w, ctx, e, 0);
    }
}

fn printReturnsTableColumn(w: *Writer, ctx: Ctx, col: *const ast.FunctionReturns.TableColumn) Writer.Error!void {
    try printName(w, ctx, col.name);
    try w.writeByte(' ');
    try printTypeName(w, ctx, &col.type_name);
}

fn printFunctionSetClause(w: *Writer, ctx: Ctx, clause: *const ast.FunctionOptions.SetClause) Writer.Error!void {
    try w.writeAll(" SET ");
    try printSetClauseBody(w, ctx, clause);
}

/// Print a SET clause body: parameter name and
/// value form. Shared by function definitions
/// and the SET statement.
pub fn printSetClauseBody(w: *Writer, ctx: Ctx, clause: *const ast.FunctionOptions.SetClause) Writer.Error!void {
    try printSetClauseBodyMode(w, ctx, clause, false);
}

fn printSetClauseBodyMode(
    w: *Writer,
    ctx: Ctx,
    clause: *const ast.FunctionOptions.SetClause,
    quote_first: bool,
) Writer.Error!void {
    if (quote_first) {
        const parts = clause.name.parts.constItems();
        try w.writeByte('"');
        try w.writeAll(ctx.interner.str(parts[0].id));
        try w.writeByte('"');
        for (parts[1..]) |part| {
            try w.writeByte('.');
            try printName(w, ctx, part);
        }
    } else {
        try printQualifiedName(w, ctx, clause.name);
    }
    switch (clause.value) {
        .values => |values| {
            try w.writeAll(" = ");
            try printCommaList(w, ctx, values, ", ", printSetValue);
        },
        .default_ => try w.writeAll(" TO DEFAULT"),
        .from_current => try w.writeAll(" FROM CURRENT"),
    }
}

fn printSetValue(w: *Writer, ctx: Ctx, value: *const ast.FunctionOptions.SetClause.SetValue) Writer.Error!void {
    switch (value.*) {
        .string => |s| try printStringLiteral(w, ctx, s),
        .word => |word| {
            // A word that does not re-parse bare
            // (for example $user) prints quoted.
            const bare = word.len > 0 and
                (std.ascii.isAlphabetic(word[0]) or word[0] == '_') and
                for (word[1..]) |c| {
                    if (!(std.ascii.isAlphanumeric(c) or c == '_' or c == '$')) break false;
                } else true;
            if (bare) {
                try w.writeAll(word);
            } else {
                try printer_core.writeQuoted(w, word, '"');
            }
        },
        .number => |n| try w.writeAll(n),
    }
}

fn printCreateFunction(w: *Writer, ctx: Ctx, cf: *const ast.CreateFunction) Writer.Error!void {
    try w.writeAll("CREATE ");
    if (cf.or_replace) try w.writeAll("OR REPLACE ");
    try w.writeAll(if (cf.procedure) "PROCEDURE " else "FUNCTION ");
    try printQualifiedName(w, ctx, cf.name);
    try printParenList(w, ctx, "(", cf.args, printFunctionArg);
    if (cf.returns) |*returns| {
        try w.writeAll(" RETURNS ");
        switch (returns.*) {
            .type => |*ty| try printTypeName(w, ctx, ty),
            .setof => |*ty| {
                try w.writeAll("SETOF ");
                try printTypeName(w, ctx, ty);
            },
            .table => |columns| {
                try printParenList(w, ctx, "TABLE (", columns, printReturnsTableColumn);
            },
        }
    }
    try printFunctionOptions(w, ctx, &cf.options);
}

/// Print function option clauses in canonical
/// order, each with a leading space.
fn printFunctionOptions(
    w: *Writer,
    ctx: Ctx,
    opts: *const ast.FunctionOptions,
) Writer.Error!void {
    try printOptKeywordName(w, ctx, " LANGUAGE ", opts.language);
    if (opts.body) |*body| {
        switch (body.*) {
            .strings => |strings| {
                try w.writeAll(" AS ");
                for (strings.constItems(), 0..) |s, i| {
                    if (i > 0) try w.writeAll(", ");
                    try printBodyString(w, ctx, s);
                }
            },
            .atomic => |stmts| {
                try w.writeAll(" BEGIN ATOMIC");
                for (stmts) |*stmt| {
                    try w.writeByte(' ');
                    try printStatement(w, ctx, stmt);
                    try w.writeByte(';');
                }
                try w.writeAll(" END");
            },
            .return_ => |e| {
                try w.writeAll(" RETURN ");
                try writeExpr(w, ctx, e, 0);
            },
        }
    }
    if (opts.volatility) |v| {
        try w.writeAll(enumText(@TypeOf(v), v, .{
            .immutable = " IMMUTABLE",
            .stable = " STABLE",
            .volatile_ = " VOLATILE",
        }));
    }
    if (opts.strictness) |s| {
        try w.writeAll(enumText(@TypeOf(s), s, .{
            .strict = " STRICT",
            .called_on_null_input = " CALLED ON NULL INPUT",
        }));
    }
    if (opts.security) |s| {
        if (opts.security_external) try w.writeAll(" EXTERNAL");
        try w.writeAll(enumText(@TypeOf(s), s, .{
            .definer = " SECURITY DEFINER",
            .invoker = " SECURITY INVOKER",
        }));
    }
    if (opts.leakproof) |leakproof| {
        try w.writeAll(if (leakproof) " LEAKPROOF" else " NOT LEAKPROOF");
    }
    if (opts.parallel) |p| {
        try w.writeAll(enumText(@TypeOf(p), p, .{
            .safe = " PARALLEL SAFE",
            .restricted = " PARALLEL RESTRICTED",
            .unsafe_ = " PARALLEL UNSAFE",
        }));
    }
    if (opts.window) try w.writeAll(" WINDOW");
    if (opts.cost) |cost| try w.print(" COST {s}", .{cost});
    if (opts.rows) |rows| try w.print(" ROWS {s}", .{rows});
    try printOptKeywordQualifiedName(w, ctx, " SUPPORT ", opts.support);
    if (opts.transform.len > 0) {
        try w.writeAll(" TRANSFORM ");
        var joiner: Joiner = .{ .sep = ", " };
        for (opts.transform.constItems()) |*ty| {
            try joiner.next(w);
            try w.writeAll("FOR TYPE ");
            try printTypeName(w, ctx, ty);
        }
    }
    for (opts.set_clauses.constItems()) |*clause| {
        try printFunctionSetClause(w, ctx, clause);
    }
}

fn printCompositeAttr(w: *Writer, ctx: Ctx, attr: *const ast.CreateType.CompositeAttr) Writer.Error!void {
    try printName(w, ctx, attr.name);
    try w.writeByte(' ');
    try printTypeName(w, ctx, &attr.type_name);
    try printOptKeywordCollation(w, ctx, " COLLATE ", attr.collate);
}

fn printEnumLabel(w: *Writer, ctx: Ctx, label: *const []const u8) Writer.Error!void {
    try printStringLiteral(w, ctx, label.*);
}

fn printCreateType(w: *Writer, ctx: Ctx, ct: *const ast.CreateType) Writer.Error!void {
    try w.writeAll("CREATE TYPE ");
    try printQualifiedName(w, ctx, ct.name);
    switch (ct.kind) {
        .shell => {},
        .composite => |attrs| {
            try printParenList(w, ctx, " AS (", attrs, printCompositeAttr);
        },
        .enum_ => |labels| {
            try printParenList(w, ctx, " AS ENUM (", labels, printEnumLabel);
        },
        .range => |*opts| {
            try w.writeAll(" AS RANGE (");
            var joiner: Joiner = .{ .sep = ", " };
            if (opts.subtype) |*ty| {
                try joiner.next(w);
                try w.writeAll("subtype = ");
                try printTypeName(w, ctx, ty);
            }
            if (opts.subtype_opclass) |qn| {
                try joiner.next(w);
                try w.writeAll("subtype_opclass = ");
                try printQualifiedName(w, ctx, qn);
            }
            if (opts.collation) |name| {
                try joiner.next(w);
                try w.writeAll("collation = ");
                try printCollationName(w, ctx, name);
            }
            if (opts.canonical) |qn| {
                try joiner.next(w);
                try w.writeAll("canonical = ");
                try printQualifiedName(w, ctx, qn);
            }
            if (opts.subtype_diff) |qn| {
                try joiner.next(w);
                try w.writeAll("subtype_diff = ");
                try printQualifiedName(w, ctx, qn);
            }
            if (opts.multirange_type_name) |qn| {
                try joiner.next(w);
                try w.writeAll("multirange_type_name = ");
                try printQualifiedName(w, ctx, qn);
            }
            try w.writeByte(')');
        },
        .base => |opts| try printBaseTypeOptions(w, ctx, opts),
    }
}

/// Print one base-type function option.
fn printBaseFunction(
    w: *Writer,
    ctx: Ctx,
    joiner: *Joiner,
    keyword: []const u8,
    name: ?ast.QualifiedName,
) Writer.Error!void {
    if (name) |qn| {
        try joiner.next(w);
        try w.writeAll(keyword);
        try w.writeAll(" = ");
        try printQualifiedName(w, ctx, qn);
    }
}

/// Print one base-type text option as a string
/// literal.
fn printBaseText(
    w: *Writer,
    ctx: Ctx,
    joiner: *Joiner,
    keyword: []const u8,
    text: ?[]const u8,
) Writer.Error!void {
    if (text) |value| {
        try joiner.next(w);
        try w.writeAll(keyword);
        try w.writeAll(" = ");
        try printStringLiteral(w, ctx, value);
    }
}

/// Print one base-type name option bare when the
/// text is a plain identifier, as a string
/// literal otherwise.
fn printBaseName(
    w: *Writer,
    ctx: Ctx,
    joiner: *Joiner,
    keyword: []const u8,
    text: ?[]const u8,
) Writer.Error!void {
    if (text) |value| {
        try joiner.next(w);
        try w.writeAll(keyword);
        try w.writeAll(" = ");
        // Bare only for a lowercase identifier: an
        // uppercase value written as a string
        // (STORAGE = 'N') would fold to lower case
        // on re-parse.
        const bare = value.len > 0 and
            (std.ascii.isLower(value[0]) or value[0] == '_') and
            for (value) |c| {
                if (!std.ascii.isLower(c) and
                    !std.ascii.isDigit(c) and c != '_') break false;
            } else true;
        if (bare) {
            try w.writeAll(value);
        } else {
            try printStringLiteral(w, ctx, value);
        }
    }
}

/// Print the base-type option list in canonical
/// order.
fn printBaseTypeOptions(
    w: *Writer,
    ctx: Ctx,
    opts: *const ast.CreateType.BaseOptions,
) Writer.Error!void {
    try w.writeAll(" (");
    var joiner: Joiner = .{ .sep = ", " };
    try printBaseFunction(w, ctx, &joiner, "INPUT", opts.input);
    try printBaseFunction(w, ctx, &joiner, "OUTPUT", opts.output);
    try printBaseFunction(w, ctx, &joiner, "RECEIVE", opts.receive);
    try printBaseFunction(w, ctx, &joiner, "SEND", opts.send);
    try printBaseFunction(w, ctx, &joiner, "TYPMOD_IN", opts.typmod_in);
    try printBaseFunction(w, ctx, &joiner, "TYPMOD_OUT", opts.typmod_out);
    try printBaseFunction(w, ctx, &joiner, "ANALYZE", opts.analyze);
    try printBaseFunction(w, ctx, &joiner, "SUBSCRIPT", opts.subscript);
    if (opts.internal_length) |length| {
        try joiner.next(w);
        switch (length) {
            .variable => try w.writeAll("INTERNALLENGTH = VARIABLE"),
            .fixed => |n| try w.print("INTERNALLENGTH = {d}", .{n}),
        }
    }
    if (opts.passed_by_value) |by_value| {
        try joiner.next(w);
        try w.writeAll(if (by_value)
            "PASSEDBYVALUE"
        else
            "PASSEDBYVALUE = false");
    }
    try printBaseName(w, ctx, &joiner, "ALIGNMENT", opts.alignment);
    try printBaseName(w, ctx, &joiner, "STORAGE", opts.storage);
    if (opts.like) |*ty| {
        try joiner.next(w);
        try w.writeAll("LIKE = ");
        try printTypeName(w, ctx, ty);
    }
    try printBaseText(w, ctx, &joiner, "CATEGORY", opts.category);
    if (opts.preferred) |preferred| {
        try joiner.next(w);
        try w.writeAll(if (preferred)
            "PREFERRED = true"
        else
            "PREFERRED = false");
    }
    try printBaseText(w, ctx, &joiner, "DEFAULT", opts.default_value);
    if (opts.element) |*ty| {
        try joiner.next(w);
        try w.writeAll("ELEMENT = ");
        try printTypeName(w, ctx, ty);
    }
    try printBaseText(w, ctx, &joiner, "DELIMITER", opts.delimiter);
    for (opts.generic_options.constItems()) |*option| {
        try joiner.next(w);
        // A generic option named like a recognized
        // option ("INPUT") prints quoted: bare, it
        // would fold to the recognized option on
        // re-parse.
        const opt_text = ctx.interner.str(option.name.id);
        const recognized = for ([_][]const u8{
            "input",         "output",    "receive",
            "send",          "typmod_in", "typmod_out",
            "analyze",       "subscript", "internallength",
            "passedbyvalue", "alignment", "storage",
            "like",          "category",  "preferred",
            "default",       "element",   "delimiter",
            "collatable",
        }) |word| {
            if (std.ascii.eqlIgnoreCase(opt_text, word))
                break true;
        } else false;
        if (recognized) {
            try printNameQuoted(w, ctx, option.name);
        } else {
            try printName(w, ctx, option.name);
        }
        if (option.value) |value| {
            try w.writeAll(" = ");
            switch (value.kind) {
                .string => try printStringLiteral(w, ctx, value.text),
                .number, .name => try w.writeAll(value.text),
            }
        }
    }
    if (opts.collatable) |collatable| {
        try joiner.next(w);
        try w.writeAll(if (collatable)
            "COLLATABLE = true"
        else
            "COLLATABLE = false");
    }
    try w.writeByte(')');
}

fn printDomainConstraint(w: *Writer, ctx: Ctx, c: *const ast.CreateDomain.DomainConstraint) Writer.Error!void {
    if (c.name) |name| {
        try w.writeAll("CONSTRAINT ");
        try printName(w, ctx, name);
        try w.writeByte(' ');
    }
    switch (c.kind) {
        .not_null => try w.writeAll("NOT NULL"),
        .null_ => try w.writeAll("NULL"),
        .check => |chk| {
            try printKeywordParenExpr(w, ctx, "CHECK (", chk.expr);
            if (chk.no_inherit) try w.writeAll(" NO INHERIT");
            try printEnforced(w, chk.enforced);
        },
        .default => |e| {
            try w.writeAll("DEFAULT ");
            try writeExpr(w, ctx, e, 0);
        },
        .collate => |name| try printOptKeywordCollation(w, ctx, "COLLATE ", name),
        .deferrable => |d| {
            if (d.not_deferrable) try w.writeAll("NOT ");
            try w.writeAll("DEFERRABLE");
            if (d.initially) |deferred| {
                try w.writeAll(if (deferred) " INITIALLY DEFERRED" else " INITIALLY IMMEDIATE");
            }
        },
    }
}

fn printCreateDomain(w: *Writer, ctx: Ctx, cd: *const ast.CreateDomain) Writer.Error!void {
    try w.writeAll("CREATE DOMAIN ");
    try printQualifiedName(w, ctx, cd.name);
    try w.writeAll(" AS ");
    try printTypeName(w, ctx, &cd.base);
    for (cd.constraints.constItems()) |*c| {
        try w.writeByte(' ');
        try printDomainConstraint(w, ctx, c);
    }
}

fn printCreateSchema(w: *Writer, ctx: Ctx, cs: *const ast.CreateSchema) Writer.Error!void {
    try w.writeAll("CREATE SCHEMA ");
    if (cs.if_not_exists) try w.writeAll("IF NOT EXISTS ");
    var joiner: Joiner = .{ .sep = " " };
    if (cs.name) |name| {
        try joiner.next(w);
        try printName(w, ctx, name);
    }
    if (cs.authorization) |role| {
        try joiner.next(w);
        try w.writeAll("AUTHORIZATION ");
        try printName(w, ctx, role);
    }
    for (cs.elements) |*element| {
        try joiner.next(w);
        try printStatement(w, ctx, element);
    }
}

fn printCreateSequence(w: *Writer, ctx: Ctx, cs: *const ast.CreateSequence) Writer.Error!void {
    try w.writeAll("CREATE ");
    if (cs.temp) try w.writeAll("TEMP ");
    if (cs.unlogged) try w.writeAll("UNLOGGED ");
    try w.writeAll("SEQUENCE ");
    if (cs.if_not_exists) try w.writeAll("IF NOT EXISTS ");
    try printQualifiedName(w, ctx, cs.name);
    if (cs.data_type) |*ty| {
        try w.writeAll(" AS ");
        try printTypeName(w, ctx, ty);
    }
    const opts = &cs.options;
    const has_options = opts.increment != null or opts.min_value != null or
        opts.max_value != null or opts.start != null or opts.cache != null or
        opts.cycle != null or opts.restart != null or opts.owned_by != null;
    if (has_options) {
        try w.writeByte(' ');
        try printSequenceOptionList(w, ctx, opts, false);
    }
}

fn printCreateExtension(w: *Writer, ctx: Ctx, ce: *const ast.CreateExtension) Writer.Error!void {
    try w.writeAll("CREATE EXTENSION ");
    if (ce.if_not_exists) try w.writeAll("IF NOT EXISTS ");
    try printName(w, ctx, ce.name);
    if (ce.schema != null or ce.version != null or ce.from_version != null) {
        try w.writeAll(" WITH");
        try printOptKeywordName(w, ctx, " SCHEMA ", ce.schema);
        if (ce.version) |version| {
            try w.writeAll(" VERSION ");
            try printStringLiteral(w, ctx, version);
        }
        if (ce.from_version) |version| {
            try w.writeAll(" FROM ");
            try printStringLiteral(w, ctx, version);
        }
    }
    if (ce.cascade) try w.writeAll(" CASCADE");
}

pub fn printOperatorName(w: *Writer, ctx: Ctx, op: ast.OperatorName) Writer.Error!void {
    if (op.schema) |schema| {
        try printName(w, ctx, schema);
        try w.writeByte('.');
    }
    try w.writeAll(op.text);
}

fn printOperatorClassElement(w: *Writer, ctx: Ctx, element: *const ast.CreateOperatorClass.Element) Writer.Error!void {
    switch (element.*) {
        .operator => |*op| {
            try w.print("OPERATOR {d} ", .{op.strategy});
            try printOperatorName(w, ctx, op.op);
            if (op.args) |args| {
                try printParenList(w, ctx, " (", args, printTypeNameItem);
            }
            if (op.purpose) |purpose| {
                switch (purpose) {
                    .search => try w.writeAll(" FOR SEARCH"),
                    .order_by => |family| {
                        try w.writeAll(" FOR ORDER BY ");
                        try printQualifiedName(w, ctx, family);
                    },
                }
            }
        },
        .function => |*func| {
            try w.print("FUNCTION {d} ", .{func.number});
            try printQualifiedName(w, ctx, func.name);
            if (func.args_present) {
                try printParenList(w, ctx, "(", func.args, printTypeNameItem);
            }
        },
        .storage => |*ty| {
            try w.writeAll("STORAGE ");
            try printTypeName(w, ctx, ty);
        },
    }
}

fn printTypeNameItem(w: *Writer, ctx: Ctx, ty: *const ast.TypeName) Writer.Error!void {
    try printTypeName(w, ctx, ty);
}

fn printCreateOperatorClass(w: *Writer, ctx: Ctx, oc: *const ast.CreateOperatorClass) Writer.Error!void {
    try w.writeAll("CREATE OPERATOR CLASS ");
    try printQualifiedName(w, ctx, oc.name);
    if (oc.default) try w.writeAll(" DEFAULT");
    try w.writeAll(" FOR TYPE ");
    try printTypeName(w, ctx, &oc.type_name);
    try printOptKeywordName(w, ctx, " USING ", oc.method);
    if (oc.elements.len > 0) {
        try printOptKeywordList(w, ctx, " AS ", oc.elements, printOperatorClassElement);
    }
}

fn printCreateOperatorFamily(w: *Writer, ctx: Ctx, of: *const ast.CreateOperatorFamily) Writer.Error!void {
    try w.writeAll("CREATE OPERATOR FAMILY ");
    try printQualifiedName(w, ctx, of.name);
    try printOptKeywordName(w, ctx, " USING ", of.method);
}

fn printFunctionSignature(w: *Writer, ctx: Ctx, sig: *const ast.Drop.FunctionSignature) Writer.Error!void {
    try printQualifiedName(w, ctx, sig.name);
    if (sig.args) |args| {
        try w.writeByte('(');
        try printCommaList(w, ctx, args, ", ", printFunctionArg);
        try w.writeByte(')');
    }
}

fn printAggregateSignature(w: *Writer, ctx: Ctx, sig: *const ast.Drop.AggregateSignature) Writer.Error!void {
    try printQualifiedName(w, ctx, sig.name);
    try w.writeByte('(');
    switch (sig.args) {
        .star => try w.writeByte('*'),
        .list => |list| {
            try printCommaList(w, ctx, list.direct, ", ", printFunctionArg);
            if (list.order_by_present) {
                if (list.direct.len > 0) try w.writeByte(' ');
                try w.writeAll("ORDER BY ");
                try printCommaList(w, ctx, list.ordered, ", ", printFunctionArg);
            }
        },
    }
    try w.writeByte(')');
}

fn printOperatorSignature(w: *Writer, ctx: Ctx, sig: *const ast.Drop.OperatorSignature) Writer.Error!void {
    try printOperatorName(w, ctx, sig.op);
    try w.writeAll(" (");
    if (sig.left) |*left| {
        try printTypeName(w, ctx, left);
    } else {
        try w.writeAll("NONE");
    }
    try w.writeAll(", ");
    try printTypeName(w, ctx, &sig.right);
    try w.writeByte(')');
}

/// Print one publication table entry.
fn printPublicationTable(
    w: *Writer,
    ctx: Ctx,
    entry: *const ast.PublicationEntry.TableEntry,
) Writer.Error!void {
    if (entry.only) {
        try w.writeAll("ONLY ");
        if (entry.only_paren) try w.writeByte('(');
    }
    try printQualifiedName(w, ctx, entry.name);
    if (entry.only_paren) try w.writeByte(')');
    if (entry.star) try w.writeAll(" *");
    if (entry.columns.len != 0) {
        try w.writeAll(" (");
        var joiner: Joiner = .{ .sep = ", " };
        for (entry.columns.constItems()) |column| {
            try joiner.next(w);
            try printName(w, ctx, column);
        }
        try w.writeByte(')');
    }
    if (entry.where) |where| {
        try printKeywordParenExpr(w, ctx, " WHERE (", where);
    }
}

/// Print a publication object list.
fn printPublicationEntries(
    w: *Writer,
    ctx: Ctx,
    entries: []const ast.PublicationEntry,
) Writer.Error!void {
    var joiner: Joiner = .{ .sep = ", " };
    for (entries) |*entry| {
        try joiner.next(w);
        switch (entry.*) {
            .all_tables => |all_tables| {
                try w.writeAll("ALL TABLES");
                if (all_tables.except_present) {
                    try w.writeAll(" EXCEPT (TABLE ");
                    var inner: Joiner = .{ .sep = ", " };
                    for (all_tables.except.constItems()) |*except| {
                        try inner.next(w);
                        try printPublicationTable(w, ctx, except);
                    }
                    try w.writeByte(')');
                }
            },
            .all_sequences => try w.writeAll("ALL SEQUENCES"),
            .table => |*table| {
                try w.writeAll("TABLE ");
                try printPublicationTable(w, ctx, table);
            },
            .schema => |schema| {
                try w.writeAll("TABLES IN SCHEMA ");
                if (schema) |name| {
                    try printName(w, ctx, name);
                } else {
                    try w.writeAll("CURRENT_SCHEMA");
                }
            },
        }
    }
}

/// Print the optional WITH (...) option list of
/// a publication or subscription statement.
fn printWithOptions(
    w: *Writer,
    ctx: Ctx,
    options: []const ast.Utility.Option,
    present: bool,
) Writer.Error!void {
    if (!present) return;
    try w.writeAll(" WITH ");
    try printOptionList(w, ctx, options);
}

/// Print CREATE PUBLICATION.
fn printCreatePublication(
    w: *Writer,
    ctx: Ctx,
    stmt: *const ast.CreatePublication,
) Writer.Error!void {
    try w.writeAll("CREATE PUBLICATION ");
    try printName(w, ctx, stmt.name);
    if (stmt.entries.len != 0) {
        try w.writeAll(" FOR ");
        try printPublicationEntries(w, ctx, stmt.entries.constItems());
    }
    try printWithOptions(w, ctx, stmt.options.constItems(), stmt.options_present);
}

/// Print ALTER PUBLICATION.
fn printAlterPublication(
    w: *Writer,
    ctx: Ctx,
    stmt: *const ast.AlterPublication,
) Writer.Error!void {
    try w.writeAll("ALTER PUBLICATION ");
    try printName(w, ctx, stmt.name);
    switch (stmt.action) {
        .add => |entries| {
            try w.writeAll(" ADD ");
            try printPublicationEntries(w, ctx, entries.constItems());
        },
        .drop => |entries| {
            try w.writeAll(" DROP ");
            try printPublicationEntries(w, ctx, entries.constItems());
        },
        .set_entries => |entries| {
            try w.writeAll(" SET ");
            try printPublicationEntries(w, ctx, entries.constItems());
        },
        .set_options => |options| {
            try w.writeAll(" SET ");
            try printOptionList(w, ctx, options.constItems());
        },
        .owner_to => |name| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, name);
        },
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
    }
}

/// Print CREATE SUBSCRIPTION.
fn printCreateSubscription(
    w: *Writer,
    ctx: Ctx,
    stmt: *const ast.CreateSubscription,
) Writer.Error!void {
    try w.writeAll("CREATE SUBSCRIPTION ");
    try printName(w, ctx, stmt.name);
    switch (stmt.source) {
        .connection => |conninfo| {
            try w.writeAll(" CONNECTION ");
            try printStringLiteral(w, ctx, conninfo);
        },
        .server => |server| {
            try w.writeAll(" SERVER ");
            try printName(w, ctx, server);
        },
    }
    try w.writeAll(" PUBLICATION ");
    try printCommaList(w, ctx, stmt.publications, ", ", printName);
    try printWithOptions(w, ctx, stmt.options.constItems(), stmt.options_present);
}

/// Print one ALTER SUBSCRIPTION publication
/// change list with its WITH (...) options.
fn printSubscriptionPublicationChange(
    w: *Writer,
    ctx: Ctx,
    change: *const ast.AlterSubscription.PublicationChange,
) Writer.Error!void {
    try w.writeAll(" PUBLICATION ");
    try printCommaList(w, ctx, change.publications, ", ", printName);
    try printWithOptions(w, ctx, change.options.constItems(), change.options_present);
}

/// Print ALTER SUBSCRIPTION.
fn printAlterSubscription(
    w: *Writer,
    ctx: Ctx,
    stmt: *const ast.AlterSubscription,
) Writer.Error!void {
    try w.writeAll("ALTER SUBSCRIPTION ");
    try printName(w, ctx, stmt.name);
    switch (stmt.action) {
        .connection => |conninfo| {
            try w.writeAll(" CONNECTION ");
            try printStringLiteral(w, ctx, conninfo);
        },
        .server => |server| {
            try w.writeAll(" SERVER ");
            try printName(w, ctx, server);
        },
        .set_publication => |*change| {
            try w.writeAll(" SET");
            try printSubscriptionPublicationChange(w, ctx, change);
        },
        .add_publication => |*change| {
            try w.writeAll(" ADD");
            try printSubscriptionPublicationChange(w, ctx, change);
        },
        .drop_publication => |*change| {
            try w.writeAll(" DROP");
            try printSubscriptionPublicationChange(w, ctx, change);
        },
        .refresh_publication => |*refresh| {
            try w.writeAll(" REFRESH PUBLICATION");
            try printWithOptions(
                w,
                ctx,
                refresh.options.constItems(),
                refresh.options_present,
            );
        },
        .refresh_sequences => try w.writeAll(" REFRESH SEQUENCES"),
        .enable => try w.writeAll(" ENABLE"),
        .disable => try w.writeAll(" DISABLE"),
        .set_options => |options| {
            try w.writeAll(" SET ");
            try printOptionList(w, ctx, options.constItems());
        },
        .skip => |options| {
            try w.writeAll(" SKIP ");
            try printOptionListEq(w, ctx, options.constItems());
        },
        .owner_to => |name| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, name);
        },
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
    }
}

/// Print an OPTIONS (...) list of a
/// foreign-data object when present.
fn printForeignOptions(
    w: *Writer,
    ctx: Ctx,
    options: []const ast.ForeignOption,
    present: bool,
) Writer.Error!void {
    if (!present) return;
    try printParenList(w, ctx, " OPTIONS (", options, printFdwOption);
}

/// Print one HANDLER, VALIDATOR, or CONNECTION
/// clause when present.
fn printForeignFunctionClause(
    w: *Writer,
    ctx: Ctx,
    keyword: []const u8,
    clause: ?ast.ForeignFunctionClause,
) Writer.Error!void {
    const value = clause orelse return;
    switch (value) {
        .none => {
            try w.writeAll(" NO ");
            try w.writeAll(keyword);
        },
        .function => |name| {
            try w.writeByte(' ');
            try w.writeAll(keyword);
            try w.writeByte(' ');
            try printQualifiedName(w, ctx, name);
        },
    }
}

fn printCreateForeignDataWrapper(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.CreateForeignDataWrapper,
) Writer.Error!void {
    try w.writeAll("CREATE FOREIGN DATA WRAPPER ");
    try printName(w, ctx, v.name);
    try printForeignFunctionClause(w, ctx, "HANDLER", v.handler);
    try printForeignFunctionClause(w, ctx, "VALIDATOR", v.validator);
    try printForeignFunctionClause(w, ctx, "CONNECTION", v.connection);
    try printForeignOptions(w, ctx, v.options.constItems(), v.options_present);
}

fn printAlterForeignDataWrapper(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterForeignDataWrapper,
) Writer.Error!void {
    try w.writeAll("ALTER FOREIGN DATA WRAPPER ");
    try printName(w, ctx, v.name);
    switch (v.action) {
        .clauses => |clauses| {
            try printForeignFunctionClause(w, ctx, "HANDLER", clauses.handler);
            try printForeignFunctionClause(w, ctx, "VALIDATOR", clauses.validator);
            try printForeignFunctionClause(w, ctx, "CONNECTION", clauses.connection);
            try printForeignOptions(w, ctx, clauses.options.constItems(), clauses.options_present);
        },
        .owner_to => |role| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, role);
        },
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
    }
}

fn printCreateServer(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.CreateServer,
) Writer.Error!void {
    try w.writeAll("CREATE SERVER ");
    if (v.if_not_exists) try w.writeAll("IF NOT EXISTS ");
    try printName(w, ctx, v.name);
    if (v.type_) |type_| {
        try w.writeAll(" TYPE ");
        try printStringLiteral(w, ctx, type_);
    }
    if (v.version) |version| {
        try w.writeAll(" VERSION ");
        try printStringLiteral(w, ctx, version);
    }
    try w.writeAll(" FOREIGN DATA WRAPPER ");
    try printName(w, ctx, v.fdw);
    try printForeignOptions(w, ctx, v.options.constItems(), v.options_present);
}

fn printAlterServer(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterServer,
) Writer.Error!void {
    try w.writeAll("ALTER SERVER ");
    try printName(w, ctx, v.name);
    switch (v.action) {
        .clauses => |clauses| {
            if (clauses.version) |version| {
                try w.writeAll(" VERSION ");
                try printStringLiteral(w, ctx, version);
            }
            try printForeignOptions(w, ctx, clauses.options.constItems(), clauses.options_present);
        },
        .owner_to => |role| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, role);
        },
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
    }
}

/// Print the role a user mapping binds.
fn printUserMappingRole(
    w: *Writer,
    ctx: Ctx,
    role: ast.UserMappingRole,
) Writer.Error!void {
    switch (role) {
        .role => |name| try printName(w, ctx, name),
        .public => try w.writeAll("PUBLIC"),
        .current_role => try w.writeAll("CURRENT_ROLE"),
        .current_user => try w.writeAll("CURRENT_USER"),
        .session_user => try w.writeAll("SESSION_USER"),
        .user => try w.writeAll("USER"),
    }
}

fn printCreateUserMapping(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.CreateUserMapping,
) Writer.Error!void {
    try w.writeAll("CREATE USER MAPPING ");
    if (v.if_not_exists) try w.writeAll("IF NOT EXISTS ");
    try w.writeAll("FOR ");
    try printUserMappingRole(w, ctx, v.role);
    try w.writeAll(" SERVER ");
    try printName(w, ctx, v.server);
    try printForeignOptions(w, ctx, v.options.constItems(), v.options_present);
}

fn printAlterUserMapping(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterUserMapping,
) Writer.Error!void {
    try w.writeAll("ALTER USER MAPPING FOR ");
    try printUserMappingRole(w, ctx, v.role);
    try w.writeAll(" SERVER ");
    try printName(w, ctx, v.server);
    try printForeignOptions(w, ctx, v.options.constItems(), true);
}

fn printDropUserMapping(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.DropUserMapping,
) Writer.Error!void {
    try w.writeAll("DROP USER MAPPING ");
    if (v.if_exists) try w.writeAll("IF EXISTS ");
    try w.writeAll("FOR ");
    try printUserMappingRole(w, ctx, v.role);
    try w.writeAll(" SERVER ");
    try printName(w, ctx, v.server);
}

fn printCreateAccessMethod(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.CreateAccessMethod,
) Writer.Error!void {
    try w.writeAll("CREATE ACCESS METHOD ");
    try printName(w, ctx, v.name);
    try w.writeAll(switch (v.kind) {
        .index => " TYPE INDEX HANDLER ",
        .table => " TYPE TABLE HANDLER ",
    });
    try printQualifiedName(w, ctx, v.handler);
}

fn printCreateLanguage(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.CreateLanguage,
) Writer.Error!void {
    try w.writeAll("CREATE ");
    if (v.or_replace) try w.writeAll("OR REPLACE ");
    if (v.trusted) try w.writeAll("TRUSTED ");
    if (v.procedural) try w.writeAll("PROCEDURAL ");
    try w.writeAll("LANGUAGE ");
    try printName(w, ctx, v.name);
    if (v.handler) |handler| {
        try w.writeAll(" HANDLER ");
        try printQualifiedName(w, ctx, handler);
    }
    if (v.inline_handler) |handler| {
        try w.writeAll(" INLINE ");
        try printQualifiedName(w, ctx, handler);
    }
    if (v.validator) |validator| {
        try w.writeAll(" VALIDATOR ");
        try printQualifiedName(w, ctx, validator);
    }
}

fn printAlterLanguage(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterLanguage,
) Writer.Error!void {
    try w.writeAll("ALTER LANGUAGE ");
    try printName(w, ctx, v.name);
    switch (v.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |role| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, role);
        },
    }
}

fn printTablespaceOption(
    w: *Writer,
    ctx: Ctx,
    option: *const ast.TablespaceOption,
) Writer.Error!void {
    try printName(w, ctx, option.name);
    try w.writeAll(" = ");
    if (option.string) {
        try printStringLiteral(w, ctx, option.value);
    } else {
        try w.writeAll(option.value);
    }
}

fn printCreateTablespace(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.CreateTablespace,
) Writer.Error!void {
    try w.writeAll("CREATE TABLESPACE ");
    try printName(w, ctx, v.name);
    if (v.owner) |owner| {
        try w.writeAll(" OWNER ");
        try printName(w, ctx, owner);
    }
    try w.writeAll(" LOCATION ");
    try printStringLiteral(w, ctx, v.location);
    if (v.options_present) {
        try printParenList(w, ctx, " WITH (", v.options, printTablespaceOption);
    }
}

fn printAlterTablespace(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterTablespace,
) Writer.Error!void {
    try w.writeAll("ALTER TABLESPACE ");
    try printName(w, ctx, v.name);
    switch (v.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |role| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, role);
        },
        .set_options => |options| {
            try printParenList(w, ctx, " SET (", options, printTablespaceOption);
        },
        .reset_options => |names| {
            try printParenList(w, ctx, " RESET (", names, printName);
        },
    }
}

fn printCollationOption(
    w: *Writer,
    ctx: Ctx,
    opt: ast.CollationOption,
) Writer.Error!void {
    try printName(w, ctx, opt.name);
    try w.writeAll(" = ");
    switch (opt.value) {
        .string => |text| try printStringLiteral(w, ctx, text),
        .boolean => |b| try w.writeAll(if (b) "true" else "false"),
        .name => |name| try printName(w, ctx, name),
    }
}

fn printCreateCollation(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.CreateCollation,
) Writer.Error!void {
    try w.writeAll("CREATE COLLATION ");
    try printQualifiedName(w, ctx, v.name);
    if (v.from) |from| {
        try w.writeAll(" FROM ");
        try printCollationName(w, ctx, from);
    } else {
        try printParenList(w, ctx, " (", v.options, printCollationOption);
    }
}

fn printAlterCollation(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterCollation,
) Writer.Error!void {
    try w.writeAll("ALTER COLLATION ");
    try printCollationName(w, ctx, v.name);
    switch (v.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |role| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, role);
        },
        .set_schema => |schema| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, schema);
        },
        .refresh_version => try w.writeAll(" REFRESH VERSION"),
    }
}

fn printCreateConversion(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.CreateConversion,
) Writer.Error!void {
    try w.writeAll("CREATE ");
    if (v.is_default) try w.writeAll("DEFAULT ");
    try w.writeAll("CONVERSION ");
    try printQualifiedName(w, ctx, v.name);
    try w.writeAll(" FOR ");
    try printStringLiteral(w, ctx, v.source_encoding);
    try w.writeAll(" TO ");
    try printStringLiteral(w, ctx, v.target_encoding);
    try w.writeAll(" FROM ");
    try printQualifiedName(w, ctx, v.function);
}

fn printAlterConversion(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterConversion,
) Writer.Error!void {
    try w.writeAll("ALTER CONVERSION ");
    try printQualifiedName(w, ctx, v.name);
    switch (v.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |role| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, role);
        },
        .set_schema => |schema| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, schema);
        },
    }
}

fn printDatabaseOption(
    w: *Writer,
    ctx: Ctx,
    opt: ast.DatabaseOption,
) Writer.Error!void {
    // CONNECTION LIMIT prints as two words.
    const text = ctx.interner.str(opt.name.id);
    if (std.mem.eql(u8, text, "connection_limit")) {
        try w.writeAll("CONNECTION LIMIT");
    } else {
        try printName(w, ctx, opt.name);
    }
    if (opt.equals) try w.writeAll(" =");
    try w.writeAll(" ");
    switch (opt.value) {
        .string => |value| try printStringLiteral(w, ctx, value),
        .number => |value| try w.writeAll(value),
        .name => |name| try printName(w, ctx, name),
        .boolean => |b| try w.writeAll(if (b) "true" else "false"),
    }
}

fn printCreateDatabase(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.CreateDatabase,
) Writer.Error!void {
    try w.writeAll("CREATE DATABASE ");
    try printName(w, ctx, v.name);
    if (v.with_word) try w.writeAll(" WITH");
    for (v.options.constItems()) |opt| {
        try w.writeAll(" ");
        try printDatabaseOption(w, ctx, opt);
    }
}

fn printAlterDatabase(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterDatabase,
) Writer.Error!void {
    try w.writeAll("ALTER DATABASE ");
    try printName(w, ctx, v.name);
    switch (v.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |role| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, role);
        },
        .set_tablespace => |name| {
            try w.writeAll(" SET TABLESPACE ");
            try printName(w, ctx, name);
        },
        .set_parameter => |*clause| {
            try w.writeAll(" SET ");
            try printSetClauseBody(w, ctx, clause);
        },
        .reset_parameter => |parameter| {
            try w.writeAll(" RESET ");
            if (parameter) |qn| {
                try printQualifiedName(w, ctx, qn);
            } else {
                try w.writeAll("ALL");
            }
        },
        .with_options => |options| {
            try w.writeAll(" WITH");
            for (options.constItems()) |opt| {
                try w.writeAll(" ");
                try printDatabaseOption(w, ctx, opt);
            }
        },
        .refresh_collation_version => try w.writeAll(" REFRESH COLLATION VERSION"),
    }
}

fn printAlterSystem(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterSystem,
) Writer.Error!void {
    try w.writeAll("ALTER SYSTEM");
    switch (v.action) {
        .set_parameter => |*clause| {
            try w.writeAll(" SET ");
            try printSetClauseBody(w, ctx, clause);
        },
        .reset_parameter => |parameter| {
            try w.writeAll(" RESET ");
            if (parameter) |qn| {
                try printQualifiedName(w, ctx, qn);
            } else {
                try w.writeAll("ALL");
            }
        },
    }
}

fn printCreateEventTrigger(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.CreateEventTrigger,
) Writer.Error!void {
    try w.writeAll("CREATE EVENT TRIGGER ");
    try printName(w, ctx, v.name);
    try w.writeAll(" ON ");
    try printName(w, ctx, v.event);
    if (v.tags_present) {
        try w.writeAll(" WHEN TAG IN (");
        for (v.tags.constItems(), 0..) |tag, i| {
            if (i > 0) try w.writeAll(", ");
            try printStringLiteral(w, ctx, tag);
        }
        try w.writeAll(")");
    }
    try w.writeAll(if (v.procedure_word)
        " EXECUTE PROCEDURE "
    else
        " EXECUTE FUNCTION ");
    try printQualifiedName(w, ctx, v.function);
    try w.writeAll("()");
}

fn printAlterEventTrigger(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterEventTrigger,
) Writer.Error!void {
    try w.writeAll("ALTER EVENT TRIGGER ");
    try printName(w, ctx, v.name);
    switch (v.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |role| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, role);
        },
        .enable => |mode| try w.writeAll(switch (mode) {
            .enable => " ENABLE",
            .disable => " DISABLE",
            .enable_replica => " ENABLE REPLICA",
            .enable_always => " ENABLE ALWAYS",
        }),
    }
}

fn printStatisticsItem(
    w: *Writer,
    ctx: Ctx,
    item: ast.CreateStatistics.Item,
) Writer.Error!void {
    switch (item) {
        .column => |name| try printName(w, ctx, name),
        .expression => |expr| {
            try w.writeAll("(");
            try printExpr(w, ctx, expr);
            try w.writeAll(")");
        },
    }
}

fn printCreateStatistics(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.CreateStatistics,
) Writer.Error!void {
    try w.writeAll("CREATE STATISTICS");
    const parts = v.name.parts.constItems();
    const anonymous = parts.len == 1 and
        ctx.interner.str(parts[0].id).len == 0;
    if (!anonymous) {
        try w.writeAll(" ");
        try printQualifiedName(w, ctx, v.name);
    }
    if (v.kinds_present) {
        try printParenList(w, ctx, " (", v.kinds, printName);
    }
    try w.writeAll(" ON ");
    try printCommaList(w, ctx, v.items, ", ", printStatisticsItem);
    try w.writeAll(" FROM ");
    try printQualifiedName(w, ctx, v.table);
}

fn printAlterStatistics(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterStatistics,
) Writer.Error!void {
    try w.writeAll("ALTER STATISTICS ");
    try printQualifiedName(w, ctx, v.name);
    switch (v.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |role| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, role);
        },
        .set_schema => |schema| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, schema);
        },
        .set_statistics => |value| {
            try w.writeAll(" SET STATISTICS ");
            try w.writeAll(value);
        },
    }
}

fn printMemberTypes(
    w: *Writer,
    ctx: Ctx,
    types: anytype,
) Writer.Error!void {
    try w.writeAll("(");
    for (types.constItems(), 0..) |*ty, i| {
        if (i > 0) try w.writeAll(", ");
        try printTypeName(w, ctx, ty);
    }
    try w.writeAll(")");
}

fn printExtensionMember(
    w: *Writer,
    ctx: Ctx,
    member: ast.AlterExtension.Member,
) Writer.Error!void {
    const kind_text: []const u8 = switch (member.kind) {
        .access_method => "ACCESS METHOD ",
        .aggregate => "AGGREGATE ",
        .cast => "CAST ",
        .collation => "COLLATION ",
        .conversion => "CONVERSION ",
        .domain => "DOMAIN ",
        .event_trigger => "EVENT TRIGGER ",
        .foreign_data_wrapper => "FOREIGN DATA WRAPPER ",
        .foreign_table => "FOREIGN TABLE ",
        .function => "FUNCTION ",
        .materialized_view => "MATERIALIZED VIEW ",
        .operator => "OPERATOR ",
        .operator_class => "OPERATOR CLASS ",
        .operator_family => "OPERATOR FAMILY ",
        .procedure => "PROCEDURE ",
        .publication => "PUBLICATION ",
        .routine => "ROUTINE ",
        .schema => "SCHEMA ",
        .sequence => "SEQUENCE ",
        .server => "SERVER ",
        .statistics => "STATISTICS ",
        .table => "TABLE ",
        .tablespace => "TABLESPACE ",
        .text_search_configuration => "TEXT SEARCH CONFIGURATION ",
        .text_search_dictionary => "TEXT SEARCH DICTIONARY ",
        .text_search_parser => "TEXT SEARCH PARSER ",
        .text_search_template => "TEXT SEARCH TEMPLATE ",
        .transform => "TRANSFORM ",
        .type => "TYPE ",
        .view => "VIEW ",
    };
    try w.writeAll(kind_text);
    switch (member.kind) {
        .cast => {
            try w.writeAll("(");
            try printTypeName(w, ctx, &member.types.constItems()[0]);
            try w.writeAll(" AS ");
            try printTypeName(w, ctx, &member.types.constItems()[1]);
            try w.writeAll(")");
        },
        .transform => {
            try w.writeAll("FOR ");
            try printTypeName(w, ctx, &member.types.constItems()[0]);
            try w.writeAll(" LANGUAGE ");
            try printName(w, ctx, member.extra.?);
        },
        .operator => {
            try w.writeAll(member.operator);
            try w.writeAll(" ");
            try printMemberTypes(w, ctx, member.types);
        },
        .aggregate, .function, .procedure, .routine => {
            try printQualifiedName(w, ctx, member.name);
            try printMemberTypes(w, ctx, member.types);
        },
        .operator_class, .operator_family => {
            try printQualifiedName(w, ctx, member.name);
            try w.writeAll(" USING ");
            try printName(w, ctx, member.extra.?);
        },
        else => try printQualifiedName(w, ctx, member.name),
    }
}

fn printAlterExtension(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterExtension,
) Writer.Error!void {
    try w.writeAll("ALTER EXTENSION ");
    try printName(w, ctx, v.name);
    switch (v.action) {
        .update => |version| {
            try w.writeAll(" UPDATE");
            if (version) |text| {
                try w.writeAll(" TO ");
                try printStringLiteral(w, ctx, text);
            }
        },
        .set_schema => |schema| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, schema);
        },
        .add_member => |member| {
            try w.writeAll(" ADD ");
            try printExtensionMember(w, ctx, member);
        },
        .drop_member => |member| {
            try w.writeAll(" DROP ");
            try printExtensionMember(w, ctx, member);
        },
    }
}

fn printAlterOperatorClass(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterOperatorClass,
) Writer.Error!void {
    try w.writeAll(if (v.family)
        "ALTER OPERATOR FAMILY "
    else
        "ALTER OPERATOR CLASS ");
    try printQualifiedName(w, ctx, v.name);
    try w.writeAll(" USING ");
    try printName(w, ctx, v.method);
    switch (v.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |role| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, role);
        },
        .set_schema => |schema| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, schema);
        },
        .add_member => |member| {
            try w.writeAll(" ADD ");
            try printFamilyMember(w, ctx, member, true);
        },
        .drop_member => |member| {
            try w.writeAll(" DROP ");
            try printFamilyMember(w, ctx, member, false);
        },
    }
}

fn printFamilyMember(
    w: *Writer,
    ctx: Ctx,
    member: ast.AlterOperatorClass.Member,
    add: bool,
) Writer.Error!void {
    try w.writeAll(if (member.function) "FUNCTION " else "OPERATOR ");
    try w.writeAll(member.strategy);
    if (add and !member.function) {
        try w.writeAll(" ");
        try w.writeAll(member.operator);
        try w.writeAll(" ");
        try printMemberTypes(w, ctx, member.types);
    } else if (add and member.function) {
        try w.writeAll(" ");
        try printQualifiedName(w, ctx, member.name.?);
        try printMemberTypes(w, ctx, member.types);
    } else {
        try w.writeAll(" ");
        try printMemberTypes(w, ctx, member.types);
    }
}

fn printAlterSchema(
    w: *Writer,
    ctx: Ctx,
    v: *const ast.AlterSchema,
) Writer.Error!void {
    try w.writeAll("ALTER SCHEMA ");
    try printName(w, ctx, v.name);
    switch (v.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |role| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, role);
        },
    }
}

/// Print the kind words of a text search
/// object.
fn printTextSearchKind(w: *Writer, kind: ast.TextSearchKind) Writer.Error!void {
    try w.writeAll(enumText(ast.TextSearchKind, kind, .{
        .configuration = "TEXT SEARCH CONFIGURATION ",
        .dictionary = "TEXT SEARCH DICTIONARY ",
        .parser = "TEXT SEARCH PARSER ",
        .template = "TEXT SEARCH TEMPLATE ",
    }));
}

/// Print one text search option.
pub fn printTextSearchOption(
    w: *Writer,
    ctx: Ctx,
    option: *const ast.TextSearchOption,
) Writer.Error!void {
    try printName(w, ctx, option.name);
    try w.writeAll(" = ");
    switch (option.value) {
        .name => |name| try printQualifiedName(w, ctx, name),
        .string => |value| try printStringLiteral(w, ctx, value),
        .boolean => |value| try w.writeAll(if (value) "true" else "false"),
    }
}

/// Print CREATE TEXT SEARCH.
pub fn printCreateTextSearch(
    w: *Writer,
    ctx: Ctx,
    stmt: *const ast.CreateTextSearch,
) Writer.Error!void {
    try w.writeAll("CREATE ");
    try printTextSearchKind(w, stmt.kind);
    try printQualifiedName(w, ctx, stmt.name);
    try printParenList(w, ctx, " (", stmt.options, printTextSearchOption);
}

/// Print ALTER TEXT SEARCH.
pub fn printAlterTextSearch(
    w: *Writer,
    ctx: Ctx,
    stmt: *const ast.AlterTextSearch,
) Writer.Error!void {
    try w.writeAll("ALTER ");
    try printTextSearchKind(w, stmt.kind);
    try printQualifiedName(w, ctx, stmt.name);
    switch (stmt.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |name| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, name);
        },
        .set_schema => |name| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, name);
        },
        .dictionary_options => |options| {
            try printParenList(w, ctx, " (", options, printTextSearchOption);
        },
        .mapping => |mapping| {
            switch (mapping.mode) {
                .add => try w.writeAll(" ADD MAPPING"),
                .alter => try w.writeAll(" ALTER MAPPING"),
                .drop => {
                    try w.writeAll(" DROP MAPPING");
                    if (mapping.if_exists) try w.writeAll(" IF EXISTS");
                },
            }
            if (mapping.tokens.len > 0) {
                try w.writeAll(" FOR ");
                try printCommaList(w, ctx, mapping.tokens, ", ", printName);
            }
            if (mapping.replace_from) |old| {
                try w.writeAll(" REPLACE ");
                try printQualifiedName(w, ctx, old);
            }
            if (mapping.dictionaries.len > 0) {
                try w.writeAll(" WITH ");
                try printCommaList(w, ctx, mapping.dictionaries, ", ", printQualifiedName);
            }
        },
    }
}

/// Print CREATE TRANSFORM.
pub fn printCreateTransform(
    w: *Writer,
    ctx: Ctx,
    stmt: *const ast.CreateTransform,
) Writer.Error!void {
    try w.writeAll("CREATE ");
    if (stmt.or_replace) try w.writeAll("OR REPLACE ");
    try w.writeAll("TRANSFORM FOR ");
    try printTypeName(w, ctx, &stmt.type_name);
    try w.writeAll(" LANGUAGE ");
    try printName(w, ctx, stmt.language);
    try w.writeAll(" (");
    var joiner: Joiner = .{ .sep = ", " };
    if (stmt.from_function) |sig| {
        try joiner.next(w);
        try w.writeAll("FROM SQL WITH FUNCTION ");
        try printGrantFunctionSignature(w, ctx, &sig);
    }
    if (stmt.to_function) |sig| {
        try joiner.next(w);
        try w.writeAll("TO SQL WITH FUNCTION ");
        try printGrantFunctionSignature(w, ctx, &sig);
    }
    try w.writeByte(')');
}

/// Print ALTER TRIGGER.
pub fn printAlterTrigger(w: *Writer, ctx: Ctx, stmt: *const ast.AlterTrigger) Writer.Error!void {
    try w.writeAll("ALTER TRIGGER ");
    try printName(w, ctx, stmt.name);
    try w.writeAll(" ON ");
    try printQualifiedName(w, ctx, stmt.table);
    switch (stmt.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .depends_on_extension => |name| {
            try w.writeAll(" DEPENDS ON EXTENSION ");
            try printName(w, ctx, name);
        },
        .no_depends_on_extension => |name| {
            try w.writeAll(" NO DEPENDS ON EXTENSION ");
            try printName(w, ctx, name);
        },
    }
}

/// Print ALTER VIEW.
pub fn printAlterView(w: *Writer, ctx: Ctx, stmt: *const ast.AlterView) Writer.Error!void {
    try w.writeAll("ALTER VIEW ");
    if (stmt.if_exists) try w.writeAll("IF EXISTS ");
    try printQualifiedName(w, ctx, stmt.name);
    switch (stmt.action) {
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |name| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, name);
        },
        .set_schema => |name| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, name);
        },
        .set_storage_params => |params| try printParenList(w, ctx, " SET (", params, printStorageParam),
        .reset_storage_params => |names| try printParenList(w, ctx, " RESET (", names, printQualifiedName),
        .alter_column => |alter_column| {
            try w.writeAll(" ALTER COLUMN ");
            try printName(w, ctx, alter_column.column);
            if (alter_column.set_default) |expr| {
                try w.writeAll(" SET DEFAULT ");
                try writeExpr(w, ctx, expr, 0);
            } else {
                try w.writeAll(" DROP DEFAULT");
            }
        },
        .rename_column => |rename| {
            try w.writeAll(" RENAME COLUMN ");
            try printName(w, ctx, rename.from);
            try w.writeAll(" TO ");
            try printName(w, ctx, rename.to);
        },
    }
}

/// Print ALTER LARGE OBJECT.
pub fn printAlterLargeObject(w: *Writer, ctx: Ctx, stmt: *const ast.AlterLargeObject) Writer.Error!void {
    try w.writeAll("ALTER LARGE OBJECT ");
    try w.writeAll(stmt.oid);
    try w.writeAll(" OWNER TO ");
    try printName(w, ctx, stmt.owner);
}

/// Print ALTER DEFAULT PRIVILEGES.
pub fn printAlterDefaultPrivileges(w: *Writer, ctx: Ctx, stmt: *const ast.AlterDefaultPrivileges) Writer.Error!void {
    try w.writeAll("ALTER DEFAULT PRIVILEGES");
    try printOptKeywordList(w, ctx, " FOR ROLE ", stmt.for_roles, printName);
    try printOptKeywordList(w, ctx, " IN SCHEMA ", stmt.schemas, printName);
    try w.writeAll(if (stmt.revoke) " REVOKE " else " GRANT ");
    if (stmt.grant_option_for) try w.writeAll("GRANT OPTION FOR ");
    if (stmt.all) |columns| {
        try w.writeAll("ALL");
        if (stmt.privileges_word) try w.writeAll(" PRIVILEGES");
        try printOptParenList(w, ctx, " (", columns, printName);
    } else {
        try printCommaList(w, ctx, stmt.privileges, ", ", printPrivilege);
    }
    try w.writeAll(" ON ");
    try w.writeAll(enumText(ast.AlterDefaultPrivileges.Target, stmt.target, .{
        .tables = "TABLES",
        .sequences = "SEQUENCES",
        .functions = "FUNCTIONS",
        .routines = "ROUTINES",
        .types = "TYPES",
        .schemas = "SCHEMAS",
        .large_objects = "LARGE OBJECTS",
    }));
    try w.writeAll(if (stmt.revoke) " FROM " else " TO ");
    try printCommaList(w, ctx, stmt.grantees, ", ", printGrantee);
    if (stmt.with_grant_option) try w.writeAll(" WITH GRANT OPTION");
    try printOptBehavior(w, stmt.behavior);
}

fn printDrop(w: *Writer, ctx: Ctx, d: *const ast.Drop) Writer.Error!void {
    try w.writeAll("DROP ");
    try w.writeAll(enumText(@TypeOf(d.kind), d.kind, .{
        .table = "TABLE ",
        .index = "INDEX ",
        .view = "VIEW ",
        .trigger = "TRIGGER ",
        .function = "FUNCTION ",
        .procedure = "PROCEDURE ",
        .type = "TYPE ",
        .domain = "DOMAIN ",
        .schema = "SCHEMA ",
        .sequence = "SEQUENCE ",
        .extension = "EXTENSION ",
        .cast = "CAST ",
        .operator = "OPERATOR ",
        .aggregate = "AGGREGATE ",
        .operator_class = "OPERATOR CLASS ",
        .operator_family = "OPERATOR FAMILY ",
        .materialized_view = "MATERIALIZED VIEW ",
        .rule = "RULE ",
        .policy = "POLICY ",
        .role = "ROLE ",
        .user = "USER ",
        .group = "GROUP ",
        .publication = "PUBLICATION ",
        .subscription = "SUBSCRIPTION ",
        .foreign_data_wrapper = "FOREIGN DATA WRAPPER ",
        .server = "SERVER ",
        .foreign_table = "FOREIGN TABLE ",
        .access_method = "ACCESS METHOD ",
        .language = "LANGUAGE ",
        .tablespace = "TABLESPACE ",
        .collation = "COLLATION ",
        .conversion = "CONVERSION ",
        .database = "DATABASE ",
        .event_trigger = "EVENT TRIGGER ",
        .event = "EVENT ",
        .statistics = "STATISTICS ",
        .routine = "ROUTINE ",
        .text_search_configuration = "TEXT SEARCH CONFIGURATION ",
        .text_search_dictionary = "TEXT SEARCH DICTIONARY ",
        .text_search_parser = "TEXT SEARCH PARSER ",
        .text_search_template = "TEXT SEARCH TEMPLATE ",
        .transform = "TRANSFORM ",
    }));
    if (d.concurrently) try w.writeAll("CONCURRENTLY ");
    if (d.if_exists) try w.writeAll("IF EXISTS ");
    switch (d.kind) {
        .function, .procedure, .routine => {
            try printCommaList(w, ctx, d.signatures, ", ", printFunctionSignature);
        },
        .aggregate => {
            try printCommaList(w, ctx, d.aggregates, ", ", printAggregateSignature);
        },
        .operator => {
            try printCommaList(w, ctx, d.operators, ", ", printOperatorSignature);
        },
        .transform => {
            const transform = d.transform.?;
            try w.writeAll("FOR ");
            try printTypeName(w, ctx, &transform.type_name);
            try w.writeAll(" LANGUAGE ");
            try printName(w, ctx, transform.language);
        },
        .cast => {
            const cast = d.cast.?;
            try w.writeByte('(');
            try printTypeName(w, ctx, &cast.source);
            try w.writeAll(" AS ");
            try printTypeName(w, ctx, &cast.target);
            try w.writeByte(')');
        },
        else => {
            try printCommaList(w, ctx, d.names, ", ", printQualifiedName);
            try printOptKeywordQualifiedName(w, ctx, " ON ", d.on_table);
            try printOptKeywordName(w, ctx, " USING ", d.method);
        },
    }
    if (d.force) try w.writeAll(" WITH (FORCE)");
    try printOptBehavior(w, d.behavior);
}

fn printAlterTable(w: *Writer, ctx: Ctx, at: *const ast.AlterTable) Writer.Error!void {
    return printAlterTableForm(w, ctx, at, false);
}

fn printAlterTableForm(w: *Writer, ctx: Ctx, at: *const ast.AlterTable, foreign: bool) Writer.Error!void {
    try w.writeAll(if (foreign) "ALTER FOREIGN TABLE " else "ALTER TABLE ");
    if (at.if_exists) try w.writeAll("IF EXISTS ");
    if (at.only) try w.writeAll("ONLY ");
    if (at.all_in_tablespace) |ts| {
        try w.writeAll("ALL IN TABLESPACE ");
        try printName(w, ctx, ts);
        try printOptKeywordList(w, ctx, " OWNED BY ", at.owned_by, printName);
        try w.writeByte(' ');
        try printCommaList(w, ctx, at.actions, ", ", printAlterAction);
        if (at.nowait) try w.writeAll(" NOWAIT");
        return;
    }
    try printQualifiedName(w, ctx, at.name);
    if (at.star) try w.writeAll(" *");
    try w.writeByte(' ');
    try printCommaList(w, ctx, at.actions, ", ", printAlterAction);
}

fn printAlterIndex(w: *Writer, ctx: Ctx, ai: *const ast.AlterIndex) Writer.Error!void {
    try w.writeAll("ALTER INDEX ");
    if (ai.all_in_tablespace) |ts| {
        try w.writeAll("ALL IN TABLESPACE ");
        try printName(w, ctx, ts);
        try printOptKeywordList(w, ctx, " OWNED BY ", ai.owned_by, printName);
        try w.writeByte(' ');
        try printAlterIndexAction(w, ctx, &ai.action);
        if (ai.nowait) try w.writeAll(" NOWAIT");
        return;
    }
    if (ai.if_exists) try w.writeAll("IF EXISTS ");
    try printQualifiedName(w, ctx, ai.name.?);
    try w.writeByte(' ');
    try printAlterIndexAction(w, ctx, &ai.action);
}

fn printAlterIndexAction(
    w: *Writer,
    ctx: Ctx,
    action: *const ast.AlterIndex.Action,
) Writer.Error!void {
    switch (action.*) {
        .rename_to => |name| {
            try w.writeAll("RENAME TO ");
            try printName(w, ctx, name);
        },
        .set_tablespace => |name| {
            try w.writeAll("SET TABLESPACE ");
            try printName(w, ctx, name);
        },
        .set_storage_params => |params| {
            try printParenList(w, ctx, "SET (", params, printStorageParam);
        },
        .reset_storage_params => |names| {
            try printParenList(w, ctx, "RESET (", names, printQualifiedName);
        },
        .attach_partition => |name| {
            try w.writeAll("ATTACH PARTITION ");
            try printQualifiedName(w, ctx, name);
        },
        .owner_to => |name| {
            try w.writeAll("OWNER TO ");
            try printName(w, ctx, name);
        },
        .depends_on_extension => |dep| {
            if (dep.negated) try w.writeAll("NO ");
            try w.writeAll("DEPENDS ON EXTENSION ");
            try printName(w, ctx, dep.name);
        },
        .alter_column => |*ac| {
            try w.writeAll("ALTER COLUMN ");
            switch (ac.column) {
                .name => |name| try printName(w, ctx, name),
                .number => |n| try w.print("{d}", .{n}),
            }
            switch (ac.action) {
                .set_statistics => |n| try w.print(" SET STATISTICS {d}", .{n}),
                .set_options => |params| {
                    try printParenList(w, ctx, " SET (", params, printStorageParam);
                },
                .reset_options => |names| {
                    try printParenList(w, ctx, " RESET (", names, printQualifiedName);
                },
            }
        },
    }
}

/// Print one OPTIONS (...) element.
pub fn printFdwOption(
    w: *Writer,
    ctx: Ctx,
    option: *const ast.AlterTable.FdwOption,
) Writer.Error!void {
    try w.writeAll(enumText(@TypeOf(option.op), option.op, .{
        .none = "",
        .add = "ADD ",
        .set = "SET ",
        .drop = "DROP ",
    }));
    try printName(w, ctx, option.name);
    if (option.value) |value| {
        try w.writeByte(' ');
        try printStringLiteral(w, ctx, value);
    }
}

fn printReindex(
    w: *Writer,
    ctx: Ctx,
    r: *const ast.Statement.Reindex,
) Writer.Error!void {
    try w.writeAll("REINDEX");
    if (r.verbose or r.tablespace != null or
        (r.concurrently and r.kind == .bare))
    {
        try w.writeAll(" (");
        var joiner: Joiner = .{ .sep = ", " };
        if (r.verbose) {
            try joiner.next(w);
            try w.writeAll("VERBOSE");
        }
        if (r.concurrently and r.kind == .bare) {
            try joiner.next(w);
            try w.writeAll("CONCURRENTLY");
        }
        if (r.tablespace) |ts| {
            try joiner.next(w);
            try w.writeAll("TABLESPACE ");
            try printName(w, ctx, ts);
        }
        try w.writeByte(')');
    }
    try w.writeAll(enumText(@TypeOf(r.kind), r.kind, .{
        .bare = "",
        .index = " INDEX",
        .table = " TABLE",
        .schema = " SCHEMA",
        .database = " DATABASE",
        .system = " SYSTEM",
    }));
    if (r.concurrently and r.kind != .bare) {
        try w.writeAll(" CONCURRENTLY");
    }
    try printOptKeywordQualifiedName(w, ctx, " ", r.name);
}

fn printAlterSequence(
    w: *Writer,
    ctx: Ctx,
    as: *const ast.AlterSequence,
) Writer.Error!void {
    try w.writeAll("ALTER SEQUENCE ");
    if (as.if_exists) try w.writeAll("IF EXISTS ");
    try printQualifiedName(w, ctx, as.name);
    switch (as.action) {
        .options => |*options| {
            if (options.data_type) |*ty| {
                try w.writeAll(" AS ");
                try printTypeName(w, ctx, ty);
            }
            try w.writeByte(' ');
            try printSequenceOptionList(w, ctx, &options.options, false);
        },
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |name| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, name);
        },
        .set_schema => |name| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, name);
        },
        .set_logged => |logged| {
            try w.writeAll(if (logged) " SET LOGGED" else " SET UNLOGGED");
        },
    }
}

fn printAttributeAction(
    w: *Writer,
    ctx: Ctx,
    action: *const ast.AlterType.AttributeAction,
) Writer.Error!void {
    switch (action.*) {
        .add => |*add| {
            try w.writeAll("ADD ATTRIBUTE ");
            if (add.if_not_exists) try w.writeAll("IF NOT EXISTS ");
            try printName(w, ctx, add.name);
            try w.writeByte(' ');
            try printTypeName(w, ctx, &add.type_name);
            try printOptKeywordCollation(w, ctx, " COLLATE ", add.collate);
            try printOptBehavior(w, add.behavior);
        },
        .alter => |*alter| {
            try w.writeAll("ALTER ATTRIBUTE ");
            try printName(w, ctx, alter.name);
            try w.writeAll(" SET DATA TYPE ");
            try printTypeName(w, ctx, &alter.type_name);
            try printOptKeywordCollation(w, ctx, " COLLATE ", alter.collate);
            try printOptBehavior(w, alter.behavior);
        },
        .drop => |*drop| {
            try w.writeAll("DROP ATTRIBUTE ");
            if (drop.if_exists) try w.writeAll("IF EXISTS ");
            try printName(w, ctx, drop.name);
            try printOptBehavior(w, drop.behavior);
        },
    }
}

fn printAlterType(
    w: *Writer,
    ctx: Ctx,
    at: *const ast.AlterType,
) Writer.Error!void {
    try w.writeAll("ALTER TYPE ");
    try printQualifiedName(w, ctx, at.name);
    switch (at.action) {
        .add_value => |*add| {
            try w.writeAll(" ADD VALUE ");
            if (add.if_not_exists) try w.writeAll("IF NOT EXISTS ");
            try printStringLiteral(w, ctx, add.value);
            if (add.position) |position| {
                try w.writeAll(if (position.before) " BEFORE " else " AFTER ");
                try printStringLiteral(w, ctx, position.value);
            }
        },
        .rename_value => |*rename| {
            try w.writeAll(" RENAME VALUE ");
            try printStringLiteral(w, ctx, rename.from);
            try w.writeAll(" TO ");
            try printStringLiteral(w, ctx, rename.to);
        },
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .set_schema => |name| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, name);
        },
        .owner_to => |name| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, name);
        },
        .rename_attribute => |*rename| {
            try w.writeAll(" RENAME ATTRIBUTE ");
            try printName(w, ctx, rename.from);
            try w.writeAll(" TO ");
            try printName(w, ctx, rename.to);
        },
        .attribute_actions => |actions| {
            try w.writeByte(' ');
            try printCommaList(w, ctx, actions, ", ", printAttributeAction);
        },
    }
}

fn printAlterDomain(
    w: *Writer,
    ctx: Ctx,
    ad: *const ast.AlterDomain,
) Writer.Error!void {
    try w.writeAll("ALTER DOMAIN ");
    try printQualifiedName(w, ctx, ad.name);
    switch (ad.action) {
        .set_default => |e| {
            try w.writeAll(" SET DEFAULT ");
            try writeExpr(w, ctx, e, 0);
        },
        .drop_default => try w.writeAll(" DROP DEFAULT"),
        .set_not_null => try w.writeAll(" SET NOT NULL"),
        .drop_not_null => try w.writeAll(" DROP NOT NULL"),
        .add_constraint => |*add| {
            try w.writeAll(" ADD ");
            try printDomainConstraint(w, ctx, &add.constraint);
            if (add.not_valid) try w.writeAll(" NOT VALID");
        },
        .drop_constraint => |*drop| {
            try w.writeAll(" DROP CONSTRAINT ");
            if (drop.if_exists) try w.writeAll("IF EXISTS ");
            try printName(w, ctx, drop.name);
            try printOptBehavior(w, drop.behavior);
        },
        .validate_constraint => |name| {
            try w.writeAll(" VALIDATE CONSTRAINT ");
            try printName(w, ctx, name);
        },
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .rename_constraint => |*rename| {
            try w.writeAll(" RENAME CONSTRAINT ");
            try printName(w, ctx, rename.from);
            try w.writeAll(" TO ");
            try printName(w, ctx, rename.to);
        },
        .owner_to => |name| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, name);
        },
        .set_schema => |name| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, name);
        },
    }
}

fn printAlterFunction(
    w: *Writer,
    ctx: Ctx,
    af: *const ast.AlterFunction,
) Writer.Error!void {
    try w.writeAll(if (af.routine)
        "ALTER ROUTINE "
    else if (af.procedure)
        "ALTER PROCEDURE "
    else
        "ALTER FUNCTION ");
    try printFunctionSignature(w, ctx, &af.signature);
    switch (af.action) {
        .options => |*options| {
            try printFunctionOptions(w, ctx, &options.options);
            for (options.resets.constItems()) |*reset| {
                try w.writeAll(" RESET ");
                switch (reset.*) {
                    .all => try w.writeAll("ALL"),
                    .parameter => |name| try printQualifiedName(w, ctx, name),
                }
            }
        },
        .rename_to => |name| {
            try w.writeAll(" RENAME TO ");
            try printName(w, ctx, name);
        },
        .owner_to => |name| {
            try w.writeAll(" OWNER TO ");
            try printName(w, ctx, name);
        },
        .set_schema => |name| {
            try w.writeAll(" SET SCHEMA ");
            try printName(w, ctx, name);
        },
        .depends_on_extension => |dep| {
            if (dep.negated) try w.writeAll(" NO");
            try w.writeAll(" DEPENDS ON EXTENSION ");
            try printName(w, ctx, dep.name);
        },
    }
}

fn printBegin(w: *Writer, ctx: Ctx, b: *const ast.Begin) Writer.Error!void {
    try w.writeAll("BEGIN");
    if (b.mode) |mode| {
        try w.writeAll(enumText(@TypeOf(mode), mode, .{
            .deferred = " DEFERRED",
            .immediate = " IMMEDIATE",
            .exclusive = " EXCLUSIVE",
        }));
    }
    if (b.name) |name| {
        try w.writeAll(" TRANSACTION ");
        try printName(w, ctx, name);
    }
    const has_modes = b.isolation != null or b.access != null or b.deferrable != null;
    if (has_modes) {
        if (b.name == null) try w.writeAll(" TRANSACTION");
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

fn printExplain(w: *Writer, ctx: Ctx, ex: *const ast.Explain) Writer.Error!void {
    try w.writeAll("EXPLAIN");
    if (ex.query_plan) try w.writeAll(" QUERY PLAN");
    if (ex.analyze) try w.writeAll(" ANALYZE");
    if (ex.verbose) try w.writeAll(" VERBOSE");
    if (ex.format) |format| {
        try w.writeAll(enumText(@TypeOf(format), format, .{
            .json = " FORMAT = JSON",
            .tree = " FORMAT = TREE",
            .traditional = " FORMAT = TRADITIONAL",
        }));
    }
    try printOptParenList(w, ctx, " (", ex.options, printExplainOption);
    try w.writeByte(' ');
    try printStatement(w, ctx, ex.statement);
}

fn printPragma(w: *Writer, ctx: Ctx, p: *const ast.Pragma) Writer.Error!void {
    try w.writeAll("PRAGMA ");
    if (p.schema) |schema| {
        try printName(w, ctx, schema);
        try w.writeByte('.');
    }
    try printName(w, ctx, p.name);
    switch (p.arg) {
        .none => {},
        .eq => |e| {
            try w.writeByte('=');
            try writeExpr(w, ctx, e, 0);
        },
        .paren => |e| try printParenExpr(w, ctx, e),
    }
}

fn printVacuum(w: *Writer, ctx: Ctx, v: *const ast.Statement.Vacuum) Writer.Error!void {
    try w.writeAll("VACUUM");
    if (v.options.len != 0) {
        try w.writeByte(' ');
        try printOptionList(w, ctx, v.options.constItems());
    }
    if (v.tables.len != 0) {
        try w.writeByte(' ');
        try printMaintenanceTables(w, ctx, v.tables.constItems());
    }
    if (v.schema) |schema| {
        try w.writeByte(' ');
        try printName(w, ctx, schema);
    }
    if (v.into) |into| {
        try w.writeAll(" INTO ");
        try writeExpr(w, ctx, into, 0);
    }
}

fn printAttach(w: *Writer, ctx: Ctx, a: *const ast.Statement.Attach) Writer.Error!void {
    try w.writeAll("ATTACH ");
    try writeExpr(w, ctx, a.expr, 0);
    try w.writeAll(" AS ");
    try printName(w, ctx, a.name);
    try printOptKeywordExpr(w, ctx, " KEY ", a.key);
}

pub fn printTriggerEvent(w: *Writer, ctx: Ctx, event: *const ast.CreateTrigger.Event) Writer.Error!void {
    switch (event.*) {
        .insert => try w.writeAll("INSERT"),
        .delete => try w.writeAll("DELETE"),
        .truncate => try w.writeAll("TRUNCATE"),
        .update => |cols| {
            try w.writeAll("UPDATE");
            try printOptKeywordList(w, ctx, " OF ", cols, printName);
        },
    }
}

pub fn printBodyStatement(w: *Writer, ctx: Ctx, stmt: *const ast.Statement) Writer.Error!void {
    try printStatement(w, ctx, stmt);
    try w.writeByte(';');
}

pub fn printExplainOption(w: *Writer, ctx: Ctx, opt: *const ast.Explain.Option) Writer.Error!void {
    try printName(w, ctx, opt.name);
    if (opt.value) |value| {
        try w.writeByte(' ');
        try w.writeAll(value);
    }
}

pub fn printTableRef(w: *Writer, ctx: Ctx, ref: *const ast.TableExpr.TableRef) Writer.Error!void {
    if (ref.only) try w.writeAll("ONLY ");
    if (ref.only_paren) try w.writeByte('(');
    try printQualifiedName(w, ctx, ref.name);
    if (ref.only_paren) try w.writeByte(')');
    if (ref.star) try w.writeAll(" *");
    if (ref.alias) |alias| try printTableAlias(w, ctx, alias);
    if (ref.tablesample) |sample| {
        try w.writeAll(" TABLESAMPLE ");
        try printQualifiedName(w, ctx, sample.method);
        try w.writeAll(" (");
        for (sample.args.constItems(), 0..) |arg, i| {
            if (i > 0) try w.writeAll(", ");
            try expr_mod.writeExpr(w, ctx, arg, 0);
        }
        try w.writeByte(')');
        if (sample.repeatable) |seed| {
            try w.writeAll(" REPEATABLE (");
            try expr_mod.writeExpr(w, ctx, seed, 0);
            try w.writeByte(')');
        }
    }
    if (ref.mysql_partitions.len > 0) {
        try w.writeAll(" PARTITION (");
        for (ref.mysql_partitions, 0..) |part, i| {
            if (i > 0) try w.writeAll(", ");
            try printName(w, ctx, part);
        }
        try w.writeByte(')');
    }
    try printMysqlOptions(w, ctx, ref.mysql_hints);
    if (ref.indexed_by) |idx| {
        try w.writeAll(" INDEXED BY ");
        try printName(w, ctx, idx);
    } else if (ref.not_indexed) {
        try w.writeAll(" NOT INDEXED");
    }
}

fn printColumnDefPtr(
    w: *Writer,
    ctx: Ctx,
    def: *const ast.ColumnDef,
) Writer.Error!void {
    try printColumnDef(w, ctx, def);
}

fn printColumnPosition(
    w: *Writer,
    ctx: Ctx,
    position: ?ast.AlterTable.ColumnPosition,
) Writer.Error!void {
    if (position) |pos| {
        switch (pos) {
            .first => try w.writeAll(" FIRST"),
            .after => |name| {
                try w.writeAll(" AFTER ");
                try printName(w, ctx, name);
            },
        }
    }
}

fn printMysqlPartitionAction(
    w: *Writer,
    ctx: Ctx,
    pa: *const ast.AlterTable.MysqlPartitionAction,
) Writer.Error!void {
    try w.writeAll(switch (pa.kind) {
        .add => "ADD PARTITION",
        .drop => "DROP PARTITION ",
        .coalesce => "COALESCE PARTITION ",
        .reorganize => "REORGANIZE PARTITION ",
        .analyze => "ANALYZE PARTITION ",
        .check => "CHECK PARTITION ",
        .optimize => "OPTIMIZE PARTITION ",
        .rebuild => "REBUILD PARTITION ",
        .repair => "REPAIR PARTITION ",
        .truncate => "TRUNCATE PARTITION ",
        .exchange => "EXCHANGE PARTITION ",
    });
    if (pa.all) try w.writeAll("ALL");
    if (pa.names.len > 0) {
        try printCommaList(w, ctx, pa.names, ", ", printName);
    }
    if (pa.count) |count| try writeExpr(w, ctx, count, 0);
    if (pa.kind == .reorganize) try w.writeAll(" INTO");
    if (pa.definitions.len > 0) {
        try w.writeAll(" (");
        for (pa.definitions, 0..) |option, idx| {
            if (idx > 0) try w.writeAll(", ");
            try printMysqlOption(w, ctx, option);
        }
        try w.writeByte(')');
    }
    if (pa.table) |table| {
        try w.writeAll(" WITH TABLE ");
        try printQualifiedName(w, ctx, table);
    }
    if (pa.validation) |validation| {
        try w.writeAll(if (validation)
            " WITH VALIDATION"
        else
            " WITHOUT VALIDATION");
    }
}

pub fn printAlterAction(w: *Writer, ctx: Ctx, action: *const ast.AlterTable.Action) Writer.Error!void {
    switch (action.*) {
        .add_column => |*ac| {
            try w.writeAll("ADD COLUMN ");
            if (ac.if_not_exists) try w.writeAll("IF NOT EXISTS ");
            try printColumnDef(w, ctx, &ac.column);
            try printColumnPosition(w, ctx, ac.position);
        },
        .drop_column => |*dc| {
            try w.writeAll("DROP COLUMN ");
            if (dc.if_exists) try w.writeAll("IF EXISTS ");
            try printName(w, ctx, dc.name);
            try printOptBehavior(w, dc.behavior);
        },
        .rename_to => |name| {
            try w.writeAll("RENAME TO ");
            try printName(w, ctx, name);
        },
        .rename_column => |*rc| {
            try w.writeAll("RENAME COLUMN ");
            try printName(w, ctx, rc.from);
            try w.writeAll(" TO ");
            try printName(w, ctx, rc.to);
        },
        .alter_column => |*ac| {
            try w.writeAll("ALTER COLUMN ");
            try printName(w, ctx, ac.name);
            switch (ac.action) {
                .set_type => |*st| {
                    try w.writeAll(" SET DATA TYPE ");
                    try printTypeName(w, ctx, &st.type_name);
                    try printOptKeywordCollation(w, ctx, " COLLATE ", st.collate);
                    try printOptKeywordExpr(w, ctx, " USING ", st.using);
                },
                .set_default => |e| {
                    try w.writeAll(" SET DEFAULT ");
                    try writeExpr(w, ctx, e, 0);
                },
                .drop_default => try w.writeAll(" DROP DEFAULT"),
                .set_not_null => try w.writeAll(" SET NOT NULL"),
                .drop_not_null => try w.writeAll(" DROP NOT NULL"),
                .add_identity => |*add| {
                    try w.writeAll(if (add.always)
                        " ADD GENERATED ALWAYS AS IDENTITY"
                    else
                        " ADD GENERATED BY DEFAULT AS IDENTITY");
                    if (add.options) |*o| try printSequenceOptions(w, ctx, o);
                },
                .drop_identity => |*drop| {
                    try w.writeAll(" DROP IDENTITY");
                    if (drop.if_exists) try w.writeAll(" IF EXISTS");
                },
                .set_identity => |*set_id| {
                    try w.writeByte(' ');
                    var joiner: Joiner = .{ .sep = " " };
                    if (set_id.generated_always) |always| {
                        try joiner.next(w);
                        try w.writeAll(if (always)
                            "SET GENERATED ALWAYS"
                        else
                            "SET GENERATED BY DEFAULT");
                    }
                    // Options print only when at least
                    // one was written; the span alone
                    // does not count.
                    const o = &set_id.options;
                    const has_options = o.increment != null or o.min_value != null or
                        o.max_value != null or o.start != null or o.cache != null or
                        o.cycle != null or o.restart != null or o.owned_by != null or
                        o.sequence_name != null;
                    if (has_options) {
                        try joiner.next(w);
                        try printSequenceOptionList(w, ctx, o, true);
                    }
                },
                .set_storage => |name| {
                    try w.writeAll(" SET STORAGE ");
                    try printName(w, ctx, name);
                },
                .set_statistics => |n| {
                    try w.print(" SET STATISTICS {d}", .{n});
                },
                .set_options => |params| {
                    try printParenList(w, ctx, " SET (", params, printStorageParam);
                },
                .reset_options => |names| {
                    try printParenList(w, ctx, " RESET (", names, printQualifiedName);
                },
                .drop_expression => |*drop| {
                    try w.writeAll(" DROP EXPRESSION");
                    if (drop.if_exists) try w.writeAll(" IF EXISTS");
                },
                .set_expression => |e| {
                    try w.writeAll(" SET EXPRESSION AS (");
                    try writeExpr(w, ctx, e, 0);
                    try w.writeByte(')');
                },
                .fdw_options => |options| {
                    try printParenList(w, ctx, " OPTIONS (", options, printFdwOption);
                },
            }
        },
        .add_constraint => |*c| {
            try w.writeAll("ADD ");
            try printTableConstraint(w, ctx, c);
        },
        .drop_constraint => |*dc| {
            try w.writeAll("DROP CONSTRAINT ");
            if (dc.if_exists) try w.writeAll("IF EXISTS ");
            try printName(w, ctx, dc.name);
            try printOptBehavior(w, dc.behavior);
        },
        .attach_partition => |*attach| {
            try w.writeAll("ATTACH PARTITION ");
            try printQualifiedName(w, ctx, attach.name);
            try w.writeByte(' ');
            try printPartitionBound(w, ctx, &attach.bound);
        },
        .detach_partition => |*detach| {
            try w.writeAll("DETACH PARTITION ");
            try printQualifiedName(w, ctx, detach.name);
            try w.writeAll(enumText(@TypeOf(detach.mode), detach.mode, .{
                .plain = "",
                .concurrently = " CONCURRENTLY",
                .finalize = " FINALIZE",
            }));
        },
        .validate_constraint => |name| {
            try w.writeAll("VALIDATE CONSTRAINT ");
            try printName(w, ctx, name);
        },
        .rename_constraint => |*rc| {
            try w.writeAll("RENAME CONSTRAINT ");
            try printName(w, ctx, rc.from);
            try w.writeAll(" TO ");
            try printName(w, ctx, rc.to);
        },
        .alter_constraint => |*ac| {
            try w.writeAll("ALTER CONSTRAINT ");
            try printName(w, ctx, ac.name);
            if (ac.deferrable) |d| {
                try w.writeAll(if (d) " DEFERRABLE" else " NOT DEFERRABLE");
            }
            if (ac.initially) |initially| {
                try w.writeAll(switch (initially) {
                    .deferred => " INITIALLY DEFERRED",
                    .immediate => " INITIALLY IMMEDIATE",
                });
            }
        },
        .owner_to => |name| {
            try w.writeAll("OWNER TO ");
            try printName(w, ctx, name);
        },
        .set_schema => |name| {
            try w.writeAll("SET SCHEMA ");
            try printName(w, ctx, name);
        },
        .row_level_security => |mode| {
            try w.writeAll(enumText(@TypeOf(mode), mode, .{
                .enable = "ENABLE ROW LEVEL SECURITY",
                .disable = "DISABLE ROW LEVEL SECURITY",
                .force = "FORCE ROW LEVEL SECURITY",
                .no_force = "NO FORCE ROW LEVEL SECURITY",
            }));
        },
        .cluster_on => |name| {
            try w.writeAll("CLUSTER ON ");
            try printName(w, ctx, name);
        },
        .set_without_cluster => try w.writeAll("SET WITHOUT CLUSTER"),
        .set_tablespace => |name| {
            try w.writeAll("SET TABLESPACE ");
            try printName(w, ctx, name);
        },
        .set_storage_params => |params| {
            try printParenList(w, ctx, "SET (", params, printStorageParam);
        },
        .reset_storage_params => |names| {
            try printParenList(w, ctx, "RESET (", names, printQualifiedName);
        },
        .set_logged => |logged| {
            try w.writeAll(if (logged) "SET LOGGED" else "SET UNLOGGED");
        },
        .set_access_method => |name| {
            try w.writeAll("SET ACCESS METHOD ");
            try printName(w, ctx, name);
        },
        .replica_identity => |identity| {
            try w.writeAll("REPLICA IDENTITY ");
            switch (identity) {
                .default => try w.writeAll("DEFAULT"),
                .nothing => try w.writeAll("NOTHING"),
                .full => try w.writeAll("FULL"),
                .using_index => |name| {
                    try w.writeAll("USING INDEX ");
                    try printName(w, ctx, name);
                },
            }
        },
        .trigger_state => |*state| {
            try printEnableMode(w, state.mode);
            try w.writeAll(" TRIGGER ");
            switch (state.target) {
                .name => |name| try printName(w, ctx, name),
                .all => try w.writeAll("ALL"),
                .user => try w.writeAll("USER"),
            }
        },
        .rule_state => |*state| {
            try printEnableMode(w, state.mode);
            try w.writeAll(" RULE ");
            try printName(w, ctx, state.name);
        },
        .inherit => |name| {
            try w.writeAll("INHERIT ");
            try printQualifiedName(w, ctx, name);
        },
        .no_inherit => |name| {
            try w.writeAll("NO INHERIT ");
            try printQualifiedName(w, ctx, name);
        },
        .of_type => |name| {
            try w.writeAll("OF ");
            try printQualifiedName(w, ctx, name);
        },
        .not_of => try w.writeAll("NOT OF"),
        .mysql_add_columns => |columns| {
            try printParenList(w, ctx, "ADD (", columns, printColumnDefPtr);
        },
        .mysql_add_index => |*def| {
            try w.writeAll("ADD ");
            try printIndexDef(w, ctx, def);
        },
        .mysql_alter_column => |*ac| {
            try w.writeAll("ALTER COLUMN ");
            try printName(w, ctx, ac.name);
            switch (ac.action) {
                .set_default => |e| {
                    try w.writeAll(" SET DEFAULT ");
                    try writeExpr(w, ctx, e, 0);
                },
                .drop_default => try w.writeAll(" DROP DEFAULT"),
                .set_visible => try w.writeAll(" SET VISIBLE"),
                .set_invisible => try w.writeAll(" SET INVISIBLE"),
            }
        },
        .mysql_change_column => |*cc| {
            try w.writeAll("CHANGE COLUMN ");
            try printName(w, ctx, cc.from);
            try w.writeByte(' ');
            try printColumnDef(w, ctx, &cc.column);
            try printColumnPosition(w, ctx, cc.position);
        },
        .mysql_modify_column => |*mc| {
            try w.writeAll("MODIFY COLUMN ");
            try printColumnDef(w, ctx, &mc.column);
            try printColumnPosition(w, ctx, mc.position);
        },
        .mysql_drop_index => |name| {
            try w.writeAll("DROP INDEX ");
            try printName(w, ctx, name);
        },
        .mysql_drop_primary_key => try w.writeAll("DROP PRIMARY KEY"),
        .mysql_drop_foreign_key => |name| {
            try w.writeAll("DROP FOREIGN KEY ");
            try printName(w, ctx, name);
        },
        .mysql_drop_check => |name| {
            try w.writeAll("DROP CHECK ");
            try printName(w, ctx, name);
        },
        .mysql_rename_to => |name| {
            try w.writeAll("RENAME TO ");
            try printQualifiedName(w, ctx, name);
        },
        .mysql_rename_index => |*rc| {
            try w.writeAll("RENAME INDEX ");
            try printName(w, ctx, rc.from);
            try w.writeAll(" TO ");
            try printName(w, ctx, rc.to);
        },
        .mysql_convert_charset => |*cc| {
            try w.writeAll("CONVERT TO CHARACTER SET ");
            try printName(w, ctx, cc.charset);
            if (cc.collate) |collate| {
                try w.writeAll(" COLLATE ");
                try printName(w, ctx, collate);
            }
        },
        .mysql_table_options => |options| {
            for (options, 0..) |option, idx| {
                if (idx > 0) try w.writeAll(", ");
                try printMysqlOption(w, ctx, option);
            }
        },
        .mysql_force => try w.writeAll("FORCE"),
        .mysql_order_by => |names| {
            try w.writeAll("ORDER BY ");
            try printCommaList(w, ctx, names, ", ", printName);
        },
        .mysql_discard_tablespace => try w.writeAll("DISCARD TABLESPACE"),
        .mysql_import_tablespace => try w.writeAll("IMPORT TABLESPACE"),
        .mysql_algorithm => |name| {
            try w.writeAll("ALGORITHM = ");
            try printName(w, ctx, name);
        },
        .mysql_lock => |name| {
            try w.writeAll("LOCK = ");
            try printName(w, ctx, name);
        },
        .mysql_partition => |*pa| try printMysqlPartitionAction(w, ctx, pa),
        .mysql_remove_partitioning => try w.writeAll("REMOVE PARTITIONING"),
        .mysql_partition_by => |options| {
            for (options, 0..) |option, idx| {
                if (idx > 0) try w.writeByte(' ');
                try printMysqlOption(w, ctx, option);
            }
        },
        .mysql_alter_index => |*ai| {
            try w.writeAll("ALTER INDEX ");
            try printName(w, ctx, ai.name);
            try w.writeAll(if (ai.visible) " VISIBLE" else " INVISIBLE");
        },
        .mysql_secondary => |kind| try w.writeAll(switch (kind) {
            .load => "SECONDARY_LOAD",
            .unload => "SECONDARY_UNLOAD",
        }),
        .fdw_options => |options| {
            try printParenList(w, ctx, "OPTIONS (", options, printFdwOption);
        },
        .set_without_oids => try w.writeAll("SET WITHOUT OIDS"),
    }
}

/// Print an ENABLE or DISABLE mode prefix.
pub fn printEnableMode(
    w: *Writer,
    mode: ast.AlterTable.EnableMode,
) Writer.Error!void {
    try w.writeAll(enumText(@TypeOf(mode), mode, .{
        .enable = "ENABLE",
        .disable = "DISABLE",
        .enable_replica = "ENABLE REPLICA",
        .enable_always = "ENABLE ALWAYS",
    }));
}

/// Print a PostgreSQL utility statement.
pub fn printUtility(w: *Writer, ctx: Ctx, stmt: *const ast.Utility) Writer.Error!void {
    switch (stmt.kind) {
        .abort => |abort| {
            try w.writeAll("ABORT");
            if (abort.chain) try w.writeAll(" AND CHAIN");
        },
        .start_transaction => |modes| {
            try w.writeAll("START TRANSACTION");
            if (modes.isolation != null or modes.access != null or
                modes.deferrable != null)
            {
                try w.writeByte(' ');
                try printTransactionModes(w, modes);
            }
        },
        .commit_prepared => |id| {
            try w.writeAll("COMMIT PREPARED ");
            try printStringLiteral(w, ctx, id);
        },
        .rollback_prepared => |id| {
            try w.writeAll("ROLLBACK PREPARED ");
            try printStringLiteral(w, ctx, id);
        },
        .prepare_transaction => |id| {
            try w.writeAll("PREPARE TRANSACTION ");
            try printStringLiteral(w, ctx, id);
        },
        .call => |*call| {
            try w.writeAll("CALL ");
            const fn_call: ast.FunctionCall = .{
                .span = stmt.span,
                .name = call.name,
                .args = call.args,
            };
            try printFunctionCall(w, ctx, &fn_call);
        },
        .declare_cursor => |*decl| {
            try w.writeAll("DECLARE ");
            try printName(w, ctx, decl.name);
            if (decl.binary) try w.writeAll(" BINARY");
            if (decl.insensitive) try w.writeAll(" INSENSITIVE");
            if (decl.scroll) |scroll| {
                try w.writeAll(if (scroll) " SCROLL" else " NO SCROLL");
            }
            try w.writeAll(" CURSOR");
            if (decl.hold) |hold| {
                try w.writeAll(if (hold) " WITH HOLD" else " WITHOUT HOLD");
            }
            try w.writeAll(" FOR ");
            try printQuery(w, ctx, decl.query);
        },
        .fetch => |*fetch| {
            try w.writeAll(if (fetch.move) "MOVE " else "FETCH ");
            try w.writeAll(enumText(ast.Utility.Fetch.Direction, fetch.direction, .{
                .next = "NEXT",
                .prior = "PRIOR",
                .first = "FIRST",
                .last = "LAST",
                .absolute = "ABSOLUTE",
                .relative = "RELATIVE",
                .forward = "FORWARD",
                .backward = "BACKWARD",
            }));
            if (fetch.all) {
                try w.writeAll(" ALL");
            } else if (fetch.count) |count| {
                try w.print(" {d}", .{count});
            }
            try w.writeAll(" FROM ");
            try printName(w, ctx, fetch.cursor);
        },
        .close_cursor => |cursor| {
            try w.writeAll("CLOSE ");
            if (cursor) |name| {
                try printName(w, ctx, name);
            } else {
                try w.writeAll("ALL");
            }
        },
        .copy => |*copy| {
            try w.writeAll("COPY ");
            switch (copy.target) {
                .table => |*table| {
                    try printQualifiedName(w, ctx, table.name);
                    if (table.columns.len != 0) {
                        try w.writeAll(" (");
                        var joiner: Joiner = .{ .sep = ", " };
                        for (table.columns.constItems()) |column| {
                            try joiner.next(w);
                            try printName(w, ctx, column);
                        }
                        try w.writeByte(')');
                    }
                },
                .statement => |inner| {
                    try w.writeByte('(');
                    try printStatement(w, ctx, inner);
                    try w.writeByte(')');
                },
            }
            try w.writeAll(if (copy.direction == .to) " TO " else " FROM ");
            switch (copy.endpoint) {
                .stdin => try w.writeAll("STDIN"),
                .stdout => try w.writeAll("STDOUT"),
                .file => |path| try printStringLiteral(w, ctx, path),
                .program => |command| {
                    try w.writeAll("PROGRAM ");
                    try printStringLiteral(w, ctx, command);
                },
            }
            if (copy.options.len != 0) {
                try w.writeAll(" WITH ");
                try printOptionList(w, ctx, copy.options.constItems());
            }
            if (copy.where) |where| {
                try w.writeAll(" WHERE ");
                try printExpr(w, ctx, where);
            }
        },
        .lock => |*lock| {
            try w.writeAll("LOCK TABLE ");
            var joiner: Joiner = .{ .sep = ", " };
            for (lock.tables.constItems()) |*ref| {
                try joiner.next(w);
                if (ref.only) {
                    try w.writeAll("ONLY ");
                    if (ref.only_paren) try w.writeByte('(');
                }
                try printQualifiedName(w, ctx, ref.name);
                if (ref.only_paren) try w.writeByte(')');
                if (ref.star) try w.writeAll(" *");
            }
            if (lock.mode) |mode| {
                try w.writeAll(" IN ");
                try w.writeAll(enumText(ast.Utility.Lock.Mode, mode, .{
                    .access_share = "ACCESS SHARE",
                    .row_share = "ROW SHARE",
                    .row_exclusive = "ROW EXCLUSIVE",
                    .share_update_exclusive = "SHARE UPDATE EXCLUSIVE",
                    .share = "SHARE",
                    .share_row_exclusive = "SHARE ROW EXCLUSIVE",
                    .exclusive = "EXCLUSIVE",
                    .access_exclusive = "ACCESS EXCLUSIVE",
                }));
                try w.writeAll(" MODE");
            }
            if (lock.nowait) try w.writeAll(" NOWAIT");
        },
        .listen => |channel| {
            try w.writeAll("LISTEN ");
            try printName(w, ctx, channel);
        },
        .notify => |*notify| {
            try w.writeAll("NOTIFY ");
            try printName(w, ctx, notify.channel);
            if (notify.payload) |payload| {
                try w.writeAll(", ");
                try printStringLiteral(w, ctx, payload);
            }
        },
        .unlisten => |channel| {
            try w.writeAll("UNLISTEN ");
            if (channel) |name| {
                try printName(w, ctx, name);
            } else {
                try w.writeByte('*');
            }
        },
        .discard => |target| {
            try w.writeAll("DISCARD ");
            try w.writeAll(enumText(ast.Utility.Discard, target, .{
                .all = "ALL",
                .plans = "PLANS",
                .sequences = "SEQUENCES",
                .temp = "TEMP",
            }));
        },
        .checkpoint => try w.writeAll("CHECKPOINT"),
        .load => |library| {
            try w.writeAll("LOAD ");
            try printStringLiteral(w, ctx, library);
        },
        .cluster => |*cluster| try printCluster(w, ctx, "CLUSTER", cluster, false),
        .repack => |*repack| try printCluster(w, ctx, "REPACK", repack, true),
        .wait_for_lsn => |*wait| {
            try w.writeAll("WAIT FOR LSN ");
            try printStringLiteral(w, ctx, wait.lsn);
            if (wait.options.len != 0) {
                try w.writeAll(" WITH ");
                try printOptionList(w, ctx, wait.options.constItems());
            }
        },
        .security_label => |*label| {
            try w.writeAll("SECURITY LABEL");
            if (label.provider) |provider| {
                try w.writeAll(" FOR ");
                try printName(w, ctx, provider);
            }
            try w.writeAll(" ON ");
            try printCommentTarget(w, ctx, label.target);
            try w.writeAll(" IS ");
            if (label.label) |text| {
                try printStringLiteral(w, ctx, text);
            } else {
                try w.writeAll("NULL");
            }
        },
        .reassign_owned => |*reassign| {
            try w.writeAll("REASSIGN OWNED BY ");
            var joiner: Joiner = .{ .sep = ", " };
            for (reassign.from.constItems()) |*role| {
                try joiner.next(w);
                try printGrantee(w, ctx, role);
            }
            try w.writeAll(" TO ");
            try printGrantee(w, ctx, &reassign.to);
        },
        .drop_owned => |*drop| {
            try w.writeAll("DROP OWNED BY ");
            var joiner: Joiner = .{ .sep = ", " };
            for (drop.roles.constItems()) |*role| {
                try joiner.next(w);
                try printGrantee(w, ctx, role);
            }
            if (drop.cascade) try w.writeAll(" CASCADE");
        },
        .import_foreign_schema => |*import| {
            try w.writeAll("IMPORT FOREIGN SCHEMA ");
            try printName(w, ctx, import.remote);
            if (import.limit != .none) {
                try w.writeAll(if (import.limit == .limit_to) " LIMIT TO (" else " EXCEPT (");
                var joiner: Joiner = .{ .sep = ", " };
                for (import.tables.constItems()) |table| {
                    try joiner.next(w);
                    try printName(w, ctx, table);
                }
                try w.writeByte(')');
            }
            try w.writeAll(" FROM SERVER ");
            try printName(w, ctx, import.server);
            try w.writeAll(" INTO ");
            try printName(w, ctx, import.local);
            if (import.options.len != 0) {
                try w.writeAll(" OPTIONS ");
                try printOptionList(w, ctx, import.options.constItems());
            }
        },
        .do_ => |*do_stmt| {
            try w.writeAll("DO ");
            if (do_stmt.language) |language| {
                try w.writeAll("LANGUAGE ");
                try printName(w, ctx, language);
                try w.writeByte(' ');
            }
            try printStringLiteral(w, ctx, do_stmt.body);
        },
    }
}

/// Print a parenthesized option list.
pub fn printOptionList(
    w: *Writer,
    ctx: Ctx,
    options: []const ast.Utility.Option,
) Writer.Error!void {
    return printOptionListMode(w, ctx, options, false);
}

/// Print a parenthesized option list with the
/// `name = value` spelling (ALTER SUBSCRIPTION
/// ... SKIP, whose grammar requires it).
pub fn printOptionListEq(
    w: *Writer,
    ctx: Ctx,
    options: []const ast.Utility.Option,
) Writer.Error!void {
    return printOptionListMode(w, ctx, options, true);
}

fn printOptionListMode(
    w: *Writer,
    ctx: Ctx,
    options: []const ast.Utility.Option,
    eq: bool,
) Writer.Error!void {
    try w.writeByte('(');
    var joiner: Joiner = .{ .sep = ", " };
    for (options) |option| {
        try joiner.next(w);
        try printName(w, ctx, option.name);
        if (option.value) |value| {
            try w.writeAll(if (eq) " = " else " ");
            switch (value) {
                .word => |word| try w.writeAll(word),
                .string => |string| try printStringLiteral(w, ctx, string),
                .number => |number| try w.writeAll(number),
                .star => try w.writeByte('*'),
                .columns => |columns| {
                    try w.writeByte('(');
                    var inner: Joiner = .{ .sep = ", " };
                    for (columns.constItems()) |column| {
                        try inner.next(w);
                        try printName(w, ctx, column);
                    }
                    try w.writeByte(')');
                },
            }
        }
    }
    try w.writeByte(')');
}

/// Print CLUSTER or REPACK.
fn printCluster(
    w: *Writer,
    ctx: Ctx,
    head: []const u8,
    cluster: *const ast.Utility.Cluster,
    index_keyword: bool,
) Writer.Error!void {
    try w.writeAll(head);
    if (cluster.options.len != 0) {
        try w.writeByte(' ');
        try printOptionList(w, ctx, cluster.options.constItems());
    }
    if (cluster.table) |table| {
        try w.writeByte(' ');
        try printQualifiedName(w, ctx, table);
        if (cluster.index) |index| {
            try w.writeAll(if (index_keyword) " USING INDEX " else " USING ");
            try printName(w, ctx, index);
        }
    }
}

/// Print a VACUUM or ANALYZE table list.
fn printMaintenanceTables(
    w: *Writer,
    ctx: Ctx,
    tables: []const ast.Statement.MaintenanceTable,
) Writer.Error!void {
    var joiner: Joiner = .{ .sep = ", " };
    for (tables) |*table| {
        try joiner.next(w);
        if (table.only) {
            try w.writeAll("ONLY ");
            if (table.only_paren) try w.writeByte('(');
        }
        try printQualifiedName(w, ctx, table.name);
        if (table.only_paren) try w.writeByte(')');
        if (table.star) try w.writeAll(" *");
        if (table.columns.len != 0) {
            try w.writeAll(" (");
            var inner: Joiner = .{ .sep = ", " };
            for (table.columns.constItems()) |column| {
                try inner.next(w);
                try printName(w, ctx, column);
            }
            try w.writeByte(')');
        }
    }
}
