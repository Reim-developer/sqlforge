//! The query parser frame machine. Query parsing
//! (queries, bodies, select cores, table expressions,
//! WITH clauses) runs on an explicit frame stack
//! instead of C recursion, so call-stack use is
//! constant in query nesting depth: nesting is
//! bounded by SQLite's documented limits (expression
//! height, compound arms), never by the thread stack.
//!
//! The frame stack is a SmallVector owned by the
//! parser: its inline buffer covers ordinary nesting
//! with no allocation, and spills grow through the
//! parse arena (bump allocation, reclaimed wholesale
//! with the parse). Frames are pooled in the parser
//! across statements; no frame is allocated or freed
//! per nesting level.
//!
//! Entry points (parseQuery, parseTableExpr, and
//! friends) push a frame and run the machine until
//! the stack returns to its entry length, so nested
//! entries from expression parsing or dialect hooks
//! compose. Completed values pass through result
//! registers on the parser; a frame consumes its
//! child's register on resume before pushing another
//! child.

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const mem = @import("mem");
const parser_mod = @import("parser.zig");
const expr_mod = @import("expr.zig");
const json_mod = @import("json.zig");
const xml_mod = @import("xml.zig");
const SmallVector = mem.SmallVector;
const Span = ast.Span;
const Error = parser_mod.Error;
const Expr = ast.Expr;
const Query = ast.Query;
const QueryBody = ast.QueryBody;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

pub const Frame = union(enum) {
    query: QueryFrame,
    body_set: BodySetFrame,
    body_primary: BodyPrimaryFrame,
    select_core: SelectCoreFrame,
    table_list: TableListFrame,
    table_expr: TableExprFrame,
    table_primary: TablePrimaryFrame,
    with: WithFrame,
    cte: CteFrame,
    bp: BpFrame,
    unary: UnaryFrame,
    primary: PrimaryFrame,
    postfix: PostfixFrame,
    is_: IsFrame,
    in_source: InSourceFrame,
    call: CallFrame,
    suffix: SuffixFrame,
    arg: ArgFrame,
    name_rest: NameRestFrame,
    case_: CaseFrame,
    cast: CastFrame,
    extract: ExtractFrame,
    substring: SubstringFrame,
    trim: TrimFrame,
    position: PositionFrame,
    overlay: OverlayFrame,
    json: json_mod.JsonFrame,
    json_table: json_mod.JsonTableFrame,
    json_columns: json_mod.JsonColumnsFrame,
    xml: xml_mod.XmlFrame,
    xml_table: xml_mod.XmlTableFrame,
    select_item: SelectItemFrame,
    group_item: GroupItemFrame,
    window_def: WindowDefFrame,
    window: WindowFrame,
    order: OrderFrame,
    limit: LimitFrame,
    values_rows: ValuesRowsFrame,
};

pub const QueryFrame = struct {
    stage: enum { start, with_done, body, body_done, order, order_done, limit, limit_done } = .start,
    with: ?ast.With = null,
    q: Query = undefined,
    locking_before_limit: bool = false,
};

pub const BodySetFrame = struct {
    stage: enum { start, primary_done, arm_order, arm_order_done, arm_limit_done, loop, right_done } = .start,
    min_prec: u8,
    left: ?*QueryBody = null,
    save_state: parser_mod.SaveState = undefined,
    arm: Query = undefined,
    pending_op: @FieldType(QueryBody.SetOp, "op") = .union_,
    pending_all: bool = false,
};

pub const BodyPrimaryFrame = struct {
    stage: enum { start, paren_done, core_done, values_done } = .start,
    open_span: Span = undefined,
};

pub const SelectCoreFrame = struct {
    stage: enum { start, items_item, items_item_done, from, from_done, where, where_done, group_item, group_item_done, having, having_done, window_item, window_item_done } = .start,
    core: ast.SelectCore = undefined,
    start_span: Span = undefined,
};

pub const TableListFrame = struct {
    stage: enum { item, item_done, drop_done, proceed, join_constraint_done, finish } = .item,
    list: SmallVector(ast.TableExpr, 2) = .{},
    join_left: ast.TableExpr = undefined,
    join_right: ast.TableExpr = undefined,
};

pub const TableExprFrame = struct {
    stage: enum { start, primary_done, loop, right_done, constraint_done } = .start,
    left: ?ast.TableExpr = null,
    pending_kind: ast.TableExpr.JoinKind = .inner,
    pending_natural: bool = false,
    pending_right: ast.TableExpr = undefined,
    pending_using_alias: ?Name = null,
};

pub const TablePrimaryFrame = struct {
    stage: enum { start, subquery_done, inner_done, comma_loop, comma_right_done, comma_constraint_done, fn_done, json_table_done, alias_close, rows_call_done } = .start,
    lateral: bool = false,
    open_span: Span = undefined,
    saved_paren: bool = false,
    inner: ?ast.TableExpr = null,
    pending_right: ast.TableExpr = undefined,
    rows_calls: SmallVector(ast.FunctionCall, 2) = .{},
};

pub const WithFrame = struct {
    stage: enum { start, item, item_done } = .start,
    start_span: Span = undefined,
    recursive: bool = false,
    ctes: SmallVector(ast.Cte, 2) = .{},
};

pub const CteFrame = struct {
    stage: enum { start, body, body_done, close } = .start,
    name: Name = undefined,
    columns: SmallVector(Name, 4) = .{},
    materialized: ?bool = null,
    body: ast.Cte.Body = undefined,
};

/// The frame stack: inline frames first, then
/// fixed-size chunks carved from the parse arena.
/// Frame addresses never move once pushed, so a
/// step may hold its frame pointer across nested
/// machine runs and entry-point calls. Ordinary
/// nesting performs no allocation; chunks are
/// pooled in the parser and reclaimed wholesale
/// with the parse arena.
pub const FrameStack = mem.FrameStack(Frame, 64, 256, .{ .comptime_pool_frames = mem.default_comptime_pool_frames });

pub fn pushFrame(self: anytype, frame: Frame) Error!void {
    try self.frames.push(self.arena, frame);
}

/// Run one entry frame and take its result register.
/// The register is cleared before the run and taken
/// after it: a frame that completes without writing
/// its register yields a diagnostic here, never a
/// panic on a null unwrap and never a stale value
/// from an earlier entry. `register` names the
/// parser field the frame completes into; optional
/// registers return their payload, plain registers
/// (the list registers) return their value reset to
/// the empty default.
pub fn runEntry(self: anytype, frame: Frame, comptime register: []const u8) Error!RegisterPayload(@TypeOf(self.*), register) {
    const Field = @FieldType(@TypeOf(self.*), register);
    if (@typeInfo(Field) == .optional) {
        @field(self, register) = null;
    } else if (@typeInfo(Field) == .pointer) {
        @field(self, register) = &.{};
    } else {
        @field(self, register) = .{};
    }
    try enter(self, frame);
    if (@typeInfo(Field) == .optional) {
        const value = @field(self, register) orelse return self.fail(.unexpected_token, "a completed parse value");
        @field(self, register) = null;
        return value;
    }
    const value = @field(self, register);
    if (@typeInfo(Field) == .pointer) {
        @field(self, register) = &.{};
    } else {
        @field(self, register) = .{};
    }
    return value;
}

/// runEntry for registers whose null is a
/// legitimate completion (the LIMIT register: no
/// LIMIT clause completes with null). The register
/// is still cleared before the run and taken after
/// it, so a stale value cannot leak across entries.
pub fn runEntryOptional(self: anytype, frame: Frame, comptime register: []const u8) Error!@FieldType(@TypeOf(self.*), register) {
    @field(self, register) = null;
    try enter(self, frame);
    const value = @field(self, register);
    @field(self, register) = null;
    return value;
}

fn RegisterPayload(comptime Parser: type, comptime register: []const u8) type {
    const Field = @FieldType(Parser, register);
    return if (@typeInfo(Field) == .optional) @typeInfo(Field).optional.child else Field;
}

/// Run `frame` on the machine, returning when the
/// stack is back to its entry length.
pub fn enter(self: anytype, frame: Frame) Error!void {
    const target = self.frames.len;
    try pushFrame(self, frame);
    try runMachine(self, target);
}

/// Run the machine until the frame stack returns to
/// `target` frames.
pub fn runMachine(self: anytype, target: usize) Error!void {
    while (self.frames.len > target) {
        try stepFrame(self);
    }
}

fn stepFrame(self: anytype) Error!void {
    const top = self.frames.top();
    switch (top.*) {
        .query => |*f| try stepQuery(self, f),
        .body_set => |*f| try stepBodySet(self, f),
        .body_primary => |*f| try stepBodyPrimary(self, f),
        .select_core => |*f| try stepSelectCore(self, f),
        .table_list => |*f| try stepTableList(self, f),
        .table_expr => |*f| try stepTableExpr(self, f),
        .table_primary => |*f| try stepTablePrimary(self, f),
        .with => |*f| try stepWith(self, f),
        .cte => |*f| try stepCte(self, f),
        .bp => |*f| try stepBp(self, f),
        .unary => |*f| try stepUnary(self, f),
        .primary => |*f| try stepPrimary(self, f),
        .postfix => |*f| try stepPostfix(self, f),
        .is_ => |*f| try stepIs(self, f),
        .in_source => |*f| try stepInSource(self, f),
        .call => |*f| try stepCall(self, f),
        .suffix => |*f| try stepSuffix(self, f),
        .arg => |*f| try stepArg(self, f),
        .name_rest => |*f| try stepNameRest(self, f),
        .case_ => |*f| try stepCase(self, f),
        .cast => |*f| try stepCast(self, f),
        .extract => |*f| try stepExtract(self, f),
        .substring => |*f| try stepSubstring(self, f),
        .trim => |*f| try stepTrim(self, f),
        .position => |*f| try stepPosition(self, f),
        .overlay => |*f| try stepOverlay(self, f),
        .json => |*f| try json_mod.stepJson(self, f),
        .json_table => |*f| try json_mod.stepJsonTable(self, f),
        .json_columns => |*f| try json_mod.stepJsonColumns(self, f),
        .xml => |*f| try xml_mod.stepXml(self, f),
        .xml_table => |*f| try xml_mod.stepXmlTable(self, f),
        .select_item => |*f| try stepSelectItem(self, f),
        .group_item => |*f| try stepGroupItem(self, f),
        .window_def => |*f| try stepWindowDef(self, f),
        .window => |*f| try stepWindow(self, f),
        .order => |*f| try stepOrder(self, f),
        .limit => |*f| try stepLimit(self, f),
        .values_rows => |*f| try stepValuesRows(self, f),
    }
}

pub fn popFrame(self: anytype) void {
    self.frames.len -= 1;
}

fn stepQuery(self: anytype, f: *QueryFrame) Error!void {
    switch (f.stage) {
        .start => {
            if (self.atKw(.with)) {
                f.stage = .with_done;
                try pushFrame(self, .{ .with = .{} });
                return;
            }
            f.stage = .body;
        },
        .with_done => {
            f.with = self.res_with;
            f.stage = .body;
        },
        .body => {
            f.stage = .body_done;
            try pushFrame(self, .{ .body_set = .{ .min_prec = 0 } });
        },
        .body_done => {
            const body = self.res_body.?;
            f.q = .{ .span = body.span, .with = f.with, .body = body };
            if (f.with) |w| f.q.span = w.span.join(body.span);
            // SQLite attaches ORDER BY and LIMIT to a
            // compound only when its last arm is a
            // SELECT core; a VALUES tail takes neither.
            // A parenthesized body takes neither either.
            if (@TypeOf(self.*).dialect_desc.sqlite_fragments and self.bodyEndsInValues(body)) {
                try self.finishQueryHeights(&f.q);
                self.res_query = try self.create(Query, f.q);
                popFrame(self);
                return;
            }
            if (@TypeOf(self.*).dialect_desc.sqlite_fragments and body.kind == .paren and
                (self.atKw(.order) or self.atKw(.limit) or self.atKw(.offset)))
            {
                return self.fail(.unexpected_token, "')'");
            }
            f.stage = .order;
        },
        .order => {
            if (self.atKw(.order)) {
                f.stage = .order_done;
                try pushFrame(self, .{ .order = .{} });
                return;
            }
            f.stage = .limit;
        },
        .order_done => {
            f.q.order_by = self.res_order_list;
            f.q.span = f.q.span.join(f.q.order_by.constItems()[f.q.order_by.len - 1].span);
            f.stage = .limit;
        },
        .limit => {
            // Locking clauses (PostgreSQL) stand
            // either before the whole LIMIT clause
            // or after it, never both, and always
            // after ORDER BY.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and
                (self.atKw(.for_) or self.atKw(.lock)))
            {
                f.q.locking = try self.parseLockingClauses();
                f.locking_before_limit = true;
                f.q.span = f.q.span.join(f.q.locking[f.q.locking.len - 1].span);
            }
            f.stage = .limit_done;
            try pushFrame(self, .{ .limit = .{} });
        },
        .limit_done => {
            f.q.limit = self.res_limit;
            if (f.q.limit) |l| f.q.span = f.q.span.join(l.span);
            if (@TypeOf(self.*).dialect_desc.mysql_fragments and self.atKw(.into)) {
                if (f.q.body.kind == .select) {
                    var ctx = self.hookCtx();
                    try @TypeOf(self.*).Hooks.afterSelectList(&ctx, &f.q.body.kind.select);
                } else {
                    return self.fail(.unexpected_token, "INTO");
                }
            }
            if ((@TypeOf(self.*).dialect_desc.pg_fragments or
                @TypeOf(self.*).dialect_desc.mysql_fragments) and
                (self.atKw(.for_) or self.atKw(.lock)))
            {
                if (f.locking_before_limit)
                    return self.fail(.unexpected_token, "end of query");
                f.q.locking = try self.parseLockingClauses();
                f.q.span = f.q.span.join(f.q.locking[f.q.locking.len - 1].span);
            }
            if (@TypeOf(self.*).dialect_desc.mysql_fragments and self.atKw(.into)) {
                if (f.q.body.kind == .select) {
                    var ctx = self.hookCtx();
                    try @TypeOf(self.*).Hooks.afterSelectList(&ctx, &f.q.body.kind.select);
                } else {
                    return self.fail(.unexpected_token, "INTO");
                }
            }
            try self.finishQueryHeights(&f.q);
            self.res_query = try self.create(Query, f.q);
            popFrame(self);
        },
    }
}

fn stepBodySet(self: anytype, f: *BodySetFrame) Error!void {
    switch (f.stage) {
        .start => {
            f.stage = .primary_done;
            try pushFrame(self, .{ .body_primary = .{} });
        },
        .primary_done => {
            f.left = self.res_body;
            // SQLite parses ORDER BY and LIMIT on a
            // compound arm and rejects the combination
            // semantically; the clauses ride on a
            // parenthesized arm and the schema checker
            // reports them. A genuinely parenthesized
            // arm is a syntax error.
            if (@TypeOf(self.*).dialect_desc.sqlite_fragments) {
                // A parenthesized body is a compound
                // arm when a set operation follows it
                // (left arm) or when this frame is the
                // right side of one (min_prec > 0);
                // SQLite rejects both. The paren form
                // is only the whole subquery body.
                if (f.left.?.kind == .paren and
                    (f.min_prec > 0 or self.setOpPrec() != null))
                {
                    return self.fail(.unexpected_token, "SELECT");
                }
                if (f.left.?.kind != .paren and
                    (self.atKw(.order) or self.atKw(.limit) or self.atKw(.offset)))
                {
                    f.save_state = self.saveState();
                    f.arm = .{ .span = f.left.?.span, .with = null, .body = f.left.? };
                    f.stage = .arm_order;
                    return;
                }
            }
            f.stage = .loop;
        },
        .arm_order => {
            if (self.atKw(.order)) {
                f.stage = .arm_order_done;
                try pushFrame(self, .{ .order = .{} });
                return;
            }
            f.stage = .arm_limit_done;
            try pushFrame(self, .{ .limit = .{} });
        },
        .arm_order_done => {
            f.arm.order_by = self.res_order_list;
            f.stage = .arm_limit_done;
            try pushFrame(self, .{ .limit = .{} });
        },
        .arm_limit_done => {
            f.arm.limit = self.res_limit;
            if (self.setOpPrec() != null) {
                try self.finishQueryHeights(&f.arm);
                const q = try self.create(Query, f.arm);
                f.left = try self.create(QueryBody, .{
                    .span = f.left.?.span,
                    .kind = .{ .paren = q },
                });
                try self.finishBodyHeights(f.left.?);
            } else {
                self.restoreState(f.save_state);
            }
            f.stage = .loop;
        },
        .loop => {
            const so = self.setOpPrec() orelse {
                self.res_body = f.left;
                popFrame(self);
                return;
            };
            if (so.prec <= f.min_prec) {
                self.res_body = f.left;
                popFrame(self);
                return;
            }
            _ = self.advance();
            f.pending_op = so.op;
            f.pending_all = false;
            if (self.eatKw(.all)) {
                f.pending_all = true;
            } else {
                _ = self.eatKw(.distinct);
            }
            f.stage = .right_done;
            try pushFrame(self, .{ .body_set = .{ .min_prec = so.prec } });
        },
        .right_done => {
            const right = self.res_body.?;
            const left = f.left.?;
            f.left = try self.create(QueryBody, .{
                .span = left.span.join(right.span),
                .kind = .{ .set_op = .{ .op = f.pending_op, .all = f.pending_all, .left = left, .right = right } },
            });
            try self.finishBodyHeights(f.left.?);
            f.stage = .loop;
        },
    }
}

