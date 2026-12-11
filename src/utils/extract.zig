//! Syntactic identifier extraction: a structured
//! recursive descent over the AST that classifies
//! every identifier occurrence by role.
//!
//! Roles need parent context (the same `Name` node is
//! a definition in one position and a reference in
//! another), so extraction is a hand-written descent
//! per node family rather than a reflective walk.
//! Occurrences are emitted in source order.
//!
//! Recursion depth follows the parser's budgets:
//! expression trees are depth-bounded at parse time,
//! query nesting is bounded by the query-depth budget,
//! and the two unbounded left-deep spines (join chains
//! and set-operation chains) are walked iteratively in
//! chunks so a hostile chain cannot overflow the stack.

const std = @import("std");
const ast = @import("ast");
const utils = @import("utils.zig");

const Ref = utils.Ref;
const Role = utils.Role;
const Span = utils.Span;

const Error = error{OutOfMemory};

pub fn walkStatement(
    stmt: *const ast.Statement,
    ctx: anytype,
    comptime visit: fn (@TypeOf(ctx), Ref) Error!void,
) Error!void {
    var w = Walker(@TypeOf(ctx), visit){ .ctx = ctx };
    try w.walkStatement(stmt);
}

fn Walker(comptime Ctx: type, comptime visit: fn (Ctx, Ref) Error!void) type {
    return struct {
        ctx: Ctx,

        const Self = @This();

        fn emit(self: *Self, role: Role, name: ast.Name, span: Span, qualifier: ?ast.Name) Error!void {
            try visit(self.ctx, .{
                .role = role,
                .name = name,
                .span = span,
                .qualifier = qualifier,
                .state = if (role.isDefinition()) .definition else .syntactic,
            });
        }

        fn emitName(self: *Self, role: Role, name: ast.Name) Error!void {
            try self.emit(role, name, name.span, null);
        }

        fn emitQualified(self: *Self, role: Role, qn: ast.QualifiedName) Error!void {
            const parts = qn.parts.constItems();
            const qualifier: ?ast.Name = if (parts.len >= 2) parts[parts.len - 2] else null;
            try self.emit(role, qn.last(), qn.span, qualifier);
        }

        /// A qualified definition name: the schema part
        /// is its own reference occurrence (the checker
        /// validates it separately), emitted before the
        /// definition occurrence.
        fn emitQualifiedDefinition(self: *Self, role: Role, qn: ast.QualifiedName) Error!void {
            const parts = qn.parts.constItems();
            if (parts.len >= 2) try self.emitName(.schema_reference, parts[0]);
            try self.emitQualified(role, qn);
        }

        fn emitNames(self: *Self, role: Role, names: []const ast.Name) Error!void {
            for (names) |name| try self.emitName(role, name);
        }

        // -- statements ------------------------------------

        fn walkStatement(self: *Self, stmt: *const ast.Statement) Error!void {
            switch (stmt.kind) {
                .query => |q| try self.walkQuery(q),
                .insert => |*ins| try self.walkInsert(ins),
                .update => |*upd| try self.walkUpdate(upd),
                .delete => |*del| try self.walkDelete(del),
                .create_table => |*ct| try self.walkCreateTable(ct),
                .create_index => |*ci| try self.walkCreateIndex(ci),
                .create_view => |*cv| {
                    try self.emitQualifiedDefinition(.table_definition, cv.name);
                    try self.emitNames(.column_definition, cv.columns.constItems());
                    try self.walkQuery(cv.query);
                },
                .create_virtual_table => |*cvt| {
                    try self.emitQualifiedDefinition(.table_definition, cvt.name);
                    try self.emitName(.module_name, cvt.module);
                    // Module arguments are opaque token text
                    // stored verbatim; they carry no parsed
                    // identifier occurrences.
                },
                .create_trigger => |*ct| try self.walkCreateTrigger(ct),
                .drop => |*d| {
                    const role: Role = switch (d.kind) {
                        .table, .view => .table_reference,
                        .index => .index_reference,
                        .trigger => .trigger_reference,
                    };
                    for (d.names.constItems()) |qn| try self.emitQualified(role, qn);
                    if (d.on_table) |qn| try self.emitQualified(.table_reference, qn);
                },
                .alter_table => |*at| try self.walkAlterTable(at),
                .begin => |*b| if (b.name) |name| try self.emitName(.transaction_name, name),
                .commit => |*c| if (c.name) |name| try self.emitName(.transaction_name, name),
                .rollback => |*r| {
                    if (r.name) |name| try self.emitName(.transaction_name, name);
                    if (r.to_savepoint) |name| try self.emitName(.savepoint_reference, name);
                },
                .savepoint => |name| try self.emitName(.savepoint_definition, name),
                .release => |name| try self.emitName(.savepoint_reference, name),
                .explain => |*e| {
                    for (e.options.constItems()) |opt| try self.emitName(.explain_option, opt.name);
                    try self.walkStatement(e.statement);
                },
                .pragma => |*p| {
                    if (p.schema) |name| try self.emitName(.schema_reference, name);
                    try self.emitName(.pragma_name, p.name);
                    switch (p.arg) {
                        .none => {},
                        .eq, .paren => |expr| try self.walkExpr(expr),
                    }
                },
                .vacuum => |*v| {
                    if (v.schema) |name| try self.emitName(.schema_reference, name);
                    if (v.into) |expr| try self.walkExpr(expr);
                },
                .analyze => |*a| if (a.name) |qn| try self.emitQualified(.table_reference, qn),
                .reindex => |*r| if (r.name) |qn| try self.emitQualified(.table_reference, qn),
                .attach => |*a| {
                    try self.walkExpr(a.expr);
                    try self.emitName(.schema_definition, a.name);
                    if (a.key) |expr| try self.walkExpr(expr);
                },
                .detach => |expr| try self.walkExpr(expr),
            }
        }

        fn walkInsert(self: *Self, ins: *const ast.Insert) Error!void {
            if (ins.with) |*w| try self.walkWith(w);
            try self.emitQualified(.table_reference, ins.table);
            if (ins.alias) |name| try self.emitName(.alias_definition, name);
            try self.emitNames(.column_target, ins.columns.constItems());
            switch (ins.source) {
                .values => |rows| for (rows) |row| for (row.constItems()) |expr| try self.walkExpr(expr),
                .query => |q| try self.walkQuery(q),
                .default_values => {},
            }
            for (ins.on_conflicts.constItems()) |*oc| {
                if (oc.target) |*target| {
                    for (target.columns.constItems()) |*col| try self.walkIndexedColumn(col);
                    if (target.constraint_name) |name| try self.emitName(.constraint_reference, name);
                    if (target.where) |expr| try self.walkExpr(expr);
                }
                switch (oc.action) {
                    .nothing => {},
                    .update => |*upd| {
                        for (upd.assignments.constItems()) |*a| try self.walkAssignment(a);
                        if (upd.where) |expr| try self.walkExpr(expr);
                    },
                }
            }
            try self.walkSelectItems(ins.returning.constItems());
        }

        fn walkUpdate(self: *Self, upd: *const ast.Update) Error!void {
            if (upd.with) |*w| try self.walkWith(w);
            try self.walkTableRef(&upd.table);
            for (upd.assignments.constItems()) |*a| try self.walkAssignment(a);
            for (upd.from.constItems()) |*te| try self.walkTableExpr(te);
            if (upd.where) |expr| try self.walkExpr(expr);
            try self.walkSelectItems(upd.returning.constItems());
            try self.walkOrderItems(upd.order_by.constItems());
            try self.walkLimit(upd.limit);
        }

        fn walkDelete(self: *Self, del: *const ast.Delete) Error!void {
            if (del.with) |*w| try self.walkWith(w);
            try self.walkTableRef(&del.table);
            for (del.using.constItems()) |*te| try self.walkTableExpr(te);
            if (del.where) |expr| try self.walkExpr(expr);
            try self.walkSelectItems(del.returning.constItems());
            try self.walkOrderItems(del.order_by.constItems());
            try self.walkLimit(del.limit);
        }

        fn walkAssignment(self: *Self, a: *const ast.Assignment) Error!void {
            try self.emitNames(.column_target, a.columns.constItems());
            switch (a.value) {
                .expr => |expr| try self.walkExpr(expr),
                .query => |q| try self.walkQuery(q),
                .default => {},
            }
        }

        fn walkCreateTable(self: *Self, ct: *const ast.CreateTable) Error!void {
            try self.emitQualifiedDefinition(.table_definition, ct.name);
            try self.emitNames(.column_definition, ct.as_columns.constItems());
            for (ct.columns.constItems()) |*col| try self.walkColumnDef(col);
            for (ct.constraints.constItems()) |*con| try self.walkTableConstraint(con);
            if (ct.tablespace) |name| try self.emitName(.tablespace_name, name);
            if (ct.as_query) |q| try self.walkQuery(q);
        }

        fn walkColumnDef(self: *Self, col: *const ast.ColumnDef) Error!void {
            try self.emitName(.column_definition, col.name);
            if (col.type_name) |*ty| try self.walkTypeName(ty);
            for (col.constraints.constItems()) |*con| {
                if (con.name) |name| try self.emitName(.constraint_definition, name);
                switch (con.kind) {
                    .check, .default => |expr| try self.walkExpr(expr),
                    .references => |*fk| try self.walkForeignKey(fk),
                    .collate => |name| try self.emitName(.collation_reference, name),
                    .generated => |gen| switch (gen) {
                        .stored, .virtual => |expr| try self.walkExpr(expr),
                        .identity_always, .identity_by_default => {},
                    },
                    .primary_key, .not_null, .null_, .unique, .deferrable, .empty => {},
                }
            }
        }

        fn walkTableConstraint(self: *Self, con: *const ast.TableConstraint) Error!void {
            if (con.name) |name| try self.emitName(.constraint_definition, name);
            switch (con.kind) {
                .primary_key, .unique => |*key| {
                    for (key.columns.constItems()) |*col| try self.walkIndexedColumn(col);
                },
                .check => |*chk| try self.walkExpr(chk.expr),
                .foreign_key => |*fkc| {
                    try self.emitNames(.column_reference, fkc.columns.constItems());
                    try self.walkForeignKey(&fkc.fk);
                },
                .empty => {},
            }
        }

        fn walkForeignKey(self: *Self, fk: *const ast.ForeignKey) Error!void {
            try self.emitQualified(.table_reference, fk.table);
            try self.emitNames(.column_reference, fk.columns.constItems());
        }

        fn walkIndexedColumn(self: *Self, col: *const ast.IndexedColumn) Error!void {
            switch (col.kind) {
                .column => |name| try self.emitName(.column_reference, name),
                .expr => |expr| try self.walkExpr(expr),
            }
            if (col.collate) |name| try self.emitName(.collation_reference, name);
            if (col.opclass) |qn| try self.emitQualified(.opclass_reference, qn);
        }

        fn walkCreateIndex(self: *Self, ci: *const ast.CreateIndex) Error!void {
            if (ci.name) |qn| try self.emitQualifiedDefinition(.index_definition, qn);
            try self.emitQualified(.table_reference, ci.table);
            if (ci.method) |name| try self.emitName(.index_method, name);
            for (ci.columns.constItems()) |*col| try self.walkIndexedColumn(col);
            try self.emitNames(.column_reference, ci.include.constItems());
            if (ci.where) |expr| try self.walkExpr(expr);
        }

        fn walkCreateTrigger(self: *Self, ct: *const ast.CreateTrigger) Error!void {
            try self.emitQualifiedDefinition(.trigger_definition, ct.name);
            for (ct.events.constItems()) |*ev| {
                switch (ev.*) {
                    .update => |cols| try self.emitNames(.column_reference, cols.constItems()),
                    .insert, .delete => {},
                }
            }
            try self.emitQualified(.table_reference, ct.table);
            if (ct.when) |expr| try self.walkExpr(expr);
            switch (ct.body) {
                .statements => |stmts| for (stmts) |*stmt| try self.walkStatement(stmt),
                .execute => |*exec| {
                    try self.emitQualified(.function_reference, exec.name);
                    for (exec.args.constItems()) |expr| try self.walkExpr(expr);
                },
            }
        }

        fn walkAlterTable(self: *Self, at: *const ast.AlterTable) Error!void {
            try self.emitQualified(.table_reference, at.name);
            for (at.actions.constItems()) |*action| {
                switch (action.*) {
                    .add_column => |*add| try self.walkColumnDef(&add.column),
                    .drop_column => |*drop| try self.emitName(.column_reference, drop.name),
                    .rename_to => |name| try self.emitName(.table_definition, name),
                    .rename_column => |*ren| {
                        try self.emitName(.column_reference, ren.from);
                        try self.emitName(.column_definition, ren.to);
                    },
                    .alter_column => |*alt| {
                        try self.emitName(.column_reference, alt.name);
                        switch (alt.action) {
                            .set_type => |*st| {
                                try self.walkTypeName(&st.type_name);
                                if (st.using) |expr| try self.walkExpr(expr);
                            },
                            .set_default => |expr| try self.walkExpr(expr),
                            .drop_default, .set_not_null, .drop_not_null => {},
                        }
                    },
                    .add_constraint => |*con| try self.walkTableConstraint(con),
                    .drop_constraint => |*drop| try self.emitName(.constraint_reference, drop.name),
                }
            }
        }

        // -- queries ---------------------------------------

        fn walkWith(self: *Self, w: *const ast.With) Error!void {
            for (w.ctes.constItems()) |*cte| {
                try self.emitName(.cte_definition, cte.name);
                try self.emitNames(.column_definition, cte.columns.constItems());
                switch (cte.body) {
                    .query => |q| try self.walkQuery(q),
                    .insert => |ins| try self.walkInsert(ins),
                    .update => |upd| try self.walkUpdate(upd),
                    .delete => |del| try self.walkDelete(del),
                }
            }
        }

        fn walkQuery(self: *Self, q: *const ast.Query) Error!void {
            if (q.with) |*w| try self.walkWith(w);
            try self.walkQueryBody(q.body);
            try self.walkOrderItems(q.order_by.constItems());
            try self.walkLimit(q.limit);
        }

        fn walkQueryBody(self: *Self, body: *const ast.QueryBody) Error!void {
            switch (body.kind) {
                .select => |*core| try self.walkSelectCore(core),
                .values => |rows| for (rows) |row| for (row.constItems()) |expr| try self.walkExpr(expr),
                .paren => |q| try self.walkQuery(q),
                .set_op => try self.walkSetOpSpine(body),
            }
        }

        /// Set-operation chains build left-deep trees of
        /// unbounded length; walk the spine in chunks so
        /// stack use grows with spine/64, not spine.
        fn walkSetOpSpine(self: *Self, body: *const ast.QueryBody) Error!void {
            var buf: [64]*const ast.QueryBody = undefined;
            var n: usize = 0;
            var cur = body;
            while (cur.kind == .set_op and n < buf.len) {
                buf[n] = cur;
                n += 1;
                cur = cur.kind.set_op.left;
            }
            if (cur.kind == .set_op) {
                try self.walkSetOpSpine(cur);
            } else {
                try self.walkQueryBody(cur);
            }
            var i = n;
            while (i > 0) {
                i -= 1;
                try self.walkQueryBody(buf[i].kind.set_op.right);
            }
        }

        fn walkSelectCore(self: *Self, core: *const ast.SelectCore) Error!void {
            switch (core.distinct) {
                .distinct_on => |exprs| for (exprs.constItems()) |expr| try self.walkExpr(expr),
                .all, .distinct => {},
            }
            try self.walkSelectItems(core.items.constItems());
            if (core.into) |*into| try self.emitQualifiedDefinition(.table_definition, into.name);
            for (core.from.constItems()) |*te| try self.walkTableExpr(te);
            if (core.where) |expr| try self.walkExpr(expr);
            for (core.group_by.constItems()) |*item| try self.walkGroupItem(item);
            if (core.having) |expr| try self.walkExpr(expr);
            for (core.windows.constItems()) |*def| {
                try self.emitName(.window_definition, def.name);
                try self.walkWindow(&def.window);
            }
        }

        fn walkSelectItems(self: *Self, items: []const ast.SelectItem) Error!void {
            for (items) |*item| {
                switch (item.kind) {
                    .star => {},
                    .qualified_star => |qn| try self.emitQualified(.table_reference, qn),
                    .expr => |*ae| {
                        try self.walkExpr(ae.expr);
                        if (ae.alias) |name| try self.emitName(.alias_definition, name);
                    },
                }
            }
        }

        fn walkGroupItem(self: *Self, item: *const ast.GroupItem) Error!void {
            switch (item.*) {
                .expr => |expr| try self.walkExpr(expr),
                .rollup, .cube => |exprs| for (exprs.constItems()) |expr| try self.walkExpr(expr),
                .grouping_sets => |sets| for (sets) |*set| try self.walkGroupItem(set),
                .empty => {},
            }
        }

        fn walkTableExpr(self: *Self, te: *const ast.TableExpr) Error!void {
            switch (te.kind) {
                .table => |*ref| try self.walkTableRef(ref),
                .subquery => |*sq| {
                    try self.walkQuery(sq.query);
                    if (sq.alias) |*alias| try self.walkTableAlias(alias);
                },
                .function => |*f| {
                    try self.walkFunctionCall(&f.call);
                    if (f.alias) |*alias| try self.walkTableAlias(alias);
                },
                .values => |*v| {
                    for (v.rows) |row| for (row.constItems()) |expr| try self.walkExpr(expr);
                    if (v.alias) |*alias| try self.walkTableAlias(alias);
                },
                .paren => |*p| {
                    try self.walkTableExpr(p.inner);
                    if (p.alias) |*alias| try self.walkTableAlias(alias);
                },
                .join => try self.walkJoinSpine(te),
            }
        }

        /// Join chains build left-deep trees of unbounded
        /// length; walk the spine in chunks (see
        /// walkSetOpSpine).
        fn walkJoinSpine(self: *Self, te: *const ast.TableExpr) Error!void {
            var buf: [64]*const ast.TableExpr = undefined;
            var n: usize = 0;
            var cur = te;
            while (cur.kind == .join and n < buf.len) {
                buf[n] = cur;
                n += 1;
                cur = cur.kind.join.left;
            }
            if (cur.kind == .join) {
                try self.walkJoinSpine(cur);
            } else {
                try self.walkTableExpr(cur);
            }
            var i = n;
            while (i > 0) {
                i -= 1;
                const j = &buf[i].kind.join;
                try self.walkTableExpr(j.right);
                if (j.constraint) |*constraint| {
                    switch (constraint.*) {
                        .on => |expr| try self.walkExpr(expr),
                        .using => |cols| try self.emitNames(.column_reference, cols.constItems()),
                    }
                }
            }
        }

        fn walkTableRef(self: *Self, ref: *const ast.TableExpr.TableRef) Error!void {
            try self.emitQualified(.table_reference, ref.name);
            if (ref.alias) |*alias| try self.walkTableAlias(alias);
            if (ref.indexed_by) |name| try self.emitName(.index_reference, name);
        }

        fn walkTableAlias(self: *Self, alias: *const ast.TableAlias) Error!void {
            try self.emitName(.alias_definition, alias.name);
            try self.emitNames(.column_definition, alias.columns.constItems());
        }

        fn walkOrderItems(self: *Self, items: []const ast.OrderItem) Error!void {
            for (items) |*item| try self.walkExpr(item.expr);
        }

        fn walkLimit(self: *Self, limit: ?ast.Limit) Error!void {
            if (limit) |lim| {
                if (lim.count) |expr| try self.walkExpr(expr);
                if (lim.offset) |expr| try self.walkExpr(expr);
            }
        }

        fn walkTypeName(self: *Self, ty: *const ast.TypeName) Error!void {
            const names = ty.names.constItems();
            if (names.len == 0) return;
            const qualifier: ?ast.Name = if (names.len >= 2) names[names.len - 2] else null;
            try self.emit(.type_name, names[names.len - 1], ty.span, qualifier);
        }

        // -- expressions -----------------------------------

        fn walkExpr(self: *Self, expr: *const ast.Expr) Error!void {
            switch (expr.kind) {
                .literal, .default => {},
                .column => |qn| try self.emitQualified(.column_reference, qn),
                .parameter => |param| switch (param) {
                    .named => |named| {
                        // The name span excludes the one-byte
                        // sigil at the expression span start.
                        const name_span = Span{
                            .start = expr.span.start + 1,
                            .len = expr.span.len - 1,
                        };
                        try self.emit(.parameter, .{ .span = name_span, .id = named.name }, expr.span, null);
                    },
                    .anonymous, .indexed, .dollar => {},
                },
                .unary => |*u| try self.walkExpr(u.expr),
                .binary => |*b| {
                    try self.walkExpr(b.left);
                    try self.walkExpr(b.right);
                },
                .is_null => |*n| try self.walkExpr(n.expr),
                .is_truth => |*t| try self.walkExpr(t.expr),
                .is_distinct_from => |*d| {
                    try self.walkExpr(d.left);
                    try self.walkExpr(d.right);
                },
                .between => |*b| {
                    try self.walkExpr(b.expr);
                    try self.walkExpr(b.low);
                    try self.walkExpr(b.high);
                },
                .in_ => |*in| {
                    try self.walkExpr(in.expr);
                    switch (in.source) {
                        .list => |exprs| for (exprs.constItems()) |e| try self.walkExpr(e),
                        .query => |q| try self.walkQuery(q),
                        .table => |qn| try self.emitQualified(.table_reference, qn),
                        .table_function => |*call| try self.walkFunctionCall(call),
                    }
                },
                .like => |*l| {
                    try self.walkExpr(l.expr);
                    try self.walkExpr(l.pattern);
                    if (l.escape) |e| try self.walkExpr(e);
                },
                .case_ => |*c| {
                    if (c.operand) |e| try self.walkExpr(e);
                    for (c.whens.constItems()) |*when| {
                        try self.walkExpr(when.condition);
                        try self.walkExpr(when.result);
                    }
                    if (c.else_) |e| try self.walkExpr(e);
                },
                .cast => |*c| {
                    try self.walkExpr(c.expr);
                    try self.walkTypeName(&c.type_name);
                },
                .function_call => |*call| try self.walkFunctionCall(call),
                .extract => |*e| {
                    try self.emitName(.extract_field, e.field);
                    try self.walkExpr(e.source);
                },
                .substring => |*s| {
                    try self.walkExpr(s.string);
                    if (s.from) |e| try self.walkExpr(e);
                    if (s.for_) |e| try self.walkExpr(e);
                },
                .trim => |*t| {
                    if (t.chars) |e| try self.walkExpr(e);
                    try self.walkExpr(t.source);
                },
                .position => |*p| {
                    try self.walkExpr(p.substring);
                    try self.walkExpr(p.string);
                },
                .overlay => |*o| {
                    try self.walkExpr(o.string);
                    try self.walkExpr(o.placing);
                    try self.walkExpr(o.from);
                    if (o.for_) |e| try self.walkExpr(e);
                },
                .subquery, .exists => |q| try self.walkQuery(q),
                .row => |exprs| for (exprs.constItems()) |e| try self.walkExpr(e),
                .array => |*a| switch (a.*) {
                    .elements => |exprs| for (exprs.constItems()) |e| try self.walkExpr(e),
                    .query => |q| try self.walkQuery(q),
                },
                .subscript => |*s| {
                    try self.walkExpr(s.base);
                    if (s.index) |e| try self.walkExpr(e);
                    if (s.slice) |*slice| {
                        if (slice.lower) |e| try self.walkExpr(e);
                        if (slice.upper) |e| try self.walkExpr(e);
                    }
                },
                .field => |*f| {
                    try self.walkExpr(f.base);
                    try self.emitName(.field_reference, f.name);
                },
                .collate => |*c| {
                    try self.walkExpr(c.expr);
                    try self.emitName(.collation_reference, c.name);
                },
                .typed_literal => |*t| try self.walkTypeName(&t.type_name),
                .quantified => |*q| {
                    try self.walkExpr(q.left);
                    try self.walkExpr(q.right);
                },
            }
        }

        fn walkFunctionCall(self: *Self, call: *const ast.FunctionCall) Error!void {
            try self.emitQualified(.function_reference, call.name);
            for (call.args.constItems()) |*arg| {
                switch (arg.*) {
                    .expr => |e| try self.walkExpr(e),
                    .named => |*named| {
                        try self.emitName(.named_argument, named.name);
                        try self.walkExpr(named.value);
                    },
                }
            }
            try self.walkOrderItems(call.order_by.constItems());
            if (call.within_group) |*wg| try self.walkOrderItems(wg.constItems());
            if (call.filter) |e| try self.walkExpr(e);
            if (call.over) |*window| try self.walkWindow(window);
        }

        fn walkWindow(self: *Self, window: *const ast.Window) Error!void {
            if (window.name) |name| try self.emitName(.window_reference, name);
            for (window.partition_by.constItems()) |e| try self.walkExpr(e);
            try self.walkOrderItems(window.order_by.constItems());
            if (window.frame) |*frame| {
                try self.walkFrameBound(&frame.start);
                if (frame.end) |*end| try self.walkFrameBound(end);
            }
        }

        fn walkFrameBound(self: *Self, bound: *const ast.Window.Bound) Error!void {
            switch (bound.*) {
                .preceding, .following => |e| try self.walkExpr(e),
                .unbounded_preceding, .unbounded_following, .current_row => {},
            }
        }
    };
}
