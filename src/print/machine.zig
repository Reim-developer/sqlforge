//! The printer frame machine. Query, table, and
//! expression printing run on an explicit frame
//! stack instead of C recursion, so call-stack use
//! is constant in nesting depth: a 500-level FROM
//! nesting or a 1000-height expression prints on
//! heap frames, never on the thread stack.
//!
//! The frame stack is owned by the outermost print
//! entry point: its inline buffer covers ordinary
//! nesting with no allocation, and spill chunks
//! allocate from the print context's allocator
//! (the caller's allocator for the allocating print
//! APIs), freed when the outermost entry returns.
//! Entry points push a frame and run the machine
//! back to the entry stack length, so nested
//! entries from statement printing compose.
//! Output is byte-identical to the recursive
//! formulation; each frame replicates its
//! construct's emission order exactly.

const std = @import("std");
const ast = @import("ast");
const mem = @import("mem");
const dialect_mod = @import("dialect");
const printer_core = @import("printer.zig");
const expr_mod = @import("expr.zig");
const stmt_mod = @import("stmt.zig");
const json_mod = @import("json.zig");
const xml_mod = @import("xml.zig");
const Ctx = printer_core.Ctx;
const Writer = std.Io.Writer;
const Expr = ast.Expr;
const SmallVector = mem.SmallVector;

const printName = printer_core.printName;
const printCollationName = printer_core.printCollationName;
const printQualifiedName = printer_core.printQualifiedName;
const printTypeName = printer_core.printTypeName;
const enumText = printer_core.enumText;
const printOptParenList = printer_core.printOptParenList;
const printOrderNulls = printer_core.printOrderNulls;
const printOrderSuffix = printer_core.printOrderSuffix;
const printLiteral = expr_mod.printLiteral;
const printParameter = expr_mod.printParameter;
const printStringLiteral = expr_mod.printStringLiteral;
const binaryOpText = expr_mod.binaryOpText;
const exprBp = expr_mod.exprBp;
const printFrame = expr_mod.printFrame;

pub const Frame = union(enum) {
    query: QueryFrame,
    body: BodyFrame,
    core: CoreFrame,
    select_list: SelectListFrame,
    group: GroupFrame,
    table: TableFrame,
    values: ValuesFrame,
    cte: CteFrame,
    with: WithFrame,
    expr: ExprFrame,
    call: CallFrame,
    arg: ArgFrame,
    window: WindowFrame,
    order: OrderFrame,
    json: json_mod.JsonFrame,
    json_table: json_mod.JsonTableFrame,
    json_columns: json_mod.JsonColumnsFrame,
    xml: xml_mod.XmlFrame,
    xml_table: xml_mod.XmlTableFrame,
};

/// Chunked frame stack: inline frames first, then
/// fixed-size chunks from the print allocator.
/// Frame addresses never move once pushed.
pub const FrameStack = mem.FrameStack(Frame, 64, 256, .{ .comptime_pool = false, .write_failed_on_oom = true });

fn frameStack(ctx: Ctx) *FrameStack {
    return @ptrCast(@alignCast(ctx.frames.?));
}

pub fn pushFrame(ctx: Ctx, frame: Frame) Writer.Error!void {
    try frameStack(ctx).push(ctx.alloc, frame);
}

pub fn popFrame(ctx: Ctx) void {
    frameStack(ctx).len -= 1;
}

fn runMachine(w: *Writer, ctx: Ctx, target: usize) Writer.Error!void {
    while (frameStack(ctx).len > target) {
        try stepFrame(w, ctx);
    }
}

/// Run `frame` on the machine, creating the frame
/// stack at the outermost entry point.
fn enter(w: *Writer, ctx: Ctx, frame: Frame) Writer.Error!void {
    if (ctx.frames) |_| {
        const target = frameStack(ctx).len;
        try pushFrame(ctx, frame);
        try runMachine(w, ctx, target);
        return;
    }
    var stack: FrameStack = .{};
    defer stack.deinit(ctx.alloc);
    var inner = ctx;
    inner.frames = &stack;
    try pushFrame(inner, frame);
    try runMachine(w, inner, 0);
}

pub fn printQuery(w: *Writer, ctx: Ctx, q: *const ast.Query) Writer.Error!void {
    try enter(w, ctx, .{ .query = .{ .q = q } });
}

pub fn printParenQuery(w: *Writer, ctx: Ctx, q: *const ast.Query) Writer.Error!void {
    try enter(w, ctx, .{ .query = .{ .q = q, .paren = true } });
}

pub fn printQueryBody(w: *Writer, ctx: Ctx, body: *const ast.QueryBody, ctx_prec: u8) Writer.Error!void {
    try enter(w, ctx, .{ .body = .{ .body = body, .ctx_prec = ctx_prec } });
}

pub fn printSelectCore(w: *Writer, ctx: Ctx, core: *const ast.SelectCore) Writer.Error!void {
    try enter(w, ctx, .{ .core = .{ .core = core } });
}

pub fn printSelectList(w: *Writer, ctx: Ctx, items: []const ast.SelectItem) Writer.Error!void {
    try enter(w, ctx, .{ .select_list = .{ .items = items } });
}

pub fn printGroupItem(w: *Writer, ctx: Ctx, item: *const ast.GroupItem) Writer.Error!void {
    try enter(w, ctx, .{ .group = .{ .item = item } });
}

pub fn printTableExpr(w: *Writer, ctx: Ctx, t: *const ast.TableExpr) Writer.Error!void {
    try enter(w, ctx, .{ .table = .{ .t = t } });
}

pub fn printValues(w: *Writer, ctx: Ctx, rows: []const SmallVector(*Expr, 4)) Writer.Error!void {
    try enter(w, ctx, .{ .values = .{ .rows = rows } });
}

pub fn printCte(w: *Writer, ctx: Ctx, cte: *const ast.Cte) Writer.Error!void {
    try enter(w, ctx, .{ .cte = .{ .cte = cte } });
}

pub fn printWithPrefix(w: *Writer, ctx: Ctx, with: *const ast.With) Writer.Error!void {
    try enter(w, ctx, .{ .with = .{ .with = with } });
}

pub fn printExpr(w: *Writer, ctx: Ctx, e: *const Expr) Writer.Error!void {
    try writeExpr(w, ctx, e, 0);
}

pub fn writeExpr(w: *Writer, ctx: Ctx, e: *const Expr, ctx_bp: u8) Writer.Error!void {
    try enter(w, ctx, .{ .expr = .{ .e = e, .ctx_bp = ctx_bp } });
}

pub fn printFunctionCall(w: *Writer, ctx: Ctx, call: *const ast.FunctionCall) Writer.Error!void {
    try enter(w, ctx, .{ .call = .{ .call = call } });
}

pub fn printFunctionArg(w: *Writer, ctx: Ctx, arg: ast.FunctionCall.Arg) Writer.Error!void {
    try enter(w, ctx, .{ .arg = .{ .arg = arg } });
}

pub fn printWindow(w: *Writer, ctx: Ctx, window: *const ast.Window) Writer.Error!void {
    try enter(w, ctx, .{ .window = .{ .window = window } });
}

pub fn printWindowParen(w: *Writer, ctx: Ctx, window: *const ast.Window) Writer.Error!void {
    try enter(w, ctx, .{ .window = .{ .window = window, .paren_always = true } });
}

pub fn printOrderBy(w: *Writer, ctx: Ctx, items: []const ast.OrderItem) Writer.Error!void {
    try enter(w, ctx, .{ .order = .{ .items = items } });
}

fn stepFrame(w: *Writer, ctx: Ctx) Writer.Error!void {
    const top = frameStack(ctx).top();
    switch (top.*) {
        .query => |*f| try stepQuery(w, ctx, f),
        .body => |*f| try stepBody(w, ctx, f),
        .core => |*f| try stepCore(w, ctx, f),
        .select_list => |*f| try stepSelectList(w, ctx, f),
        .group => |*f| try stepGroup(w, ctx, f),
        .table => |*f| try stepTable(w, ctx, f),
        .values => |*f| try stepValues(w, ctx, f),
        .cte => |*f| try stepCte(w, ctx, f),
        .with => |*f| try stepWith(w, ctx, f),
        .expr => |*f| try stepExpr(w, ctx, f),
        .call => |*f| try stepCall(w, ctx, f),
        .arg => |*f| try stepArg(w, ctx, f),
        .window => |*f| try stepWindow(w, ctx, f),
        .order => |*f| try stepOrder(w, ctx, f),
        .json => |*f| try json_mod.stepJson(w, ctx, f),
        .json_table => |*f| try json_mod.stepJsonTable(w, ctx, f),
        .json_columns => |*f| try json_mod.stepJsonColumns(w, ctx, f),
        .xml => |*f| try xml_mod.stepXml(w, ctx, f),
        .xml_table => |*f| try xml_mod.stepXmlTable(w, ctx, f),
    }
}

// -- query frames -------------------------------------

pub const QueryFrame = struct {
    stage: enum { start, with_done, body_done, order_item, order_item_done, limit_count, limit_offset, close } = .start,
    q: *const ast.Query,
    paren: bool = false,
    index: usize = 0,
};