fn stepBodyPrimary(self: anytype, f: *BodyPrimaryFrame) Error!void {
    switch (f.stage) {
        .start => {
            if (self.at(.lparen)) {
                if (@TypeOf(self.*).dialect_desc.sqlite_fragments and !self.paren_query_ok) {
                    return self.fail(.unexpected_token, "SELECT");
                }
                f.open_span = self.advance().span;
                f.stage = .paren_done;
                try pushFrame(self, .{ .query = .{} });
                return;
            }
            if (self.atKw(.values)) {
                f.stage = .values_done;
                try pushFrame(self, .{ .values_rows = .{} });
                return;
            }
            // The TABLE command is a dialect hook
            // (PostgreSQL).
            {
                var ctx = self.hookCtx();
                if (try @TypeOf(self.*).Hooks.tryParseTableCommand(&ctx)) |body| {
                    try self.finishBodyHeights(body);
                    self.res_body = body;
                    popFrame(self);
                    return;
                }
            }
            f.stage = .core_done;
            try pushFrame(self, .{ .select_core = .{} });
        },
        .paren_done => {
            const q = self.res_query.?;
            const close = try self.expect(.rparen, "')'");
            const body = try self.create(QueryBody, .{
                .span = f.open_span.join(close.span),
                .kind = .{ .paren = q },
            });
            try self.finishBodyHeights(body);
            self.res_body = body;
            popFrame(self);
        },
        .values_done => {
            const body = try self.create(QueryBody, .{
                .span = self.cur().span,
                .kind = .{ .values = self.res_values_rows },
            });
            try self.finishBodyHeights(body);
            self.res_body = body;
            popFrame(self);
        },
        .core_done => {
            const core = self.res_core.?;
            const body = try self.create(QueryBody, .{
                .span = core.span,
                .kind = .{ .select = core },
            });
            try self.finishBodyHeights(body);
            self.res_body = body;
            popFrame(self);
        },
    }
}

/// True when the current token ends an empty
/// PostgreSQL select list: a clause keyword or a
/// statement boundary.
fn atEmptySelectListEnd(self: anytype) bool {
    switch (self.cur().kind) {
        .rparen, .semicolon, .eof => return true,
        else => {},
    }
    const kw = self.curKw() orelse return false;
    return switch (kw) {
        .from, .where, .group, .having, .window, .order, .limit, .offset, .fetch, .union_, .intersect, .except, .into, .for_, .returning => true,
        else => false,
    };
}

fn stepSelectCore(self: anytype, f: *SelectCoreFrame) Error!void {
    switch (f.stage) {
        .start => {
            const start = try self.expectKw(.select, "SELECT");
            f.start_span = start.span;
            f.core = .{
                .span = start.span,
                .distinct = .all,
                .items = .{},
            };
            // DISTINCT forms are a dialect hook
            // (PostgreSQL adds DISTINCT ON).
            {
                var ctx = self.hookCtx();
                f.core.distinct = try @TypeOf(self.*).Hooks.parseDistinct(&ctx, &f.core);
            }
            f.stage = .items_item;
        },
        .items_item => {
            // PostgreSQL admits an empty select
            // list (SELECT FROM t); DISTINCT does
            // not admit it.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and
                f.core.items.len == 0 and f.core.distinct == .all and
                atEmptySelectListEnd(self))
            {
                f.core.span = f.start_span;
                f.stage = .from;
                return;
            }
            f.stage = .items_item_done;
            try pushFrame(self, .{ .select_item = .{} });
        },
        .items_item_done => {
            try f.core.items.append(self.arena, self.res_select_item.?);
            if (self.eat(.comma)) {
                f.stage = .items_item;
                return;
            }
            // Clause extension point after the select
            // list (PostgreSQL SELECT INTO).
            {
                var ctx = self.hookCtx();
                try @TypeOf(self.*).Hooks.afterSelectList(&ctx, &f.core);
            }
            if (f.core.into) |into| f.core.span = f.start_span.join(into.span);
            f.core.span = f.start_span.join(f.core.items.constItems()[f.core.items.len - 1].span);
            f.stage = .from;
        },
        .from => {
            if (self.eatKw(.from)) {
                f.stage = .from_done;
                try pushFrame(self, .{ .table_list = .{} });
                return;
            }
            f.stage = .where;
        },
        .from_done => {
            f.core.from = self.res_table_list;
            f.stage = .where;
        },
        .where => {
            if (self.eatKw(.where)) {
                f.stage = .where_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            if (self.atKw(.group)) {
                _ = self.advance();
                _ = try self.expectKw(.by, "BY");
                if (@TypeOf(self.*).dialect_desc.pg_fragments) {
                    if (self.eatKw(.distinct)) {
                        f.core.group_by_distinct = true;
                    } else {
                        _ = self.eatKw(.all);
                    }
                }
                f.stage = .group_item_done;
                try pushFrame(self, .{ .group_item = .{} });
                return;
            }
            f.stage = .having;
        },
        .where_done => {
            f.core.where = self.res_expr;
            if (self.atKw(.group)) {
                _ = self.advance();
                _ = try self.expectKw(.by, "BY");
                if (@TypeOf(self.*).dialect_desc.pg_fragments) {
                    if (self.eatKw(.distinct)) {
                        f.core.group_by_distinct = true;
                    } else {
                        _ = self.eatKw(.all);
                    }
                }
                f.stage = .group_item_done;
                try pushFrame(self, .{ .group_item = .{} });
                return;
            }
            f.stage = .having;
        },
        .group_item => {
            f.stage = .group_item_done;
            try pushFrame(self, .{ .group_item = .{} });
        },
        .group_item_done => {
            try f.core.group_by.append(self.arena, self.res_group_item.?);
            if (self.eat(.comma)) {
                f.stage = .group_item;
                return;
            }
            if (@TypeOf(self.*).dialect_desc.mysql_fragments and
                self.atKw(.with) and self.peekKw(1) == .rollup)
            {
                _ = self.advance();
                _ = self.advance();
                f.core.group_by_rollup = true;
            }
            f.stage = .having;
        },
        .having => {
            if (self.eatKw(.having)) {
                f.stage = .having_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            if (self.eatKw(.window)) {
                f.stage = .window_item_done;
                try pushFrame(self, .{ .window_def = .{} });
                return;
            }
            self.res_core = f.core;
            popFrame(self);
        },
        .having_done => {
            f.core.having = self.res_expr;
            if (self.eatKw(.window)) {
                f.stage = .window_item_done;
                try pushFrame(self, .{ .window_def = .{} });
                return;
            }
            self.res_core = f.core;
            popFrame(self);
        },
        .window_item => {
            f.stage = .window_item_done;
            try pushFrame(self, .{ .window_def = .{} });
        },
        .window_item_done => {
            try f.core.windows.append(self.arena, self.res_window_def.?);
            if (self.eat(.comma)) {
                f.stage = .window_item;
                return;
            }
            self.res_core = f.core;
            popFrame(self);
        },
    }
}

fn stepTableList(self: anytype, f: *TableListFrame) Error!void {
    switch (f.stage) {
        .item => {
            f.stage = .item_done;
            try pushFrame(self, .{ .table_expr = .{} });
        },
        .item_done => {
            const item = self.res_table.?;
            try f.list.append(self.arena, item);
            // An ON or USING with no join at all is a
            // semantic error in SQLite, not a syntax
            // error; the constraint is parsed and
            // dropped. PostgreSQL rejects the form
            // syntactically.
            if (@TypeOf(self.*).dialect_desc.sqlite_fragments and
                f.list.len == 1 and f.list.constItems()[0].kind != .join and
                !(self.atKw(.on) and self.peekKw(1) == .conflict) and
                (self.atKw(.on) or self.atKw(.using)))
            {
                if (self.eatKw(.on)) {
                    f.stage = .drop_done;
                    try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                    return;
                }
                _ = try self.expectKw(.using, "USING");
                _ = try self.expect(.lparen, "'('");
                _ = try self.parseNameList(2);
                _ = try self.expect(.rparen, "')'");
            }
            f.stage = .proceed;
        },
        .drop_done => {
            f.stage = .proceed;
        },
        .proceed => {
            // A second constraint after a join that
            // already carries one is a syntax error.
            if (f.list.len >= 1 and
                !(self.atKw(.on) and self.peekKw(1) == .conflict) and
                (self.atKw(.on) or self.atKw(.using)))
            {
                const last = f.list.constItems()[f.list.len - 1];
                if (last.kind == .join and last.kind.join.constraint != null) {
                    return self.fail(.unexpected_token, "JOIN");
                }
            }
            // A comma join may carry an ON or USING
            // constraint in SQLite.
            if (@TypeOf(self.*).dialect_desc.sqlite_fragments and
                f.list.len >= 2 and (self.atKw(.on) or self.atKw(.using)))
            {
                f.join_right = f.list.constItems()[f.list.len - 1];
                f.join_left = f.list.constItems()[f.list.len - 2];
                f.list.len -= 2;
                if (self.eatKw(.on)) {
                    f.stage = .join_constraint_done;
                    try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                    return;
                }
                _ = try self.expectKw(.using, "USING");
                _ = try self.expect(.lparen, "'('");
                const cols = try self.parseNameList(2);
                _ = try self.expect(.rparen, "')'");
                try appendCommaJoin(self, f, .{ .using = cols });
            }
            f.stage = .finish;
        },
        .join_constraint_done => {
            try appendCommaJoin(self, f, .{ .on = self.res_expr.? });
            f.stage = .finish;
        },
        .finish => {
            if (self.eat(.comma)) {
                f.stage = .item;
                return;
            }
            self.res_table_list = f.list;
            popFrame(self);
        },
    }
}

fn appendCommaJoin(self: anytype, f: *TableListFrame, constraint: ast.TableExpr.Constraint) Error!void {
    const left_ptr = try self.create(ast.TableExpr, f.join_left);
    const right_ptr = try self.create(ast.TableExpr, f.join_right);
    try f.list.append(self.arena, .{
        .span = f.join_left.span.join(f.join_right.span),
        .kind = .{ .join = .{
            .left = left_ptr,
            .kind = .cross,
            .natural = false,
            .right = right_ptr,
            .constraint = constraint,
        } },
    });
}

fn stepTableExpr(self: anytype, f: *TableExprFrame) Error!void {
    switch (f.stage) {
        .start => {
            f.stage = .primary_done;
            try pushFrame(self, .{ .table_primary = .{} });
        },
        .primary_done => {
            f.left = self.res_table;
            f.stage = .loop;
        },
        .loop => {
            const op = self.scanJoinOp() orelse {
                self.res_table = f.left;
                popFrame(self);
                return;
            };
            for (0..op.span) |_| _ = self.advance();
            f.pending_kind = op.kind;
            f.pending_natural = op.natural;
            f.pending_using_alias = null;
            f.stage = .right_done;
            // PostgreSQL joined_table is right-recursive:
            // in "a JOIN b JOIN c ON x ON y" the first ON
            // binds the inner join and the second ON the
            // outer join, so the right operand is a full
            // table expression. SQLite joins are
            // left-associative with the constraint after
            // each right primary, and SQLite rejects the
            // nested-ON form.
            if (@TypeOf(self.*).dialect_desc.pg_fragments) {
                try pushFrame(self, .{ .table_expr = .{} });
            } else {
                try pushFrame(self, .{ .table_primary = .{} });
            }
        },
        .right_done => {
            f.pending_right = self.res_table.?;
            // A PostgreSQL CROSS or NATURAL join takes no
            // ON or USING constraint; a following ON
            // belongs to an enclosing join (or is a
            // syntax error at the table-list level). In
            // SQLite a NATURAL join with ON or USING is a
            // semantic error, not a syntax error: the
            // constraint is parsed and stored.
            const pg_no_constraint =
                @TypeOf(self.*).dialect_desc.pg_fragments and
                (f.pending_natural or f.pending_kind == .cross);
            if (!pg_no_constraint and self.eatKw(.on)) {
                f.stage = .constraint_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            var constraint: ?ast.TableExpr.Constraint = null;
            if (!pg_no_constraint and self.eatKw(.using)) {
                _ = try self.expect(.lparen, "'('");
                const cols = try self.parseNameList(2);
                _ = try self.expect(.rparen, "')'");
                constraint = .{ .using = cols };
                // USING (...) AS alias names the
                // merged column (PostgreSQL).
                if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.as)) {
                    f.pending_using_alias = try self.parseName();
                }
            }
            // A PostgreSQL join other than CROSS or
            // NATURAL requires an ON or USING
            // constraint; a bare join is a syntax
            // error. SQLite accepts the bare form.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and
                !pg_no_constraint and constraint == null)
            {
                return self.fail(.unexpected_token, "ON or USING");
            }
            try finishJoin(self, f, constraint);
            f.stage = .loop;
        },
        .constraint_done => {
            try finishJoin(self, f, .{ .on = self.res_expr.? });
            f.stage = .loop;
        },
    }
}

fn finishJoin(self: anytype, f: *TableExprFrame, constraint: ?ast.TableExpr.Constraint) Error!void {
    const left = f.left.?;
    const left_ptr = try self.create(ast.TableExpr, left);
    const right_ptr = try self.create(ast.TableExpr, f.pending_right);
    f.left = .{
        .span = left.span.join(f.pending_right.span),
        .kind = .{ .join = .{
            .left = left_ptr,
            .kind = f.pending_kind,
            .natural = f.pending_natural,
            .right = right_ptr,
            .constraint = constraint,
            .using_alias = f.pending_using_alias,
        } },
    };
}

fn finishCommaJoin(self: anytype, f: *TablePrimaryFrame, constraint: ?ast.TableExpr.Constraint) Error!void {
    const inner = f.inner.?;
    const left_ptr = try self.create(ast.TableExpr, inner);
    const right_ptr = try self.create(ast.TableExpr, f.pending_right);
    f.inner = .{
        .span = inner.span.join(f.pending_right.span),
        .kind = .{ .join = .{
            .left = left_ptr,
            .kind = .cross,
            .natural = false,
            .right = right_ptr,
            .constraint = constraint,
        } },
    };
}

fn stepTablePrimary(self: anytype, f: *TablePrimaryFrame) Error!void {
    switch (f.stage) {
        .start => {
            // LATERAL is a PostgreSQL form.
            f.lateral = @TypeOf(self.*).dialect_desc.pg_fragments and self.eatWord("lateral");
            if (self.at(.lparen)) {
                f.open_span = self.advance().span;
                if (self.atSubqueryStart()) {
                    f.saved_paren = self.paren_query_ok;
                    self.paren_query_ok = true;
                    f.stage = .subquery_done;
                    try pushFrame(self, .{ .query = .{} });
                    return;
                }
                f.stage = .inner_done;
                try pushFrame(self, .{ .table_expr = .{} });
                return;
            }
            // A bare VALUES table expression is a
            // PostgreSQL form; SQLite requires
            // parentheses.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.values)) {
                const rows = try self.parseValuesRows();
                const alias = try self.parseOptionalTableAlias();
                self.res_table = .{
                    .span = self.cur().span,
                    .lateral = f.lateral,
                    .kind = .{ .values = .{ .rows = rows, .alias = alias } },
                };
                popFrame(self);
                return;
            }
            // ROWS FROM (f(...), ...) is a
            // PostgreSQL table form.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and
                self.atKw(.rows) and self.peekKw(1) == .from)
            {
                f.open_span = self.advance().span; // ROWS
                _ = try self.expectKw(.from, "FROM");
                _ = try self.expect(.lparen, "'('");
                f.stage = .rows_call_done;
                const name = try self.parseFuncName();
                try pushFrame(self, .{ .call = .{ .name = name } });
                return;
            }
            // XMLTABLE is a PostgreSQL table form.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and
                self.atKw(.xmltable) and self.peek(1).kind == .lparen)
            {
                f.stage = .json_table_done;
                try pushFrame(self, .{ .xml_table = .{ .lateral = f.lateral } });
                return;
            }
            // JSON_TABLE is a PostgreSQL and MySQL
            // table form.
            if ((@TypeOf(self.*).dialect_desc.pg_fragments or
                @TypeOf(self.*).dialect_desc.mysql_fragments) and
                self.atKw(.json_table) and self.peek(1).kind == .lparen)
            {
                f.stage = .json_table_done;
                try pushFrame(self, .{ .json_table = .{ .lateral = f.lateral } });
                return;
            }
            const only = @TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.only);
            // ONLY (table) parenthesized spelling.
            var only_paren = false;
            if (only and self.at(.lparen)) {
                _ = self.advance();
                only_paren = true;
            }
            // A table function name is a func_name in
            // PostgreSQL; a table name is a column
            // identifier. The '(' decides. The
            // col-name special forms (JSON_SCALAR,
            // MERGE_ACTION, ...) call in table
            // position as they do in expressions.
            const table_special_call = blk: {
                if (!@TypeOf(self.*).dialect_desc.pg_fragments) break :blk false;
                if (self.peek(1).kind != .lparen) break :blk false;
                const call_kw = self.curKw() orelse break :blk false;
                break :blk switch (call_kw) {
                    .json,
                    .json_scalar,
                    .json_serialize,
                    .merge_action,
                    => true,
                    else => false,
                };
            };
            const name = if (@TypeOf(self.*).dialect_desc.mysql_fragments and self.atKw(.dual)) blk: {
                const tok = self.advance();
                var parts: SmallVector(Name, 2) = .{};
                try parts.append(self.arena, try self.internName(tok.span, tok.text));
                break :blk QualifiedName{ .span = tok.span, .parts = parts };
            } else if (table_special_call)
                try self.parseQualifiedNameLoose()
            else if (@TypeOf(self.*).dialect_desc.pg_fragments and
                self.looksLikeFunctionCall())
                try self.parseFuncName()
            else
                try self.parseQualifiedNameOrString();
            if (only_paren) {
                _ = try self.expect(.rparen, "')'");
            } else if (self.at(.lparen)) {
                f.stage = .fn_done;
                try pushFrame(self, .{ .call = .{ .name = name } });
                return;
            }
            // The inheritance star and TABLESAMPLE
            // are PostgreSQL forms on a named table
            // primary: star before the alias,
            // TABLESAMPLE after it. LATERAL stands
            // only before a subquery or function, so
            // a lateral named table rejects at the
            // clause that follows it in PostgreSQL;
            // the bare lateral name rejects here.
            const pg = @TypeOf(self.*).dialect_desc.pg_fragments;
            const star = pg and !only_paren and self.eat(.star);
            var mysql_partitions: []Name = &.{};
            if (@TypeOf(self.*).dialect_desc.mysql_fragments and
                self.atKw(.partition) and self.peek(1).kind == .lparen)
            {
                _ = self.advance();
                _ = self.advance();
                var parts_list: SmallVector(Name, 2) = .{};
                while (true) {
                    try parts_list.append(self.arena, try self.parseNameLoose());
                    if (!self.eat(.comma)) break;
                }
                _ = try self.expect(.rparen, "')'");
                mysql_partitions = try self.finishList(Name, 2, &parts_list);
            }
            const alias = try self.parseOptionalTableAlias();
            var ref: ast.TableExpr.TableRef = .{ .only = only, .only_paren = only_paren, .star = star, .name = name, .alias = alias, .mysql_partitions = mysql_partitions };
            if (pg and self.atKw(.tablesample)) {
                if (f.lateral)
                    return self.fail(.unexpected_token, "subquery or function after LATERAL");
                ref.tablesample = try self.parseTableSample();
            } else if (pg and f.lateral) {
                return self.fail(.unexpected_token, "subquery or function after LATERAL");
            }
            try self.parseIndexedSuffix(&ref);
            self.res_table = .{
                .span = name.span,
                .lateral = f.lateral,
                .kind = .{ .table = ref },
            };
            popFrame(self);
        },
        .fn_done => {
            const call = self.res_call.?;
            var with_ordinality = false;
            // WITH ORDINALITY is a PostgreSQL form.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.with)) {
                _ = try self.expectKw(.ordinality, "ORDINALITY");
                with_ordinality = true;
            }
            const alias = try self.parseOptionalTableAlias();
            self.res_table = .{
                .span = call.span,
                .lateral = f.lateral,
                .kind = .{ .function = .{ .call = call, .alias = alias, .with_ordinality = with_ordinality } },
            };
            popFrame(self);
        },
        .rows_call_done => {
            try f.rows_calls.append(self.arena, self.res_call.?);
            if (self.eat(.comma)) {
                const name = try self.parseFuncName();
                try pushFrame(self, .{ .call = .{ .name = name } });
                return;
            }
            _ = try self.expect(.rparen, "')'");
            var with_ordinality = false;
            if (self.eatKw(.with)) {
                _ = try self.expectKw(.ordinality, "ORDINALITY");
                with_ordinality = true;
            }
            const alias = try self.parseOptionalTableAlias();
            self.res_table = .{
                .span = f.open_span,
                .lateral = f.lateral,
                .kind = .{ .rows_from = .{
                    .calls = try self.finishList(ast.FunctionCall, 2, &f.rows_calls),
                    .alias = alias,
                    .with_ordinality = with_ordinality,
                } },
            };
            popFrame(self);
        },
        .json_table_done => popFrame(self),
        .subquery_done => {
            const q = self.res_query.?;
            self.paren_query_ok = f.saved_paren;
            const close = try self.expect(.rparen, "')'");
            const alias = try self.parseOptionalTableAlias();
            self.res_table = .{
                .span = f.open_span.join(close.span),
                .lateral = f.lateral,
                .kind = .{ .subquery = .{ .query = q, .alias = alias } },
            };
            popFrame(self);
        },
        .inner_done => {
            f.inner = self.res_table;
            f.stage = .comma_loop;
        },
        .comma_loop => {
            // A parenthesized comma list of table
            // expressions is a cross-join chain in
            // SQLite. PostgreSQL parentheses hold a
            // joined table or a subquery only: a
            // parenthesized single table, function, or
            // comma list is a syntax error.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and
                f.inner.?.kind != .join and f.inner.?.kind != .paren and
                f.inner.?.kind != .subquery and f.inner.?.kind != .values)
            {
                return self.fail(.unexpected_token, "JOIN");
            }
            if (!@TypeOf(self.*).dialect_desc.pg_fragments and
                self.eat(.comma))
            {
                f.stage = .comma_right_done;
                try pushFrame(self, .{ .table_expr = .{} });
                return;
            }
            f.stage = .alias_close;
        },
        .comma_right_done => {
            f.pending_right = self.res_table.?;
            if (self.eatKw(.on)) {
                f.stage = .comma_constraint_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            var constraint: ?ast.TableExpr.Constraint = null;
            if (self.eatKw(.using)) {
                _ = try self.expect(.lparen, "'('");
                const cols = try self.parseNameList(2);
                _ = try self.expect(.rparen, "')'");
                constraint = .{ .using = cols };
            }
            try finishCommaJoin(self, f, constraint);
            f.stage = .comma_loop;
        },
        .comma_constraint_done => {
            try finishCommaJoin(self, f, .{ .on = self.res_expr.? });
            f.stage = .comma_loop;
        },
        .alias_close => {
            // A parenthesized join may carry its alias
            // inside the parentheses; a parenthesized
            // table expression may carry it after them.
            var alias = try self.parseOptionalTableAlias();
            const close = try self.expect(.rparen, "')'");
            if (alias == null) alias = try self.parseOptionalTableAlias();
            const inner_ptr = try self.create(ast.TableExpr, f.inner.?);
            self.res_table = .{
                .span = f.open_span.join(close.span),
                .lateral = f.lateral,
                .kind = .{ .paren = .{ .inner = inner_ptr, .alias = alias } },
            };
            popFrame(self);
        },
    }
}