fn printMysqlOption(w: *Writer, ctx: Ctx, option: ast.MysqlOption) Writer.Error!void {
    const option_text = ctx.interner.str(option.name.id);
    if (std.mem.indexOfScalar(u8, option_text, ' ') != null) try w.writeAll(option_text) else try printName(w, ctx, option.name);
    switch (option.value) {
        .none => {},
        .name => |name| {
            try w.writeByte(' ');
            try printName(w, ctx, name);
        },
        .string => |value| {
            try w.writeByte(' ');
            try printStringLiteral(w, ctx, value);
        },
        .number => |value| {
            try w.writeByte(' ');
            try w.writeAll(value);
        },
        .expr => |e| {
            try w.writeByte(' ');
            try expr_mod.writeExpr(w, ctx, e, 0);
        },
    }
}

fn printMysqlSelectInto(w: *Writer, ctx: Ctx, into: *const ast.MysqlSelectInto) Writer.Error!void {
    try w.writeAll(" INTO ");
    switch (into.kind) {
        .variables => |vars| {
            for (vars, 0..) |name, i| {
                if (i > 0) try w.writeAll(", ");
                try w.writeByte('@');
                try printName(w, ctx, name);
            }
        },
        .outfile => |out| {
            try w.writeAll("OUTFILE ");
            try printStringLiteral(w, ctx, out.path);
            if (out.charset) |cs| {
                try w.writeAll(" CHARACTER SET ");
                try printName(w, ctx, cs);
            }
            for (out.options) |option| {
                try w.writeByte(' ');
                try printMysqlOption(w, ctx, option);
            }
        },
        .dumpfile => |path| {
            try w.writeAll("DUMPFILE ");
            try printStringLiteral(w, ctx, path);
        },
    }
}

fn stepQuery(w: *Writer, ctx: Ctx, f: *QueryFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            if (f.paren) try w.writeByte('(');
            if (f.q.with) |*with| {
                f.stage = .with_done;
                try pushFrame(ctx, .{ .with = .{ .with = with } });
                return;
            }
            f.stage = .body_done;
            try pushFrame(ctx, .{ .body = .{ .body = f.q.body, .ctx_prec = 0 } });
        },
        .with_done => {
            f.stage = .body_done;
            try pushFrame(ctx, .{ .body = .{ .body = f.q.body, .ctx_prec = 0 } });
        },
        .body_done => {
            if (f.q.order_by.len > 0) {
                try w.writeAll(" ORDER BY ");
                f.index = 0;
                f.stage = .order_item;
                return;
            }
            f.stage = .limit_count;
        },
        .order_item => {
            if (f.index > 0) try w.writeAll(", ");
            f.stage = .order_item_done;
            try pushFrame(ctx, .{ .expr = .{ .e = f.q.order_by.constItems()[f.index].expr, .ctx_bp = 0 } });
        },
        .order_item_done => {
            const item = f.q.order_by.constItems()[f.index];
            try printOrderSuffix(w, ctx, item);
            f.index += 1;
            f.stage = if (f.index < f.q.order_by.len) .order_item else .limit_count;
        },
        .limit_count => {
            if (f.q.limit) |limit| {
                if (limit.count) |count| {
                    try w.writeAll(if (limit.with_ties)
                        " FETCH FIRST "
                    else
                        " LIMIT ");
                    f.stage = .limit_offset;
                    try pushFrame(ctx, .{ .expr = .{ .e = count, .ctx_bp = 0 } });
                    return;
                }
                if (limit.offset == null) try w.writeAll(" LIMIT ALL");
            }
            f.stage = .close;
            if (f.q.limit) |limit| {
                if (limit.offset) |offset| {
                    try w.writeAll(" OFFSET ");
                    f.stage = .close;
                    try pushFrame(ctx, .{ .expr = .{ .e = offset, .ctx_bp = 0 } });
                    return;
                }
            }
        },
        .limit_offset => {
            f.stage = .close;
            if (f.q.limit.?.with_ties) try w.writeAll(" ROWS WITH TIES");
            if (f.q.limit.?.offset) |offset| {
                try w.writeAll(" OFFSET ");
                try pushFrame(ctx, .{ .expr = .{ .e = offset, .ctx_bp = 0 } });
            }
        },
        .close => {
            // Locking clauses print in the
            // canonical slot after ORDER BY and
            // LIMIT; both written slots parse to
            // the same clauses.
            for (f.q.locking) |clause| {
                try w.writeAll(switch (clause.strength) {
                    .update => " FOR UPDATE",
                    .no_key_update => " FOR NO KEY UPDATE",
                    .share => " FOR SHARE",
                    .key_share => " FOR KEY SHARE",
                });
                if (clause.of.len > 0) {
                    try w.writeAll(" OF ");
                    for (clause.of.constItems(), 0..) |name, i| {
                        if (i > 0) try w.writeAll(", ");
                        try printName(w, ctx, name);
                    }
                }
                try w.writeAll(switch (clause.wait) {
                    .blocking => "",
                    .nowait => " NOWAIT",
                    .skip_locked => " SKIP LOCKED",
                });
            }
            if (f.paren) try w.writeByte(')');
            popFrame(ctx);
        },
    }
}

pub const WithFrame = struct {
    stage: enum { start, item, item_done } = .start,
    with: *const ast.With,
    index: usize = 0,
};

fn stepWith(w: *Writer, ctx: Ctx, f: *WithFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            try w.writeAll("WITH ");
            if (f.with.recursive) try w.writeAll("RECURSIVE ");
            f.stage = .item;
        },
        .item => {
            if (f.index > 0) try w.writeAll(", ");
            f.stage = .item_done;
            try pushFrame(ctx, .{ .cte = .{ .cte = &f.with.ctes.constItems()[f.index] } });
        },
        .item_done => {
            f.index += 1;
            if (f.index < f.with.ctes.len) {
                f.stage = .item;
                return;
            }
            try w.writeByte(' ');
            popFrame(ctx);
        },
    }
}

pub const CteFrame = struct {
    stage: enum { start, body_done } = .start,
    cte: *const ast.Cte,
};

fn stepCte(w: *Writer, ctx: Ctx, f: *CteFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            try printName(w, ctx, f.cte.name);
            try printOptParenList(w, ctx, " (", f.cte.columns, printName);
            try w.writeAll(" AS ");
            if (f.cte.materialized) |m| {
                try w.writeAll(if (m) "MATERIALIZED " else "NOT MATERIALIZED ");
            }
            try w.writeByte('(');
            f.stage = .body_done;
            switch (f.cte.body) {
                .query => |q| try pushFrame(ctx, .{ .query = .{ .q = q } }),
                // Data-modifying CTE bodies print
                // through the statement printer; their
                // nesting is a PostgreSQL form bounded
                // by statement structure.
                .insert => |ins| try stmt_mod.printInsert(w, ctx, ins),
                .update => |upd| try stmt_mod.printUpdate(w, ctx, upd),
                .delete => |del| try stmt_mod.printDelete(w, ctx, del),
                .merge => |m| try stmt_mod.printMerge(w, ctx, m),
            }
        },
        .body_done => {
            try w.writeByte(')');
            if (f.cte.search) |search| {
                try w.writeAll(if (search.depth) " SEARCH DEPTH FIRST BY " else " SEARCH BREADTH FIRST BY ");
                for (search.columns.constItems(), 0..) |name, i| {
                    if (i > 0) try w.writeAll(", ");
                    try printName(w, ctx, name);
                }
                try w.writeAll(" SET ");
                try printName(w, ctx, search.set_name);
            }
            if (f.cte.cycle) |cycle| {
                try w.writeAll(" CYCLE ");
                for (cycle.columns.constItems(), 0..) |name, i| {
                    if (i > 0) try w.writeAll(", ");
                    try printName(w, ctx, name);
                }
                try w.writeAll(" SET ");
                try printName(w, ctx, cycle.set_name);
                if (cycle.mark) |mark| {
                    try w.writeAll(" TO ");
                    try expr_mod.writeExpr(w, ctx, mark, 0);
                    try w.writeAll(" DEFAULT ");
                    try expr_mod.writeExpr(w, ctx, cycle.default_mark.?, 0);
                }
                try w.writeAll(" USING ");
                try printName(w, ctx, cycle.using_name);
            }
            popFrame(ctx);
        },
    }
}

pub fn setOpPrec(op: @FieldType(ast.QueryBody.SetOp, "op")) u8 {
    return printer_core.enumLookup(@TypeOf(op), u8, op, .{
        .intersect = 2,
        .union_ = 1,
        .except = 1,
    });
}

pub const BodyFrame = struct {
    stage: enum { start, spine_left, spine_right, spine_right_done } = .start,
    body: *const ast.QueryBody,
    ctx_prec: u8,
    buf: [64]*const ast.QueryBody = undefined,
    wrapped: [64]bool = undefined,
    n: usize = 0,
    cur: *const ast.QueryBody = undefined,
    prec_ctx: u8 = 0,
    i: usize = 0,
};