fn stepWith(self: anytype, f: *WithFrame) Error!void {
    switch (f.stage) {
        .start => {
            const start = try self.expectKw(.with, "WITH");
            f.start_span = start.span;
            f.recursive = self.eatKw(.recursive);
            f.stage = .item;
        },
        .item => {
            f.stage = .item_done;
            try pushFrame(self, .{ .cte = .{} });
        },
        .item_done => {
            try f.ctes.append(self.arena, self.res_cte.?);
            if (self.eat(.comma)) {
                f.stage = .item;
                return;
            }
            self.res_with = .{
                .span = f.start_span.join(f.ctes.constItems()[f.ctes.len - 1].span),
                .recursive = f.recursive,
                .ctes = f.ctes,
            };
            popFrame(self);
        },
    }
}

fn stepCte(self: anytype, f: *CteFrame) Error!void {
    switch (f.stage) {
        .start => {
            f.name = try self.parseNameOrString();
            if (self.eat(.lparen)) {
                f.columns = try self.parseNameListOrString(4);
                _ = try self.expect(.rparen, "')'");
            }
            _ = try self.expectKw(.as, "AS");
            if (self.curKw()) |mat_kw| switch (mat_kw) {
                .materialized => {
                    _ = self.advance();
                    f.materialized = true;
                },
                .not => {
                    _ = self.advance();
                    _ = try self.expectKw(.materialized, "MATERIALIZED");
                    f.materialized = false;
                },
                else => {},
            };
            _ = try self.expect(.lparen, "'('");
            f.stage = .body;
        },
        .body => {
            // The CTE body kind is a dialect hook:
            // PostgreSQL admits data-modifying bodies.
            // The SQLite body is a plain query and runs
            // on the frame stack; the PostgreSQL hook
            // re-enters the machine through the entry
            // points (the PostgreSQL dialect is not
            // implemented at the public entry).
            if (@TypeOf(self.*).dialect_desc.sqlite_fragments) {
                f.stage = .body_done;
                try pushFrame(self, .{ .query = .{} });
                return;
            }
            var ctx = self.hookCtx();
            f.body = try @TypeOf(self.*).Hooks.parseCteBody(&ctx);
            f.stage = .close;
        },
        .body_done => {
            f.body = .{ .query = self.res_query.? };
            f.stage = .close;
        },
        .close => {
            const close = try self.expect(.rparen, "')'");
            var span = f.name.span.join(close.span);
            // SEARCH and CYCLE (PostgreSQL) follow
            // the CTE body, SEARCH before CYCLE.
            // They parse in any WITH; the checker
            // decides recursiveness.
            var search: ?*ast.SearchClause = null;
            var cycle: ?*ast.CycleClause = null;
            if (@TypeOf(self.*).dialect_desc.pg_fragments) {
                if (self.atKw(.search)) {
                    search = try self.parseSearchClause();
                    span = span.join(search.?.span);
                }
                if (self.atKw(.cycle)) {
                    cycle = try self.parseCycleClause();
                    span = span.join(cycle.?.span);
                }
            }
            self.res_cte = .{
                .span = span,
                .name = f.name,
                .columns = f.columns,
                .materialized = f.materialized,
                .search = search,
                .cycle = cycle,
                .body = f.body,
            };
            popFrame(self);
        },
    }
}

// -- expression frames ----------------------------------------

pub const BpFrame = struct {
    stage: enum { start, unary_done, loop, bin_done, is_done, between_low, between_high, in_done, like_pattern, like_escape, quant_query, quant_expr, at_done, overlaps_done } = .start,
    min_bp: u8,
    left: ?*Expr = null,
    pending_op: ast.BinaryOp = .add,
    pending_negated: bool = false,
    pending_symmetric: bool = false,
    pending_low: ?*Expr = null,
    pending_pattern: ?*Expr = null,
    pending_like_op: @FieldType(Expr.Like, "op") = .like,
    pending_quantifier: @FieldType(Expr.Quantified, "quantifier") = .any,
};

fn bpFinish(self: anytype, f: *BpFrame) void {
    self.res_expr = f.left;
    popFrame(self);
}

fn stepBp(self: anytype, f: *BpFrame) Error!void {
    switch (f.stage) {
        .start => {
            if (self.mysql_interval_ok and !self.atKw(.interval))
                self.mysql_interval_ok = false;
            f.stage = .unary_done;
            try pushFrame(self, .{ .unary = .{} });
        },
        .unary_done => {
            f.left = self.res_expr;
            f.stage = .loop;
        },
        .bin_done => {
            const right = self.res_expr.?;
            f.left = try self.makeExpr(f.left.?.span.join(right.span), .{ .binary = .{ .op = f.pending_op, .left = f.left.?, .right = right } });
            f.stage = .loop;
        },
        .is_done => {
            f.left = self.res_expr;
            f.stage = .loop;
        },
        .between_low => {
            f.pending_low = self.res_expr;
            _ = try self.expectKw(.and_, "AND");
            f.stage = .between_high;
            try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.comparison } });
        },
        .between_high => {
            const high = self.res_expr.?;
            f.left = try self.makeExpr(f.left.?.span.join(high.span), .{ .between = .{ .expr = f.left.?, .negated = f.pending_negated, .symmetric = f.pending_symmetric, .low = f.pending_low.?, .high = high } });
            f.stage = .loop;
        },
        .in_done => {
            f.left = try self.makeExpr(f.left.?.span, .{ .in_ = .{ .expr = f.left.?, .negated = f.pending_negated, .source = self.res_in_source.? } });
            f.stage = .loop;
        },
        .like_pattern => {
            f.pending_pattern = self.res_expr;
            if (self.eatKw(.escape)) {
                f.stage = .like_escape;
                try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.above_comparison } });
                return;
            }
            f.left = try self.makeExpr(f.left.?.span.join(f.pending_pattern.?.span), .{ .like = .{ .expr = f.left.?, .negated = f.pending_negated, .op = f.pending_like_op, .pattern = f.pending_pattern.?, .escape = null } });
            f.stage = .loop;
        },
        .like_escape => {
            const escape = self.res_expr.?;
            f.left = try self.makeExpr(f.left.?.span.join(f.pending_pattern.?.span), .{ .like = .{ .expr = f.left.?, .negated = f.pending_negated, .op = f.pending_like_op, .pattern = f.pending_pattern.?, .escape = escape } });
            f.stage = .loop;
        },
        .quant_query => {
            const q = self.res_query.?;
            const right = try self.makeExpr(q.span, .{ .subquery = q });
            const close = try self.expect(.rparen, "')'");
            f.left = try self.makeExpr(f.left.?.span.join(close.span), .{ .quantified = .{ .op = f.pending_op, .quantifier = f.pending_quantifier, .left = f.left.?, .right = right } });
            f.stage = .loop;
        },
        .quant_expr => {
            const right = self.res_expr.?;
            const close = try self.expect(.rparen, "')'");
            f.left = try self.makeExpr(f.left.?.span.join(close.span), .{ .quantified = .{ .op = f.pending_op, .quantifier = f.pending_quantifier, .left = f.left.?, .right = right } });
            f.stage = .loop;
        },
        .at_done => {
            const zone = self.res_expr.?;
            f.left = try self.makeExpr(f.left.?.span.join(zone.span), .{ .at_time_zone = .{ .expr = f.left.?, .zone = zone } });
            f.stage = .loop;
        },
        .overlaps_done => {
            const right = self.res_expr.?;
            if (!isOverlapsOperand(self, right))
                return self.fail(.unexpected_token, "row constructor after OVERLAPS");
            f.left = try self.makeExpr(f.left.?.span.join(right.span), .{ .overlaps = .{ .left = f.left.?, .right = right } });
            f.stage = .loop;
        },
        .loop => try stepBpLoop(self, f),
    }
}

/// True for a two-element row value or ROW(...)
/// call: the operand shape OVERLAPS requires on
/// both sides. Any other arity rejects in
/// PostgreSQL at parse analysis.
fn isOverlapsOperand(self: anytype, e: *const Expr) bool {
    switch (e.kind) {
        .row => |items| return items.len == 2,
        .function_call => |call| {
            if (call.star or call.distinct or call.order_by.len > 0 or
                call.filter != null or call.over != null or
                call.within_group != null) return false;
            const parts = call.name.parts.constItems();
            if (parts.len != 1) return false;
            if (!std.ascii.eqlIgnoreCase(self.interner.str(parts[0].id), "row")) return false;
            if (call.args.len != 2) return false;
            for (call.args.constItems()) |arg| {
                if (arg != .expr) return false;
            }
            return true;
        },
        else => return false,
    }
}

fn stepBpLoop(self: anytype, f: *BpFrame) Error!void {
    const min_bp = f.min_bp;
    // Keyword infix forms.
    if (self.atKw(.or_)) {
        if (ast.bp.or_ <= min_bp) return bpFinish(self, f);
        _ = self.advance();
        f.pending_op = .or_;
        f.stage = .bin_done;
        try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.or_ } });
        return;
    }
    if (self.atKw(.and_)) {
        if (ast.bp.and_ <= min_bp) return bpFinish(self, f);
        _ = self.advance();
        f.pending_op = .and_;
        f.stage = .bin_done;
        try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.and_ } });
        return;
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and self.atKw(.xor)) {
        if (ast.bp.xor_ <= min_bp) return bpFinish(self, f);
        _ = self.advance();
        f.pending_op = .xor;
        f.stage = .bin_done;
        try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.xor_ } });
        return;
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        (self.atKw(.div) or (self.atKw(.mod) and self.peek(1).kind != .lparen)))
    {
        if (ast.bp.multiplicative <= min_bp) return bpFinish(self, f);
        const op: ast.BinaryOp = if (self.atKw(.div)) .int_div else .mod;
        _ = self.advance();
        f.pending_op = op;
        f.stage = .bin_done;
        try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.multiplicative } });
        return;
    }
    if (self.atKw(.is)) {
        if (ast.bp.comparison <= min_bp) return bpFinish(self, f);
        f.stage = .is_done;
        try pushFrame(self, .{ .is_ = .{ .left = f.left.? } });
        return;
    }
    if (self.atKw(.isnull) or self.atKw(.notnull)) {
        if (ast.bp.comparison <= min_bp) return bpFinish(self, f);
        const negated = self.atKw(.notnull);
        const t = self.advance();
        f.left = try self.makeExpr(f.left.?.span.join(t.span), .{ .is_null = .{ .expr = f.left.?, .negated = negated } });
        return;
    }
    // SQLite two-word postfix: expr NOT NULL means
    // IS NOT NULL. NOT before IN, LIKE, BETWEEN, and
    // the other infix forms is handled below.
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments and
        self.atKw(.not) and self.peekKw(1) == .null)
    {
        if (ast.bp.comparison <= min_bp) return bpFinish(self, f);
        _ = self.advance(); // NOT
        const t = self.advance(); // NULL
        f.left = try self.makeExpr(f.left.?.span.join(t.span), .{ .is_null = .{ .expr = f.left.?, .negated = true } });
        return;
    }
    // COLLATE is a postfix operator; the primary
    // postfix chain handles it after primaries, and
    // this arm handles it after the IS, IN, BETWEEN,
    // and LIKE forms built in this loop.
    if (self.atKw(.collate)) {
        if (ast.bp.above_comparison <= min_bp) return bpFinish(self, f);
        _ = self.advance();
        const name = try self.parseCollateName();
        f.left = try self.makeExpr(f.left.?.span.join(name.name.span), .{ .collate = .{ .expr = f.left.?, .name = name } });
        return;
    }
    // Cast operator after the IS, IN, BETWEEN, and
    // LIKE forms built in this loop, as in
    // "x IN (1, 2)::INT". The primary postfix chain
    // handles :: after primaries.
    if (self.at(.colon_colon) and @TypeOf(self.*).dialect_desc.pg_fragments) {
        if (ast.bp.above_comparison <= min_bp) return bpFinish(self, f);
        _ = self.advance();
        const ty = try self.parseTypeName(true, .cast_operator);
        f.left = try self.makeExpr(f.left.?.span.join(ty.span), .{ .cast = .{ .expr = f.left.?, .type_name = ty } });
        return;
    }
    // [NOT] BETWEEN / IN / LIKE family.
    var negated = false;
    var kw_pos: usize = 0;
    if (self.atKw(.not)) {
        if (self.peekKw(1)) |pk| {
            switch (pk) {
                .between, .in_, .like, .ilike, .glob, .regexp, .match, .similar, .sounds, .rlike => {
                    negated = true;
                    kw_pos = 1;
                },
                else => {},
            }
        }
    }
    const form_kw = if (negated) self.peekKw(kw_pos) else self.curKw();
    if (form_kw) |fk| {
        switch (fk) {
            .between => {
                // PostgreSQL binds BETWEEN, IN, and the
                // LIKE family above comparison
                // operators; SQLite binds them at the
                // comparison level.
                const form_bp = if (@TypeOf(self.*).dialect_desc.pg_fragments)
                    ast.bp.above_comparison
                else
                    ast.bp.comparison;
                if (form_bp <= min_bp) return bpFinish(self, f);
                if (negated) _ = self.advance();
                _ = self.advance(); // BETWEEN
                // BETWEEN SYMMETRIC and BETWEEN
                // ASYMMETRIC are PostgreSQL forms;
                // the asymmetric spelling is the
                // default and canonicalizes away.
                f.pending_symmetric = false;
                if (@TypeOf(self.*).dialect_desc.pg_fragments) {
                    if (self.eatKw(.symmetric)) {
                        f.pending_symmetric = true;
                    } else {
                        _ = self.eatKw(.asymmetric);
                    }
                }
                // The low operand binds looser than the
                // comparison forms (it may contain =, IN,
                // IS, or a nested BETWEEN) and stops at
                // the AND separator; the high operand
                // stops at comparison forms, which then
                // apply to the BETWEEN result. This is
                // SQLite's precedence resolution.
                f.pending_negated = negated;
                f.stage = .between_low;
                try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.and_ } });
                return;
            },
            .in_ => {
                const form_bp = if (@TypeOf(self.*).dialect_desc.pg_fragments)
                    ast.bp.above_comparison
                else
                    ast.bp.comparison;
                if (form_bp <= min_bp) return bpFinish(self, f);
                if (negated) _ = self.advance();
                _ = self.advance(); // IN
                f.pending_negated = negated;
                f.stage = .in_done;
                try pushFrame(self, .{ .in_source = .{} });
                return;
            },
            .like, .ilike, .glob, .regexp, .match, .similar, .rlike, .sounds => {
                // ILIKE and SIMILAR are PostgreSQL
                // operators; GLOB, REGEXP, and MATCH
                // are SQLite operators. In a dialect
                // without the operator, the word ends
                // the expression (alias position).
                const desc = @TypeOf(self.*).dialect_desc;
                const is_pg_op = fk == .ilike or fk == .similar;
                const is_sqlite_op = fk == .glob or fk == .match;
                if ((is_pg_op and !desc.pg_fragments) or
                    (is_sqlite_op and !desc.sqlite_fragments) or
                    ((fk == .regexp or fk == .rlike or fk == .sounds) and
                        !desc.sqlite_fragments and !desc.mysql_fragments)) return bpFinish(self, f);
                if (fk == .sounds and self.peekKw(if (negated) 2 else 1) != .like)
                    return bpFinish(self, f);
                const form_bp = if (desc.pg_fragments)
                    ast.bp.above_comparison
                else
                    ast.bp.comparison;
                if (form_bp <= min_bp) return bpFinish(self, f);
                // ILIKE and SIMILAR are PostgreSQL
                // operators; SQLite reads them as
                // identifiers. When no operand follows,
                // the word is an alias in SQLite, so the
                // expression ends here.
                if (!negated and (fk == .ilike or fk == .similar)) {
                    const after = self.peek(1);
                    if (after.kind == .comma or after.kind == .rparen or
                        after.kind == .semicolon or after.kind == .eof or
                        lexer.isKeyword(after, .from))
                    {
                        return bpFinish(self, f);
                    }
                }
                // SIMILAR without TO is not the
                // infix operator: it ends the
                // expression, so the substring
                // SIMILAR form and a bare alias
                // read correctly; elsewhere the
                // caller rejects the word.
                if (fk == .similar and self.peekKw(if (negated) 2 else 1) != .to)
                    return bpFinish(self, f);
                if (negated) _ = self.advance();
                _ = self.advance();
                if (fk == .similar) _ = try self.expectKw(.to, "TO");
                if (fk == .sounds) _ = try self.expectKw(.like, "LIKE");
                f.pending_negated = negated;
                f.pending_like_op = switch (fk) {
                    .like => .like,
                    .ilike => .ilike,
                    .glob => .glob,
                    .regexp, .rlike => .regexp,
                    .match => .match,
                    .similar => .similar,
                    .sounds => .sounds_like,
                    else => unreachable,
                };
                f.stage = .like_pattern;
                // The pattern is a b_expr: it stops
                // before comparison operators, which
                // then apply to the LIKE result.
                try pushFrame(self, .{ .bp = .{ .min_bp = if (desc.pg_fragments)
                    ast.bp.relational
                else
                    ast.bp.above_comparison } });
                return;
            },
            else => {},
        }
    }
    // AT TIME ZONE and OVERLAPS are PostgreSQL
    // keyword operators. AT triggers only on the
    // full three-word sequence, so a bare `at`
    // remains an alias; the zone operand binds at
    // the operator's own level, so it stops before
    // concatenation and arithmetic and a chained
    // AT TIME ZONE associates to the left.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.at) and
        self.peekKw(1) == .local)
    {
        if (ast.bp.at_time_zone <= min_bp) return bpFinish(self, f);
        _ = self.advance(); // AT
        const local = self.advance(); // LOCAL
        f.left = try self.makeExpr(f.left.?.span.join(local.span), .{ .at_time_zone = .{ .expr = f.left.?, .zone = null } });
        return;
    }
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.at) and
        self.peekKw(1) == .time and self.peekKw(2) == .zone)
    {
        if (ast.bp.at_time_zone <= min_bp) return bpFinish(self, f);
        _ = self.advance(); // AT
        _ = self.advance(); // TIME
        _ = self.advance(); // ZONE
        f.stage = .at_done;
        try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.at_time_zone } });
        return;
    }
    // OVERLAPS takes row-constructor operands at
    // comparison precedence. A non-row left operand
    // is a syntax error, not an alias: OVERLAPS is
    // an operator word in PostgreSQL.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.overlaps)) {
        if (ast.bp.comparison <= min_bp) return bpFinish(self, f);
        if (!isOverlapsOperand(self, f.left.?))
            return self.fail(.unexpected_token, "row constructor before OVERLAPS");
        _ = self.advance(); // OVERLAPS
        f.stage = .overlaps_done;
        try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.comparison } });
        return;
    }
    // OPERATOR(schema.op) infix (PostgreSQL)
    // binds as an other operator, left
    // associative, and admits a quantified
    // right operand.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.operator) and
        self.peek(1).kind == .lparen)
    {
        if (ast.bp.other_op <= min_bp) return bpFinish(self, f);
        _ = self.advance(); // OPERATOR
        _ = try self.expect(.lparen, "'('");
        const name = try self.parseOperatorName();
        _ = try self.expect(.rparen, "')'");
        f.pending_op = .{ .qualified = try self.create(ast.OperatorName, name) };
        if (self.cur().kind == .word and self.peek(1).kind == .lparen) {
            if (expr_mod.quantifierOf(self.cur().text)) |q| {
                _ = self.advance(); // ANY/ALL/SOME
                _ = self.advance(); // (
                f.pending_quantifier = q;
                if (self.atSubqueryStart()) {
                    f.stage = .quant_query;
                    try pushFrame(self, .{ .query = .{} });
                } else {
                    f.stage = .quant_expr;
                    try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                }
                return;
            }
        }
        f.stage = .bin_done;
        try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.other_op } });
        return;
    }
    // Operator tokens.
    const op = self.tokenBinaryOp(self.cur()) orelse return bpFinish(self, f);
    const bp = self.bindingPower(op);
    if (bp <= min_bp) return bpFinish(self, f);
    // Quantified comparison: op ANY|ALL|SOME ( ... ).
    // PostgreSQL admits an array operand; MySQL
    // admits only a subquery operand.
    if ((@TypeOf(self.*).dialect_desc.pg_fragments or
        @TypeOf(self.*).dialect_desc.mysql_fragments) and self.startsQuantifiedComparison(op))
    {
        if (expr_mod.quantifierOf(self.peek(1).text)) |q| {
            _ = self.advance(); // operator
            _ = self.advance(); // ANY/ALL/SOME
            _ = self.advance(); // (
            f.pending_op = op;
            f.pending_quantifier = q;
            if (self.atSubqueryStart()) {
                f.stage = .quant_query;
                try pushFrame(self, .{ .query = .{} });
            } else {
                f.stage = .quant_expr;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
            }
            return;
        }
    }
    _ = self.advance();
    f.pending_op = op;
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        (op == .add or op == .sub) and self.atKw(.interval))
        self.mysql_interval_ok = true;
    const right_assoc = op == .pow and @TypeOf(self.*).dialect_desc.pow_right_assoc;
    f.stage = .bin_done;
    try pushFrame(self, .{ .bp = .{ .min_bp = if (right_assoc) bp - 1 else bp } });
}

pub const IsFrame = struct {
    stage: enum { start, distinct_done, eq_done } = .start,
    left: *Expr,
    negated: bool = false,
};

fn stepIs(self: anytype, f: *IsFrame) Error!void {
    switch (f.stage) {
        .start => {
            _ = self.advance(); // IS
            f.negated = self.eatKw(.not);
            if (self.eatKw(.null)) {
                self.res_expr = try self.makeExpr(f.left.span, .{ .is_null = .{ .expr = f.left, .negated = f.negated } });
                popFrame(self);
                return;
            }
            if (self.atKw(.true_) or self.atKw(.false_) or self.atKw(.unknown)) {
                const kw = self.curKw().?;
                _ = self.advance();
                const value: @FieldType(Expr.IsTruth, "value") = switch (kw) {
                    .true_ => .true_,
                    .false_ => .false_,
                    else => .unknown,
                };
                self.res_expr = try self.makeExpr(f.left.span, .{ .is_truth = .{ .expr = f.left, .negated = f.negated, .value = value } });
                popFrame(self);
                return;
            }
            // IS [NOT] JSON [kind] [uniqueness] is
            // a PostgreSQL predicate; the JSON word
            // is not a column reference here.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atWord("json")) {
                _ = self.advance(); // JSON
                var is_json: ast.IsJson = .{ .expr = f.left, .negated = f.negated };
                if (self.eatWord("value")) {
                    is_json.kind = .value;
                } else if (self.eatWord("object")) {
                    is_json.kind = .object;
                } else if (self.eatWord("array")) {
                    is_json.kind = .array;
                } else if (self.eatWord("scalar")) {
                    is_json.kind = .scalar;
                }
                is_json.unique = json_mod.eatUnique(self);
                self.res_expr = try self.makeExpr(f.left.span, .{ .is_json = is_json });
                popFrame(self);
                return;
            }
            if (self.eatKw(.distinct)) {
                _ = try self.expectKw(.from, "FROM");
                f.stage = .distinct_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.comparison } });
                return;
            }
            // IS [NOT] expr: null-safe equality.
            f.stage = .eq_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.comparison } });
        },
        .distinct_done => {
            const right = self.res_expr.?;
            self.res_expr = try self.makeExpr(f.left.span.join(right.span), .{ .is_distinct_from = .{ .left = f.left, .right = right, .negated = f.negated } });
            popFrame(self);
        },
        .eq_done => {
            const right = self.res_expr.?;
            self.res_expr = try self.makeExpr(f.left.span.join(right.span), .{ .is_distinct_from = .{ .left = f.left, .right = right, .negated = !f.negated } });
            popFrame(self);
        },
    }
}

pub const InSourceFrame = struct {
    stage: enum { start, query_done, list_item, tvf_done } = .start,
    items: SmallVector(*Expr, 4) = .{},
    saved_paren: bool = false,
};

fn stepInSource(self: anytype, f: *InSourceFrame) Error!void {
    switch (f.stage) {
        .start => {
            if (self.eat(.lparen)) {
                if (self.atSubqueryStart()) {
                    f.saved_paren = self.paren_query_ok;
                    self.paren_query_ok = true;
                    f.stage = .query_done;
                    try pushFrame(self, .{ .query = .{} });
                    return;
                }
                // An empty IN list is a SQLite form;
                // PostgreSQL rejects IN ().
                if (self.at(.rparen) and
                    @TypeOf(self.*).dialect_desc.sqlite_fragments)
                {
                    _ = try self.expect(.rparen, "')'");
                    self.res_in_source = .{ .list = f.items };
                    popFrame(self);
                    return;
                }
                f.stage = .list_item;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            // SQLite: IN table-name or IN
            // table-function(args).
            if (!@TypeOf(self.*).dialect_desc.sqlite_fragments)
                return self.fail(.unexpected_token, "'('");
            const name = try self.parseQualifiedName();
            if (self.at(.lparen)) {
                f.stage = .tvf_done;
                try pushFrame(self, .{ .call = .{ .name = name } });
                return;
            }
            self.res_in_source = .{ .table = name };
            popFrame(self);
        },
        .query_done => {
            const q = self.res_query.?;
            self.paren_query_ok = f.saved_paren;
            _ = try self.expect(.rparen, "')'");
            self.res_in_source = .{ .query = q };
            popFrame(self);
        },
        .list_item => {
            try f.items.append(self.arena, self.res_expr.?);
            if (self.eat(.comma)) {
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            _ = try self.expect(.rparen, "')'");
            self.res_in_source = .{ .list = f.items };
            popFrame(self);
        },
        .tvf_done => {
            self.res_in_source = .{ .table_function = try self.create(ast.FunctionCall, self.res_call.?) };
            popFrame(self);
        },
    }
}

pub const UnaryFrame = struct {
    stage: enum { start, wrap, chain, primary_done, postfix_done } = .start,
    op: ast.UnaryOp = .neg,
    op_span: Span = undefined,
    chain_text: []const u8 = "",
    qualified: ?*ast.OperatorName = null,
};

fn isUnaryOpChain(text: []const u8) bool {
    if (text.len < 2) return false;
    for (text) |c| {
        if (c != '~' and c != '+' and c != '-') return false;
    }
    return true;
}

fn stepUnary(self: anytype, f: *UnaryFrame) Error!void {
    switch (f.stage) {
        .start => {
            const t = self.cur();
            const prefix: ?ast.UnaryOp = switch (t.kind) {
                .minus => .neg,
                .plus => .pos,
                .tilde => .bit_not,
                .bang => .logical_not,
                .sqrt_op => .sqrt,
                .cbrt_op => .cbrt,
                .custom_op => if (std.mem.eql(u8, t.text, "@")) .abs else null,
                else => null,
            };
            if (prefix) |op| {
                _ = self.advance();
                // Unary minus/plus operand binding power
                // is dialect-resolved (PostgreSQL binds
                // ^ tighter).
                const operand_bp: u8 = if (op == .neg or op == .pos)
                    @TypeOf(self.*).dialect_desc.unary_minus_bp
                else
                    ast.bp.unary_operand;
                f.op = op;
                f.op_span = t.span;
                f.stage = .wrap;
                try pushFrame(self, .{ .bp = .{ .min_bp = operand_bp } });
                return;
            }
            // OPERATOR(schema.op) prefix
            // (PostgreSQL): the operand binds
            // looser than a comparison and tighter
            // than AND, as in OPERATOR(-) 2^2 = -4
            // with the operand stopping before a
            // comparison.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.operator) and
                self.peek(1).kind == .lparen)
            {
                _ = self.advance(); // OPERATOR
                _ = try self.expect(.lparen, "'('");
                const name = try self.parseOperatorName();
                _ = try self.expect(.rparen, "')'");
                f.op = .qualified;
                f.op_span = t.span;
                f.qualified = try self.create(ast.OperatorName, name);
                f.stage = .wrap;
                try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.comparison } });
                return;
            }
            // A custom prefix operator run
            // (PostgreSQL): -@x is the operator
            // -@, not negation of an absolute
            // value. The operand floor matches
            // the qualified prefix form.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and t.kind == .custom_op) {
                _ = self.advance();
                f.op = .custom;
                f.op_span = t.span;
                f.chain_text = try self.dupe(t.text);
                f.stage = .wrap;
                try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.comparison } });
                return;
            }
            // The lexer merges operator runs, so SQLite
            // chained unary forms such as ~+x and -~x
            // arrive as one custom operator token. A
            // token made only of unary operator
            // characters is a chain of unary operators.
            if (t.kind == .custom_op and isUnaryOpChain(t.text)) {
                _ = self.advance();
                f.chain_text = t.text;
                f.op_span = t.span;
                f.stage = .chain;
                try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.unary_operand } });
                return;
            }
            if (self.atKw(.not)) {
                _ = self.advance();
                f.op = .not_;
                f.op_span = t.span;
                f.stage = .wrap;
                try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.not_operand } });
                return;
            }
            f.stage = .primary_done;
            try pushFrame(self, .{ .primary = .{} });
        },
        .wrap => {
            const operand = self.res_expr.?;
            self.res_expr = try self.makeExpr(f.op_span.join(operand.span), .{ .unary = .{
                .op = f.op,
                .expr = operand,
                .qualified = f.qualified,
                .custom_text = if (f.op == .custom) f.chain_text else "",
            } });
            popFrame(self);
        },
        .chain => {
            var operand = self.res_expr.?;
            var i = f.chain_text.len;
            while (i > 0) {
                i -= 1;
                const op: ast.UnaryOp = switch (f.chain_text[i]) {
                    '~' => .bit_not,
                    '+' => .pos,
                    '-' => .neg,
                    else => unreachable,
                };
                operand = try self.makeExpr(f.op_span.join(operand.span), .{ .unary = .{ .op = op, .expr = operand } });
            }
            self.res_expr = operand;
            popFrame(self);
        },
        .primary_done => {
            f.stage = .postfix_done;
            try pushFrame(self, .{ .postfix = .{ .base = self.res_expr.? } });
        },
        .postfix_done => popFrame(self),
    }
}

pub const PostfixFrame = struct {
    stage: enum { start, loop, sub_first, sub_upper, sub_close_slice, sub_close_index } = .start,
    base: *Expr,
    was_paren: bool = false,
    sub_first: ?*Expr = null,
    sub_lower: ?*Expr = null,
};