fn stepBody(w: *Writer, ctx: Ctx, f: *BodyFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            switch (f.body.kind) {
                .select => |*core| {
                    f.stage = .spine_right_done;
                    f.n = 0;
                    try pushFrame(ctx, .{ .core = .{ .core = core } });
                    // Reuse the unwind stage with an
                    // empty spine: it pops immediately.
                    f.i = 0;
                },
                .values => |rows| {
                    f.stage = .spine_right_done;
                    f.n = 0;
                    f.i = 0;
                    try pushFrame(ctx, .{ .values = .{ .rows = rows } });
                },
                .paren => |q| {
                    f.stage = .spine_right_done;
                    f.n = 0;
                    f.i = 0;
                    // In a dialect with bare compound
                    // arms, an arm carrying ORDER BY or
                    // LIMIT prints in its source form,
                    // without the wrapping parentheses.
                    if (dialect_mod.bareCompoundArmsForMode(ctx.mode) and f.ctx_prec > 0) {
                        try pushFrame(ctx, .{ .query = .{ .q = q } });
                    } else {
                        try pushFrame(ctx, .{ .query = .{ .q = q, .paren = true } });
                    }
                },
                .set_op => {
                    // Collect a spine chunk; chains
                    // build left-deep trees of
                    // unbounded length. Parentheses
                    // open in spine order before the
                    // leftmost operand because each
                    // node's parentheses wrap
                    // everything its subtree prints.
                    var cur = f.body;
                    var prec_ctx = f.ctx_prec;
                    var n: usize = 0;
                    while (cur.kind == .set_op and n < f.buf.len) {
                        const prec = setOpPrec(cur.kind.set_op.op);
                        f.buf[n] = cur;
                        f.wrapped[n] = prec < prec_ctx;
                        prec_ctx = prec;
                        n += 1;
                        cur = cur.kind.set_op.left;
                    }
                    f.n = n;
                    f.cur = cur;
                    f.prec_ctx = prec_ctx;
                    for (f.wrapped[0..n]) |wrap| {
                        if (wrap) try w.writeByte('(');
                    }
                    f.stage = .spine_left;
                    try pushFrame(ctx, .{ .body = .{ .body = cur, .ctx_prec = prec_ctx } });
                },
            }
        },
        .spine_left => {
            f.i = f.n;
            f.stage = .spine_right;
        },
        .spine_right => {
            if (f.i == 0) {
                popFrame(ctx);
                return;
            }
            f.i -= 1;
            const so = &f.buf[f.i].kind.set_op;
            const prec = setOpPrec(so.op);
            try w.writeAll(enumText(@TypeOf(so.op), so.op, .{
                .union_ = " UNION",
                .intersect = " INTERSECT",
                .except = " EXCEPT",
            }));
            if (so.all) try w.writeAll(" ALL");
            try w.writeByte(' ');
            f.stage = .spine_right_done;
            try pushFrame(ctx, .{ .body = .{ .body = so.right, .ctx_prec = prec + 1 } });
        },
        .spine_right_done => {
            if (f.n > 0 and f.wrapped[f.i]) try w.writeByte(')');
            f.stage = .spine_right;
            if (f.n == 0) popFrame(ctx);
        },
    }
}

pub const CoreFrame = struct {
    stage: enum { start, distinct_on, distinct_on_done, items, from, from_done, where_done, group, group_done, having_done, windows, window_done } = .start,
    core: *const ast.SelectCore,
    index: usize = 0,
};

fn stepCore(w: *Writer, ctx: Ctx, f: *CoreFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            try w.writeAll("SELECT ");
            switch (f.core.distinct) {
                .all => f.stage = .items,
                .distinct => {
                    try w.writeAll("DISTINCT ");
                    f.stage = .items;
                },
                .distinct_on => {
                    try w.writeAll("DISTINCT ON (");
                    f.index = 0;
                    f.stage = .distinct_on;
                },
            }
        },
        .distinct_on => {
            const exprs = f.core.distinct.distinct_on.constItems();
            if (exprs.len == 0) {
                try w.writeAll(") ");
                f.stage = .items;
                return;
            }
            if (f.index > 0) try w.writeAll(", ");
            f.stage = .distinct_on_done;
            try pushFrame(ctx, .{ .expr = .{ .e = exprs[f.index], .ctx_bp = 0 } });
        },
        .distinct_on_done => {
            f.index += 1;
            if (f.index < f.core.distinct.distinct_on.len) {
                f.stage = .distinct_on;
                return;
            }
            try w.writeAll(") ");
            f.stage = .items;
        },
        .items => {
            if (f.core.mysql) |m| {
                if (m.high_priority) try w.writeAll("HIGH_PRIORITY ");
                if (m.straight_join) try w.writeAll("STRAIGHT_JOIN ");
                if (m.sql_small_result) try w.writeAll("SQL_SMALL_RESULT ");
                if (m.sql_big_result) try w.writeAll("SQL_BIG_RESULT ");
                if (m.sql_buffer_result) try w.writeAll("SQL_BUFFER_RESULT ");
                if (m.sql_no_cache) try w.writeAll("SQL_NO_CACHE ");
                if (m.sql_calc_found_rows) try w.writeAll("SQL_CALC_FOUND_ROWS ");
            }
            f.stage = .from;
            f.index = 0;
            try pushFrame(ctx, .{ .select_list = .{ .items = f.core.items.constItems() } });
        },
        .from => {
            if (f.core.mysql) |m| if (m.into) |into| try printMysqlSelectInto(w, ctx, into);
            if (f.core.into) |into| {
                try w.writeAll(" INTO ");
                switch (into.scope) {
                    .none => {},
                    .global => try w.writeAll("GLOBAL "),
                    .local => try w.writeAll("LOCAL "),
                }
                if (into.temp) try w.writeAll("TEMP ");
                if (into.unlogged) try w.writeAll("UNLOGGED ");
                try w.writeAll("TABLE ");
                try printQualifiedName(w, ctx, into.name);
            }
            if (f.core.from.len > 0) {
                try w.writeAll(" FROM ");
                f.index = 0;
                f.stage = .from_done;
                try pushFrame(ctx, .{ .table = .{ .t = &f.core.from.constItems()[0] } });
                return;
            }
            f.stage = .where_done;
            if (f.core.where) |where| {
                try w.writeAll(" WHERE ");
                try pushFrame(ctx, .{ .expr = .{ .e = where, .ctx_bp = 0 } });
            }
        },
        .from_done => {
            f.index += 1;
            if (f.index < f.core.from.len) {
                try w.writeAll(", ");
                try pushFrame(ctx, .{ .table = .{ .t = &f.core.from.constItems()[f.index] } });
                return;
            }
            f.stage = .where_done;
            if (f.core.where) |where| {
                try w.writeAll(" WHERE ");
                try pushFrame(ctx, .{ .expr = .{ .e = where, .ctx_bp = 0 } });
            }
        },
        .where_done => {
            if (f.core.group_by.len > 0) {
                try w.writeAll(" GROUP BY ");
                if (f.core.group_by_distinct) try w.writeAll("DISTINCT ");
                f.index = 0;
                f.stage = .group;
                return;
            }
            f.stage = .having_done;
            if (f.core.having) |having| {
                try w.writeAll(" HAVING ");
                try pushFrame(ctx, .{ .expr = .{ .e = having, .ctx_bp = 0 } });
            }
        },
        .group => {
            if (f.index > 0) try w.writeAll(", ");
            f.stage = .group_done;
            try pushFrame(ctx, .{ .group = .{ .item = &f.core.group_by.constItems()[f.index] } });
        },
        .group_done => {
            f.index += 1;
            if (f.index < f.core.group_by.len) {
                f.stage = .group;
                return;
            }
            if (f.core.group_by_rollup) try w.writeAll(" WITH ROLLUP");
            f.stage = .having_done;
            if (f.core.having) |having| {
                try w.writeAll(" HAVING ");
                try pushFrame(ctx, .{ .expr = .{ .e = having, .ctx_bp = 0 } });
            }
        },
        .having_done => {
            if (f.core.windows.len > 0) {
                try w.writeAll(" WINDOW ");
                f.index = 0;
                f.stage = .windows;
                return;
            }
            popFrame(ctx);
        },
        .windows => {
            if (f.index > 0) try w.writeAll(", ");
            const def = &f.core.windows.constItems()[f.index];
            try printName(w, ctx, def.name);
            try w.writeAll(" AS ");
            f.stage = .window_done;
            try pushFrame(ctx, .{ .window = .{ .window = &def.window, .paren_always = true } });
        },
        .window_done => {
            f.index += 1;
            if (f.index < f.core.windows.len) {
                f.stage = .windows;
                return;
            }
            popFrame(ctx);
        },
    }
}

pub const SelectListFrame = struct {
    stage: enum { item, item_done } = .item,
    items: []const ast.SelectItem,
    index: usize = 0,
};

fn stepSelectList(w: *Writer, ctx: Ctx, f: *SelectListFrame) Writer.Error!void {
    switch (f.stage) {
        .item => {
            if (f.index >= f.items.len) {
                popFrame(ctx);
                return;
            }
            if (f.index > 0) try w.writeAll(", ");
            const item = &f.items[f.index];
            switch (item.kind) {
                .star => {
                    try w.writeByte('*');
                    f.index += 1;
                },
                .qualified_star => |qn| {
                    try printQualifiedName(w, ctx, qn);
                    try w.writeAll(".*");
                    f.index += 1;
                },
                .expr => |ae| {
                    // A whole-row expression item with
                    // no alias parenthesizes: bare
                    // name.* re-parses as the
                    // qualified-star expansion item.
                    if (ae.expr.kind == .row_star and ae.alias == null) {
                        try w.writeByte('(');
                        try printQualifiedName(w, ctx, ae.expr.kind.row_star);
                        try w.writeAll(".*)");
                        f.index += 1;
                        return;
                    }
                    f.stage = .item_done;
                    try pushFrame(ctx, .{ .expr = .{ .e = ae.expr, .ctx_bp = 0 } });
                },
            }
        },
        .item_done => {
            const item = &f.items[f.index];
            if (item.kind.expr.alias) |alias| {
                try w.writeAll(" AS ");
                try printName(w, ctx, alias);
            }
            f.index += 1;
            f.stage = .item;
        },
    }
}

pub const GroupFrame = struct {
    stage: enum { start, item, item_done } = .start,
    item: *const ast.GroupItem,
    index: usize = 0,
    wrap: bool = false,
};

fn stepGroup(w: *Writer, ctx: Ctx, f: *GroupFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            switch (f.item.*) {
                .expr => |e| {
                    // A rollup or cube function call
                    // item parenthesizes: the bare form
                    // re-parses as the grouping clause.
                    if (e.kind == .function_call and
                        e.kind.function_call.name.parts.len == 1)
                    {
                        const text = ctx.interner.str(
                            e.kind.function_call.name.parts.constItems()[0].id,
                        );
                        if (std.ascii.eqlIgnoreCase(text, "rollup") or
                            std.ascii.eqlIgnoreCase(text, "cube"))
                        {
                            try w.writeByte('(');
                            f.wrap = true;
                        }
                    }
                    f.stage = .item_done;
                    f.index = std.math.maxInt(usize);
                    try pushFrame(ctx, .{ .expr = .{ .e = e, .ctx_bp = 0 } });
                },
                .rollup => {
                    try w.writeAll("ROLLUP (");
                    f.stage = .item;
                },
                .cube => {
                    try w.writeAll("CUBE (");
                    f.stage = .item;
                },
                .grouping_sets => {
                    try w.writeAll("GROUPING SETS (");
                    f.stage = .item;
                },
                .empty => {
                    try w.writeAll("()");
                    popFrame(ctx);
                },
            }
        },
        .item => {
            const len = switch (f.item.*) {
                .rollup => |exprs| exprs.len,
                .cube => |exprs| exprs.len,
                .grouping_sets => |items| items.len,
                else => unreachable,
            };
            if (f.index >= len) {
                try w.writeByte(')');
                popFrame(ctx);
                return;
            }
            if (f.index > 0) try w.writeAll(", ");
            f.stage = .item_done;
            switch (f.item.*) {
                .rollup => |exprs| try pushFrame(ctx, .{ .expr = .{ .e = exprs.constItems()[f.index], .ctx_bp = 0 } }),
                .cube => |exprs| try pushFrame(ctx, .{ .expr = .{ .e = exprs.constItems()[f.index], .ctx_bp = 0 } }),
                .grouping_sets => |items| try pushFrame(ctx, .{ .group = .{ .item = &items[f.index] } }),
                else => unreachable,
            }
        },
        .item_done => {
            if (f.index == std.math.maxInt(usize)) {
                if (f.wrap) try w.writeByte(')');
                popFrame(ctx);
                return;
            }
            f.index += 1;
            f.stage = .item;
        },
    }
}

pub const ValuesFrame = struct {
    stage: enum { start, row, col, col_done } = .start,
    rows: []const SmallVector(*Expr, 4),
    row_index: usize = 0,
    col_index: usize = 0,
};

fn stepValues(w: *Writer, ctx: Ctx, f: *ValuesFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            try w.writeAll("VALUES ");
            f.stage = .row;
        },
        .row => {
            if (f.row_index >= f.rows.len) {
                popFrame(ctx);
                return;
            }
            if (f.row_index > 0) try w.writeAll(", ");
            try w.writeByte('(');
            f.col_index = 0;
            f.stage = .col;
        },
        .col => {
            const row = f.rows[f.row_index].constItems();
            if (f.col_index >= row.len) {
                try w.writeByte(')');
                f.row_index += 1;
                f.stage = .row;
                return;
            }
            if (f.col_index > 0) try w.writeAll(", ");
            f.stage = .col_done;
            try pushFrame(ctx, .{ .expr = .{ .e = row[f.col_index], .ctx_bp = 0 } });
        },
        .col_done => {
            f.col_index += 1;
            f.stage = .col;
        },
    }
}

pub const TableFrame = struct {
    stage: enum { start, spine_left, spine_right, spine_right_done, spine_constraint_done, child_done, rows_call, rows_call_done } = .start,
    t: *const ast.TableExpr,
    buf: [64]*const ast.TableExpr = undefined,
    n: usize = 0,
    i: usize = 0,
    in_paren: bool = false,
};

const printTableAlias = printer_core.printTableAlias;

fn stepTable(w: *Writer, ctx: Ctx, f: *TableFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            if (f.t.lateral) try w.writeAll("LATERAL ");
            switch (f.t.kind) {
                .table => |*ref| {
                    try stmt_mod.printTableRef(w, ctx, ref);
                    popFrame(ctx);
                },
                .subquery => |*sq| {
                    f.stage = .child_done;
                    try pushFrame(ctx, .{ .query = .{ .q = sq.query, .paren = true } });
                },
                .function => |*fn_| {
                    f.stage = .child_done;
                    try pushFrame(ctx, .{ .call = .{ .call = &fn_.call } });
                },
                .values => |*v| {
                    f.stage = .child_done;
                    try pushFrame(ctx, .{ .values = .{ .rows = v.rows } });
                },
                .json_table => |jt| {
                    f.stage = .child_done;
                    try pushFrame(ctx, .{ .json_table = .{ .t = jt } });
                },
                .xml_table => |xt| {
                    f.stage = .child_done;
                    try pushFrame(ctx, .{ .xml_table = .{ .t = xt } });
                },
                .rows_from => {
                    try w.writeAll("ROWS FROM (");
                    f.i = 0;
                    f.stage = .rows_call;
                },
                .paren => |*p| {
                    try w.writeByte('(');
                    f.stage = .child_done;
                    try pushFrame(ctx, .{ .table = .{ .t = p.inner, .in_paren = true } });
                },
                .join => {
                    // Collect a join-spine chunk;
                    // chains build left-deep trees of
                    // unbounded length. Output matches
                    // the recursive formulation:
                    // leftmost operand first, then each
                    // join from innermost to outermost.
                    var cur = f.t;
                    var n: usize = 0;
                    while (cur.kind == .join and n < f.buf.len) {
                        f.buf[n] = cur;
                        n += 1;
                        cur = cur.kind.join.left;
                    }
                    f.n = n;
                    f.stage = .spine_left;
                    try pushFrame(ctx, .{ .table = .{ .t = cur } });
                },
            }
        },
        .child_done => {
            switch (f.t.kind) {
                .subquery => |*sq| {
                    if (sq.alias) |alias| try printTableAlias(w, ctx, alias);
                },
                .function => |*fn_| {
                    if (fn_.with_ordinality) try w.writeAll(" WITH ORDINALITY");
                    if (fn_.alias) |alias| try printTableAlias(w, ctx, alias);
                },
                .values => |*v| {
                    if (v.alias) |alias| try printTableAlias(w, ctx, alias);
                },
                .paren => |*p| {
                    try w.writeByte(')');
                    if (p.alias) |alias| try printTableAlias(w, ctx, alias);
                },
                .json_table, .xml_table => {},
                else => unreachable,
            }
            popFrame(ctx);
        },
        .rows_call => {
            const rf = f.t.kind.rows_from;
            if (f.i >= rf.calls.len) {
                try w.writeByte(')');
                if (rf.with_ordinality) try w.writeAll(" WITH ORDINALITY");
                if (rf.alias) |alias| try printTableAlias(w, ctx, alias);
                popFrame(ctx);
                return;
            }
            if (f.i > 0) try w.writeAll(", ");
            f.stage = .rows_call_done;
            try pushFrame(ctx, .{ .call = .{ .call = &rf.calls[f.i] } });
        },
        .rows_call_done => {
            f.i += 1;
            f.stage = .rows_call;
        },
        .spine_left => {
            f.i = f.n;
            f.stage = .spine_right;
        },
        .spine_right => {
            if (f.i == 0) {
                popFrame(ctx);
                return;
            }
            f.i -= 1;
            const j = &f.buf[f.i].kind.join;
            // A cross join with a join right operand
            // inside parentheses prints as a comma
            // join: comma binds looser than JOIN, so
            // the comma form reparses to the same
            // right-nested tree, while CROSS JOIN
            // would regroup into the left-deep spine.
            // This shape arises from a parenthesized
            // comma list whose later element is a
            // join. A parenthesized right operand
            // would reparse as a paren node instead.
            // Only the outermost spine join (i == 0)
            // may take the comma form; an inner one
            // would swallow the outer joins into its
            // right operand on reparse.
            if (f.in_paren and f.i == 0 and j.kind == .cross and !j.natural and j.right.kind == .join) {
                try w.writeAll(", ");
            } else {
                try w.writeByte(' ');
                if (j.natural) try w.writeAll("NATURAL ");
                try w.writeAll(enumText(@TypeOf(j.kind), j.kind, .{
                    .cross = "CROSS JOIN ",
                    .inner = "JOIN ",
                    .left = "LEFT JOIN ",
                    .right = "RIGHT JOIN ",
                    .full = "FULL JOIN ",
                    .straight = "STRAIGHT_JOIN ",
                }));
            }
            f.stage = .spine_right_done;
            try pushFrame(ctx, .{ .table = .{ .t = j.right } });
        },
        .spine_right_done => {
            const j = &f.buf[f.i].kind.join;
            if (j.constraint) |constraint| {
                switch (constraint) {
                    .on => |e| {
                        try w.writeAll(" ON ");
                        f.stage = .spine_constraint_done;
                        try pushFrame(ctx, .{ .expr = .{ .e = e, .ctx_bp = 0 } });
                        return;
                    },
                    .using => |cols| {
                        try printer_core.printParenList(w, ctx, " USING (", cols, printName);
                        if (j.using_alias) |alias| {
                            try w.writeAll(" AS ");
                            try printName(w, ctx, alias);
                        }
                    },
                }
            }
            f.stage = .spine_right;
        },
        .spine_constraint_done => {
            f.stage = .spine_right;
        },
    }
}