fn stepPostfix(self: anytype, f: *PostfixFrame) Error!void {
    switch (f.stage) {
        .start => {
            f.was_paren = self.primary_was_paren;
            self.primary_was_paren = false;
            f.stage = .loop;
        },
        .sub_first => {
            const first = self.res_expr.?;
            if (self.eat(.colon)) {
                f.sub_lower = first;
                if (!self.at(.rbracket)) {
                    f.stage = .sub_upper;
                    try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                    return;
                }
                f.stage = .sub_close_slice;
                return;
            }
            f.sub_first = first;
            f.stage = .sub_close_index;
        },
        .sub_upper => {
            const upper = self.res_expr.?;
            const close = try self.expect(.rbracket, "']'");
            f.base = try self.makeExpr(f.base.span.join(close.span), .{ .subscript = .{ .base = f.base, .index = null, .slice = .{ .lower = f.sub_lower, .upper = upper } } });
            f.stage = .loop;
        },
        .sub_close_slice => {
            const close = try self.expect(.rbracket, "']'");
            f.base = try self.makeExpr(f.base.span.join(close.span), .{ .subscript = .{ .base = f.base, .index = null, .slice = .{ .lower = f.sub_lower, .upper = null } } });
            f.stage = .loop;
        },
        .sub_close_index => {
            const close = try self.expect(.rbracket, "']'");
            f.base = try self.makeExpr(f.base.span.join(close.span), .{ .subscript = .{ .base = f.base, .index = f.sub_first, .slice = null } });
            f.stage = .loop;
        },
        .loop => {
            // A whole-row value (PostgreSQL `t.*`)
            // takes no further dot or subscript
            // unless parenthesized: `t.*.a` and
            // `t.*[1]` are syntax errors, while
            // `(t.*).a` is field access. Leaving the
            // token makes the caller reject it.
            if (f.base.kind == .row_star and !f.was_paren and
                (self.at(.dot) or self.at(.lbracket)))
            {
                self.res_expr = f.base;
                popFrame(self);
                return;
            }
            // `(name).*` is a whole-row value.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and
                f.base.kind == .column and f.was_paren and
                self.at(.dot) and self.peek(1).kind == .star)
            {
                _ = self.advance(); // dot
                const star = self.advance();
                f.base = try self.makeExpr(f.base.span.join(star.span), .{ .row_star = f.base.kind.column });
                f.was_paren = false;
                return;
            }
            // (expr).* row expansion (PostgreSQL)
            // on a parenthesized composite value.
            // A bare name took the whole-row path
            // above; an unparenthesized base such
            // as ROW(1, 2).* is a syntax error, so
            // the dot is left for the caller.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and f.was_paren and
                f.base.kind != .row_star and f.base.kind != .expand and
                self.at(.dot) and self.peek(1).kind == .star)
            {
                _ = self.advance(); // dot
                const star = self.advance();
                f.base = try self.makeExpr(f.base.span.join(star.span), .{ .expand = f.base });
                f.was_paren = false;
                return;
            }
            // Array subscripts are a PostgreSQL form.
            if (self.at(.lbracket) and @TypeOf(self.*).dialect_desc.pg_fragments) {
                _ = self.advance();
                if (self.eat(.colon)) {
                    f.sub_lower = null;
                    if (!self.at(.rbracket)) {
                        f.stage = .sub_upper;
                        try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                        return;
                    }
                    f.stage = .sub_close_slice;
                    return;
                }
                f.stage = .sub_first;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            if (self.at(.dot)) {
                // Field access on a non-name primary,
                // e.g. (row).field, is a PostgreSQL
                // form. SQLite admits a dot only inside
                // a bare qualified name, which name
                // parsing consumes; a parenthesized or
                // literal base rejects.
                if (!@TypeOf(self.*).dialect_desc.pg_fragments) {
                    if (f.base.kind != .column or f.was_paren) {
                        self.res_expr = f.base;
                        popFrame(self);
                        return;
                    }
                }
                _ = self.advance();
                // A field label after a dot may be
                // any keyword in PostgreSQL.
                const name = if (@TypeOf(self.*).dialect_desc.pg_fragments)
                    try self.parseNameLoose()
                else
                    try self.parseName();
                if (f.base.kind == .column and !f.was_paren) {
                    var parts = f.base.kind.column.parts;
                    try parts.append(self.arena, name);
                    const owned = parts;
                    f.base = try self.makeExpr(f.base.span.join(name.span), .{ .column = .{
                        .span = f.base.span.join(name.span),
                        .parts = owned,
                    } });
                } else {
                    f.base = try self.makeExpr(f.base.span.join(name.span), .{ .field = .{ .base = f.base, .name = name } });
                }
                return;
            }
            if (self.at(.colon_colon) and @TypeOf(self.*).dialect_desc.pg_fragments) {
                _ = self.advance();
                const ty = try self.parseTypeName(true, .cast_operator);
                f.base = try self.makeExpr(f.base.span.join(ty.span), .{ .cast = .{ .expr = f.base, .type_name = ty } });
                return;
            }
            if (self.atKw(.collate)) {
                _ = self.advance();
                const name = try self.parseCollateName();
                f.base = try self.makeExpr(f.base.span.join(name.name.span), .{ .collate = .{ .expr = f.base, .name = name } });
                return;
            }
            self.res_expr = f.base;
            popFrame(self);
        },
    }
}

pub const PrimaryFrame = struct {
    stage: enum { start, subquery_done, paren_first, row_item, child_done, call_done, exists_done, array_item, array_query_done, interval_done, convert_done, match_done, binary_done, json_value_expr_done, json_value_path_done, json_value_default_done } = .start,
    open_span: Span = undefined,
    first: ?*Expr = null,
    items: SmallVector(*Expr, 4) = .{},
    saved_paren: bool = false,
    match_columns: SmallVector(ast.Name, 2) = .{},
    json_returning: ?ast.TypeName = null,
    json_on_empty: ?ast.JsonExpr.Behavior = null,
    json_on_error: ?ast.JsonExpr.Behavior = null,
    json_default_empty: bool = false,
};

fn stepPrimary(self: anytype, f: *PrimaryFrame) Error!void {
    switch (f.stage) {
        .interval_done => {
            const operand = self.res_expr.?;
            const unit = try self.parseNameLoose();
            self.res_expr = try self.makeExpr(f.open_span.join(unit.span), .{ .interval = .{ .expr = operand, .unit = unit } });
            popFrame(self);
            return;
        },
        .convert_done => {
            const operand = self.res_expr.?;
            if (self.eatKw(.using)) {
                const charset = try self.parseNameLoose();
                const close = try self.expect(.rparen, "')'");
                self.res_expr = try self.makeExpr(f.open_span.join(close.span), .{ .convert_using = .{ .expr = operand, .charset = charset } });
                popFrame(self);
                return;
            }
            _ = try self.expect(.comma, "','");
            const ty = try self.parseTypeName(true, .type_name);
            const close = try self.expect(.rparen, "')'");
            self.res_expr = try self.makeExpr(f.open_span.join(close.span), .{ .cast = .{ .expr = operand, .type_name = ty } });
            popFrame(self);
            return;
        },
        .match_done => {
            const operand = self.res_expr.?;
            var mode: @FieldType(ast.Expr.MatchAgainst, "mode") = .natural;
            if (self.eatWord("in")) {
                if (self.eatWord("boolean")) {
                    if (!self.eatWord("mode")) return self.fail(.unexpected_token, "mode");
                    mode = .boolean;
                } else {
                    if (!self.eatWord("natural")) return self.fail(.unexpected_token, "natural");
                    if (!self.eatWord("language")) return self.fail(.unexpected_token, "language");
                    if (!self.eatWord("mode")) return self.fail(.unexpected_token, "mode");
                    if (self.eatWord("with")) {
                        if (!self.eatWord("query")) return self.fail(.unexpected_token, "query");
                        if (!self.eatWord("expansion")) return self.fail(.unexpected_token, "expansion");
                        mode = .natural_query_expansion;
                    }
                }
            } else if (self.eatWord("with")) {
                if (!self.eatWord("query")) return self.fail(.unexpected_token, "query");
                if (!self.eatWord("expansion")) return self.fail(.unexpected_token, "expansion");
                mode = .query_expansion;
            }
            const close = try self.expect(.rparen, "')'");
            self.res_expr = try self.makeExpr(f.open_span.join(close.span), .{ .match_against = .{ .columns = f.match_columns, .expr = operand, .mode = mode } });
            popFrame(self);
            return;
        },
        .binary_done => {
            const operand = self.res_expr.?;
            self.res_expr = try self.makeExpr(f.open_span.join(operand.span), .{ .unary = .{ .op = .binary_cast, .expr = operand } });
            popFrame(self);
            return;
        },
        .json_value_expr_done => {
            f.first = self.res_expr;
            _ = try self.expect(.comma, "','");
            f.stage = .json_value_path_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
            return;
        },
        .json_value_path_done => {
            const path = self.res_expr.?;
            if (self.eatWord("returning"))
                f.json_returning = try self.parseTypeName(true, .type_name);
            // Behavior clauses: ERROR/NULL/DEFAULT
            // expr ON EMPTY, then ON ERROR.
            while (true) {
                switch (try json_mod.eatBehaviorHead(self, .query)) {
                    .none => break,
                    .behavior => |b| {
                        if (b.empty) f.json_on_empty = b.behavior else f.json_on_error = b.behavior;
                    },
                    .default_expr => {
                        f.items = .{};
                        try f.items.append(self.arena, path);
                        f.stage = .json_value_default_done;
                        try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                        return;
                    },
                }
            }
            const close = try self.expect(.rparen, "')'");
            self.res_expr = try self.makeExpr(f.open_span.join(close.span), .{ .json_value = .{ .expr = f.first.?, .path = path, .returning = f.json_returning, .on_empty = f.json_on_empty, .on_error = f.json_on_error } });
            popFrame(self);
            return;
        },
        .json_value_default_done => {
            const behavior: ast.JsonExpr.Behavior = .{ .default = self.res_expr.? };
            if (try json_mod.eatBehaviorClause(self, .query)) {
                f.json_on_empty = behavior;
            } else {
                f.json_on_error = behavior;
            }
            f.stage = .json_value_path_done;
            self.res_expr = f.items.constItems()[0];
            return;
        },
        .subquery_done => {
            const q = self.res_query.?;
            self.paren_query_ok = f.saved_paren;
            const close = try self.expect(.rparen, "')'");
            self.res_expr = try self.makeExpr(f.open_span.join(close.span), .{ .subquery = q });
            popFrame(self);
            return;
        },
        .paren_first => {
            f.first = self.res_expr;
            if (self.eat(.comma)) {
                try f.items.append(self.arena, f.first.?);
                f.stage = .row_item;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            _ = try self.expect(.rparen, "')'");
            self.primary_was_paren = true;
            self.res_expr = f.first;
            popFrame(self);
            return;
        },
        .row_item => {
            try f.items.append(self.arena, self.res_expr.?);
            if (self.eat(.comma)) {
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            const close = try self.expect(.rparen, "')'");
            self.primary_was_paren = true;
            self.res_expr = try self.makeExpr(f.open_span.join(close.span), .{ .row = f.items });
            popFrame(self);
            return;
        },
        .child_done => {
            popFrame(self);
            return;
        },
        .call_done => {
            const call = self.res_call.?;
            self.res_expr = try self.makeExpr(call.span, .{ .function_call = try self.create(ast.FunctionCall, call) });
            popFrame(self);
            return;
        },
        .exists_done => {
            const q = self.res_query.?;
            const close = try self.expect(.rparen, "')'");
            self.res_expr = try self.makeExpr(f.open_span.join(close.span), .{ .exists = q });
            popFrame(self);
            return;
        },
        .array_item => {
            try f.items.append(self.arena, self.res_expr.?);
            if (self.eat(.comma)) {
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            const close = try self.expect(.rbracket, "']'");
            self.res_expr = try self.makeExpr(f.open_span.join(close.span), .{ .array = .{ .elements = f.items } });
            popFrame(self);
            return;
        },
        .array_query_done => {
            const q = self.res_query.?;
            const close = try self.expect(.rparen, "')'");
            self.res_expr = try self.makeExpr(f.open_span.join(close.span), .{ .array = .{ .query = q } });
            popFrame(self);
            return;
        },
        .start => try stepPrimaryStart(self, f),
    }
}

fn stepPrimaryStart(self: anytype, f: *PrimaryFrame) Error!void {
    const t = self.cur();
    switch (t.kind) {
        .number => {
            _ = self.advance();
            self.res_expr = try self.makeExpr(t.span, .{ .literal = .{ .number = try self.dupe(t.text) } });
            popFrame(self);
        },
        .string => {
            // A string followed by a dot starts a
            // qualified name under SQLite's nm rule.
            if (@TypeOf(self.*).dialect_desc.sqlite_fragments and self.peek(1).kind == .dot) {
                const qn = try self.parseQualifiedNameOrString();
                self.res_expr = try self.makeExpr(qn.span, .{ .column = qn });
                popFrame(self);
                return;
            }
            _ = self.advance();
            self.res_expr = try self.makeExpr(t.span, .{ .literal = .{ .string = try self.decodeStringConcat(t) } });
            popFrame(self);
        },
        .e_string => {
            if (!@TypeOf(self.*).dialect_desc.e_strings)
                return self.fail(.expected_expression, "");
            _ = self.advance();
            self.res_expr = try self.makeExpr(t.span, .{ .literal = .{ .string = try self.decodeEString(t) } });
            popFrame(self);
        },
        .u_string => {
            _ = self.advance();
            self.res_expr = try self.makeExpr(t.span, .{ .literal = .{ .string = try self.decodeUString(t) } });
            popFrame(self);
        },
        .dollar_string => {
            if (!@TypeOf(self.*).dialect_desc.dollar_quoting)
                return self.fail(.expected_expression, "");
            _ = self.advance();
            self.res_expr = try self.makeExpr(t.span, .{ .literal = .{ .string = try self.decodeDollarString(t) } });
            popFrame(self);
        },
        .blob => {
            _ = self.advance();
            self.res_expr = try self.makeExpr(t.span, .{ .literal = .{ .blob = try self.decodeBlob(t) } });
            popFrame(self);
        },
        .bit_string => {
            _ = self.advance();
            self.res_expr = try self.makeExpr(t.span, .{ .literal = .{ .bit_string = try self.dupe(t.text[2 .. t.text.len - 1]) } });
            popFrame(self);
        },
        .question => {
            if (!@TypeOf(self.*).dialect_desc.question_params)
                return self.fail(.expected_expression, "");
            _ = self.advance();
            // ?NNN: a number token directly adjacent
            // to the ?.
            const n = self.cur();
            if (n.kind == .number and n.span.start == t.span.end() and
                std.mem.indexOfAny(u8, n.text, ".eE") == null)
            {
                _ = self.advance();
                const index = std.fmt.parseInt(u32, n.text, 10) catch
                    return self.failAt(n.span, .invalid_parameter, "");
                self.res_expr = try self.makeExpr(t.span.join(n.span), .{ .parameter = .{ .indexed = index } });
                popFrame(self);
                return;
            }
            self.res_expr = try self.makeExpr(t.span, .{ .parameter = .anonymous });
            popFrame(self);
        },
        .dollar_param => {
            const desc = @TypeOf(self.*).dialect_desc;
            _ = self.advance();
            // $1 positional (PostgreSQL) or $name
            // (SQLite).
            if (t.text.len > 1 and std.ascii.isDigit(t.text[1])) {
                if (!desc.dollar_params) return self.fail(.expected_expression, "");
                const index = std.fmt.parseInt(u32, t.text[1..], 10) catch
                    return self.failAt(t.span, .invalid_parameter, "");
                self.res_expr = try self.makeExpr(t.span, .{ .parameter = .{ .dollar = index } });
                popFrame(self);
                return;
            }
            if (!desc.named_params) return self.fail(.expected_expression, "");
            self.res_expr = try self.makeExpr(t.span, .{ .parameter = .{ .named = .{
                .sigil = '$',
                .name = try self.interner.intern(t.text[1..]),
            } } });
            popFrame(self);
        },
        .at_at => {
            if (!@TypeOf(self.*).dialect_desc.mysql_fragments)
                return self.fail(.expected_expression, "");
            _ = self.advance(); // @@
            const qn = try self.parseQualifiedNameLoose();
            self.res_expr = try self.makeExpr(t.span.join(qn.span), .{ .variable = .{ .system = true, .name = qn } });
            popFrame(self);
        },
        .colon_param, .at_param => {
            if (@TypeOf(self.*).dialect_desc.mysql_fragments and t.kind == .at_param) {
                _ = self.advance();
                const name = try self.internName(t.span, t.text[1..]);
                var parts: SmallVector(Name, 2) = .{};
                try parts.append(self.arena, name);
                self.res_expr = try self.makeExpr(t.span, .{ .variable = .{ .system = false, .name = .{ .span = t.span, .parts = parts } } });
                popFrame(self);
                return;
            }
            if (!@TypeOf(self.*).dialect_desc.named_params)
                return self.fail(.expected_expression, "");
            _ = self.advance();
            self.res_expr = try self.makeExpr(t.span, .{ .parameter = .{ .named = .{
                .sigil = t.text[0],
                .name = try self.interner.intern(t.text[1..]),
            } } });
            popFrame(self);
        },
        .lparen => {
            _ = self.advance();
            f.open_span = t.span;
            if (self.atSubqueryStart()) {
                f.saved_paren = self.paren_query_ok;
                self.paren_query_ok = true;
                f.stage = .subquery_done;
                try pushFrame(self, .{ .query = .{} });
                return;
            }
            f.stage = .paren_first;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .lbracket => {
            // Bracket-quoted names are a SQLite form.
            if (!@TypeOf(self.*).dialect_desc.sqlite_fragments)
                return self.fail(.expected_expression, "");
            const name = try self.parseBracketName();
            f.stage = .child_done;
            try pushFrame(self, .{ .name_rest = .{ .first = name } });
        },
        .quoted_ident, .u_ident, .backtick_ident, .bracket_ident => {
            // A quoted type name before a string is
            // a typed literal in PostgreSQL
            // ("LEFT" 'xyz'); the printer quotes
            // type words that cannot stand bare.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and
                t.kind == .quoted_ident)
            {
                if (try self.tryParseTypedLiteral()) |e| {
                    self.res_expr = e;
                    popFrame(self);
                    return;
                }
            }
            const name = try self.parseName();
            f.stage = .child_done;
            try pushFrame(self, .{ .name_rest = .{ .first = name } });
        },
        .word => try stepWordPrimary(self, f),
        else => return self.fail(.expected_expression, ""),
    }
}

fn stepWordPrimary(self: anytype, f: *PrimaryFrame) Error!void {
    const t = self.cur();
    const kw = self.curKw();
    if (kw) |k| {
        switch (k) {
            .true_, .false_ => {
                // SQLite reads TRUE(a) as a function
                // call and true.x as a qualified name;
                // the literal form applies only without
                // a following '(' or '.'.
                if (self.peek(1).kind == .dot) {
                    const qn = try self.parseQualifiedNameLoose();
                    self.res_expr = try self.makeExpr(qn.span, .{ .column = qn });
                    popFrame(self);
                    return;
                }
                if (self.peek(1).kind != .lparen) {
                    _ = self.advance();
                    self.res_expr = try self.makeExpr(t.span, .{ .literal = if (k == .true_) .true_ else .false_ });
                    popFrame(self);
                    return;
                }
            },
            .null => {
                _ = self.advance();
                self.res_expr = try self.makeExpr(t.span, .{ .literal = .null });
                popFrame(self);
                return;
            },
            .current_date => {
                _ = self.advance();
                self.res_expr = try self.makeExpr(t.span, .{ .literal = .current_date });
                popFrame(self);
                return;
            },
            .current_user => {
                // SQLite reads TRUE(a) and
                // CURRENT_USER(a) as function calls; the
                // literal form applies only without a
                // following '('.
                if (self.peek(1).kind != .lparen) {
                    _ = self.advance();
                    self.res_expr = try self.makeExpr(t.span, .{ .literal = .current_user });
                    popFrame(self);
                    return;
                }
            },
            .session_user => {
                if (self.peek(1).kind != .lparen) {
                    _ = self.advance();
                    self.res_expr = try self.makeExpr(t.span, .{ .literal = .session_user });
                    popFrame(self);
                    return;
                }
            },
            .current_time, .current_timestamp => {
                _ = self.advance();
                var precision: ?u32 = null;
                var span = t.span;
                if (self.eat(.lparen)) {
                    const n = try self.expect(.number, "precision");
                    precision = std.fmt.parseInt(u32, n.text, 10) catch
                        return self.failAt(n.span, .invalid_number, "");
                    const close = try self.expect(.rparen, "')'");
                    span = t.span.join(close.span);
                }
                const lit: ast.Literal = if (k == .current_time)
                    .{ .current_time = precision }
                else
                    .{ .current_timestamp = precision };
                self.res_expr = try self.makeExpr(span, .{ .literal = lit });
                popFrame(self);
                return;
            },
            // RAISE is a SQLite trigger-body form.
            .raise => if (@TypeOf(self.*).dialect_desc.sqlite_fragments) {
                self.res_expr = try self.parseRaise();
                popFrame(self);
                return;
            },
            .interval => {
                if (@TypeOf(self.*).dialect_desc.mysql_fragments and self.mysql_interval_ok) {
                    self.mysql_interval_ok = false;
                    f.stage = .interval_done;
                    f.open_span = t.span;
                    _ = self.advance(); // INTERVAL
                    try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.above_comparison } });
                    return;
                }
            },
            .convert => {
                if (@TypeOf(self.*).dialect_desc.mysql_fragments and self.peek(1).kind == .lparen) {
                    f.stage = .convert_done;
                    f.open_span = t.span;
                    _ = self.advance(); // CONVERT
                    _ = try self.expect(.lparen, "'('");
                    try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                    return;
                }
            },
            .case => {
                f.stage = .child_done;
                try pushFrame(self, .{ .case_ = .{} });
                return;
            },
            .cast => {
                f.stage = .child_done;
                try pushFrame(self, .{ .cast = .{} });
                return;
            },
            .exists => {
                // EXISTS without a parenthesized
                // subquery is a column name in
                // PostgreSQL (a col-name keyword).
                if (@TypeOf(self.*).dialect_desc.pg_fragments and
                    self.peek(1).kind != .lparen)
                {
                    const qn = try self.parseQualifiedName();
                    self.res_expr = try self.makeExpr(qn.span, .{ .column = qn });
                    popFrame(self);
                    return;
                }
                _ = self.advance();
                _ = try self.expect(.lparen, "'('");
                f.open_span = t.span;
                f.stage = .exists_done;
                try pushFrame(self, .{ .query = .{} });
                return;
            },
            .user, .current_schema => {
                // Bare USER and CURRENT_SCHEMA are
                // PostgreSQL value keywords. USER()
                // and user.x are syntax errors there;
                // CURRENT_SCHEMA() is the function
                // call form and falls through.
                if (@TypeOf(self.*).dialect_desc.pg_fragments and
                    self.peek(1).kind != .lparen and
                    self.peek(1).kind != .dot)
                {
                    _ = self.advance();
                    self.res_expr = try self.makeExpr(t.span, .{ .literal = if (k == .user) .user else .current_schema });
                    popFrame(self);
                    return;
                }
                if (@TypeOf(self.*).dialect_desc.pg_fragments and k == .user)
                    return self.fail(.expected_expression, "");
                if (@TypeOf(self.*).dialect_desc.pg_fragments and
                    self.peek(1).kind == .dot)
                    return self.fail(.expected_expression, "");
            },
            .current_catalog, .current_role, .localtime, .localtimestamp => {
                // Reserved value keywords in
                // PostgreSQL, read as a column
                // reference; LOCALTIME and
                // LOCALTIMESTAMP also take a
                // precision, handled as a call below.
                if (@TypeOf(self.*).dialect_desc.pg_fragments and
                    self.peek(1).kind != .lparen)
                {
                    const qn = try self.parseQualifiedNameLoose();
                    self.res_expr = try self.makeExpr(qn.span, .{ .column = qn });
                    popFrame(self);
                    return;
                }
            },
            .default => {
                if (self.allow_default) {
                    _ = self.advance();
                    self.res_expr = try self.makeExpr(t.span, .default);
                    popFrame(self);
                    return;
                }
                return self.fail(.expected_expression, "");
            },
            .extract => {
                if ((@TypeOf(self.*).dialect_desc.pg_fragments or
                    @TypeOf(self.*).dialect_desc.mysql_fragments) and self.peek(1).kind == .lparen)
                {
                    f.stage = .child_done;
                    try pushFrame(self, .{ .extract = .{} });
                    return;
                }
            },
            .substring => {
                if ((@TypeOf(self.*).dialect_desc.pg_fragments or
                    @TypeOf(self.*).dialect_desc.mysql_fragments) and self.peek(1).kind == .lparen)
                {
                    f.stage = .child_done;
                    try pushFrame(self, .{ .substring = .{} });
                    return;
                }
            },
            .trim => {
                if ((@TypeOf(self.*).dialect_desc.pg_fragments or
                    @TypeOf(self.*).dialect_desc.mysql_fragments) and self.peek(1).kind == .lparen)
                {
                    f.stage = .child_done;
                    try pushFrame(self, .{ .trim = .{} });
                    return;
                }
            },
            .position => {
                if ((@TypeOf(self.*).dialect_desc.pg_fragments or
                    @TypeOf(self.*).dialect_desc.mysql_fragments) and self.peek(1).kind == .lparen)
                {
                    f.stage = .child_done;
                    try pushFrame(self, .{ .position = .{} });
                    return;
                }
            },
            .overlay => {
                if (@TypeOf(self.*).dialect_desc.pg_fragments and self.peek(1).kind == .lparen) {
                    f.stage = .child_done;
                    try pushFrame(self, .{ .overlay = .{} });
                    return;
                }
            },
            .json, .json_scalar, .json_serialize, .json_object, .json_array, .json_objectagg, .json_arrayagg, .json_exists, .json_value, .json_query => {
                // SQL/JSON special forms are
                // PostgreSQL forms; without them the
                // words are function names.
                if (@TypeOf(self.*).dialect_desc.pg_fragments and self.peek(1).kind == .lparen) {
                    f.stage = .child_done;
                    try pushFrame(self, .{ .json = .{ .kind = switch (k) {
                        .json => .constructor,
                        .json_serialize => .serialize,
                        .json_scalar => .scalar,
                        .json_object => .object,
                        .json_array => .array,
                        .json_objectagg => .object_agg,
                        .json_arrayagg => .array_agg,
                        .json_exists => .exists,
                        .json_value => .value,
                        else => .query,
                    } } });
                    return;
                }
            },
            .xmlelement, .xmlforest, .xmlpi, .xmlroot, .xmlparse, .xmlserialize, .xmlexists => {
                // XML special forms are PostgreSQL
                // forms; without them the words are
                // function names. XMLATTRIBUTES and
                // XMLNAMESPACES stand only inside
                // their parent forms.
                if (@TypeOf(self.*).dialect_desc.pg_fragments and self.peek(1).kind == .lparen) {
                    f.stage = .child_done;
                    try pushFrame(self, .{ .xml = .{ .kind = switch (k) {
                        .xmlelement => .element,
                        .xmlforest => .forest,
                        .xmlpi => .pi,
                        .xmlroot => .root,
                        .xmlparse => .parse,
                        .xmlserialize => .serialize,
                        else => .exists,
                    } } });
                    return;
                }
            },
            else => {},
        }
    }
    // MySQL full-text MATCH, BINARY cast prefix,
    // and JSON_VALUE with RETURNING.
    if (@TypeOf(self.*).dialect_desc.mysql_fragments) {
        if (self.atWord("match") and self.peek(1).kind == .lparen) {
            f.open_span = t.span;
            _ = self.advance(); // MATCH
            _ = try self.expect(.lparen, "'('");
            while (true) {
                const col = try self.parseNameLoose();
                try f.match_columns.append(self.arena, col);
                if (!self.eat(.comma)) break;
            }
            _ = try self.expect(.rparen, "')'");
            if (!self.eatWord("against"))
                return self.fail(.unexpected_token, "AGAINST");
            _ = try self.expect(.lparen, "'('");
            f.stage = .match_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
            return;
        }
        if (self.atWord("binary") and self.peek(1).kind != .lparen) {
            f.open_span = t.span;
            _ = self.advance(); // BINARY
            f.stage = .binary_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.above_comparison } });
            return;
        }
        if (self.atWord("json_value") and self.peek(1).kind == .lparen) {
            f.open_span = t.span;
            _ = self.advance(); // JSON_VALUE
            _ = try self.expect(.lparen, "'('");
            f.stage = .json_value_expr_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
            return;
        }
    }
    // ARRAY[...] and ARRAY(subquery). A PostgreSQL
    // form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atWord("array")) {
        if (self.peek(1).kind == .lbracket) {
            _ = self.advance();
            _ = self.advance();
            f.open_span = t.span;
            if (self.at(.rbracket)) {
                const close = try self.expect(.rbracket, "']'");
                self.res_expr = try self.makeExpr(t.span.join(close.span), .{ .array = .{ .elements = f.items } });
                popFrame(self);
                return;
            }
            f.stage = .array_item;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
            return;
        }
        if (self.peek(1).kind == .lparen) {
            _ = self.advance();
            _ = self.advance();
            f.open_span = t.span;
            f.stage = .array_query_done;
            try pushFrame(self, .{ .query = .{} });
            return;
        }
    }
    // Typed literal: type-name string, e.g. DATE
    // '2020-01-01'. A PostgreSQL form; SQLite reads
    // the pair as a column with a string alias.
    if (@TypeOf(self.*).dialect_desc.pg_fragments) {
        if (try self.tryParseTypedLiteral()) |e| {
            self.res_expr = e;
            popFrame(self);
            return;
        }
    }
    // MySQL charset introducer: _utf8mb4'...' or
    // _binary '...', and the national string N'...'.
    // The introducer rides as a typed literal whose
    // type name is the charset, so no information
    // is lost.
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        ((t.text.len > 1 and t.text[0] == '_') or
            std.ascii.eqlIgnoreCase(t.text, "n")) and
        self.peek(1).kind == .string)
    {
        _ = self.advance();
        const str_tok = self.advance();
        var names: SmallVector(Name, 2) = .{};
        try names.append(self.arena, try self.internName(t.span, t.text));
        const ty: ast.TypeName = .{ .span = t.span, .names = names };
        self.res_expr = try self.makeExpr(t.span.join(str_tok.span), .{ .typed_literal = .{ .type_name = ty, .value = try self.decodeStringConcat(str_tok) } });
        popFrame(self);
        return;
    }
    // Function call: qualified name followed by '('.
    // In PostgreSQL the name is a func_name: ADD and
    // LEFT call, BETWEEN and SELECT do not.
    if (self.looksLikeFunctionCall()) {
        // PostgreSQL special-form function names
        // (COALESCE, GREATEST, ROW, ...) are
        // col-name keywords: they call but cannot
        // name a created function. LOCALTIME and
        // LOCALTIMESTAMP take a precision.
        const special_call = blk: {
            if (!@TypeOf(self.*).dialect_desc.pg_fragments) break :blk false;
            if (self.peek(1).kind != .lparen) break :blk false;
            const call_kw = kw orelse break :blk false;
            break :blk switch (call_kw) {
                .coalesce,
                .greatest,
                .least,
                .grouping,
                .json,
                .json_array,
                .json_arrayagg,
                .json_object,
                .json_scalar,
                .json_serialize,
                .merge_action,
                .normalize,
                .nullif,
                .row,
                .xmlconcat,
                .localtime,
                .localtimestamp,
                => true,
                else => false,
            };
        };
        const qn = if (@TypeOf(self.*).dialect_desc.mysql_fragments)
            try self.parseQualifiedNameLoose()
        else if (special_call)
            try self.parseQualifiedNameLoose()
        else if (@TypeOf(self.*).dialect_desc.pg_fragments)
            try self.parseFuncName()
        else
            try self.parseQualifiedName();
        if (qn.parts.len > 1 and !@TypeOf(self.*).dialect_desc.pg_fragments and
            !@TypeOf(self.*).dialect_desc.mysql_fragments)
        {
            return self.fail(.unexpected_token, "'('");
        }
        f.stage = .call_done;
        try pushFrame(self, .{ .call = .{ .name = qn } });
        return;
    }
    // Column reference.
    const qn = try self.parseQualifiedName();
    // A whole-row value `name.*` is a PostgreSQL
    // form outside the select-list expansion.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and
        self.at(.dot) and self.peek(1).kind == .star)
    {
        _ = self.advance(); // dot
        const star = self.advance();
        self.res_expr = try self.makeExpr(qn.span.join(star.span), .{ .row_star = qn });
        popFrame(self);
        return;
    }
    self.res_expr = try self.makeExpr(qn.span, .{ .column = qn });
    popFrame(self);
}