// -- expression frames --------------------------------

pub const ExprFrame = struct {
    stage: enum {
        start,
        close,
        child_done,
        binary_left_done,
        second_done,
        third_done,
        list_item,
        list_item_done,
        case_when,
        case_cond_done,
        case_result_done,
        case_else_done,
        in_list_item,
        in_list_done,
        close_paren,
        close_bracket,
        overlay_from_done,
    } = .start,
    e: *const Expr,
    ctx_bp: u8,
    paren: bool = false,
    index: usize = 0,
};

/// Print an OPERATOR(schema.op) wrapper.
fn printQualifiedOperator(w: *Writer, ctx: Ctx, op: *const ast.OperatorName) Writer.Error!void {
    try w.writeAll("OPERATOR(");
    try stmt_mod.printOperatorName(w, ctx, op.*);
    try w.writeByte(')');
}

fn exprClose(w: *Writer, ctx: Ctx, f: *ExprFrame) Writer.Error!void {
    if (f.paren) try w.writeByte(')');
    popFrame(ctx);
}

fn stepExpr(w: *Writer, ctx: Ctx, f: *ExprFrame) Writer.Error!void {
    switch (f.stage) {
        .close => return exprClose(w, ctx, f),
        .child_done => {
            f.stage = .close;
            return;
        },
        .binary_left_done => {
            const b = f.e.kind.binary;
            if (b.op == .qualified) {
                try w.writeByte(' ');
                try printQualifiedOperator(w, ctx, b.op.qualified);
                try w.writeByte(' ');
            } else {
                try w.print(" {s} ", .{binaryOpText(b.op)});
            }
            const bp = dialect_mod.bindingPowerForMode(ctx.mode, b.op);
            const right_assoc = b.op == .pow and dialect_mod.powRightAssocForMode(ctx.mode);
            const right_bp = if (right_assoc) bp else bp + 1;
            f.stage = .close;
            try pushFrame(ctx, .{ .expr = .{ .e = b.right, .ctx_bp = right_bp } });
            return;
        },
        .second_done => try stepExprSecond(w, ctx, f),
        .third_done => try stepExprThird(w, ctx, f),
        .list_item => try stepExprList(w, ctx, f),
        .list_item_done => {
            f.index += 1;
            f.stage = .list_item;
        },
        .case_when => try stepExprCaseWhen(w, ctx, f),
        .case_cond_done => {
            try w.writeAll(" THEN ");
            f.stage = .case_result_done;
            try pushFrame(ctx, .{ .expr = .{ .e = f.e.kind.case_.whens.constItems()[f.index].result, .ctx_bp = 0 } });
        },
        .case_result_done => {
            f.index += 1;
            f.stage = .case_when;
        },
        .case_else_done => {
            try w.writeAll(" END");
            f.stage = .close;
        },
        .in_list_item => {
            const items = f.e.kind.in_.source.list.constItems();
            if (f.index >= items.len) {
                try w.writeByte(')');
                f.stage = .close;
                return;
            }
            if (f.index > 0) try w.writeAll(", ");
            f.stage = .in_list_done;
            try pushFrame(ctx, .{ .expr = .{ .e = items[f.index], .ctx_bp = 0 } });
        },
        .in_list_done => {
            f.index += 1;
            f.stage = .in_list_item;
        },
        .close_paren => {
            try w.writeByte(')');
            f.stage = .close;
        },
        .close_bracket => {
            try w.writeByte(']');
            f.stage = .close;
        },
        .overlay_from_done => {
            if (f.e.kind.overlay.for_) |for_| {
                try w.writeAll(" FOR ");
                f.stage = .close_paren;
                try pushFrame(ctx, .{ .expr = .{ .e = for_, .ctx_bp = 0 } });
                return;
            }
            try w.writeByte(')');
            f.stage = .close;
        },
        .start => try stepExprStart(w, ctx, f),
    }
}