pub const NameRestFrame = struct {
    stage: enum { start, call_done } = .start,
    first: Name,
};

fn stepNameRest(self: anytype, f: *NameRestFrame) Error!void {
    switch (f.stage) {
        .start => {
            var parts: SmallVector(Name, 2) = .{};
            try parts.append(self.arena, f.first);
            while (self.at(.dot) and self.peek(1).kind != .star) {
                _ = self.advance();
                try parts.append(self.arena, try self.parseName());
            }
            const owned = parts;
            const qn: QualifiedName = .{
                .span = owned.constItems()[0].span.join(owned.constItems()[owned.len - 1].span),
                .parts = owned,
            };
            if (@TypeOf(self.*).dialect_desc.pg_fragments and
                self.at(.dot) and self.peek(1).kind == .star)
            {
                _ = self.advance(); // dot
                const star = self.advance();
                self.res_expr = try self.makeExpr(qn.span.join(star.span), .{ .row_star = qn });
                popFrame(self);
                return;
            }
            if (self.at(.lparen)) {
                if (owned.len > 1 and !@TypeOf(self.*).dialect_desc.pg_fragments) {
                    // SQLite function names are
                    // unqualified (schema-qualified calls
                    // are table-valued functions in FROM
                    // only).
                    return self.fail(.unexpected_token, "'('");
                }
                f.stage = .call_done;
                try pushFrame(self, .{ .call = .{ .name = qn } });
                return;
            }
            self.res_expr = try self.makeExpr(qn.span, .{ .column = qn });
            popFrame(self);
        },
        .call_done => {
            const call = self.res_call.?;
            self.res_expr = try self.makeExpr(call.span, .{ .function_call = try self.create(ast.FunctionCall, call) });
            popFrame(self);
        },
    }
}

pub const CallFrame = struct {
    stage: enum { start, arg_item, arg_done, order, order_done, separator_done, close, suffix_done } = .start,
    name: QualifiedName,
    call: ast.FunctionCall = undefined,
};

/// True for an unqualified MERGE_ACTION call
/// in PostgreSQL mode: the special form
/// admits no arguments and no aggregate or
/// window suffix, as in PostgreSQL.
fn isMergeActionCall(self: anytype, name: QualifiedName) bool {
    if (!@TypeOf(self.*).dialect_desc.pg_fragments) return false;
    if (name.parts.len != 1) return false;
    const called = self.interner.str(name.parts.constItems()[0].id);
    return std.ascii.eqlIgnoreCase(called, "merge_action");
}

fn stepCall(self: anytype, f: *CallFrame) Error!void {
    switch (f.stage) {
        .start => {
            _ = try self.expect(.lparen, "'('");
            f.call = .{
                .span = f.name.span,
                .name = f.name,
                .args = .{},
            };
            if (isMergeActionCall(self, f.name) and
                !self.at(.rparen))
            {
                return self.fail(.unexpected_token, "')'");
            }
            // PostgreSQL special forms with a
            // required argument list reject the
            // empty call as a syntax error.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and
                f.name.parts.len == 1 and self.at(.rparen))
            {
                const called = self.interner.str(f.name.parts.constItems()[0].id);
                const required = [_][]const u8{
                    "coalesce",  "greatest", "least",
                    "xmlconcat", "grouping", "nullif",
                };
                for (required) |name| {
                    if (std.ascii.eqlIgnoreCase(called, name)) {
                        return self.fail(.unexpected_token, "expression");
                    }
                }
            }
            if (self.eat(.star)) {
                f.call.star = true;
                f.stage = .close;
                return;
            }
            if (self.at(.rparen)) {
                // The JSON, JSON_SCALAR, and
                // JSON_SERIALIZE special forms
                // require an argument; the empty
                // call is a syntax error in
                // PostgreSQL, not a zero-argument
                // function call.
                if (@TypeOf(self.*).dialect_desc.pg_fragments and
                    f.name.parts.len == 1)
                {
                    const called = self.interner.str(f.name.parts.constItems()[0].id);
                    if (std.ascii.eqlIgnoreCase(called, "json") or
                        std.ascii.eqlIgnoreCase(called, "json_scalar") or
                        std.ascii.eqlIgnoreCase(called, "json_serialize"))
                    {
                        return self.fail(.unexpected_token, "expression");
                    }
                }
                f.stage = .close;
                return;
            }
            if (self.eatKw(.distinct)) {
                f.call.distinct = true;
            } else {
                _ = self.eatKw(.all);
            }
            // SQLite parses DISTINCT with an empty
            // argument list (arity is a semantic check,
            // not syntax), and an aggregate ORDER BY
            // with no arguments.
            if (!self.at(.rparen) and !self.atKw(.order)) {
                f.stage = .arg_item;
                return;
            }
            f.stage = .order;
        },
        .arg_item => {
            if (@TypeOf(self.*).dialect_desc.mysql_fragments and
                f.name.parts.len == 1 and f.call.args.len == 1)
            {
                const called = self.interner.str(f.name.parts.constItems()[0].id);
                const date_fn = std.ascii.eqlIgnoreCase(called, "date_add") or
                    std.ascii.eqlIgnoreCase(called, "date_sub");
                const add_fn = std.ascii.eqlIgnoreCase(called, "adddate") or
                    std.ascii.eqlIgnoreCase(called, "subdate");
                if (date_fn or add_fn) {
                    if (self.atKw(.interval)) {
                        self.mysql_interval_ok = true;
                    } else if (date_fn) {
                        return self.fail(.unexpected_token, "INTERVAL");
                    }
                }
            }
            f.stage = .arg_done;
            try pushFrame(self, .{ .arg = .{} });
        },
        .arg_done => {
            const arg = self.res_arg.?;
            try f.call.args.append(self.arena, arg);
            if (arg == .variadic and self.at(.comma)) {
                return self.fail(.unexpected_token, "')' after VARIADIC argument");
            }
            if (self.eat(.comma)) {
                f.stage = .arg_item;
                return;
            }
            f.stage = .order;
        },
        .order => {
            if (self.atKw(.order)) {
                f.stage = .order_done;
                try pushFrame(self, .{ .order = .{} });
                return;
            }
            f.stage = .separator_done;
            return;
        },
        .order_done => {
            f.call.order_by = self.res_order_list;
            f.stage = .separator_done;
        },
        .separator_done => {
            // GROUP_CONCAT(x [ORDER BY ...]
            // SEPARATOR '...') is a MySQL form.
            if (@TypeOf(self.*).dialect_desc.mysql_fragments and
                f.name.parts.len == 1 and self.atWord("separator"))
            {
                const called = self.interner.str(f.name.parts.constItems()[0].id);
                if (!std.ascii.eqlIgnoreCase(called, "group_concat"))
                    return self.fail(.unexpected_token, "')'");
                _ = self.advance(); // SEPARATOR
                const t = try self.expect(.string, "separator string");
                f.call.separator = try self.decodeStringConcat(t);
            }
            f.stage = .close;
        },
        .close => {
            const close = try self.expect(.rparen, "')'");
            f.call.span = f.name.span.join(close.span);
            f.stage = .suffix_done;
            try pushFrame(self, .{ .suffix = .{ .call = f.call } });
        },
        .suffix_done => {
            popFrame(self);
        },
    }
}

pub const ArgFrame = struct {
    stage: enum { start, expr_done, named_done, variadic_done } = .start,
    name: Name = undefined,
    fat_arrow: bool = false,
};

fn stepArg(self: anytype, f: *ArgFrame) Error!void {
    switch (f.stage) {
        .start => {
            // VARIADIC expr (PostgreSQL): the
            // array argument of a variadic call.
            // It must be the last argument; the
            // call frame rejects a comma after it.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.variadic)) {
                _ = self.advance(); // VARIADIC
                f.stage = .variadic_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            // Named notation: name := expr or name =>
            // expr. A PostgreSQL form.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atLooseNameStart() and
                (self.peek(1).kind == .colon_eq or self.peek(1).kind == .fat_arrow))
            {
                f.name = try self.parseName();
                const op = self.advance();
                f.fat_arrow = op.kind == .fat_arrow;
                f.stage = .named_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            f.stage = .expr_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .expr_done => {
            self.res_arg = .{ .expr = self.res_expr.? };
            popFrame(self);
        },
        .named_done => {
            self.res_arg = .{ .named = .{ .name = f.name, .value = self.res_expr.?, .fat_arrow = f.fat_arrow } };
            popFrame(self);
        },
        .variadic_done => {
            self.res_arg = .{ .variadic = self.res_expr.? };
            popFrame(self);
        },
    }
}

pub const SuffixFrame = struct {
    stage: enum { start, within_done, filter, filter_done, over, over_done } = .start,
    call: ast.FunctionCall,
};

fn stepSuffix(self: anytype, f: *SuffixFrame) Error!void {
    switch (f.stage) {
        .start => {
            if (isMergeActionCall(self, f.call.name) and
                ((self.atKw(.within) and self.peekKw(1) == .group) or
                    (self.atKw(.filter) and self.peek(1).kind == .lparen) or
                    (self.atKw(.over) and
                        (self.peek(1).kind == .lparen or self.peekNameStart(1)))))
            {
                return self.fail(.unexpected_token, "end of MERGE_ACTION()");
            }
            // Suffix keywords start a suffix only in
            // their construct form; otherwise they are
            // fallback identifiers (an alias such as
            // "sum(a) filter" in SQLite).
            if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.within) and self.peekKw(1) == .group) {
                _ = self.advance();
                _ = try self.expectKw(.group, "GROUP");
                _ = try self.expect(.lparen, "'('");
                f.stage = .within_done;
                try pushFrame(self, .{ .order = .{} });
                return;
            }
            f.stage = .filter;
        },
        .within_done => {
            f.call.within_group = self.res_order_list;
            const close = try self.expect(.rparen, "')'");
            f.call.span = f.call.span.join(close.span);
            f.stage = .filter;
        },
        .filter => {
            if (self.atKw(.filter) and self.peek(1).kind == .lparen) {
                _ = self.advance();
                _ = try self.expect(.lparen, "'('");
                _ = try self.expectKw(.where, "WHERE");
                f.stage = .filter_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            f.stage = .over;
        },
        .filter_done => {
            f.call.filter = self.res_expr;
            const close = try self.expect(.rparen, "')'");
            f.call.span = f.call.span.join(close.span);
            f.stage = .over;
        },
        .over => {
            if (self.atKw(.over) and (self.peek(1).kind == .lparen or self.peekNameStart(1) or self.peek(1).kind == .string)) {
                _ = self.advance();
                f.stage = .over_done;
                try pushFrame(self, .{ .window = .{} });
                return;
            }
            self.res_call = f.call;
            popFrame(self);
        },
        .over_done => {
            f.call.over = self.res_window;
            f.call.span = f.call.span.join(f.call.over.?.span);
            self.res_call = f.call;
            popFrame(self);
        },
    }
}

pub const CaseFrame = struct {
    stage: enum { start, operand_done, when_loop, cond_done, result_done, else_check, else_done, end } = .start,
    start_span: Span = undefined,
    operand: ?*Expr = null,
    whens: SmallVector(Expr.When, 4) = .{},
    cond: ?*Expr = null,
    else_: ?*Expr = null,
};