/// Resume after the first child of a two- or
/// three-child form; emits the middle text and
/// pushes the next child where one exists.
fn stepExprSecond(w: *Writer, ctx: Ctx, f: *ExprFrame) Writer.Error!void {
    switch (f.e.kind) {
        .unary => |u| {
            if (u.op == .abs or u.op == .custom) try w.writeByte(')');
            f.stage = .close;
        },
        .expand => {
            try w.writeAll(").*");
            f.stage = .close;
        },
        .is_null => |n| {
            try w.writeAll(if (n.negated) " IS NOT NULL" else " IS NULL");
            f.stage = .close;
        },
        .is_truth => |n| {
            try w.writeAll(if (n.negated) " IS NOT " else " IS ");
            try w.writeAll(enumText(@TypeOf(n.value), n.value, .{
                .true_ = "TRUE",
                .false_ = "FALSE",
                .unknown = "UNKNOWN",
            }));
            f.stage = .close;
        },
        .is_json => |n| {
            try w.writeAll(if (n.negated) " IS NOT JSON" else " IS JSON");
            if (n.kind) |kind| {
                try w.writeAll(enumText(@TypeOf(kind), kind, .{
                    .value = " VALUE",
                    .object = " OBJECT",
                    .array = " ARRAY",
                    .scalar = " SCALAR",
                }));
            }
            try json_mod.printUnique(w, n.unique);
            f.stage = .close;
        },
        .is_distinct_from => |n| {
            try w.writeAll(if (n.negated) " IS NOT DISTINCT FROM " else " IS DISTINCT FROM ");
            f.stage = .close;
            try pushFrame(ctx, .{ .expr = .{ .e = n.right, .ctx_bp = ast.bp.above_comparison } });
        },
        .between => |b| {
            try w.writeAll(if (b.negated) " NOT BETWEEN " else " BETWEEN ");
            if (b.symmetric) try w.writeAll("SYMMETRIC ");
            f.stage = .third_done;
            try pushFrame(ctx, .{ .expr = .{ .e = b.low, .ctx_bp = ast.bp.above_comparison } });
        },
        .in_ => |n| {
            try w.writeAll(if (n.negated) " NOT IN " else " IN ");
            switch (n.source) {
                .list => {
                    try w.writeByte('(');
                    f.index = 0;
                    f.stage = .in_list_item;
                },
                .query => |q| {
                    f.stage = .close;
                    try pushFrame(ctx, .{ .query = .{ .q = q, .paren = true } });
                },
                .table => |qn| {
                    try printQualifiedName(w, ctx, qn);
                    f.stage = .close;
                },
                .table_function => {
                    f.stage = .close;
                    try pushFrame(ctx, .{ .call = .{ .call = f.e.kind.in_.source.table_function } });
                },
            }
        },
        .like => |l| {
            if (l.negated) try w.writeAll(" NOT");
            try w.writeAll(enumText(@TypeOf(l.op), l.op, .{
                .like = " LIKE ",
                .ilike = " ILIKE ",
                .glob = " GLOB ",
                .regexp = " REGEXP ",
                .match = " MATCH ",
                .similar = " SIMILAR TO ",
                .sounds_like = " SOUNDS LIKE ",
            }));
            f.stage = .third_done;
            try pushFrame(ctx, .{ .expr = .{ .e = l.pattern, .ctx_bp = ast.bp.above_comparison } });
        },
        .cast => |c| {
            try w.writeAll(" AS ");
            try printTypeName(w, ctx, &c.type_name);
            try w.writeByte(')');
            f.stage = .close;
        },
        .extract => {
            try w.writeByte(')');
            f.stage = .close;
        },
        .substring => |s| {
            if (s.similar) |sim| {
                try w.writeAll(" SIMILAR ");
                f.stage = .third_done;
                try pushFrame(ctx, .{ .expr = .{ .e = sim.pattern, .ctx_bp = 0 } });
                return;
            }
            if (s.from) |from| {
                try w.writeAll(" FROM ");
                f.stage = .third_done;
                try pushFrame(ctx, .{ .expr = .{ .e = from, .ctx_bp = 0 } });
                return;
            }
            if (s.for_) |for_| {
                try w.writeAll(" FOR ");
                f.stage = .close_paren;
                try pushFrame(ctx, .{ .expr = .{ .e = for_, .ctx_bp = 0 } });
                return;
            }
            try w.writeByte(')');
            f.stage = .close;
        },
        .trim => |tr| {
            if (tr.chars) |chars| {
                _ = chars;
                try w.writeAll(" FROM ");
                f.stage = .close_paren;
                try pushFrame(ctx, .{ .expr = .{ .e = tr.source, .ctx_bp = 0 } });
                return;
            }
            try w.writeByte(')');
            f.stage = .close;
        },
        .position => |p| {
            try w.writeAll(" IN ");
            f.stage = .close_paren;
            try pushFrame(ctx, .{ .expr = .{ .e = p.string, .ctx_bp = 0 } });
        },
        .overlay => |o| {
            try w.writeAll(" PLACING ");
            f.stage = .third_done;
            try pushFrame(ctx, .{ .expr = .{ .e = o.placing, .ctx_bp = 0 } });
        },
        .subscript => |s| {
            try w.writeByte('[');
            if (s.slice) |slice| {
                if (slice.lower) |lower| {
                    f.stage = .third_done;
                    try pushFrame(ctx, .{ .expr = .{ .e = lower, .ctx_bp = 0 } });
                    return;
                }
                try w.writeByte(':');
                if (slice.upper) |upper| {
                    f.stage = .close_bracket;
                    try pushFrame(ctx, .{ .expr = .{ .e = upper, .ctx_bp = 0 } });
                    return;
                }
                try w.writeByte(']');
                f.stage = .close;
                return;
            }
            if (s.index) |index| {
                f.stage = .close_bracket;
                try pushFrame(ctx, .{ .expr = .{ .e = index, .ctx_bp = 0 } });
                return;
            }
            try w.writeByte(']');
            f.stage = .close;
        },
        .field => |fld| {
            try w.writeByte('.');
            try printName(w, ctx, fld.name);
            f.stage = .close;
        },
        .collate => |c| {
            try w.writeAll(" COLLATE ");
            try printCollationName(w, ctx, c.name);
            f.stage = .close;
        },
        .quantified => |q| {
            if (q.op == .qualified) {
                try w.writeByte(' ');
                try printQualifiedOperator(w, ctx, q.op.qualified);
                try w.writeByte(' ');
            } else {
                try w.print(" {s} ", .{binaryOpText(q.op)});
            }
            try w.writeAll(enumText(@TypeOf(q.quantifier), q.quantifier, .{
                .any = "ANY (",
                .some = "SOME (",
                .all = "ALL (",
            }));
            f.stage = .close_paren;
            if (q.right.kind == .subquery) {
                try pushFrame(ctx, .{ .query = .{ .q = q.right.kind.subquery } });
            } else {
                try pushFrame(ctx, .{ .expr = .{ .e = q.right, .ctx_bp = 0 } });
            }
        },
        .case_ => {
            f.index = 0;
            f.stage = .case_when;
        },
        .at_time_zone => |a| {
            const zone = a.zone orelse {
                try w.writeAll(" AT LOCAL");
                f.stage = .close;
                return;
            };
            try w.writeAll(" AT TIME ZONE ");
            f.stage = .close;
            // The zone operand binds tighter than
            // the operator itself on reparse: a
            // nested AT TIME ZONE zone and looser
            // forms parenthesize.
            try pushFrame(ctx, .{ .expr = .{ .e = zone, .ctx_bp = ast.bp.at_time_zone + 1 } });
        },
        .overlaps => |o| {
            try w.writeAll(" OVERLAPS ");
            f.stage = .close;
            try pushFrame(ctx, .{ .expr = .{ .e = o.right, .ctx_bp = ast.bp.above_comparison } });
        },
        .interval => |n| {
            try w.writeByte(' ');
            try printName(w, ctx, n.unit);
            f.stage = .close;
        },
        .convert_using => |n| {
            try w.writeAll(" USING ");
            try printName(w, ctx, n.charset);
            try w.writeByte(')');
            f.stage = .close;
        },
        .match_against => |n| {
            try w.writeAll(switch (n.mode) {
                .natural => "",
                .boolean => " IN BOOLEAN MODE",
                .query_expansion => " WITH QUERY EXPANSION",
                .natural_query_expansion => " IN NATURAL LANGUAGE MODE WITH QUERY EXPANSION",
            });
            try w.writeByte(')');
            f.stage = .close;
        },
        .json_value => |n| {
            try w.writeAll(", ");
            f.stage = .third_done;
            f.index = 0;
            try pushFrame(ctx, .{ .expr = .{ .e = n.path, .ctx_bp = 0 } });
        },
        else => unreachable,
    }
}

/// Print one JSON_VALUE behavior clause; true
/// when a DEFAULT expression frame was pushed.
fn printJsonValueBehavior(
    w: *Writer,
    ctx: Ctx,
    f: *ExprFrame,
    behavior: ?ast.JsonExpr.Behavior,
    empty: bool,
) Writer.Error!bool {
    const b = behavior orelse return false;
    switch (b) {
        .default => |expr| {
            try w.writeAll(" DEFAULT ");
            f.stage = .third_done;
            try pushFrame(ctx, .{ .expr = .{ .e = expr, .ctx_bp = 0 } });
            // The ON suffix prints on resume through
            // a marker index offset.
            f.index += 10;
            return true;
        },
        else => {
            try w.writeAll(switch (b) {
                .error_ => " ERROR",
                .null_ => " NULL",
                .true_ => " TRUE",
                .false_ => " FALSE",
                .unknown => " UNKNOWN",
                .empty => " EMPTY",
                .empty_array => " EMPTY ARRAY",
                .empty_object => " EMPTY OBJECT",
                .default => unreachable,
            });
            try w.writeAll(if (empty) " ON EMPTY" else " ON ERROR");
            return false;
        },
    }
}

/// Resume after the second child of a three-child
/// form.
fn stepExprThird(w: *Writer, ctx: Ctx, f: *ExprFrame) Writer.Error!void {
    switch (f.e.kind) {
        .between => |b| {
            try w.writeAll(" AND ");
            f.stage = .close;
            try pushFrame(ctx, .{ .expr = .{ .e = b.high, .ctx_bp = ast.bp.above_comparison } });
        },
        .like => |l| {
            if (l.escape) |esc| {
                try w.writeAll(" ESCAPE ");
                f.stage = .close;
                try pushFrame(ctx, .{ .expr = .{ .e = esc, .ctx_bp = ast.bp.above_comparison } });
                return;
            }
            f.stage = .close;
        },
        .substring => |s| {
            if (s.similar) |sim| {
                try w.writeAll(" ESCAPE ");
                f.stage = .close_paren;
                try pushFrame(ctx, .{ .expr = .{ .e = sim.escape, .ctx_bp = 0 } });
                return;
            }
            if (s.for_) |for_| {
                try w.writeAll(" FOR ");
                f.stage = .close_paren;
                try pushFrame(ctx, .{ .expr = .{ .e = for_, .ctx_bp = 0 } });
                return;
            }
            try w.writeByte(')');
            f.stage = .close;
        },
        .overlay => |o| {
            try w.writeAll(" FROM ");
            f.stage = .overlay_from_done;
            try pushFrame(ctx, .{ .expr = .{ .e = o.from, .ctx_bp = 0 } });
        },
        .json_value => |n| {
            if (f.index >= 10) {
                try w.writeAll(if (f.index == 11) " ON EMPTY" else " ON ERROR");
                f.index -= 10;
            }
            if (f.index == 0) {
                if (n.returning) |ty| {
                    try w.writeAll(" RETURNING ");
                    try printTypeName(w, ctx, &ty);
                }
                f.index = 1;
                if (try printJsonValueBehavior(w, ctx, f, n.on_empty, true)) return;
            }
            if (f.index == 1) {
                f.index = 2;
                if (try printJsonValueBehavior(w, ctx, f, n.on_error, false)) return;
            }
            try w.writeByte(')');
            f.stage = .close;
        },
        .subscript => |s| {
            try w.writeByte(':');
            if (s.slice.?.upper) |upper| {
                f.stage = .close_bracket;
                try pushFrame(ctx, .{ .expr = .{ .e = upper, .ctx_bp = 0 } });
                return;
            }
            try w.writeByte(']');
            f.stage = .close;
        },
        else => unreachable,
    }
}