fn stepCase(self: anytype, f: *CaseFrame) Error!void {
    switch (f.stage) {
        .start => {
            const start = self.advance(); // CASE
            f.start_span = start.span;
            if (!self.atKw(.when)) {
                f.stage = .operand_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            f.stage = .when_loop;
        },
        .operand_done => {
            f.operand = self.res_expr;
            f.stage = .when_loop;
        },
        .when_loop => {
            if (self.eatKw(.when)) {
                f.stage = .cond_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            if (f.whens.len == 0) return self.fail(.unexpected_token, "WHEN");
            f.stage = .else_check;
        },
        .cond_done => {
            f.cond = self.res_expr;
            _ = try self.expectKw(.then, "THEN");
            f.stage = .result_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .result_done => {
            try f.whens.append(self.arena, .{ .condition = f.cond.?, .result = self.res_expr.? });
            f.stage = .when_loop;
        },
        .else_check => {
            if (self.eatKw(.else_)) {
                f.stage = .else_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            f.stage = .end;
        },
        .else_done => {
            f.else_ = self.res_expr;
            f.stage = .end;
        },
        .end => {
            const end_tok = try self.expectKw(.end, "END");
            self.res_expr = try self.makeExpr(f.start_span.join(end_tok.span), .{ .case_ = .{
                .operand = f.operand,
                .whens = f.whens,
                .else_ = f.else_,
            } });
            popFrame(self);
        },
    }
}

pub const CastFrame = struct {
    stage: enum { start, expr_done } = .start,
    start_span: Span = undefined,
};

fn stepCast(self: anytype, f: *CastFrame) Error!void {
    switch (f.stage) {
        .start => {
            const start = self.advance(); // CAST
            f.start_span = start.span;
            _ = try self.expect(.lparen, "'('");
            f.stage = .expr_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .expr_done => {
            const expr = self.res_expr.?;
            _ = try self.expectKw(.as, "AS");
            // SQLite permits an empty type name in
            // CAST; PostgreSQL requires one.
            const ty = try self.parseTypeName(
                @TypeOf(self.*).dialect_desc.pg_fragments or
                    @TypeOf(self.*).dialect_desc.mysql_fragments,
                .type_name,
            );
            const close = try self.expect(.rparen, "')'");
            self.res_expr = try self.makeExpr(f.start_span.join(close.span), .{ .cast = .{ .expr = expr, .type_name = ty } });
            popFrame(self);
        },
    }
}

pub const ExtractFrame = struct {
    stage: enum { start, src_done } = .start,
    start_span: Span = undefined,
    field: Name = undefined,
};

fn stepExtract(self: anytype, f: *ExtractFrame) Error!void {
    switch (f.stage) {
        .start => {
            const start = self.advance(); // EXTRACT
            f.start_span = start.span;
            _ = try self.expect(.lparen, "'('");
            f.field = blk: {
                if (self.at(.string)) {
                    const t = self.advance();
                    break :blk try self.internName(t.span, try self.decodeString(t));
                }
                break :blk if (@TypeOf(self.*).dialect_desc.mysql_fragments)
                    try self.parseNameLoose()
                else
                    try self.parseName();
            };
            _ = try self.expectKw(.from, "FROM");
            f.stage = .src_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .src_done => {
            const source = self.res_expr.?;
            const close = try self.expect(.rparen, "')'");
            self.res_expr = try self.makeExpr(f.start_span.join(close.span), .{ .extract = .{ .field = f.field, .source = source } });
            popFrame(self);
        },
    }
}

pub const SubstringFrame = struct {
    stage: enum { start, string_done, from_done, for_done, for_only_done, similar_pattern_done, similar_escape_done, close_sub, arg_item, close_call, suffix_done } = .start,
    start_span: Span = undefined,
    string: ?*Expr = null,
    from: ?*Expr = null,
    for_: ?*Expr = null,
    similar_pattern: ?*Expr = null,
    similar_escape: ?*Expr = null,
    args: SmallVector(ast.FunctionCall.Arg, 4) = .{},
};

fn stepSubstring(self: anytype, f: *SubstringFrame) Error!void {
    switch (f.stage) {
        .start => {
            const start = self.advance(); // SUBSTRING
            f.start_span = start.span;
            _ = try self.expect(.lparen, "'('");
            f.stage = .string_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .string_done => {
            f.string = self.res_expr;
            if (self.eatKw(.from)) {
                f.stage = .from_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            if (self.eatKw(.for_)) {
                f.stage = .for_only_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            if (self.eatKw(.similar)) {
                f.stage = .similar_pattern_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            // Comma form: an ordinary function call.
            try f.args.append(self.arena, .{ .expr = f.string.? });
            if (self.eat(.comma)) {
                f.stage = .arg_item;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            f.stage = .close_call;
        },
        .from_done => {
            f.from = self.res_expr;
            if (self.eatKw(.for_)) {
                f.stage = .for_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            f.stage = .close_sub;
        },
        .for_done => {
            f.for_ = self.res_expr;
            f.stage = .close_sub;
        },
        .for_only_done => {
            f.for_ = self.res_expr;
            f.stage = .close_sub;
        },
        .similar_pattern_done => {
            f.similar_pattern = self.res_expr;
            _ = try self.expectKw(.escape, "ESCAPE");
            f.stage = .similar_escape_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .similar_escape_done => {
            f.similar_escape = self.res_expr;
            f.stage = .close_sub;
        },
        .close_sub => {
            const close = try self.expect(.rparen, "')'");
            const similar: ?ast.Expr.Substring.Similar = if (f.similar_pattern) |pattern|
                .{ .pattern = pattern, .escape = f.similar_escape.? }
            else
                null;
            self.res_expr = try self.makeExpr(f.start_span.join(close.span), .{ .substring = .{ .string = f.string.?, .from = f.from, .for_ = f.for_, .similar = similar } });
            popFrame(self);
        },
        .arg_item => {
            try f.args.append(self.arena, .{ .expr = self.res_expr.? });
            if (self.eat(.comma)) {
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            f.stage = .close_call;
        },
        .close_call => {
            const close = try self.expect(.rparen, "')'");
            const name: QualifiedName = .{
                .span = f.start_span,
                .parts = blk: {
                    var p: SmallVector(Name, 2) = .{};
                    try p.append(self.arena, try self.internName(f.start_span, "substring"));
                    break :blk p;
                },
            };
            f.stage = .suffix_done;
            try pushFrame(self, .{ .suffix = .{ .call = .{
                .span = f.start_span.join(close.span),
                .name = name,
                .args = f.args,
            } } });
        },
        .suffix_done => {
            const call = self.res_call.?;
            self.res_expr = try self.makeExpr(call.span, .{ .function_call = try self.create(ast.FunctionCall, call) });
            popFrame(self);
        },
    }
}

pub const TrimFrame = struct {
    stage: enum { start, first_done, source_done, close } = .start,
    start_span: Span = undefined,
    mode: @FieldType(Expr.Trim, "mode") = .both,
    chars: ?*Expr = null,
    first: ?*Expr = null,
    source: ?*Expr = null,
};

fn stepTrim(self: anytype, f: *TrimFrame) Error!void {
    switch (f.stage) {
        .start => {
            const start = self.advance(); // TRIM
            f.start_span = start.span;
            _ = try self.expect(.lparen, "'('");
            var has_mode = false;
            if (self.atKw(.both) or self.atKw(.leading) or self.atKw(.trailing)) {
                const kw = self.curKw().?;
                _ = self.advance();
                f.mode = switch (kw) {
                    .leading => .leading,
                    .trailing => .trailing,
                    else => .both,
                };
                has_mode = true;
            }
            if (has_mode and self.eatKw(.from)) {
                f.stage = .source_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            f.stage = .first_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .first_done => {
            f.first = self.res_expr;
            if (self.eatKw(.from)) {
                f.chars = f.first;
                f.stage = .source_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            f.source = f.first;
            f.stage = .close;
        },
        .source_done => {
            f.source = self.res_expr;
            f.stage = .close;
        },
        .close => {
            const close = try self.expect(.rparen, "')'");
            self.res_expr = try self.makeExpr(f.start_span.join(close.span), .{ .trim = .{ .mode = f.mode, .chars = f.chars, .source = f.source.? } });
            popFrame(self);
        },
    }
}

pub const PositionFrame = struct {
    stage: enum { start, sub_done, string_done } = .start,
    start_span: Span = undefined,
    sub: ?*Expr = null,
};

fn stepPosition(self: anytype, f: *PositionFrame) Error!void {
    switch (f.stage) {
        .start => {
            const start = self.advance(); // POSITION
            f.start_span = start.span;
            _ = try self.expect(.lparen, "'('");
            // The first operand stops at IN (binding
            // power 30).
            f.stage = .sub_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = ast.bp.above_comparison } });
        },
        .sub_done => {
            f.sub = self.res_expr;
            _ = try self.expectKw(.in_, "IN");
            f.stage = .string_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .string_done => {
            const string = self.res_expr.?;
            const close = try self.expect(.rparen, "')'");
            self.res_expr = try self.makeExpr(f.start_span.join(close.span), .{ .position = .{ .substring = f.sub.?, .string = string } });
            popFrame(self);
        },
    }
}

pub const OverlayFrame = struct {
    stage: enum { start, string_done, placing_done, from_done, for_done, close } = .start,
    start_span: Span = undefined,
    string: ?*Expr = null,
    placing: ?*Expr = null,
    from: ?*Expr = null,
    for_: ?*Expr = null,
};

fn stepOverlay(self: anytype, f: *OverlayFrame) Error!void {
    switch (f.stage) {
        .start => {
            const start = self.advance(); // OVERLAY
            f.start_span = start.span;
            _ = try self.expect(.lparen, "'('");
            f.stage = .string_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .string_done => {
            f.string = self.res_expr;
            _ = try self.expectKw(.placing, "PLACING");
            f.stage = .placing_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .placing_done => {
            f.placing = self.res_expr;
            _ = try self.expectKw(.from, "FROM");
            f.stage = .from_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .from_done => {
            f.from = self.res_expr;
            if (self.eatKw(.for_)) {
                f.stage = .for_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            f.stage = .close;
        },
        .for_done => {
            f.for_ = self.res_expr;
            f.stage = .close;
        },
        .close => {
            const close = try self.expect(.rparen, "')'");
            self.res_expr = try self.makeExpr(f.start_span.join(close.span), .{ .overlay = .{ .string = f.string.?, .placing = f.placing.?, .from = f.from.?, .for_ = f.for_ } });
            popFrame(self);
        },
    }
}

// -- clause frames ------------------------------------
// Select items, group items, windows, ORDER BY,
// LIMIT, and VALUES rows parse on frames like the
// rest of the query grammar, so clause expressions
// (which may carry subqueries) never recurse on
// the call stack per nesting level.

pub const SelectItemFrame = struct {
    stage: enum { start, expr_done } = .start,
};

/// True when the token at `offset` ends a select
/// item, so a qualified star before it is the
/// expansion form rather than a whole-row
/// expression.
fn starItemEnds(self: anytype, offset: usize) bool {
    const t = self.peek(offset);
    switch (t.kind) {
        .comma, .rparen, .semicolon, .eof => return true,
        .word => {
            const kw = t.keyword orelse return false;
            return switch (kw) {
                .from,
                .where,
                .group,
                .order,
                .limit,
                .offset,
                .fetch,
                .for_,
                .union_,
                .intersect,
                .except,
                .returning,
                .window,
                .having,
                .into,
                .on,
                .using,
                .join,
                .inner,
                .left,
                .right,
                .full,
                .cross,
                .natural,
                => true,
                else => false,
            };
        },
        else => return false,
    }
}

fn stepSelectItem(self: anytype, f: *SelectItemFrame) Error!void {
    switch (f.stage) {
        .start => {
            if (self.at(.star)) {
                const t = self.advance();
                self.res_select_item = .{ .span = t.span, .kind = .star };
                popFrame(self);
                return;
            }
            // Parenthesized qualified star: (name).*
            // is a PostgreSQL form; SQLite rejects it.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and self.at(.lparen) and self.peek(1).kind == .word) {
                var i: usize = 1;
                var ok = true;
                while (true) {
                    const t = self.peek(i);
                    switch (t.kind) {
                        .word, .quoted_ident, .u_ident, .backtick_ident => {},
                        else => {
                            ok = false;
                            break;
                        },
                    }
                    i += 1;
                    if (self.peek(i).kind == .dot) {
                        i += 1;
                        continue;
                    }
                    break;
                }
                if (ok and self.peek(i).kind == .rparen and
                    self.peek(i + 1).kind == .dot and self.peek(i + 2).kind == .star and
                    starItemEnds(self, i + 3))
                {
                    _ = self.advance(); // (
                    const qn = try self.parseQualifiedName();
                    _ = try self.expect(.rparen, "')'");
                    _ = try self.expect(.dot, "'.'");
                    const star = try self.expect(.star, "'*'");
                    self.res_select_item = .{ .span = qn.span.join(star.span), .kind = .{ .qualified_star = qn } };
                    popFrame(self);
                    return;
                }
            }
            // Qualified star: name (. name)* . *
            if (self.atLooseNameStart() or self.at(.string)) {
                var i: usize = 0;
                var is_star = false;
                var star_parts: usize = 0;
                scan: while (true) {
                    const t = self.peek(i);
                    switch (t.kind) {
                        .word, .quoted_ident, .u_ident, .backtick_ident, .bracket_ident, .string, .u_string => {},
                        else => break :scan,
                    }
                    i += 1;
                    star_parts += 1;
                    if (self.peek(i).kind == .dot) {
                        if (self.peek(i + 1).kind == .star) {
                            // The expansion form stands
                            // only where the item ends:
                            // `t.* AS x`, `t.* x`, and
                            // `t.*::text` are whole-row
                            // expressions with an alias
                            // or operator. A dotted star
                            // with several parts is not
                            // a SQLite form at all.
                            is_star = starItemEnds(self, i + 2) and
                                (@TypeOf(self.*).dialect_desc.pg_fragments or star_parts == 1);
                            break :scan;
                        }
                        i += 1;
                        continue :scan;
                    }
                    break :scan;
                }
                if (is_star) {
                    const qn = if (self.at(.string))
                        try self.parseQualifiedNameOrString()
                    else
                        try self.parseQualifiedName();
                    _ = try self.expect(.dot, "'.'");
                    const star = try self.expect(.star, "'*'");
                    self.res_select_item = .{ .span = qn.span.join(star.span), .kind = .{ .qualified_star = qn } };
                    popFrame(self);
                    return;
                }
            }
            f.stage = .expr_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .expr_done => {
            const e = self.res_expr.?;
            const alias = try self.parseOptionalAlias();
            const span = if (alias) |a| e.span.join(a.span) else e.span;
            self.res_select_item = .{ .span = span, .kind = .{ .expr = .{ .expr = e, .alias = alias } } };
            popFrame(self);
        },
    }
}

pub const GroupItemFrame = struct {
    stage: enum { start, expr_done } = .start,
};

fn stepGroupItem(self: anytype, f: *GroupItemFrame) Error!void {
    switch (f.stage) {
        .start => {
            // ROLLUP, CUBE, GROUPING SETS, and the
            // empty grouping set are a dialect hook
            // (PostgreSQL).
            {
                var ctx = self.hookCtx();
                if (try @TypeOf(self.*).Hooks.tryParseGroupItem(&ctx)) |item| {
                    self.res_group_item = item;
                    popFrame(self);
                    return;
                }
            }
            f.stage = .expr_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .expr_done => {
            self.res_group_item = .{ .expr = self.res_expr.? };
            popFrame(self);
        },
    }
}

pub const WindowDefFrame = struct {
    stage: enum { start, window_done } = .start,
    name: Name = undefined,
};

fn stepWindowDef(self: anytype, f: *WindowDefFrame) Error!void {
    switch (f.stage) {
        .start => {
            f.name = try self.parseNameOrString();
            _ = try self.expectKw(.as, "AS");
            // A WINDOW definition is always
            // parenthesized; the bare-name form is an
            // OVER reference.
            if (!self.at(.lparen)) return self.fail(.unexpected_token, "'('");
            f.stage = .window_done;
            try pushFrame(self, .{ .window = .{} });
        },
        .window_done => {
            const window = self.res_window.?;
            self.res_window_def = .{
                .span = f.name.span.join(window.span),
                .name = f.name,
                .window = window,
            };
            popFrame(self);
        },
    }
}

pub const WindowFrame = struct {
    stage: enum { start, partition_item, partition_done, order_push, order_done, frame_start, bound_start_expr_done, frame_start_done, bound_end_expr_done, frame_end_done, close } = .start,
    window: ast.Window = undefined,
    open_span: Span = undefined,
    bound_is_start: bool = true,
    frame: ast.Window.Frame = undefined,
};

fn stepWindow(self: anytype, f: *WindowFrame) Error!void {
    switch (f.stage) {
        .start => {
            if (!self.at(.lparen)) {
                const name = try self.parseNameOrString();
                self.res_window = .{ .span = name.span, .name = name };
                popFrame(self);
                return;
            }
            const open = self.advance();
            f.open_span = open.span;
            f.window = .{ .span = open.span, .name = null };
            if ((self.atLooseNameStart() or self.at(.string)) and !self.atKw(.partition) and !self.atKw(.order) and
                !self.atKw(.range) and !self.atKw(.rows) and !self.atKw(.groups))
            {
                f.window.name = try self.parseNameOrString();
            }
            if (self.eatKw(.partition)) {
                _ = try self.expectKw(.by, "BY");
                f.stage = .partition_item;
                return;
            }
            f.stage = .order_push;
        },
        .partition_item => {
            f.stage = .partition_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .partition_done => {
            try f.window.partition_by.append(self.arena, self.res_expr.?);
            if (self.eat(.comma)) {
                f.stage = .partition_item;
                return;
            }
            f.stage = .order_push;
        },
        .order_push => {
            if (self.atKw(.order)) {
                f.stage = .order_done;
                try pushFrame(self, .{ .order = .{} });
                return;
            }
            f.stage = .frame_start;
        },
        .order_done => {
            f.window.order_by = self.res_order_list;
            f.stage = .frame_start;
        },
        .frame_start => {
            if (self.atKw(.range) or self.atKw(.rows) or self.atKw(.groups)) {
                const unit_tok = self.advance();
                f.frame = .{
                    .unit = switch (unit_tok.keyword.?) {
                        .range => .range,
                        .rows => .rows,
                        else => .groups,
                    },
                    .start = undefined,
                    .end = null,
                    .exclude = null,
                };
                f.bound_is_start = true;
                if (self.eatKw(.between)) {
                    f.stage = .frame_start_done;
                    try stepFrameBound(self, f, true);
                    return;
                }
                f.stage = .frame_end_done;
                try stepFrameBound(self, f, true);
                return;
            }
            f.stage = .close;
        },
        .bound_start_expr_done => {
            try finishBoundExpr(self, f, true);
            f.stage = .frame_start_done;
        },
        .frame_start_done => {
            _ = try self.expectKw(.and_, "AND");
            f.bound_is_start = false;
            f.stage = .frame_end_done;
            try stepFrameBound(self, f, false);
        },
        .bound_end_expr_done => {
            try finishBoundExpr(self, f, f.bound_is_start);
            f.stage = .frame_end_done;
        },
        .frame_end_done => {
            // The start bound must not follow the end
            // bound in frame order; a single-bound
            // frame ends at CURRENT ROW. SQLite
            // rejects out-of-order bounds.
            const start_rank = @TypeOf(self.*).frameBoundRank(f.frame.start);
            const end_rank = if (f.frame.end) |end| @TypeOf(self.*).frameBoundRank(end) else @TypeOf(self.*).frameBoundRank(.current_row);
            if (start_rank > end_rank) {
                return self.fail(.unexpected_token, if (f.frame.end != null) "frame end bound" else "frame start bound");
            }
            if (self.eatKw(.exclude)) {
                switch (self.curKw() orelse return self.fail(.unexpected_token, "CURRENT ROW, GROUP, TIES, or NO OTHERS")) {
                    .current => {
                        _ = self.advance();
                        _ = try self.expectKw(.row, "ROW");
                        f.frame.exclude = .current_row;
                    },
                    .group => {
                        _ = self.advance();
                        f.frame.exclude = .group;
                    },
                    .ties => {
                        _ = self.advance();
                        f.frame.exclude = .ties;
                    },
                    .no => {
                        _ = self.advance();
                        _ = try self.expectKw(.others, "OTHERS");
                        f.frame.exclude = .no_others;
                    },
                    else => return self.fail(.unexpected_token, "CURRENT ROW, GROUP, TIES, or NO OTHERS"),
                }
            }
            f.window.frame = f.frame;
            f.stage = .close;
        },
        .close => {
            const close = try self.expect(.rparen, "')'");
            f.window.span = f.open_span.join(close.span);
            self.res_window = f.window;
            popFrame(self);
        },
    }
}

/// Parse one frame bound into the window frame's
/// start or end slot. Keyword bounds complete
/// immediately, leaving the frame at the caller's
/// bound-done stage; an expression bound pushes a
/// Bp frame and resumes at a bound-expr-done stage.
fn stepFrameBound(self: anytype, f: *WindowFrame, is_start: bool) Error!void {
    if (self.curKw()) |bound_kw| switch (bound_kw) {
        .unbounded => {
            _ = self.advance();
            switch (self.curKw() orelse return self.fail(.unexpected_token, "PRECEDING or FOLLOWING")) {
                .preceding => {
                    _ = self.advance();
                    if (!is_start) return self.fail(.unexpected_token, "frame end bound");
                    setBound(f, is_start, .unbounded_preceding);
                    return;
                },
                .following => {
                    _ = self.advance();
                    if (is_start) return self.fail(.unexpected_token, "frame start bound");
                    setBound(f, is_start, .unbounded_following);
                    return;
                },
                else => return self.fail(.unexpected_token, "PRECEDING or FOLLOWING"),
            }
        },
        .current => {
            _ = self.advance();
            _ = try self.expectKw(.row, "ROW");
            setBound(f, is_start, .current_row);
            return;
        },
        else => {},
    };
    f.stage = if (is_start and f.stage == .frame_start_done) .bound_start_expr_done else .bound_end_expr_done;
    try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
}

fn finishBoundExpr(self: anytype, f: *WindowFrame, is_start: bool) Error!void {
    const e = self.res_expr.?;
    switch (self.curKw() orelse return self.fail(.unexpected_token, "PRECEDING or FOLLOWING")) {
        .preceding => {
            _ = self.advance();
            setBound(f, is_start, .{ .preceding = e });
        },
        .following => {
            _ = self.advance();
            setBound(f, is_start, .{ .following = e });
        },
        else => return self.fail(.unexpected_token, "PRECEDING or FOLLOWING"),
    }
}

fn setBound(f: *WindowFrame, is_start: bool, bound: ast.Window.Bound) void {
    if (is_start) {
        f.frame.start = bound;
    } else {
        f.frame.end = bound;
    }
}

pub const OrderFrame = struct {
    stage: enum { start, item, item_done } = .start,
    items: SmallVector(ast.OrderItem, 2) = .{},
    item: ast.OrderItem = undefined,
};

fn stepOrder(self: anytype, f: *OrderFrame) Error!void {
    switch (f.stage) {
        .start => {
            _ = try self.expectKw(.order, "ORDER");
            _ = try self.expectKw(.by, "BY");
            f.stage = .item;
        },
        .item => {
            f.stage = .item_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .item_done => {
            const e = self.res_expr.?;
            f.item = .{ .span = e.span, .expr = e };
            try self.parseOrderTail(&f.item);
            try f.items.append(self.arena, f.item);
            if (self.eat(.comma)) {
                f.stage = .item;
                return;
            }
            self.res_order_list = f.items;
            popFrame(self);
        },
    }
}

pub const LimitFrame = struct {
    stage: enum { start, loop, first_done, count_done, offset_done } = .start,
    limit: ast.Limit = undefined,
    seen: bool = false,
    seen_limit: bool = false,
    seen_offset: bool = false,
    start_span: Span = undefined,
    first: ?*Expr = null,
};

fn checkMysqlLimitExpr(self: anytype, e: *Expr) Error!void {
    if (!@TypeOf(self.*).dialect_desc.mysql_fragments) return;
    if (e.kind != .literal or e.kind.literal != .number)
        return self.failAt(e.span, .unexpected_token, "integer literal in LIMIT");
    for (e.kind.literal.number) |c| {
        if (!std.ascii.isDigit(c))
            return self.failAt(e.span, .unexpected_token, "integer literal in LIMIT");
    }
}

fn stepLimit(self: anytype, f: *LimitFrame) Error!void {
    switch (f.stage) {
        .start => {
            f.limit = .{ .span = self.cur().span, .count = null, .offset = null };
            f.stage = .loop;
        },
        .loop => {
            // LIMIT and OFFSET in either order, plus
            // FETCH FIRST. One limit clause (LIMIT or
            // FETCH) and one OFFSET clause at most: a
            // repeat is a syntax error in both
            // dialects, never an overwrite.
            if (self.atKw(.limit)) {
                if (f.seen_limit) {
                    return self.fail(.unexpected_token, "duplicate LIMIT clause");
                }
                const start = self.advance();
                f.start_span = start.span;
                f.seen = true;
                f.seen_limit = true;
                // LIMIT ALL is a PostgreSQL form.
                if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.all)) {
                    f.limit.count = null;
                    f.limit.span = start.span.join(self.peek(0).span);
                    return;
                }
                f.stage = .first_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            if (self.atKw(.offset)) {
                // A bare OFFSET with no LIMIT is a
                // PostgreSQL form; SQLite requires
                // LIMIT.
                if (!f.seen and !@TypeOf(self.*).dialect_desc.pg_fragments) {
                    self.res_limit = if (f.seen) f.limit else null;
                    popFrame(self);
                    return;
                }
                if (f.seen_offset) {
                    return self.fail(.unexpected_token, "duplicate OFFSET clause");
                }
                const start = self.advance();
                f.start_span = start.span;
                f.seen = true;
                f.seen_offset = true;
                f.stage = .offset_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            // FETCH FIRST is a dialect hook
            // (PostgreSQL). FETCH is the limit clause
            // in its other spelling, so it cannot
            // follow LIMIT or another FETCH.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and
                f.seen_limit and self.atKw(.fetch))
            {
                return self.fail(.unexpected_token, "duplicate LIMIT clause");
            }
            {
                var ctx = self.hookCtx();
                if (try @TypeOf(self.*).Hooks.tryParseFetch(&ctx, &f.limit)) {
                    f.seen = true;
                    f.seen_limit = true;
                    return;
                }
            }
            self.res_limit = if (f.seen) f.limit else null;
            popFrame(self);
        },
        .first_done => {
            try checkMysqlLimitExpr(self, self.res_expr.?);
            f.first = self.res_expr;
            // LIMIT offset, count is a SQLite form;
            // PostgreSQL rejects LIMIT #,#.
            if ((@TypeOf(self.*).dialect_desc.sqlite_fragments or
                @TypeOf(self.*).dialect_desc.mysql_fragments) and
                self.eat(.comma))
            {
                f.limit.offset = f.first;
                f.seen_offset = true;
                f.stage = .count_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            }
            f.limit.count = f.first;
            f.limit.span = f.start_span.join(self.peek(0).span);
            f.stage = .loop;
        },
        .count_done => {
            try checkMysqlLimitExpr(self, self.res_expr.?);
            f.limit.count = self.res_expr;
            f.limit.span = f.start_span.join(self.peek(0).span);
            f.stage = .loop;
        },
        .offset_done => {
            try checkMysqlLimitExpr(self, self.res_expr.?);
            f.limit.offset = self.res_expr;
            _ = self.eatKw(.row) or self.eatKw(.rows);
            f.limit.span = f.start_span.join(f.limit.offset.?.span);
            f.stage = .loop;
        },
    }
}

pub const ValuesRowsFrame = struct {
    stage: enum { start, row, cell, cell_done } = .start,
    rows: SmallVector(SmallVector(*Expr, 4), 4) = .{},
    row: SmallVector(*Expr, 4) = .{},
    saved_default: bool = false,
};

fn stepValuesRows(self: anytype, f: *ValuesRowsFrame) Error!void {
    switch (f.stage) {
        .start => {
            _ = try self.expectKw(.values, "VALUES");
            f.stage = .row;
        },
        .row => {
            _ = try self.expect(.lparen, "'('");
            f.saved_default = self.allow_default;
            // DEFAULT in a VALUES row is a
            // PostgreSQL form; SQLite accepts
            // DEFAULT only in UPDATE SET.
            self.allow_default = @TypeOf(self.*).dialect_desc.pg_fragments;
            f.row = .{};
            f.stage = .cell;
        },
        .cell => {
            f.stage = .cell_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .cell_done => {
            try f.row.append(self.arena, self.res_expr.?);
            if (self.eat(.comma)) {
                f.stage = .cell;
                return;
            }
            self.allow_default = f.saved_default;
            _ = try self.expect(.rparen, "')'");
            try f.rows.append(self.arena, f.row);
            if (self.eat(.comma)) {
                f.stage = .row;
                return;
            }
            self.res_values_rows = try self.finishList(SmallVector(*Expr, 4), 4, &f.rows);
            popFrame(self);
        },
    }
}

test "frame stack: inline buffer covers ordinary depth, spill is chunked" {
    const testing = std.testing;
    var arena = std.heap.ArenaAllocator.init(testing.allocator);
    defer arena.deinit();
    const alloc = arena.allocator();

    var stack: FrameStack = .{};
    // Ordinary nesting stays in the inline buffer:
    // no chunk is carved from the arena.
    for (0..FrameStack.inline_capacity) |_| {
        try stack.push(alloc, .{ .with = .{} });
    }
    try testing.expect(!stack.spilled());
    try testing.expectEqual(@as(usize, 0), stack.chunks.len);

    // The first frame past the inline buffer carves
    // exactly one fixed-size chunk; the next
    // chunk_len - 1 frames reuse it.
    try stack.push(alloc, .{ .with = .{} });
    try testing.expect(stack.spilled());
    try testing.expectEqual(@as(usize, 1), stack.chunks.len);
    for (0..FrameStack.chunk_len - 1) |_| {
        try stack.push(alloc, .{ .with = .{} });
    }
    try testing.expectEqual(@as(usize, 1), stack.chunks.len);

    // Frame addresses never move across pushes.
    const first = stack.slot(0);
    const last = stack.top();
    try stack.push(alloc, .{ .with = .{} });
    try testing.expectEqual(@as(usize, 2), stack.chunks.len);
    try testing.expect(stack.slot(0) == first);
    try testing.expect(stack.slot(stack.len - 2) == last);
}