fn stepExprList(w: *Writer, ctx: Ctx, f: *ExprFrame) Writer.Error!void {
    switch (f.e.kind) {
        .row => |items| {
            if (f.index >= items.len) {
                try w.writeByte(')');
                f.stage = .close;
                return;
            }
            if (f.index > 0) try w.writeAll(", ");
            f.stage = .list_item_done;
            try pushFrame(ctx, .{ .expr = .{ .e = items.constItems()[f.index], .ctx_bp = 0 } });
        },
        .array => |a| {
            const items = a.elements.constItems();
            if (f.index >= items.len) {
                try w.writeByte(']');
                f.stage = .close;
                return;
            }
            if (f.index > 0) try w.writeAll(", ");
            f.stage = .list_item_done;
            try pushFrame(ctx, .{ .expr = .{ .e = items[f.index], .ctx_bp = 0 } });
        },
        else => unreachable,
    }
}

fn stepExprCaseWhen(w: *Writer, ctx: Ctx, f: *ExprFrame) Writer.Error!void {
    const c = f.e.kind.case_;
    if (f.index >= c.whens.len) {
        if (c.else_) |else_| {
            try w.writeAll(" ELSE ");
            f.stage = .case_else_done;
            try pushFrame(ctx, .{ .expr = .{ .e = else_, .ctx_bp = 0 } });
            return;
        }
        try w.writeAll(" END");
        f.stage = .close;
        return;
    }
    try w.writeAll(" WHEN ");
    f.stage = .case_cond_done;
    try pushFrame(ctx, .{ .expr = .{ .e = c.whens.constItems()[f.index].condition, .ctx_bp = 0 } });
}

fn stepExprStart(w: *Writer, ctx: Ctx, f: *ExprFrame) Writer.Error!void {
    f.paren = exprBp(ctx, f.e) < f.ctx_bp;
    if (f.paren) try w.writeByte('(');
    switch (f.e.kind) {
        .literal => |lit| {
            try printLiteral(w, ctx, lit);
            f.stage = .close;
        },
        .column => |qn| {
            try printQualifiedName(w, ctx, qn);
            f.stage = .close;
        },
        .parameter => |p| {
            try printParameter(w, ctx, p);
            f.stage = .close;
        },
        .default => {
            try w.writeAll("DEFAULT");
            f.stage = .close;
        },
        .typed_literal => |tl| {
            try printTypeName(w, ctx, &tl.type_name);
            try w.writeByte(' ');
            try printStringLiteral(w, ctx, tl.value);
            f.stage = .close;
        },
        .unary => |u| {
            if (u.op == .qualified) {
                try printQualifiedOperator(w, ctx, u.qualified.?);
                try w.writeByte(' ');
            } else if (u.op == .custom) {
                try w.writeAll(u.custom_text);
            } else {
                try w.writeAll(enumText(@TypeOf(u.op), u.op, .{
                    .neg = "-",
                    .pos = "+",
                    .not_ = "NOT ",
                    .logical_not = "!",
                    .bit_not = "~",
                    .abs = "@",
                    .sqrt = "|/",
                    .cbrt = "||/",
                    .qualified = "",
                    .custom = "",
                    .binary_cast = "BINARY ",
                }));
            }
            f.stage = .second_done;
            // A unary operator directly before an
            // absolute-value operand would merge
            // into one operator run (-@, ~@, |/@).
            if (u.op != .abs and u.op != .not_ and
                u.expr.kind == .unary and u.expr.kind.unary.op == .abs)
            {
                try w.writeByte(' ');
            }
            if (u.op == .abs or u.op == .custom) {
                // The operand prints parenthesized:
                // a bare operand could merge with
                // the operator run on reparse.
                try w.writeByte('(');
                try pushFrame(ctx, .{ .expr = .{ .e = u.expr, .ctx_bp = 0 } });
            } else if (u.op == .qualified) {
                // The operand reparses at the
                // comparison floor: a comparison
                // operand parenthesizes.
                try pushFrame(ctx, .{ .expr = .{ .e = u.expr, .ctx_bp = ast.bp.above_comparison } });
            } else {
                // Unary operators are
                // right-associative: a unary operand
                // prints without parentheses (its
                // binding power equals the operand
                // context), while binary operands
                // parenthesize. Adding one here
                // parenthesized every unary link, so
                // long unary chains printed deeper
                // than the parser accepts and broke
                // the round-trip invariant.
                // The operand floor is one above the
                // parser floor for a non-unary
                // operand: an operator at exactly
                // the floor binds outside the unary
                // on re-parse (+a / 2 is (+a) / 2 in
                // PostgreSQL, where unary plus and
                // division share a level). A unary
                // operand keeps the floor itself so
                // chains stay unparenthesized. The
                // bit-not and root operators parse
                // their operand at the unary floor,
                // not the minus floor.
                const operand_bp: u8 = if (u.op == .not_)
                    25
                else if (u.expr.kind == .unary)
                    dialect_mod.unaryMinusBpForMode(ctx.mode)
                else if (u.op == .neg or u.op == .pos)
                    dialect_mod.unaryMinusBpForMode(ctx.mode) + 1
                else
                    ast.bp.unary_operand + 1;
                // A symbol unary operator before a
                // symbol or custom unary operand
                // would merge into one operator run
                // on re-parse (~~, ++, -+, |/||/),
                // and "--" would lex as a line
                // comment: separate them.
                if (u.expr.kind == .unary and
                    u.expr.kind.unary.op != .not_ and
                    u.expr.kind.unary.op != .qualified)
                {
                    try w.writeByte(' ');
                }
                try pushFrame(ctx, .{ .expr = .{ .e = u.expr, .ctx_bp = operand_bp } });
            }
        },
        .binary => |b| {
            const bp = dialect_mod.bindingPowerForMode(ctx.mode, b.op);
            const right_assoc = b.op == .pow and dialect_mod.powRightAssocForMode(ctx.mode);
            const left_bp = if (right_assoc) bp + 1 else bp;
            f.stage = .binary_left_done;
            try pushFrame(ctx, .{ .expr = .{ .e = b.left, .ctx_bp = left_bp } });
        },
        .is_null => |n| {
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = n.expr, .ctx_bp = ast.bp.above_comparison } });
        },
        .is_truth => |n| {
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = n.expr, .ctx_bp = ast.bp.above_comparison } });
        },
        .is_distinct_from => |n| {
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = n.left, .ctx_bp = ast.bp.above_comparison } });
        },
        .between => |b| {
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = b.expr, .ctx_bp = ast.bp.above_comparison } });
        },
        .in_ => |n| {
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = n.expr, .ctx_bp = ast.bp.above_comparison } });
        },
        .like => |l| {
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = l.expr, .ctx_bp = ast.bp.above_comparison } });
        },
        .case_ => |c| {
            try w.writeAll("CASE");
            if (c.operand) |operand| {
                try w.writeByte(' ');
                f.stage = .second_done;
                try pushFrame(ctx, .{ .expr = .{ .e = operand, .ctx_bp = 0 } });
                return;
            }
            f.index = 0;
            f.stage = .case_when;
        },
        .cast => |c| {
            try w.writeAll("CAST(");
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = c.expr, .ctx_bp = 0 } });
        },
        .function_call => |call| {
            f.stage = .close;
            try pushFrame(ctx, .{ .call = .{ .call = call } });
        },
        .extract => |x| {
            try w.writeAll("EXTRACT(");
            try printName(w, ctx, x.field);
            try w.writeAll(" FROM ");
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = x.source, .ctx_bp = 0 } });
        },
        .substring => |s| {
            try w.writeAll("SUBSTRING(");
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = s.string, .ctx_bp = 0 } });
        },
        .trim => |tr| {
            try w.writeAll("TRIM(");
            try w.writeAll(enumText(@TypeOf(tr.mode), tr.mode, .{
                .both = "",
                .leading = "LEADING ",
                .trailing = "TRAILING ",
            }));
            f.stage = .second_done;
            if (tr.chars) |chars| {
                try pushFrame(ctx, .{ .expr = .{ .e = chars, .ctx_bp = 0 } });
            } else {
                f.index = 1;
                try pushFrame(ctx, .{ .expr = .{ .e = tr.source, .ctx_bp = 0 } });
            }
        },
        .position => |p| {
            try w.writeAll("POSITION(");
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = p.substring, .ctx_bp = 0 } });
        },
        .overlay => |o| {
            try w.writeAll("OVERLAY(");
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = o.string, .ctx_bp = 0 } });
        },
        .subquery => |q| {
            f.stage = .close;
            try pushFrame(ctx, .{ .query = .{ .q = q, .paren = true } });
        },
        .exists => |q| {
            try w.writeAll("EXISTS ");
            f.stage = .close;
            try pushFrame(ctx, .{ .query = .{ .q = q, .paren = true } });
        },
        .row => {
            try w.writeByte('(');
            f.index = 0;
            f.stage = .list_item;
        },
        .array => |a| {
            switch (a) {
                .elements => {
                    try w.writeAll("ARRAY[");
                    f.index = 0;
                    f.stage = .list_item;
                },
                .query => |q| {
                    try w.writeAll("ARRAY");
                    f.stage = .close;
                    try pushFrame(ctx, .{ .query = .{ .q = q, .paren = true } });
                },
            }
        },
        .subscript => |s| {
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = s.base, .ctx_bp = 90 } });
        },
        .field => |fld| {
            // The base always parenthesizes: bare
            // `t.f` reparses as a qualified column,
            // not field access on the composite
            // value `(t).f`.
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = fld.base, .ctx_bp = ast.bp.primary + 1 } });
        },
        .collate => |c| {
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = c.expr, .ctx_bp = 90 } });
        },
        .quantified => |q| {
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = q.left, .ctx_bp = ast.bp.above_comparison } });
        },
        .at_time_zone => |a| {
            f.stage = .second_done;
            // The left operand reparses at the
            // operator level: tighter postfix forms
            // stand bare, looser forms parenthesize,
            // and a chained AT TIME ZONE stands bare
            // as the left-associative form.
            try pushFrame(ctx, .{ .expr = .{ .e = a.expr, .ctx_bp = ast.bp.at_time_zone } });
        },
        .overlaps => |o| {
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = o.left, .ctx_bp = ast.bp.above_comparison } });
        },
        .row_star => |qn| {
            try printQualifiedName(w, ctx, qn);
            try w.writeAll(".*");
            f.stage = .close;
        },
        .expand => |base| {
            try w.writeByte('(');
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = base, .ctx_bp = 0 } });
        },
        .xml => |x| {
            f.stage = .close;
            try pushFrame(ctx, .{ .xml = .{ .x = x } });
        },
        .json => |j| {
            f.stage = .close;
            try pushFrame(ctx, .{ .json = .{ .j = j } });
        },
        .is_json => |n| {
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = n.expr, .ctx_bp = ast.bp.above_comparison } });
        },
        .interval => |n| {
            try w.writeAll("INTERVAL ");
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = n.expr, .ctx_bp = ast.bp.above_comparison } });
        },
        .variable => |v| {
            try w.writeAll(if (v.system) "@@" else "@");
            try printQualifiedName(w, ctx, v.name);
            f.stage = .close;
        },
        .convert_using => |n| {
            try w.writeAll("CONVERT(");
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = n.expr, .ctx_bp = 0 } });
        },
        .match_against => |n| {
            try w.writeAll("MATCH (");
            for (n.columns.constItems(), 0..) |col, i| {
                if (i > 0) try w.writeAll(", ");
                try printName(w, ctx, col);
            }
            try w.writeAll(") AGAINST (");
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = n.expr, .ctx_bp = 0 } });
        },
        .json_value => |n| {
            try w.writeAll("JSON_VALUE(");
            f.stage = .second_done;
            try pushFrame(ctx, .{ .expr = .{ .e = n.expr, .ctx_bp = 0 } });
        },
    }
}

// -- call, window, order frames -----------------------

pub const CallFrame = struct {
    stage: enum { start, arg, arg_done, order_done, within_done, filter_done, over_done } = .start,
    call: *const ast.FunctionCall,
    index: usize = 0,
};

fn stepCall(w: *Writer, ctx: Ctx, f: *CallFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            try printQualifiedName(w, ctx, f.call.name);
            try w.writeByte('(');
            if (f.call.star) {
                try w.writeByte('*');
                f.stage = .order_done;
                return;
            }
            if (f.call.distinct) try w.writeAll("DISTINCT ");
            f.stage = .arg;
        },
        .arg => {
            if (f.index >= f.call.args.len) {
                if (f.call.order_by.len > 0) {
                    try w.writeByte(' ');
                    f.stage = .order_done;
                    try pushFrame(ctx, .{ .order = .{ .items = f.call.order_by.constItems() } });
                    return;
                }
                f.stage = .order_done;
                return;
            }
            if (f.index > 0) try w.writeAll(", ");
            f.stage = .arg_done;
            try pushFrame(ctx, .{ .arg = .{ .arg = f.call.args.constItems()[f.index] } });
        },
        .arg_done => {
            f.index += 1;
            f.stage = .arg;
        },
        .order_done => {
            if (f.call.separator) |sep| {
                try w.writeAll(" SEPARATOR ");
                try printStringLiteral(w, ctx, sep);
            }
            try w.writeByte(')');
            if (f.call.within_group) |*items| {
                try w.writeAll(" WITHIN GROUP (");
                f.stage = .within_done;
                // Pointer capture: the order frame keeps
                // the slice, so it must point into the
                // AST, not into a SmallVector copy.
                try pushFrame(ctx, .{ .order = .{ .items = items.constItems() } });
                return;
            }
            f.stage = .within_done;
        },
        .within_done => {
            if (f.call.within_group != null) try w.writeByte(')');
            if (f.call.filter) |filter| {
                try w.writeAll(" FILTER (WHERE ");
                f.stage = .filter_done;
                try pushFrame(ctx, .{ .expr = .{ .e = filter, .ctx_bp = 0 } });
                return;
            }
            f.stage = .filter_done;
        },
        .filter_done => {
            if (f.call.filter != null) try w.writeByte(')');
            if (f.call.over) |*window| {
                try w.writeAll(" OVER ");
                f.stage = .over_done;
                try pushFrame(ctx, .{ .window = .{ .window = window } });
                return;
            }
            popFrame(ctx);
        },
        .over_done => popFrame(ctx),
    }
}

pub const ArgFrame = struct {
    stage: enum { start, done } = .start,
    arg: ast.FunctionCall.Arg,
};

fn stepArg(w: *Writer, ctx: Ctx, f: *ArgFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            f.stage = .done;
            switch (f.arg) {
                .expr => |e| try pushFrame(ctx, .{ .expr = .{ .e = e, .ctx_bp = 0 } }),
                .named => |n| {
                    try printName(w, ctx, n.name);
                    try w.writeAll(if (n.fat_arrow) " => " else " := ");
                    try pushFrame(ctx, .{ .expr = .{ .e = n.value, .ctx_bp = 0 } });
                },
                .variadic => |e| {
                    try w.writeAll("VARIADIC ");
                    try pushFrame(ctx, .{ .expr = .{ .e = e, .ctx_bp = 0 } });
                },
            }
        },
        .done => popFrame(ctx),
    }
}

pub const OrderFrame = struct {
    stage: enum { start, item, item_done } = .start,
    items: []const ast.OrderItem,
    index: usize = 0,
};

fn stepOrder(w: *Writer, ctx: Ctx, f: *OrderFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            try w.writeAll("ORDER BY ");
            f.stage = .item;
        },
        .item => {
            if (f.index >= f.items.len) {
                popFrame(ctx);
                return;
            }
            if (f.index > 0) try w.writeAll(", ");
            f.stage = .item_done;
            try pushFrame(ctx, .{ .expr = .{ .e = f.items[f.index].expr, .ctx_bp = 0 } });
        },
        .item_done => {
            const item = f.items[f.index];
            try printOrderSuffix(w, ctx, item);
            f.index += 1;
            f.stage = .item;
        },
    }
}

pub const WindowFrame = struct {
    stage: enum { start, partition, partition_done, order_done } = .start,
    window: *const ast.Window,
    paren_always: bool = false,
    index: usize = 0,
    first: bool = true,
};

fn windowJoiner(w: *Writer, f: *WindowFrame) Writer.Error!void {
    if (!f.first) try w.writeByte(' ');
    f.first = false;
}

fn stepWindow(w: *Writer, ctx: Ctx, f: *WindowFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            const window = f.window;
            const bare = !f.paren_always and window.name != null and window.partition_by.len == 0 and
                window.order_by.len == 0 and window.frame == null;
            if (bare) {
                try printName(w, ctx, window.name.?);
                popFrame(ctx);
                return;
            }
            try w.writeByte('(');
            if (window.name) |name| {
                try windowJoiner(w, f);
                try printName(w, ctx, name);
            }
            if (window.partition_by.len > 0) {
                try windowJoiner(w, f);
                try w.writeAll("PARTITION BY ");
                f.index = 0;
                f.stage = .partition;
                return;
            }
            f.stage = .partition_done;
        },
        .partition => {
            if (f.index > 0) try w.writeAll(", ");
            f.stage = .partition_done;
            try pushFrame(ctx, .{ .expr = .{ .e = f.window.partition_by.constItems()[f.index], .ctx_bp = 0 } });
        },
        .partition_done => {
            if (f.window.partition_by.len > 0 and f.index + 1 < f.window.partition_by.len) {
                f.index += 1;
                f.stage = .partition;
                return;
            }
            if (f.window.order_by.len > 0) {
                try windowJoiner(w, f);
                f.stage = .order_done;
                try pushFrame(ctx, .{ .order = .{ .items = f.window.order_by.constItems() } });
                return;
            }
            f.stage = .order_done;
        },
        .order_done => {
            if (f.window.frame) |frame| {
                try windowJoiner(w, f);
                try printFrame(w, ctx, &frame);
            }
            try w.writeByte(')');
            popFrame(ctx);
        },
    }
}
