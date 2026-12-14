//! The checker frame machine. Query, body, core,
//! table, and CTE checking run on an explicit frame
//! stack instead of C recursion, so call-stack use
//! is constant in query nesting depth: a 500-level
//! FROM nesting checks on heap frames, never on
//! the thread stack.
//!
//! The frame stack is owned by the checker context:
//! its inline buffer covers ordinary nesting with
//! no allocation, and spill chunks allocate from
//! the checker's allocator (the report arena at
//! runtime), reclaimed with it. Entry points push
//! a frame and run the machine back to the entry
//! stack length, so nested entries from expression
//! checking (subqueries) compose. Diagnostic order
//! matches the recursive formulation exactly: each
//! frame replicates its construct's checking order,
//! including alias and window-definition save and
//! restore at clause boundaries.

const std = @import("std");
const ast = @import("ast");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const expr_mod = @import("expr.zig");
const json_mod = @import("json.zig");
const xml_mod = @import("xml.zig");
const mysql_catalog = @import("mysql_catalog.zig");

const SmallVector = mem.SmallVector;
const CheckError = context_mod.CheckError;
const Scope = context_mod.Scope;
const QueryOutcome = context_mod.QueryOutcome;
const ExprInfo = context_mod.ExprInfo;
const AliasEntry = context_mod.AliasEntry;
const GroupCtx = context_mod.GroupCtx;
const WindowDefEntry = context_mod.WindowDefEntry;
const ColInfo = context_mod.ColInfo;
const ExprCtx = context_mod.ExprCtx;
const AliasMode = context_mod.AliasMode;
const ResultColumn = model.ResultColumn;
const Expr = ast.Expr;
const Query = ast.Query;
const Span = ast.Span;

const findBinding = context_mod.findBinding;
const findCte = context_mod.findCte;
const joinClasses = context_mod.joinClasses;
const parseOrdinal = context_mod.parseOrdinal;
const className = context_mod.className;
const isNullLiteral = context_mod.isNullLiteral;
const BuiltinFn = context_mod.BuiltinFn;
const lookupBuiltin = context_mod.lookupBuiltin;
const TypeClass = model.TypeClass;
const mergedInfo = expr_mod.mergedInfo;
const combineBinary = expr_mod.combineBinary;

/// Widening rank of a declared type within its
/// family: integers rank 1-3, datetimes 11-14.
/// Zero for types with no ranked family.
fn declaredRank(declared: []const u8) u8 {
    const ranks = [_]struct { name: []const u8, rank: u8 }{
        .{ .name = "smallint", .rank = 1 },
        .{ .name = "int", .rank = 2 },
        .{ .name = "integer", .rank = 2 },
        .{ .name = "bigint", .rank = 3 },
        .{ .name = "date", .rank = 11 },
        .{ .name = "time", .rank = 12 },
        .{ .name = "timestamp", .rank = 13 },
        .{ .name = "timestamp without time zone", .rank = 13 },
        .{ .name = "timestamptz", .rank = 14 },
        .{ .name = "timestamp with time zone", .rank = 14 },
    };
    for (ranks) |entry| {
        if (std.mem.eql(u8, declared, entry.name)) return entry.rank;
    }
    return 0;
}

/// Fold one branch's declared type into a join
/// accumulator: agreement or widening within one
/// ranked family survives, anything else clears it.
fn joinDeclared(declared: *[]const u8, rank: *u8, mixed: *bool, next: []const u8) void {
    if (next.len == 0 or mixed.*) return;
    const next_rank = declaredRank(next);
    if (declared.len == 0) {
        declared.* = next;
        rank.* = next_rank;
    } else if (std.mem.eql(u8, declared.*, next)) {
        // Agreeing declared type.
    } else if (next_rank != 0 and rank.* != 0 and
        (next_rank < 10) == (rank.* < 10))
    {
        if (next_rank > rank.*) {
            declared.* = next;
            rank.* = next_rank;
        }
    } else {
        mixed.* = true;
        declared.* = "";
    }
}

pub const Frame = union(enum) {
    query: QueryFrame,
    body: BodyFrame,
    core: CoreFrame,
    table: TableFrame,
    cte: CteFrame,
    first_branch: FirstBranchFrame,
    expr: ExprFrame,
    case_: CaseFrame,
    in_: InFrame,
    func: FuncFrame,
    window: WindowFrame,
    comparison: ComparisonFrame,
    group: GroupFrame,
    values: ValuesFrame,
};

/// Chunked frame stack: inline frames first, then
/// fixed-size chunks from the checker's allocator.
/// Frame addresses never move once pushed. The
/// inline capacity is smaller than the parser's:
/// checker frames carry select-item vectors and
/// are several KiB each, and the context holding
/// the stack lives on the call stack, so the
/// inline buffer is sized to cover ordinary
/// nesting (a few query levels at four frames
/// each) without crowding a 1 MiB thread stack.
pub const FrameStack = mem.FrameStack(Frame, 16, 128, .{ .comptime_pool_frames = mem.default_comptime_pool_frames });

fn pushFrame(self: anytype, frame: Frame) CheckError!void {
    try self.frames.push(self.alloc, frame);
}

fn popFrame(self: anytype) void {
    self.frames.len -= 1;
}

fn runMachine(self: anytype, target: usize) CheckError!void {
    while (self.frames.len > target) {
        try stepFrame(self);
    }
}

fn stepFrame(self: anytype) CheckError!void {
    const top = self.frames.top();
    switch (top.*) {
        .query => |*f| try stepQuery(self, f),
        .body => |*f| try stepBody(self, f),
        .core => |*f| try stepCore(self, f),
        .table => |*f| try stepTable(self, f),
        .cte => |*f| try stepCte(self, f),
        .first_branch => |*f| try stepFirstBranch(self, f),
        .expr => |*f| try stepExpr(self, f),
        .case_ => |*f| try stepCase(self, f),
        .in_ => |*f| try stepIn(self, f),
        .func => |*f| try stepFunc(self, f),
        .window => |*f| try stepWindow(self, f),
        .comparison => |*f| try stepComparison(self, f),
        .group => |*f| try stepGroup(self, f),
        .values => |*f| try stepValues(self, f),
    }
}

/// Run `frame` on the machine, returning when the
/// stack is back to its entry length.
fn enter(self: anytype, frame: Frame) CheckError!void {
    // Registers are assert-and-clear: a completed
    // frame's result is taken before any new entry,
    // so both registers are empty here.
    std.debug.assert(self.res_info == null);
    std.debug.assert(self.res_outcome == null);
    const target = self.frames.len;
    try pushFrame(self, frame);
    try runMachine(self, target);
}

// -- entry points -------------------------------------

pub fn checkQuery(self: anytype, query: *const Query, outer: ?*Scope) CheckError!QueryOutcome {
    try enter(self, .{ .query = .{ .query = query, .outer = outer } });
    const outcome = self.takeOutcome();
    // The dialect result-column cap (SQLite
    // SQLITE_MAX_COLUMN, PostgreSQL 1664) rejects a
    // wider result set at prepare time.
    if (self.dialect.max_result_columns) |cap| {
        if (outcome.cols.len > cap) {
            try self.fail(query.span, .constraint_violation, "", "too many columns in result set", .{});
        }
    }
    return outcome;
}

pub fn checkQueryBody(self: anytype, body: *const ast.QueryBody, scope: *Scope) CheckError!QueryOutcome {
    try enter(self, .{ .body = .{ .body = body, .scope = scope } });
    return self.takeOutcome();
}

pub fn checkSelectCore(self: anytype, core: *const ast.SelectCore, query_scope: *Scope) CheckError!QueryOutcome {
    try enter(self, .{ .core = .{ .core = core, .query_scope = query_scope } });
    return self.takeOutcome();
}

pub fn addTableExpr(self: anytype, scope: *Scope, table_expr: *const ast.TableExpr, query_scope: *Scope) CheckError!void {
    try enter(self, .{ .table = .{ .scope = scope, .te = table_expr, .query_scope = query_scope } });
}

pub fn registerCte(self: anytype, scope: *Scope, cte: ast.Cte, recursive: bool) CheckError!void {
    try enter(self, .{ .cte = .{ .scope = scope, .cte = cte, .recursive = recursive } });
}

pub fn checkQueryBodyFirstBranch(self: anytype, body: *const ast.QueryBody, scope: *Scope) CheckError!QueryOutcome {
    try enter(self, .{ .first_branch = .{ .body = body, .scope = scope } });
    return self.takeOutcome();
}

pub fn checkExpr(self: anytype, expr: *const Expr, scope: *Scope, ectx: ExprCtx) CheckError!ExprInfo {
    try enter(self, .{ .expr = .{ .expr = expr, .scope = scope, .ectx = ectx } });
    return self.takeInfo();
}

pub fn checkWindowSpec(self: anytype, window: ast.Window, scope: *Scope) CheckError!ExprInfo {
    try enter(self, .{ .window = .{ .window = window, .scope = scope } });
    return self.takeInfo();
}

// -- bounds -------------------------------------------

/// SQLite's SQLITE_MAX_COMPOUND_SELECT bound: the
/// most counted arms in one compound query.
pub const max_compound_arms: u32 = 500;
/// SQLite's FROM-clause term bound.
pub const max_from_terms: u32 = 200;
/// SQLite's join bound (the width of its table
/// bitmask).
pub const max_join_tables: u32 = 64;
/// A compound query holds at most `max_compound_arms`
/// counted arms.
/// Oracle-verified counting (SQLite 3.46): a SELECT
/// arm counts one; a VALUES arm counts one only
/// when it holds more than one row - a single-row
/// VALUES arm does not count, so a compound of
/// single-row VALUES arms is unbounded. Arms are
/// counted per query; a parenthesized arm is its
/// own query and counts separately when checked.
fn checkCompoundLimit(self: anytype, query: *const Query) CheckError!void {
    var counted: u32 = 0;
    var stack: SmallVector(*const ast.QueryBody, 8) = .{};
    defer stack.deinit(self.alloc);
    try stack.append(self.alloc, query.body);
    while (stack.len > 0) {
        const body = stack.constItems()[stack.len - 1];
        stack.len -= 1;
        switch (body.kind) {
            .set_op => |so| {
                try stack.append(self.alloc, so.left);
                try stack.append(self.alloc, so.right);
            },
            .select => counted += 1,
            .values => |rows| {
                if (rows.len != 1) counted += 1;
            },
            .paren => {},
        }
    }
    if (self.dialect.max_compound_arms) |cap| {
        if (counted > cap) {
            try self.fail(query.span, .too_many_compound_terms, "", "too many terms in compound SELECT", .{});
        }
    }
}

/// SQLite bounds a FROM clause at 200 terms and a
/// join at 64 tables (the width of its table
/// bitmask). Terms are the leaf table expressions
/// of the FROM list, parenthesized joins flattened.
fn checkFromLimits(self: anytype, core: *const ast.SelectCore) CheckError!void {
    if (core.from.len == 0) return;
    var terms: u32 = 0;
    var stack: SmallVector(*const ast.TableExpr, 8) = .{};
    defer stack.deinit(self.alloc);
    for (core.from.constItems()) |*te| try stack.append(self.alloc, te);
    while (stack.len > 0) {
        const te = stack.constItems()[stack.len - 1];
        stack.len -= 1;
        switch (te.kind) {
            .join => |join| {
                try stack.append(self.alloc, join.left);
                try stack.append(self.alloc, join.right);
            },
            .paren => |p| try stack.append(self.alloc, p.inner),
            else => terms += 1,
        }
    }
    const span = core.from.constItems()[0].span;
    // One diagnostic per FROM clause: SQLite reports
    // a single prepare error for the clause, so the
    // wider bound wins and the join bound applies
    // only below it.
    if (self.dialect.max_from_terms) |cap| {
        if (terms > cap) {
            try self.fail(span, .too_many_from_terms, "", "too many FROM clause terms, max: {d}", .{cap});
            return;
        }
    }
    if (self.dialect.max_join_tables) |cap| {
        if (terms > cap) {
            try self.fail(span, .too_many_from_terms, "", "at most {d} tables in a join", .{cap});
        }
    }
}

/// ORDER BY and LIMIT on a compound arm are a
/// semantic error in SQLite: the clauses belong
/// after the set operation.
fn checkArmClauses(self: anytype, body: *const ast.QueryBody) CheckError!void {
    if (!self.dialect.compound_arm_clauses_reject) return;
    if (body.kind != .paren) return;
    const inner = body.kind.paren;
    if (inner.order_by.len > 0) {
        try self.fail(body.span, .misplaced_clause, "", "ORDER BY clause should come after the set operation not before", .{});
    }
    if (inner.limit != null) {
        try self.fail(body.span, .misplaced_clause, "", "LIMIT clause should come after the set operation not before", .{});
    }
}

/// The LIMIT/OFFSET tail: the expression must not
/// reference columns, and strict dialects require
/// an integer-typed expression.
fn limitTail(self: anytype, expr: *const Expr, info: ExprInfo, what: []const u8) CheckError!void {
    if (info.refs.len > 0) {
        try self.fail(expr.span, .type_mismatch, "", "{s} must not reference columns", .{what});
        return;
    }
    if (self.dialect.limit_typing == .strict and !info.is_param and
        !context_mod.isNullLiteral(info))
    {
        const ok = switch (info.class) {
            .integer, .numeric, .real, .any => true,
            .text => if (info.literal) |lit|
                lit.is_string and context_mod.parsesAsIntegerLiteral(lit.text)
            else
                false,
            else => false,
        };
        if (!ok) {
            try self.fail(expr.span, .type_mismatch, "", "{s} must be an integer, found {s}", .{ what, className(info.class) });
        }
    }
}

// -- query frame --------------------------------------

pub const QueryFrame = struct {
    stage: enum { start, cte_item, cte_done, body_done, order_init, order_item, order_expr_done, limit_count, limit_count_done, limit_offset, limit_offset_done } = .start,
    query: *const Query,
    outer: ?*Scope,
    scope: *Scope = undefined,
    index: usize = 0,
    outcome: QueryOutcome = undefined,
    saved_aliases: []const AliasEntry = &.{},
    order_scope: *Scope = undefined,
    cur_expr: *const Expr = undefined,
    order_has_window: bool = false,
    cur_term: ast.OrderItem = undefined,
    has_collector: bool = false,
};

/// Finish a query level: pop its correlation
/// collector into the outcome and publish it.
fn finishQuery(self: anytype, f: *QueryFrame) CheckError!void {
    if (f.has_collector) {
        const collectors = self.outer_collectors.items();
        std.debug.assert(collectors.len > 0);
        const top = collectors[collectors.len - 1];
        f.outcome.outer_refs = try mem.finishSlice(
            self.alloc,
            context_mod.Resolved,
            top.refs.constItems(),
        );
        self.outer_collectors.len -= 1;
    }
    self.res_outcome = f.outcome;
    popFrame(self);
}

fn stepQuery(self: anytype, f: *QueryFrame) CheckError!void {
    switch (f.stage) {
        .start => {
            f.scope = try self.newScope(f.outer);
            if (f.outer) |outer| {
                var ids: SmallVector(u32, 8) = .{};
                var cur: ?*Scope = outer;
                while (cur) |level| : (cur = level.parent) {
                    for (level.bindings.constItems()) |binding| {
                        try ids.append(self.alloc, binding.id);
                    }
                }
                try self.outer_collectors.append(self.alloc, .{
                    .binding_ids = try mem.finishSlice(self.alloc, u32, ids.constItems()),
                });
                f.has_collector = true;
            }
            if (f.query.with != null) {
                f.stage = .cte_item;
                return;
            }
            try checkCompoundLimit(self, f.query);
            f.stage = .body_done;
            try pushFrame(self, .{ .body = .{ .body = f.query.body, .scope = f.scope } });
        },
        .cte_item => {
            const with = f.query.with.?;
            if (f.index >= with.ctes.len) {
                try checkCompoundLimit(self, f.query);
                f.stage = .body_done;
                try pushFrame(self, .{ .body = .{ .body = f.query.body, .scope = f.scope } });
                return;
            }
            f.stage = .cte_done;
            try pushFrame(self, .{ .cte = .{ .scope = f.scope, .cte = with.ctes.constItems()[f.index], .recursive = with.recursive } });
        },
        .cte_done => {
            f.index += 1;
            f.stage = .cte_item;
        },
        .body_done => {
            f.outcome = self.takeOutcome();
            f.stage = .order_init;
        },
        .order_init => {
            if (self.dialect.distinct_on_order_rule and
                f.outcome.distinct_on_keys.len > 0 and f.query.order_by.len > 0)
            {
                const terms = f.query.order_by.constItems();
                for (f.outcome.distinct_on_keys, 0..) |key, i| {
                    var matches = false;
                    if (i < terms.len) {
                        const term = terms[i];
                        if (term.expr.kind == .literal and term.expr.kind.literal == .number) {
                            if (parseOrdinal(term.expr.kind.literal.number)) |ordinal| {
                                if (ordinal >= 1 and ordinal <= f.outcome.item_keys.len and
                                    std.mem.eql(u8, f.outcome.item_keys[ordinal - 1], key))
                                {
                                    matches = true;
                                }
                            }
                        } else if (std.mem.eql(u8, try self.exprKey(term.expr), key)) {
                            matches = true;
                        }
                    }
                    if (!matches) {
                        try self.fail(f.query.span, .constraint_violation, "", "SELECT DISTINCT ON expressions must match initial ORDER BY expressions", .{});
                        break;
                    }
                }
            }
            if (f.query.order_by.len == 0) {
                f.stage = .limit_count;
                return;
            }
            f.saved_aliases = self.aliases;
            self.aliases = try self.resultAliases(f.outcome.cols);
            const empty_scope = try self.newScope(null);
            f.order_scope = f.outcome.order_scope orelse empty_scope;
            f.index = 0;
            f.stage = .order_item;
        },
        .order_item => {
            const terms = f.query.order_by.constItems();
            if (f.index >= terms.len) {
                std.debug.assert(self.aliases.len == f.outcome.cols.len);
                self.aliases = f.saved_aliases;
                f.stage = .limit_count;
                return;
            }
            const term = terms[f.index];
            f.index += 1;
            if (term.expr.kind == .literal and term.expr.kind.literal == .number) {
                if (parseOrdinal(term.expr.kind.literal.number)) |ordinal| {
                    if (ordinal < 1 or ordinal > f.outcome.cols.len) {
                        try self.fail(term.expr.span, .ordinal_out_of_range, term.expr.kind.literal.number, "ORDER BY position {d} is out of range (1..{d})", .{ ordinal, f.outcome.cols.len });
                    } else {
                        const rc = f.outcome.cols[ordinal - 1];
                        try self.validateCollationUse(.{
                            .collation = rc.collation,
                            .collation_span = rc.collation_span,
                        });
                        try self.validateOrderUsing(term, .{ .class = rc.class, .nullable = rc.nullable });
                    }
                    return;
                }
            }
            f.cur_expr = term.expr;
            f.cur_term = term;
            f.stage = .order_expr_done;
            try pushFrame(self, .{ .expr = .{ .expr = term.expr, .scope = f.order_scope, .ectx = .{ .allow_agg = true, .allow_window = true, .alias_mode = .first } } });
        },
        .order_expr_done => {
            const info = self.takeInfo();
            if (info.has_window) f.order_has_window = true;
            try self.validateCollationUse(info);
            try self.validateOrderUsing(f.cur_term, info);
            if (f.outcome.group) |group| {
                try self.checkGrouped(f.cur_expr, info, group, "ORDER BY");
            } else if (f.outcome.has_agg and self.dialect.grouped_columns_required) {
                for (info.refs.constItems()) |ref| {
                    if (!ref.in_agg) {
                        try self.fail(f.cur_expr.span, .ungrouped_column, ref.resolved.display, "column {s} must appear in GROUP BY or be used in an aggregate (ORDER BY)", .{ref.resolved.display});
                        break;
                    }
                }
            }
            f.stage = .order_item;
        },
        .limit_count => {
            if (f.query.limit) |limit| {
                if (limit.with_ties and f.query.order_by.len == 0) {
                    try self.fail(limit.span, .constraint_violation, "", "WITH TIES cannot be specified without ORDER BY clause", .{});
                }
                if (limit.count) |count| {
                    f.cur_expr = count;
                    f.stage = .limit_count_done;
                    try pushFrame(self, .{ .expr = .{ .expr = count, .scope = f.outcome.order_scope orelse f.scope, .ectx = .{ .allow_agg = false, .allow_window = false } } });
                    return;
                }
            }
            f.stage = .limit_offset;
        },
        .limit_count_done => {
            try limitTail(self, f.cur_expr, self.takeInfo(), "LIMIT");
            f.stage = .limit_offset;
        },
        .limit_offset => {
            if (f.query.limit) |limit| {
                if (limit.offset) |offset| {
                    f.cur_expr = offset;
                    f.stage = .limit_offset_done;
                    try pushFrame(self, .{ .expr = .{ .expr = offset, .scope = f.outcome.order_scope orelse f.scope, .ectx = .{ .allow_agg = false, .allow_window = false } } });
                    return;
                }
            }
            try self.validateLocking(f.query, f.scope, f.outcome, f.order_has_window);
            try finishQuery(self, f);
        },
        .limit_offset_done => {
            try limitTail(self, f.cur_expr, self.takeInfo(), "OFFSET");
            try self.validateLocking(f.query, f.scope, f.outcome, f.order_has_window);
            try finishQuery(self, f);
        },
    }
}

// -- body frame ---------------------------------------

pub const BodyFrame = struct {
    stage: enum { start, done, left_done, right, right_done } = .start,
    body: *const ast.QueryBody,
    scope: *Scope,
    spine: SmallVector(*const ast.QueryBody, 8) = .{},
    left: QueryOutcome = undefined,
    i: usize = 0,
};

fn stepBody(self: anytype, f: *BodyFrame) CheckError!void {
    switch (f.stage) {
        .start => {
            switch (f.body.kind) {
                .select => |*core| {
                    f.stage = .done;
                    try pushFrame(self, .{ .core = .{ .core = core, .query_scope = f.scope } });
                },
                .values => |rows| {
                    f.stage = .done;
                    try pushFrame(self, .{ .values = .{ .rows = rows, .scope = f.scope } });
                },
                .paren => |inner| {
                    f.stage = .done;
                    try pushFrame(self, .{ .query = .{ .query = inner, .outer = f.scope } });
                },
                .set_op => {
                    // Set-operation chains build
                    // left-deep trees of unbounded
                    // length; fold the spine
                    // iteratively so a hostile chain
                    // cannot overflow the stack.
                    // Diagnostic order matches the
                    // recursive formulation: arm
                    // clause checks run
                    // outermost-first, then arms check
                    // and join innermost-first.
                    var cur = f.body;
                    while (cur.kind == .set_op) {
                        try f.spine.append(self.alloc, cur);
                        cur = cur.kind.set_op.left;
                    }
                    const nodes = f.spine.constItems();
                    for (nodes[0 .. nodes.len - 1]) |node| {
                        try checkArmClauses(self, node.kind.set_op.right);
                    }
                    try checkArmClauses(self, cur);
                    try checkArmClauses(self, nodes[nodes.len - 1].kind.set_op.right);
                    f.stage = .left_done;
                    try pushFrame(self, .{ .body = .{ .body = cur, .scope = f.scope } });
                },
            }
        },
        .done => popFrame(self),
        .left_done => {
            f.left = self.takeOutcome();
            // Compound deduplication and ordering use
            // the left arm's collations.
            for (f.left.cols) |rc| {
                try self.validateCollationUse(.{
                    .collation = rc.collation,
                    .collation_span = rc.collation_span,
                });
            }
            f.i = f.spine.len;
            f.stage = .right;
        },
        .right => {
            if (f.i == 0) {
                f.spine.deinit(self.alloc);
                self.res_outcome = f.left;
                popFrame(self);
                return;
            }
            f.i -= 1;
            const node = f.spine.constItems()[f.i];
            f.stage = .right_done;
            try pushFrame(self, .{ .body = .{ .body = node.kind.set_op.right, .scope = f.scope } });
        },
        .right_done => {
            const right = self.takeOutcome();
            const node = f.spine.constItems()[f.i];
            if (f.left.cols.len != right.cols.len) {
                try self.fail(node.span, .arity_mismatch, "", "set operation column count mismatch: {d} vs {d}", .{ f.left.cols.len, right.cols.len });
                f.stage = .right;
                return;
            }
            var joined: SmallVector(ResultColumn, 8) = .{};
            for (f.left.cols, right.cols) |l, r| {
                const class = try self.checkJoinPair(node.span, l.class, l.string_literal, .{
                    .class = r.class,
                    .nullable = r.nullable,
                    .element_class = r.element_class,
                    .literal = if (r.string_literal) |text|
                        .{ .class = .text, .text = text, .is_string = true }
                    else
                        null,
                });
                try joined.append(self.alloc, .{
                    .name = l.name,
                    .class = class,
                    .nullable = l.nullable or r.nullable,
                    .collation = l.collation,
                    .collation_span = l.collation_span,
                    .element_class = if (l.class == .array) l.element_class else r.element_class,
                });
            }
            f.left = .{ .cols = try self.finish(ResultColumn, 8, &joined) };
            f.stage = .right;
        },
    }
}

// -- first-branch frame -------------------------------

pub const FirstBranchFrame = struct {
    stage: enum { start, done } = .start,
    body: *const ast.QueryBody,
    scope: *Scope,
};

fn stepFirstBranch(self: anytype, f: *FirstBranchFrame) CheckError!void {
    switch (f.stage) {
        .start => {
            var cur = f.body;
            while (cur.kind == .set_op) cur = cur.kind.set_op.left;
            switch (cur.kind) {
                .select => |*core| {
                    f.stage = .done;
                    try pushFrame(self, .{ .core = .{ .core = core, .query_scope = f.scope } });
                },
                .values => |rows| {
                    f.stage = .done;
                    try pushFrame(self, .{ .values = .{ .rows = rows, .scope = f.scope } });
                },
                .set_op => unreachable,
                .paren => |inner| {
                    f.stage = .done;
                    try pushFrame(self, .{ .query = .{ .query = inner, .outer = f.scope } });
                },
            }
        },
        .done => popFrame(self),
    }
}

// -- CTE frame ----------------------------------------

pub const CteFrame = struct {
    stage: enum { start, anchor_done, query_done } = .start,
    scope: *Scope,
    cte: ast.Cte,
    recursive: bool,
    key: []const u8 = "",
    cols_len: usize = 0,
    base_len: usize = 0,
    added: []const ColInfo = &.{},
    shape_ok: bool = true,
};

fn stepCte(self: anytype, f: *CteFrame) CheckError!void {
    switch (f.stage) {
        .start => {
            f.key = try self.nameKey(f.cte.name);
            // SQLite rejects duplicate WITH table names
            // (case-insensitively) at prepare time.
            for (f.scope.ctes.constItems()) |existing| {
                if (std.mem.eql(u8, existing.key, f.key)) {
                    try self.fail(f.cte.name.span, .constraint_violation, self.nameText(f.cte.name), "duplicate WITH table name: {s}", .{self.nameText(f.cte.name)});
                    popFrame(self);
                    return;
                }
            }
            f.shape_ok = try self.validateSearchCycleShape(f.cte, f.recursive);
            // Data-modifying CTE bodies
            // (PostgreSQL): validate the DML
            // statement and expose its RETURNING
            // columns. Without RETURNING the CTE
            // may still run unreferenced; naming it
            // in FROM is rejected at the reference.
            switch (f.cte.body) {
                .query => {},
                .insert => |ins| {
                    const cols = try self.checkInsert(ins);
                    try self.registerCteCols(f.scope, f.cte, f.key, cols);
                    if (ins.returning.items.len == 0) f.scope.ctes.items()[f.scope.ctes.len - 1].no_returning = true;
                    popFrame(self);
                    return;
                },
                .update => |upd| {
                    const cols = try self.checkUpdate(upd);
                    try self.registerCteCols(f.scope, f.cte, f.key, cols);
                    if (upd.returning.items.len == 0) f.scope.ctes.items()[f.scope.ctes.len - 1].no_returning = true;
                    popFrame(self);
                    return;
                },
                .delete => |del| {
                    const cols = try self.checkDelete(del);
                    try self.registerCteCols(f.scope, f.cte, f.key, cols);
                    if (del.returning.items.len == 0) f.scope.ctes.items()[f.scope.ctes.len - 1].no_returning = true;
                    popFrame(self);
                    return;
                },
                .merge => |merge| {
                    const cols = try self.checkMerge(merge);
                    try self.registerCteCols(f.scope, f.cte, f.key, cols);
                    if (merge.returning.items.len == 0) f.scope.ctes.items()[f.scope.ctes.len - 1].no_returning = true;
                    popFrame(self);
                    return;
                },
            }
            const cte_query = f.cte.body.query;
            if (f.recursive) {
                // Pre-register so the body can
                // reference the CTE itself; columns
                // come from the explicit list or the
                // anchor branch.
                if (f.cte.columns.len > 0 and !self.dialect.cte_recursive_anchor_types) {
                    var cols: SmallVector(ColInfo, 8) = .{};
                    for (f.cte.columns.constItems()) |col| {
                        try cols.append(self.alloc, .{
                            .name = self.nameText(col),
                            .key = try self.nameKey(col),
                            .class = .any,
                            .nullable = true,
                        });
                    }
                    f.base_len = cols.len;
                    if (f.shape_ok) {
                        f.added = try self.searchCycleCols(f.cte, cols.constItems());
                        for (f.added) |col| try cols.append(self.alloc, col);
                    }
                    f.cols_len = cols.len;
                    try f.scope.ctes.append(self.alloc, .{
                        .key = f.key,
                        .display = self.nameText(f.cte.name),
                        .cols = try self.finish(ColInfo, 8, &cols),
                    });
                    f.stage = .query_done;
                    try pushFrame(self, .{ .query = .{ .query = cte_query, .outer = f.scope } });
                    return;
                }
                f.stage = .anchor_done;
                try pushFrame(self, .{ .first_branch = .{ .body = cte_query.body, .scope = f.scope } });
                return;
            }
            f.stage = .query_done;
            try pushFrame(self, .{ .query = .{ .query = cte_query, .outer = f.scope } });
        },
        .anchor_done => {
            const anchor = self.takeOutcome();
            var cols: SmallVector(ColInfo, 8) = .{};
            if (f.cte.columns.len > 0) {
                if (f.cte.columns.len != anchor.cols.len) {
                    try self.fail(f.cte.span, .arity_mismatch, self.nameText(f.cte.name), "CTE column list has {d} names for {d} columns", .{ f.cte.columns.len, anchor.cols.len });
                }
                for (f.cte.columns.constItems(), 0..) |col, i| {
                    const src = if (i < anchor.cols.len) anchor.cols[i] else ResultColumn{ .name = "?", .class = .any, .nullable = true };
                    try cols.append(self.alloc, .{
                        .name = self.nameText(col),
                        .key = try self.nameKey(col),
                        .class = src.class,
                        .nullable = src.nullable,
                        .declared = src.declared,
                        .element_class = src.element_class,
                    });
                }
            } else {
                for (anchor.cols) |rc| {
                    try cols.append(self.alloc, .{
                        .name = rc.name,
                        .key = try self.rawKey(rc.name),
                        .class = rc.class,
                        .nullable = rc.nullable,
                        .declared = rc.declared,
                        .element_class = rc.element_class,
                    });
                }
            }
            f.base_len = cols.len;
            if (f.shape_ok) {
                f.added = try self.searchCycleCols(f.cte, cols.constItems());
                for (f.added) |col| try cols.append(self.alloc, col);
            }
            f.cols_len = cols.len;
            try f.scope.ctes.append(self.alloc, .{
                .key = f.key,
                .display = self.nameText(f.cte.name),
                .cols = try self.finish(ColInfo, 8, &cols),
            });
            f.stage = .query_done;
            try pushFrame(self, .{ .query = .{ .query = f.cte.body.query, .outer = f.scope } });
        },
        .query_done => {
            const outcome = self.takeOutcome();
            if (f.recursive) {
                if (outcome.cols.len != f.base_len) {
                    try self.fail(f.cte.span, .arity_mismatch, self.nameText(f.cte.name), "recursive CTE column count mismatch: {d} vs {d}", .{ f.base_len, outcome.cols.len });
                }
                popFrame(self);
                return;
            }
            try self.registerCteCols(f.scope, f.cte, f.key, outcome.cols);
            popFrame(self);
        },
    }
}

// -- core frame ---------------------------------------

const WindowInfo = struct { span: Span, info: ExprInfo };

const ItemsResult = context_mod.ItemsResult;

pub const CoreFrame = struct {
    stage: enum { start, from_item, from_done, windows_init, window_item, window_done, items_item, item_expr_done, item_expand_done, where_start, where_done, distinct, distinct_on_item, distinct_on_done, group_start, group_done, having_start, having_done, validate } = .start,
    core: *const ast.SelectCore,
    query_scope: *Scope,
    scope: *Scope = undefined,
    index: usize = 0,
    saved_window_defs: []const WindowDefEntry = &.{},
    defs: SmallVector(WindowDefEntry, 2) = .{},
    window_infos: SmallVector(WindowInfo, 2) = .{},
    windows_have_agg: bool = false,
    items_state: context_mod.ItemsState = .{},
    items: ItemsResult = undefined,
    group: GroupCtx = .{},
    having_info: ?ExprInfo = null,
    cur_window: ast.WindowDef = undefined,
    cur_aliased: ast.SelectItem.AliasedExpr = undefined,
    saved_aliases: []const AliasEntry = &.{},
    diags_before: usize = 0,
    distinct_index: usize = 0,
    distinct_on_keys: SmallVector([]const u8, 4) = .{},
};

fn stepCore(self: anytype, f: *CoreFrame) CheckError!void {
    switch (f.stage) {
        .start, .from_item, .from_done => try stepCoreFrom(self, f),
        .windows_init, .window_item, .window_done => try stepCoreWindows(self, f),
        .items_item, .item_expr_done, .item_expand_done => try stepCoreItems(self, f),
        .where_start, .where_done, .distinct, .distinct_on_item, .distinct_on_done => try stepCoreWhere(self, f),
        .group_start, .group_done, .having_start, .having_done, .validate => try stepCoreValidate(self, f),
    }
}

/// Core entry: bind the FROM clause into the scope.
fn stepCoreFrom(self: anytype, f: *CoreFrame) CheckError!void {
    switch (f.stage) {
        .start => {
            // SELECT INTO creates a table; the
            // creation effect is outside the
            // checker's model. The select itself is
            // validated normally below.
            if (f.core.into != null and !self.dialect.select_into_validation)
                try self.noteUnchecked(f.core.span, "SELECT INTO");
            try checkFromLimits(self, f.core);
            f.scope = try self.newScope(f.query_scope);
            f.index = 0;
            f.stage = .from_item;
        },
        .from_item => {
            if (f.index >= f.core.from.len) {
                if (self.dialect.duplicate_from_binding_reject) {
                    const bindings = f.scope.bindings.constItems();
                    for (bindings, 0..) |*b, i| {
                        if (b.key.len == 0) continue;
                        for (bindings[i + 1 ..]) |*other| {
                            if (std.mem.eql(u8, b.key, other.key)) {
                                try self.fail(other.name_span, .duplicate_table, b.display, "table name specified more than once: {s}", .{b.display});
                            }
                        }
                    }
                }
                f.stage = .windows_init;
                return;
            }
            f.stage = .from_done;
            try pushFrame(self, .{ .table = .{ .scope = f.scope, .te = &f.core.from.constItems()[f.index], .query_scope = f.query_scope } });
        },
        .from_done => {
            f.index += 1;
            f.stage = .from_item;
        },
        else => unreachable,
    }
}

/// Core windows: check the named window definitions.
fn stepCoreWindows(self: anytype, f: *CoreFrame) CheckError!void {
    switch (f.stage) {
        .windows_init => {
            // Named window definitions register
            // before the select items so OVER
            // references resolve. Their expressions
            // are evaluated after grouping, so their
            // references take part in grouping
            // validation like select items do.
            f.saved_window_defs = self.window_defs;
            for (f.saved_window_defs) |entry| try f.defs.append(self.alloc, entry);
            f.index = 0;
            f.stage = .window_item;
        },
        .window_item => {
            if (f.index >= f.core.windows.len) {
                self.window_defs = try self.finish(WindowDefEntry, 2, &f.defs);
                f.index = 0;
                f.stage = .items_item;
                return;
            }
            const w = f.core.windows.constItems()[f.index];
            self.window_defs = f.defs.constItems();
            f.cur_window = w;
            f.stage = .window_done;
            try pushFrame(self, .{ .window = .{ .window = w.window, .scope = f.scope } });
        },
        .window_done => {
            const w = f.cur_window;
            const wi = self.takeInfo();
            if (wi.has_agg) f.windows_have_agg = true;
            try f.window_infos.append(self.alloc, .{ .span = w.window.span, .info = wi });
            try f.defs.append(self.alloc, .{
                .key = try self.nameKey(w.name),
                .name = self.nameText(w.name),
                .info = wi,
                .has_partition = w.window.partition_by.len > 0,
                .has_order = w.window.order_by.len > 0,
                .has_frame = w.window.frame != null,
            });
            f.index += 1;
            f.stage = .window_item;
        },
        else => unreachable,
    }
}

/// Core items: check the select items.
fn stepCoreItems(self: anytype, f: *CoreFrame) CheckError!void {
    switch (f.stage) {
        .items_item => {
            const with_agg: ExprCtx = .{ .allow_agg = true, .allow_window = true };
            if (f.index >= f.core.items.len) {
                f.items = try f.items_state.finish(self);
                f.stage = .where_start;
                return;
            }
            const item = f.core.items.constItems()[f.index];
            f.index += 1;
            switch (item.kind) {
                .star => {
                    try f.items_state.addStar(self, f.scope, item.span);
                },
                .qualified_star => |qn| {
                    try f.items_state.addQualifiedStar(self, qn, f.scope, item.span);
                },
                .expr => |aliased| {
                    // A whole-row value as a select
                    // item expands like the qualified
                    // star; an alias does not rename
                    // the expanded columns.
                    if (aliased.expr.kind == .row_star) {
                        try f.items_state.addQualifiedStar(self, aliased.expr.kind.row_star, f.scope, aliased.expr.span);
                        return;
                    }
                    if (aliased.expr.kind == .expand) {
                        f.cur_aliased = aliased;
                        f.stage = .item_expand_done;
                        try pushFrame(self, .{ .expr = .{ .expr = aliased.expr.kind.expand, .scope = f.scope, .ectx = with_agg } });
                        return;
                    }
                    f.cur_aliased = aliased;
                    f.stage = .item_expr_done;
                    try pushFrame(self, .{ .expr = .{ .expr = aliased.expr, .scope = f.scope, .ectx = with_agg } });
                },
            }
        },
        .item_expr_done => {
            try f.items_state.recordExpr(self, f.cur_aliased, self.takeInfo());
            f.stage = .items_item;
        },
        .item_expand_done => {
            try f.items_state.addExpand(self, f.cur_aliased, self.takeInfo());
            f.stage = .items_item;
        },
        else => unreachable,
    }
}

/// Core filtering: WHERE and DISTINCT stages.
fn stepCoreWhere(self: anytype, f: *CoreFrame) CheckError!void {
    switch (f.stage) {
        .where_start => {
            if (f.core.where) |where| {
                // SQLite resolves output aliases in
                // WHERE as a fallback when no input
                // column matches.
                f.saved_aliases = self.aliases;
                self.aliases = f.items.aliases;
                const mode: AliasMode = if (self.dialect.aliases_in_where) .fallback else .none;
                f.diags_before = self.diags.len;
                f.stage = .where_done;
                try pushFrame(self, .{ .expr = .{ .expr = where, .scope = f.scope, .ectx = .{
                    .allow_agg = false,
                    .allow_window = false,
                    .alias_mode = mode,
                    .allow_set_returning = false,
                } } });
                return;
            }
            f.stage = .distinct;
        },
        .where_done => {
            const where = f.core.where.?;
            const info = self.takeInfo();
            // An alias can carry an aggregate or
            // window function into WHERE; direct
            // uses already failed inside the
            // function-call frame.
            if (info.has_agg or info.has_window) {
                var already_reported = false;
                for (self.diags.constItems()[f.diags_before..]) |d| {
                    if (d.kind == .aggregate_misuse) already_reported = true;
                }
                if (!already_reported) {
                    try self.checkNoAggWindow(where.span, info, "WHERE");
                }
            }
            try self.checkBooleanOperand(where.span, info, "WHERE");
            std.debug.assert(self.aliases.ptr == f.items.aliases.ptr);
            self.aliases = f.saved_aliases;
            f.stage = .distinct;
        },
        .distinct => {
            switch (f.core.distinct) {
                .distinct => {
                    // DISTINCT compares result values,
                    // so explicit collations on select
                    // items are used here.
                    for (f.items.infos) |info| {
                        try self.validateCollationUse(info);
                    }
                    f.stage = .group_start;
                },
                .distinct_on => {
                    f.distinct_index = 0;
                    f.stage = .distinct_on_item;
                },
                else => f.stage = .group_start,
            }
        },
        .distinct_on_item => {
            const exprs = f.core.distinct.distinct_on.constItems();
            if (f.distinct_index >= exprs.len) {
                f.stage = .group_start;
                return;
            }
            const e = exprs[f.distinct_index];
            f.distinct_index += 1;
            f.stage = .distinct_on_done;
            try pushFrame(self, .{ .expr = .{ .expr = e, .scope = f.scope, .ectx = .{ .allow_agg = false, .allow_window = false } } });
        },
        .distinct_on_done => {
            try self.validateCollationUse(self.takeInfo());
            const exprs = f.core.distinct.distinct_on.constItems();
            try f.distinct_on_keys.append(self.alloc, try self.exprKey(exprs[f.distinct_index - 1]));
            f.stage = .distinct_on_item;
        },
        else => unreachable,
    }
}

/// Core grouping: GROUP BY, HAVING, and final
/// grouping validation before the core completes.
fn stepCoreValidate(self: anytype, f: *CoreFrame) CheckError!void {
    switch (f.stage) {
        .group_start => {
            if (f.core.group_by.len > 0) {
                f.saved_aliases = self.aliases;
                self.aliases = f.items.aliases;
                f.stage = .group_done;
                try pushFrame(self, .{ .group = .{ .group = &f.group, .scope = f.scope, .items = f.items, .group_items = f.core.group_by.constItems() } });
                return;
            }
            f.stage = .having_start;
        },
        .group_done => {
            try self.computePkGrouped(&f.group, f.scope);
            std.debug.assert(self.aliases.ptr == f.items.aliases.ptr);
            self.aliases = f.saved_aliases;
            f.stage = .having_start;
        },
        .having_start => {
            if (f.core.having) |having| {
                f.saved_aliases = self.aliases;
                self.aliases = f.items.aliases;
                const mode: AliasMode = if (self.dialect.aliases_in_having) .fallback else .none;
                f.stage = .having_done;
                try pushFrame(self, .{ .expr = .{ .expr = having, .scope = f.scope, .ectx = .{
                    .allow_agg = true,
                    .allow_window = false,
                    .alias_mode = mode,
                } } });
                return;
            }
            f.stage = .validate;
        },
        .having_done => {
            const having = f.core.having.?;
            const info = self.takeInfo();
            try self.checkBooleanOperand(having.span, info, "HAVING");
            f.having_info = info;
            std.debug.assert(self.aliases.ptr == f.items.aliases.ptr);
            self.aliases = f.saved_aliases;
            f.stage = .validate;
        },
        .validate => {
            const has_group_by = f.core.group_by.len > 0;
            // SQLite rejects HAVING on a query that
            // is not an aggregate query: no GROUP BY
            // and no aggregate in the select list.
            // Aggregates inside HAVING itself do not
            // make the query aggregate.
            if (f.core.having) |having| {
                if (self.dialect.having_requires_aggregate and !has_group_by and !f.items.has_agg) {
                    try self.fail(having.span, .constraint_violation, "", "HAVING clause on a non-aggregate query", .{});
                }
            }
            // Grouping validation.
            if (has_group_by) {
                for (f.items.infos, f.items.item_exprs) |info, expr| {
                    try self.checkGrouped(expr, info, &f.group, "select list");
                }
                if (f.core.having) |having| {
                    if (f.having_info) |info| {
                        try self.checkGrouped(having, info, &f.group, "HAVING");
                    }
                }
                for (f.window_infos.constItems()) |wi| {
                    try self.checkGroupedRefs(wi.span, wi.info, &f.group, "window specification");
                }
            } else if ((f.items.has_agg or f.windows_have_agg or
                (f.having_info != null and f.having_info.?.has_agg)) and
                self.dialect.grouped_columns_required)
            {
                if (f.core.having) |having| {
                    if (f.having_info) |info| {
                        for (info.refs.constItems()) |ref| {
                            if (!ref.in_agg) {
                                try self.fail(having.span, .ungrouped_column, ref.resolved.display, "column {s} must appear in GROUP BY or be used in an aggregate (HAVING)", .{ref.resolved.display});
                                break;
                            }
                        }
                    }
                }
                for (f.items.infos, f.items.item_exprs) |info, expr| {
                    for (info.refs.constItems()) |ref| {
                        if (!ref.in_agg) {
                            try self.fail(expr.span, .ungrouped_column, ref.resolved.display, "column {s} must appear in GROUP BY or be used in an aggregate (select list)", .{ref.resolved.display});
                            break;
                        }
                    }
                }
                for (f.window_infos.constItems()) |wi| {
                    for (wi.info.refs.constItems()) |ref| {
                        if (!ref.in_agg) {
                            try self.fail(wi.span, .ungrouped_column, ref.resolved.display, "column {s} must appear in GROUP BY or be used in an aggregate (window specification)", .{ref.resolved.display});
                            break;
                        }
                    }
                }
            }
            if (f.core.into) |into| {
                if (self.dialect.select_into_validation) {
                    try self.validateSelectInto(into, f.items.cols);
                }
            }
            // Item keys are read only by the DISTINCT
            // ON order rule, matching ORDER BY
            // ordinals against the select items.
            var item_keys: SmallVector([]const u8, 8) = .{};
            if (f.distinct_on_keys.len > 0) {
                for (f.items.item_exprs) |expr| {
                    try item_keys.append(self.alloc, try self.exprKey(expr));
                }
            }
            const group_ptr: ?*const GroupCtx = if (has_group_by)
                try self.create(GroupCtx, f.group)
            else
                null;
            std.debug.assert(self.window_defs.len == f.defs.len);
            self.window_defs = f.saved_window_defs;
            self.res_outcome = .{
                .cols = f.items.cols,
                .order_scope = f.scope,
                .group = group_ptr,
                .has_agg = f.items.has_agg or f.windows_have_agg or
                    (f.having_info != null and f.having_info.?.has_agg),
                .has_window = blk: {
                    for (f.items.infos) |info| {
                        if (info.has_window) break :blk true;
                    }
                    break :blk false;
                },
                .distinct_on_keys = try self.finish([]const u8, 4, &f.distinct_on_keys),
                .item_keys = try self.finish([]const u8, 8, &item_keys),
            };
            popFrame(self);
        },
        else => unreachable,
    }
}

// -- table frame --------------------------------------

pub const TableFrame = struct {
    stage: enum { start, subq_done, left_done, right, right_done, on_done, paren_done, values_done } = .start,
    scope: *Scope,
    te: *const ast.TableExpr,
    query_scope: *Scope,
    spine: SmallVector(*const ast.TableExpr, 8) = .{},
    i: usize = 0,
    left_start: usize = 0,
    right_start: usize = 0,
    paren_start: usize = 0,
};

fn stepTable(self: anytype, f: *TableFrame) CheckError!void {
    switch (f.stage) {
        .start => {
            switch (f.te.kind) {
                .table => |t| {
                    if (t.indexed_by) |idx_name| {
                        const idx_key = try self.nameKey(idx_name);
                        const name_parts = t.name.parts.constItems();
                        const table_key = try self.nameKey(name_parts[name_parts.len - 1]);
                        if (self.findIndex(idx_key)) |idx| {
                            if (std.mem.eql(u8, idx.table_key, table_key)) {
                                try self.recordResolution(idx_name.span, .index, .resolved, idx.name, "", 0);
                            } else {
                                try self.fail(idx_name.span, .unknown_index, self.nameText(idx_name), "no such index: {s}", .{self.nameText(idx_name)});
                                try self.recordResolution(idx_name.span, .index, .unresolved, "", "", 0);
                            }
                        } else {
                            try self.fail(idx_name.span, .unknown_index, self.nameText(idx_name), "no such index: {s}", .{self.nameText(idx_name)});
                            try self.recordResolution(idx_name.span, .index, .unresolved, "", "", 0);
                        }
                    }
                    const parts = t.name.parts.constItems();
                    // A CTE with this name shadows the
                    // schema table.
                    if (parts.len == 1) {
                        const key = try self.nameKey(parts[0]);
                        if (findCte(f.scope, key)) |cte| {
                            if (cte.no_returning and self.dialect.dml_cte_returning_required) {
                                try self.fail(t.name.span, .constraint_violation, cte.display, "WITH query {s} does not have a RETURNING clause", .{cte.display});
                            }
                            try self.recordResolution(t.name.span, .cte, .resolved, cte.display, "", 0);
                            if (t.tablesample) |sample|
                                try self.validateTableSample(sample, null, true, f.query_scope);
                            var binding = try self.bindingFromCols(cte.cols, t.alias, cte.key, cte.display, null);
                            if (t.alias == null) binding.name_span = t.name.span;
                            try f.scope.bindings.append(self.alloc, binding);
                            popFrame(self);
                            return;
                        }
                    }
                    // Eponymous table-valued functions
                    // may be named without parentheses
                    // when no table or CTE shadows the
                    // name.
                    if (parts.len <= 2) {
                        const tkey = try self.nameKey(parts[parts.len - 1]);
                        if (self.findTable(tkey) == null and try self.bindEponymousTvf(tkey, t.name, t.alias, f.te.span, f.scope)) {
                            popFrame(self);
                            return;
                        }
                    }
                    const table = try self.resolveTable(t.name) orelse {
                        popFrame(self);
                        return;
                    };
                    if (t.tablesample) |sample|
                        try self.validateTableSample(sample, table, false, f.query_scope);
                    const cols = try self.tableCols(table);
                    const display = self.nameText(parts[parts.len - 1]);
                    var binding = try self.bindingFromCols(cols, t.alias, table.key, display, table);
                    if (t.alias == null) binding.name_span = t.name.span;
                    try f.scope.bindings.append(self.alloc, binding);
                    popFrame(self);
                },
                .subquery => |s| {
                    const outer = if (f.te.lateral) f.scope else f.query_scope;
                    f.stage = .subq_done;
                    try pushFrame(self, .{ .query = .{ .query = s.query, .outer = outer } });
                },
                .function => |fn_| {
                    try self.bindTableFunction(f.te, &fn_.call, fn_.alias, fn_.with_ordinality, f.scope);
                    popFrame(self);
                },
                .json_table => {
                    try json_mod.bindJsonTable(self, f.te, f.scope);
                    popFrame(self);
                },
                .rows_from => {
                    try self.bindRowsFrom(f.te, f.scope);
                    popFrame(self);
                },
                .xml_table => {
                    try xml_mod.bindXmlTable(self, f.te, f.scope);
                    popFrame(self);
                },
                .join => {
                    // Join chains build left-deep
                    // trees of unbounded length; walk
                    // the spine iteratively so a
                    // hostile chain cannot overflow
                    // the stack. The order of binding,
                    // nullable marking, and constraint
                    // checks matches the recursive
                    // formulation: the leftmost
                    // operand binds first, then each
                    // join from innermost to outermost
                    // binds its right operand and
                    // applies its marking and
                    // constraint over the bindings in
                    // scope.
                    f.left_start = f.scope.bindings.len;
                    var cur = f.te;
                    while (cur.kind == .join) {
                        try f.spine.append(self.alloc, cur);
                        cur = cur.kind.join.left;
                    }
                    f.stage = .left_done;
                    try pushFrame(self, .{ .table = .{ .scope = f.scope, .te = cur, .query_scope = f.query_scope } });
                },
                .values => |v| {
                    f.stage = .values_done;
                    try pushFrame(self, .{ .values = .{ .rows = v.rows, .scope = f.scope } });
                },
                .paren => |*p| {
                    f.paren_start = f.scope.bindings.len;
                    f.stage = .paren_done;
                    try pushFrame(self, .{ .table = .{ .scope = f.scope, .te = p.inner, .query_scope = f.query_scope } });
                },
            }
        },
        .subq_done => {
            const outcome = self.takeOutcome();
            const s = f.te.kind.subquery;
            if (s.alias == null and self.dialect.subquery_alias_required) {
                try self.fail(f.te.span, .missing_alias, "", "subquery in FROM must have an alias", .{});
            }
            const cols = try self.colInfosFrom(outcome.cols);
            try f.scope.bindings.append(self.alloc, try self.bindingFromCols(cols, s.alias, "", "", null));
            popFrame(self);
        },
        .left_done => {
            f.i = f.spine.len;
            f.stage = .right;
        },
        .right => {
            if (f.i == 0) {
                f.spine.deinit(self.alloc);
                popFrame(self);
                return;
            }
            f.i -= 1;
            const j = &f.spine.constItems()[f.i].kind.join;
            f.right_start = f.scope.bindings.len;
            f.stage = .right_done;
            try pushFrame(self, .{ .table = .{ .scope = f.scope, .te = j.right, .query_scope = f.query_scope } });
        },
        .right_done => {
            const right_end = f.scope.bindings.len;
            const j = &f.spine.constItems()[f.i].kind.join;
            switch (j.kind) {
                .left => for (f.scope.bindings.items()[f.right_start..right_end]) |*b| {
                    b.nullable_side = true;
                },
                .right => for (f.scope.bindings.items()[f.left_start..f.right_start]) |*b| {
                    b.nullable_side = true;
                },
                .full => for (f.scope.bindings.items()[f.left_start..right_end]) |*b| {
                    b.nullable_side = true;
                },
                .inner, .cross, .straight => {},
            }
            if (j.natural) {
                try self.mergeNaturalColumns(f.scope, f.left_start, f.right_start, right_end);
            }
            if (j.constraint) |constraint| {
                switch (constraint) {
                    .on => |on_expr| {
                        f.stage = .on_done;
                        try pushFrame(self, .{ .expr = .{ .expr = on_expr, .scope = f.scope, .ectx = .{ .allow_agg = false, .allow_window = false } } });
                        return;
                    },
                    .using => |cols| {
                        for (cols.constItems()) |col| {
                            try self.mergeUsingColumn(f.scope, col, f.left_start, f.right_start, right_end);
                        }
                        if (j.using_alias) |alias| {
                            // The alias names the merged
                            // row: it resolves as a value
                            // and qualifies the merged
                            // columns, without entering
                            // star expansion.
                            var merged: SmallVector(ColInfo, 4) = .{};
                            for (cols.constItems()) |col| {
                                const key = try self.nameKey(col);
                                for (f.scope.bindings.items()[f.left_start..right_end]) |*b| {
                                    for (b.cols) |c| {
                                        if (c.hidden) continue;
                                        if (!std.mem.eql(u8, c.key, key)) continue;
                                        var copy = c;
                                        copy.hidden = true;
                                        copy.aux = true;
                                        try merged.append(self.alloc, copy);
                                    }
                                }
                            }
                            try merged.append(self.alloc, .{
                                .name = self.nameText(alias),
                                .key = try self.nameKey(alias),
                                .class = .other,
                                .nullable = true,
                                .aux = true,
                            });
                            const merged_cols = try self.finish(ColInfo, 4, &merged);
                            var binding = self.makeBinding(try self.nameKey(alias), self.nameText(alias), merged_cols, null);
                            binding.name_span = alias.span;
                            try f.scope.bindings.append(self.alloc, binding);
                        }
                    },
                }
            }
            f.stage = .right;
        },
        .on_done => {
            const j = &f.spine.constItems()[f.i].kind.join;
            const on_expr = j.constraint.?.on;
            try self.checkBooleanOperand(on_expr.span, self.takeInfo(), "ON");
            f.stage = .right;
        },
        .values_done => {
            const v = f.te.kind.values;
            const col_infos = try self.colInfosFrom(self.takeOutcome().cols);
            try f.scope.bindings.append(self.alloc, try self.bindingFromCols(col_infos, v.alias, "", "", null));
            popFrame(self);
        },
        .paren_done => {
            const p = f.te.kind.paren;
            if (p.alias) |alias| {
                // The alias renames the merged
                // columns of the parenthesized
                // expression.
                var cols: SmallVector(ColInfo, 8) = .{};
                for (f.scope.bindings.items()[f.paren_start..]) |b| {
                    for (b.cols) |c| try cols.append(self.alloc, c);
                }
                f.scope.bindings.len = f.paren_start;
                const merged = try self.finish(ColInfo, 8, &cols);
                try f.scope.bindings.append(self.alloc, try self.bindingFromCols(merged, alias, "", "", null));
            }
            popFrame(self);
        },
    }
}

// -- expression frame ---------------------------------

/// The child a left-spine form evaluates first, or
/// null for forms whose children are all bounded
/// by expression height. Spine forms build
/// left-deep trees through the parser's infix and
/// postfix loops; the frame collects the spine and
/// unwinds it, pushing expression frames for the
/// remaining operands.
fn spineChild(expr: *const Expr) ?*const Expr {
    return switch (expr.kind) {
        .binary => |b| b.left,
        .is_null => |n| n.expr,
        .is_truth => |n| n.expr,
        .is_distinct_from => |n| n.left,
        .between => |b| b.expr,
        .in_ => |n| n.expr,
        .like => |l| l.expr,
        .cast => |c| c.expr,
        .collate => |c| c.expr,
        .subscript => |s| s.base,
        .field => |f| f.base,
        .quantified => |q| q.left,
        .at_time_zone => |a| a.expr,
        .is_json => |n| n.expr,
        else => null,
    };
}

pub const ExprFrame = struct {
    stage: enum {
        start,
        spine_left_done,
        spine_next,
        spine_bin_right_done,
        spine_cmp_right_done,
        spine_cmp_row_right_done,
        spine_distinct_done,
        spine_between_lo_done,
        spine_between_hi_done,
        spine_like_pat_done,
        spine_like_esc_done,
        spine_sub_next,
        spine_sub_done,
        spine_quant_right_done,
        spine_at_done,
        spine_quant_subq_done,
        spine_passthrough_done,
        unary_done,
        extract_done,
        seq_next,
        seq_done,
        subq_done,
        exists_done,
        array_q_done,
        json_array_q_done,
        passthrough_done,
        expand_done,
    } = .start,
    expr: *const Expr,
    scope: *Scope,
    ectx: ExprCtx,
    info: ExprInfo = .{},
    a: ExprInfo = .{},
    b: ExprInfo = .{},
    spine: SmallVector(*const Expr, 16) = .{},
    spine_i: usize = 0,
    sub_i: usize = 0,
    seq_i: usize = 0,
    seq_first: bool = true,
    seq_cur: usize = 0,
    seq_infos: SmallVector(ExprInfo, 4) = .{},
    sub_infos: SmallVector(ExprInfo, 3) = .{},
};

fn curSpine(f: *ExprFrame) *const Expr {
    return f.spine.constItems()[f.spine_i];
}

fn finishExpr(self: anytype, info: ExprInfo) void {
    self.res_info = info;
    popFrame(self);
}

fn pushChild(self: anytype, f: *ExprFrame, child: *const Expr, stage: @TypeOf(f.stage)) CheckError!void {
    f.stage = stage;
    try pushFrame(self, .{ .expr = .{ .expr = child, .scope = f.scope, .ectx = f.ectx } });
}

fn stepExpr(self: anytype, f: *ExprFrame) CheckError!void {
    switch (f.stage) {
        .start => try stepExprStart(self, f),
        .passthrough_done, .unary_done, .extract_done, .seq_next, .seq_done, .subq_done, .exists_done, .array_q_done, .json_array_q_done, .expand_done => try stepExprDone(self, f),
        .spine_left_done, .spine_passthrough_done, .spine_next, .spine_bin_right_done, .spine_cmp_right_done, .spine_cmp_row_right_done, .spine_distinct_done, .spine_between_lo_done, .spine_between_hi_done, .spine_like_pat_done, .spine_like_esc_done, .spine_sub_next, .spine_sub_done, .spine_quant_right_done, .spine_quant_subq_done, .spine_at_done => try stepExprSpine(self, f),
    }
}

/// Expression entry: descend the spine, or dispatch
/// a leaf form to its child frame or finish.
fn stepExprStart(self: anytype, f: *ExprFrame) CheckError!void {
    switch (f.stage) {
        .start => {
            if (spineChild(f.expr) != null) {
                var cur: *const Expr = f.expr;
                while (spineChild(cur)) |child| {
                    try f.spine.append(self.alloc, cur);
                    cur = child;
                }
                // ARRAY[] under a cast takes its type
                // from the cast; alone it is an error
                // in PostgreSQL.
                if (cur.kind == .array and cur.kind.array == .elements and
                    cur.kind.array.elements.len == 0 and f.spine.len > 0 and
                    f.spine.constItems()[f.spine.len - 1].kind == .cast)
                {
                    f.a = .{ .class = .array, .nullable = false, .element_class = .any };
                    f.spine_i = f.spine.len;
                    f.stage = .spine_next;
                    return;
                }
                try pushChild(self, f, cur, .spine_left_done);
                return;
            }
            switch (f.expr.kind) {
                .literal => |lit| finishExpr(self, self.literalInfo(lit)),
                .parameter => |param| {
                    if (param == .dollar) {
                        const n = param.dollar;
                        if (n == 0) {
                            try self.fail(f.expr.span, .constraint_violation, "", "there is no parameter $0", .{});
                        } else {
                            if (n > self.param_max) self.param_max = n;
                            if (n <= 256) self.param_seen |= @as(u256, 1) << @intCast(n - 1);
                            self.param_span = f.expr.span;
                        }
                    }
                    finishExpr(self, .{ .class = .any, .nullable = true, .is_param = true });
                },
                .default => finishExpr(self, .{ .class = .any, .nullable = true }),
                .variable => finishExpr(self, .{ .class = .any, .nullable = true }),
                .interval => |n| try pushChild(self, f, n.expr, .unary_done),
                .convert_using => |n| try pushChild(self, f, n.expr, .unary_done),
                .match_against => |n| try pushChild(self, f, n.expr, .unary_done),
                .json_value => |n| try pushChild(self, f, n.expr, .unary_done),
                .column => |qn| {
                    var info = try self.resolveColumn(f.scope, qn, f.ectx.alias_mode) orelse {
                        finishExpr(self, .{ .class = .any, .nullable = true });
                        return;
                    };
                    if (f.ectx.in_agg_arg) {
                        for (info.refs.items()) |*r| r.in_agg = true;
                    }
                    finishExpr(self, info);
                },
                .unary => |u| try pushChild(self, f, u.expr, .unary_done),
                .expand => |base| try pushChild(self, f, base, .expand_done),
                .case_ => |c| {
                    f.stage = .passthrough_done;
                    try pushFrame(self, .{ .case_ = .{ .expr = f.expr, .c = c, .scope = f.scope, .ectx = f.ectx } });
                },
                .function_call => |call| {
                    f.stage = .passthrough_done;
                    try pushFrame(self, .{ .func = .{ .span = f.expr.span, .call = call, .scope = f.scope, .ectx = f.ectx } });
                },
                .extract => |e| try pushChild(self, f, e.source, .extract_done),
                .substring, .trim, .position, .overlay, .row, .overlaps => {
                    f.info = .{ .class = .any, .nullable = false };
                    f.seq_i = 0;
                    f.seq_first = true;
                    f.stage = .seq_next;
                },
                .subquery => |q| {
                    f.stage = .subq_done;
                    try pushFrame(self, .{ .query = .{ .query = q, .outer = f.scope } });
                },
                .exists => |q| {
                    f.stage = .exists_done;
                    try pushFrame(self, .{ .query = .{ .query = q, .outer = f.scope } });
                },
                .array => |a| {
                    switch (a) {
                        .elements => {
                            f.info = .{ .class = .any, .nullable = false };
                            f.seq_i = 0;
                            f.seq_first = false;
                            f.stage = .seq_next;
                        },
                        .query => |q| {
                            f.stage = .array_q_done;
                            try pushFrame(self, .{ .query = .{ .query = q, .outer = f.scope } });
                        },
                    }
                },
                .typed_literal => |t| {
                    const ti = try self.typeNameInfo(t.type_name, .cast);
                    if (std.mem.eql(u8, ti.declared, "regclass")) {
                        try self.checkRegclassLiteral(f.expr.span, t.value, false);
                    } else if (std.mem.eql(u8, ti.declared, "regconfig")) {
                        try self.checkRegconfigLiteral(f.expr.span, t.value);
                    } else if (ti.type_key.len > 0) {
                        if (self.findTypeIn(ti.type_key, ti.type_schema_key, false)) |ty| {
                            if (!self.userTypeLiteralValid(ty, t.value)) {
                                try self.fail(f.expr.span, .invalid_literal, t.value, "invalid input syntax for {s}: \"{s}\"", .{ ti.declared, t.value });
                            }
                        }
                    } else if (self.dialect.literal_validation_strict and ti.class != .text) {
                        if (!context_mod.literalValidForClass(ti.class, t.value, ti.element_class)) {
                            try self.fail(f.expr.span, .invalid_literal, t.value, "invalid input syntax for {s}: \"{s}\"", .{ className(ti.class), t.value });
                        }
                    } else if (ti.class == .datetime) {
                        try self.checkDateLiteral(f.expr.span, .{
                            .class = .text,
                            .literal = .{ .class = .text, .text = t.value, .is_string = true },
                        });
                    }
                    finishExpr(self, .{
                        .class = ti.class,
                        .nullable = false,
                        .element_class = ti.element_class,
                        .declared = ti.declared,
                        .type_key = ti.type_key,
                        .type_schema_key = ti.type_schema_key,
                        .literal = .{ .class = ti.class, .text = t.value, .is_string = ti.class == .text },
                    });
                },
                // Spine forms are dispatched to the
                // spine path above; listing them keeps
                // this switch exhaustive, so a new
                // Expr.Kind variant fails compilation
                // here instead of reaching unreachable.
                .row_star => |qn| {
                    const parts = qn.parts.constItems();
                    const binding = findBinding(f.scope, try self.nameKey(parts[parts.len - 1])) orelse {
                        const display = try self.qualifiedText(qn);
                        try self.fail(qn.span, .unknown_table, display, "missing FROM-clause entry for table: {s}", .{display});
                        finishExpr(self, .{ .class = .other, .nullable = true });
                        return;
                    };
                    if (parts.len > 1 and self.dialect.qualified_star_single_name) {
                        const schema_key = try self.nameKey(parts[parts.len - 2]);
                        const want = if (std.mem.eql(u8, schema_key, self.dialect.main_schema)) "" else schema_key;
                        if (parts.len > 2 or !binding.is_relation or
                            !std.mem.eql(u8, binding.schema_key, want))
                        {
                            const display = try self.qualifiedText(qn);
                            try self.fail(qn.span, .unknown_table, display, "invalid reference to FROM-clause entry for table: {s}", .{display});
                            finishExpr(self, .{ .class = .other, .nullable = true });
                            return;
                        }
                    }
                    try self.recordResolution(qn.span, .table, .resolved, binding.display, "", binding.id);
                    var info: ExprInfo = .{ .class = .other, .nullable = true };
                    for (binding.cols, 0..) |col, i| {
                        if (col.hidden or col.aux) continue;
                        try info.refs.append(self.alloc, .{
                            .resolved = context_mod.bindingCol(binding, i),
                            .in_agg = f.ectx.in_agg_arg,
                        });
                    }
                    finishExpr(self, info);
                },
                .xml => {
                    f.info = .{ .class = .any, .nullable = true };
                    f.seq_i = 0;
                    f.seq_first = false;
                    f.stage = .seq_next;
                },
                .json => |j| {
                    if (j.kind == .array and j.kind.array.query != null) {
                        f.stage = .json_array_q_done;
                        try pushFrame(self, .{ .query = .{ .query = j.kind.array.query.?, .outer = f.scope } });
                    } else {
                        f.ectx = try json_mod.childCtx(self, f.expr, j, f.ectx);
                        f.info = .{ .class = .any, .nullable = true };
                        f.seq_i = 0;
                        f.seq_first = false;
                        f.stage = .seq_next;
                    }
                },
                .binary, .is_null, .is_truth, .is_distinct_from, .between, .in_, .like, .cast, .collate, .subscript, .field, .quantified, .at_time_zone, .is_json => unreachable,
            }
        },
        else => unreachable,
    }
}

/// Expression completions: fold a finished child's
/// information into this frame's result.
fn stepExprDone(self: anytype, f: *ExprFrame) CheckError!void {
    switch (f.stage) {
        .passthrough_done => popFrame(self),
        .expand_done => {
            // Select and RETURNING items intercept
            // expansion before it reaches the
            // general expression path; anywhere
            // else PostgreSQL rejects it.
            _ = self.takeInfo();
            try self.fail(f.expr.span, .constraint_violation, "", "row expansion via \"*\" is not supported here", .{});
            finishExpr(self, .{ .class = .any, .nullable = true });
        },
        .unary_done => {
            var info = self.takeInfo();
            info.clearValue();
            if (f.expr.kind == .interval) {
                info.reclassify(.interval);
                finishExpr(self, info);
                return;
            }
            if (f.expr.kind == .convert_using) {
                info.reclassify(.text);
                finishExpr(self, info);
                return;
            }
            if (f.expr.kind == .match_against) {
                info.reclassify(.real);
                finishExpr(self, info);
                return;
            }
            if (f.expr.kind == .json_value) {
                info.reclassify(.text);
                finishExpr(self, info);
                return;
            }
            switch (f.expr.kind.unary.op) {
                .neg, .pos => {
                    if (self.dialect.operator_typing == .strict and
                        (info.class == .interval or info.class == .money))
                    {
                        // Unary sign keeps interval and
                        // money classes.
                    } else {
                        info.class = try self.numericOperand(f.expr.span, info);
                    }
                },
                .not_, .logical_not => {
                    try self.checkBooleanOperand(f.expr.span, info, "NOT");
                    info.class = .boolean;
                },
                .bit_not => {
                    if (self.dialect.operator_typing == .strict and
                        info.class != .integer and info.class != .other and
                        info.class != .any and !info.is_param and !isNullLiteral(info) and
                        !(info.literal != null and info.literal.?.is_string))
                    {
                        try self.fail(f.expr.span, .type_mismatch, "", "bitwise NOT operand must be integer, found {s}", .{className(info.class)});
                    }
                    info.class = if (info.class == .other) .other else .integer;
                },
                .abs => {
                    info.class = try self.numericOperand(f.expr.span, info);
                },
                .sqrt, .cbrt => {
                    _ = try self.numericOperand(f.expr.span, info);
                    info.class = .real;
                },
                .qualified => {
                    info.class = try self.resolveOperator(f.expr.span, f.expr.kind.unary.qualified.?.*, null, info);
                },
                .custom => {
                    info.class = try self.resolveOperator(f.expr.span, .{
                        .span = f.expr.span,
                        .text = f.expr.kind.unary.custom_text,
                    }, null, info);
                },
                .binary_cast => {
                    info.class = .blob;
                },
            }
            finishExpr(self, info);
        },
        .extract_done => {
            var info = self.takeInfo();
            const e = f.expr.kind.extract;
            if (self.dialect.extract_mode == .postgres) {
                // Field validity is a runtime matter in
                // PostgreSQL 16: an unknown field prepares
                // cleanly. The source type is decided at
                // prepare time.
                const field = self.nameText(e.field);
                try self.recordResolution(e.field.span, .extract_field, .resolved, field, "", 0);
                if (info.class != .datetime and info.class != .interval and info.class != .any and !info.is_param and !isNullLiteral(info)) {
                    try self.fail(f.expr.span, .type_mismatch, "", "EXTRACT source must be datetime or interval, found {s}", .{className(info.class)});
                }
            } else {
                try self.noteUnchecked(f.expr.span, "EXTRACT");
                try self.recordResolution(e.field.span, .extract_field, .unchecked, "", "", 0);
            }
            info.reclassify(.numeric);
            finishExpr(self, info);
        },
        .seq_next => {
            const total = seqTotal(f.expr);
            while (f.seq_i < total) {
                const child = seqChild(f.expr, f.seq_i);
                f.seq_cur = f.seq_i;
                f.seq_i += 1;
                if (child) |c| {
                    try pushChild(self, f, c, .seq_done);
                    return;
                }
            }
            try seqTail(self, f);
            finishExpr(self, f.info);
        },
        .seq_done => {
            const child_info = self.takeInfo();
            while (f.seq_infos.len <= f.seq_cur) {
                try f.seq_infos.append(self.alloc, .{ .class = .any, .nullable = true });
            }
            f.seq_infos.items()[f.seq_cur] = child_info;
            if (f.seq_first) {
                f.info = child_info;
                f.seq_first = false;
            } else {
                try f.info.mergeRefs(self.alloc, child_info);
            }
            f.stage = .seq_next;
        },
        .subq_done => {
            const outcome = self.takeOutcome();
            var info: ExprInfo = .{ .has_subquery = true };
            if (outcome.cols.len != 1) {
                if (self.dialect.scalar_subquery_multi_col_error) {
                    try self.fail(f.expr.span, .subquery_arity, "", "scalar subquery returns {d} columns, expected 1", .{outcome.cols.len});
                } else {
                    try self.noteUnchecked(f.expr.span, "multi-column scalar subquery");
                }
            }
            if (outcome.cols.len > 0) {
                info.class = outcome.cols[0].class;
                info.element_class = outcome.cols[0].element_class;
                info.declared = outcome.cols[0].declared;
                info.nullable = true;
            }
            for (outcome.outer_refs) |r| {
                try info.refs.append(self.alloc, .{
                    .resolved = r,
                    .in_agg = f.ectx.in_agg_arg,
                });
            }
            finishExpr(self, info);
        },
        .exists_done => {
            const outcome = self.takeOutcome();
            var info: ExprInfo = .{ .class = .boolean, .nullable = false, .has_subquery = true };
            for (outcome.outer_refs) |r| {
                try info.refs.append(self.alloc, .{
                    .resolved = r,
                    .in_agg = f.ectx.in_agg_arg,
                });
            }
            finishExpr(self, info);
        },
        .array_q_done => {
            const outcome = self.takeOutcome();
            if (self.dialect.operator_typing != .strict) {
                try self.noteUnchecked(f.expr.span, "array value type");
                finishExpr(self, .{ .class = .any, .nullable = false, .has_subquery = true });
                return;
            }
            if (outcome.cols.len != 1) {
                try self.fail(f.expr.span, .subquery_arity, "", "ARRAY subquery returns {d} columns, expected 1", .{outcome.cols.len});
            }
            finishExpr(self, .{
                .class = .array,
                .nullable = false,
                .has_subquery = true,
                .element_class = if (outcome.cols.len > 0) outcome.cols[0].class else .any,
            });
        },
        .json_array_q_done => {
            const outcome = self.takeOutcome();
            const j = f.expr.kind.json;
            if (j.kind.array.query.?.with != null) {
                try self.fail(f.expr.span, .constraint_violation, "", "WITH is not allowed in a JSON_ARRAY subquery", .{});
            }
            if (outcome.cols.len != 1) {
                try self.fail(f.expr.span, .subquery_arity, "", "JSON_ARRAY subquery returns {d} columns, expected 1", .{outcome.cols.len});
            }
            var info: ExprInfo = .{ .class = .any, .nullable = true, .has_subquery = true };
            // A subquery over an unknown relation yields
            // zero result columns; the arity diagnostic
            // above already records the failure, so the
            // tail runs on an unknown-typed operand
            // instead of indexing an empty slice.
            const col: ResultColumn = if (outcome.cols.len > 0) outcome.cols[0] else .{
                .name = "",
                .class = .any,
                .nullable = true,
            };
            const infos = [_]ExprInfo{.{ .class = col.class, .nullable = col.nullable, .element_class = col.element_class, .type_key = col.type_key, .type_schema_key = col.type_schema_key }};
            try json_mod.tail(self, f.expr, j, &infos, &info);
            info.has_subquery = true;
            finishExpr(self, info);
        },
        else => unreachable,
    }
}

/// Spine walk: combine the left operand's
/// information with each spine node's right side.
fn stepExprSpine(self: anytype, f: *ExprFrame) CheckError!void {
    switch (f.stage) {
        .spine_left_done => {
            f.a = self.takeInfo();
            f.spine_i = f.spine.len;
            f.stage = .spine_next;
        },
        .spine_passthrough_done => {
            f.a = self.takeInfo();
            f.stage = .spine_next;
        },
        .spine_next => {
            if (f.spine_i == 0) {
                f.spine.deinit(self.alloc);
                finishExpr(self, f.a);
                return;
            }
            f.spine_i -= 1;
            const frame = curSpine(f);
            switch (frame.kind) {
                .binary => |b| {
                    switch (b.op) {
                        .eq, .ne, .lt, .le, .gt, .ge => {
                            if (b.left.kind == .row) {
                                f.stage = .spine_passthrough_done;
                                try pushFrame(self, .{ .comparison = .{ .expr = frame, .b = b, .scope = f.scope, .ectx = f.ectx } });
                                return;
                            }
                            f.info = .{ .class = .boolean, .nullable = false };
                            try f.info.mergeRefs(self.alloc, f.a);
                            if (b.right.kind == .row) {
                                try pushChild(self, f, b.right, .spine_cmp_row_right_done);
                            } else {
                                try pushChild(self, f, b.right, .spine_cmp_right_done);
                            }
                            return;
                        },
                        else => {},
                    }
                    try pushChild(self, f, b.right, .spine_bin_right_done);
                },
                .is_null => {
                    f.a.reclassify(.boolean);
                    f.a.nullable = false;
                    f.stage = .spine_next;
                },
                .is_truth => {
                    try self.checkBooleanOperand(frame.span, f.a, "IS TRUE/FALSE");
                    f.a.reclassify(.boolean);
                    f.a.nullable = false;
                    f.stage = .spine_next;
                },
                .is_json => {
                    f.a.reclassify(.boolean);
                    f.a.nullable = false;
                    f.stage = .spine_next;
                },
                .is_distinct_from => |d| try pushChild(self, f, d.right, .spine_distinct_done),
                .between => |b| try pushChild(self, f, b.low, .spine_between_lo_done),
                .in_ => |in| {
                    f.stage = .spine_passthrough_done;
                    if (in.expr.kind == .row) {
                        try pushFrame(self, .{ .in_ = .{ .expr = frame, .in = in, .scope = f.scope, .ectx = f.ectx } });
                    } else {
                        try pushFrame(self, .{ .in_ = .{ .expr = frame, .in = in, .scope = f.scope, .ectx = f.ectx, .lhs_override = f.a } });
                    }
                },
                .like => |like| {
                    try self.checkLikeOperator(frame.span, like.op, f.a, f.scope);
                    try pushChild(self, f, like.pattern, .spine_like_pat_done);
                },
                .cast => |c| {
                    const ti = try self.typeNameInfo(c.type_name, .cast);
                    const string_literal = if (f.a.literal) |lit| if (lit.is_string) lit.text else null else null;
                    if (string_literal != null and std.mem.eql(u8, ti.declared, "regclass")) {
                        try self.checkRegclassLiteral(frame.span, string_literal.?, false);
                    } else if (string_literal != null and std.mem.eql(u8, ti.declared, "regconfig")) {
                        try self.checkRegconfigLiteral(frame.span, string_literal.?);
                    } else if (string_literal != null and ti.type_key.len > 0) {
                        if (self.findTypeIn(ti.type_key, ti.type_schema_key, false)) |ty| {
                            if (!self.userTypeLiteralValid(ty, string_literal.?)) {
                                try self.fail(frame.span, .invalid_literal, string_literal.?, "invalid input syntax for {s}: \"{s}\"", .{ ti.declared, string_literal.? });
                            }
                        }
                    } else if (string_literal != null and
                        self.dialect.literal_validation_strict and
                        !context_mod.literalValidForClass(ti.class, string_literal.?, ti.element_class))
                    {
                        try self.fail(frame.span, .invalid_literal, string_literal.?, "invalid input syntax for {s}: \"{s}\"", .{ className(ti.class), string_literal.? });
                    } else if (!self.castCompatDeclared(f.a, ti.class, ti.element_class, ti.declared)) {
                        try self.fail(frame.span, .type_mismatch, "", "cannot cast {s} to {s}", .{ className(f.a.class), className(ti.class) });
                    }
                    f.a.reclassify(ti.class);
                    f.a.element_class = ti.element_class;
                    f.a.declared = ti.declared;
                    f.a.type_key = ti.type_key;
                    f.a.type_schema_key = ti.type_schema_key;
                    f.stage = .spine_next;
                },
                .collate => |c| {
                    // SQLite validates the collation
                    // name only where the collation is
                    // used; PostgreSQL validates it
                    // immediately.
                    try self.validateCollationImmediate(frame.span, c.name);
                    f.a.clearValue();
                    f.a.collation = if (self.dialect.collation_mode == .pg_catalog_immediate)
                        try self.nameKey(c.name.name)
                    else
                        self.nameText(c.name.name);
                    f.a.collation_span = c.name.name.span;
                    f.stage = .spine_next;
                },
                .convert_using, .match_against, .json_value => {
                    f.a.clearValue();
                    f.stage = .spine_next;
                },
                .subscript => {
                    f.sub_i = 0;
                    f.sub_infos = .{};
                    f.stage = .spine_sub_next;
                },
                .field => |field| {
                    const field_key = try self.nameKey(field.name);
                    if (f.a.type_key.len > 0) {
                        if (self.compositeAttrs(f.a.type_key, f.a.type_schema_key)) |attrs| {
                            var found: ?model.Column = null;
                            for (attrs) |attr| {
                                if (std.mem.eql(u8, attr.key, field_key)) found = attr;
                            }
                            if (found) |attr| {
                                try self.recordResolution(field.name.span, .field, .resolved, attr.name, "", 0);
                                const nullable = f.a.nullable;
                                f.a.reclassify(attr.class);
                                f.a.nullable = nullable;
                                f.a.element_class = attr.element_class;
                                f.a.declared = attr.declared;
                                f.a.type_key = attr.type_key;
                                f.a.type_schema_key = attr.type_schema_key;
                            } else {
                                try self.fail(field.name.span, .unknown_column, self.nameText(field.name), "column does not exist: {s}", .{self.nameText(field.name)});
                                try self.recordResolution(field.name.span, .field, .unresolved, "", "", 0);
                                f.a.reclassify(.any);
                            }
                        } else {
                            try self.noteUnchecked(frame.span, "composite field access");
                            f.a.reclassify(.any);
                        }
                    } else {
                        try self.noteUnchecked(frame.span, "composite field access");
                        f.a.reclassify(.any);
                    }
                    f.stage = .spine_next;
                },
                .quantified => |q| {
                    f.info = try mergedInfo(self, .boolean, f.a.nullable, .{f.a});
                    if (q.right.kind == .subquery) {
                        f.stage = .spine_quant_subq_done;
                        try pushFrame(self, .{ .query = .{ .query = q.right.kind.subquery, .outer = f.scope } });
                    } else {
                        try pushChild(self, f, q.right, .spine_quant_right_done);
                    }
                },
                // Non-spine forms never reach the spine
                // stepper; the explicit list keeps the
                // switch exhaustive over Expr.Kind.
                .at_time_zone => |a| {
                    if (a.zone) |zone| {
                        try pushChild(self, f, zone, .spine_at_done);
                    } else {
                        // AT LOCAL: timestamptz reads
                        // as timestamp, timestamp as
                        // timestamptz, time and date
                        // gain the local zone, and
                        // timetz keeps its zone type.
                        if (self.dialect.operator_typing == .strict) {
                            const left_ok = f.a.class == .datetime or f.a.class == .any or
                                f.a.is_param or isNullLiteral(f.a) or
                                (f.a.literal != null and f.a.literal.?.is_string);
                            if (!left_ok)
                                try self.fail(curSpine(f).span, .type_mismatch, "", "AT LOCAL operand must be datetime, found {s}", .{className(f.a.class)});
                        }
                        const declared = f.a.declared;
                        const nullable = f.a.nullable;
                        f.a.reclassify(.datetime);
                        f.a.nullable = nullable;
                        f.a.declared = if (std.mem.eql(u8, declared, "timestamptz") or
                            std.mem.eql(u8, declared, "timestamp with time zone"))
                            "timestamp"
                        else if (std.mem.eql(u8, declared, "timestamp") or
                            std.mem.eql(u8, declared, "timestamp without time zone"))
                            "timestamptz"
                        else if (std.mem.eql(u8, declared, "time") or
                            std.mem.eql(u8, declared, "time without time zone") or
                            std.mem.eql(u8, declared, "timetz") or
                            std.mem.eql(u8, declared, "time with time zone"))
                            "timetz"
                        else if (std.mem.eql(u8, declared, "date"))
                            "timestamp"
                        else
                            declared;
                        f.stage = .spine_next;
                    }
                },
                .literal, .column, .parameter, .unary, .case_, .function_call, .extract, .substring, .trim, .position, .overlay, .subquery, .exists, .row, .array, .typed_literal, .default, .overlaps, .row_star, .expand, .json, .xml, .interval, .variable => unreachable,
            }
        },
        .spine_at_done => {
            const frame = curSpine(f);
            const zone = self.takeInfo();
            if (self.dialect.operator_typing == .strict) {
                const left_ok = f.a.class == .datetime or f.a.class == .any or
                    f.a.is_param or isNullLiteral(f.a) or
                    (f.a.literal != null and f.a.literal.?.is_string);
                if (!left_ok)
                    try self.fail(frame.span, .type_mismatch, "", "AT TIME ZONE operand must be datetime, found {s}", .{className(f.a.class)});
                const zone_ok = zone.class == .text or zone.class == .interval or
                    zone.class == .any or zone.is_param or isNullLiteral(zone) or
                    (zone.literal != null and zone.literal.?.is_string);
                if (!zone_ok)
                    try self.fail(frame.span, .type_mismatch, "", "AT TIME ZONE zone must be text or interval, found {s}", .{className(zone.class)});
            }
            const nullable = f.a.nullable or zone.nullable;
            try f.a.mergeRefs(self.alloc, zone);
            f.a.reclassify(.datetime);
            f.a.nullable = nullable;
            f.stage = .spine_next;
        },
        .spine_bin_right_done => {
            const frame = curSpine(f);
            f.a = try combineBinary(self, frame, frame.kind.binary, f.a, self.takeInfo());
            f.stage = .spine_next;
        },
        .spine_cmp_right_done => {
            const frame = curSpine(f);
            const r = self.takeInfo();
            try f.info.mergeRefs(self.alloc, r);
            f.info.nullable = f.a.nullable or r.nullable;
            try self.checkComparison(frame.span, f.a, r);
            f.a = f.info;
            f.stage = .spine_next;
        },
        .spine_cmp_row_right_done => {
            const frame = curSpine(f);
            try f.info.mergeRefs(self.alloc, self.takeInfo());
            try self.fail(frame.span, .arity_mismatch, "", "row value compared with scalar value", .{});
            f.a = f.info;
            f.stage = .spine_next;
        },
        .spine_distinct_done => {
            const frame = curSpine(f);
            const b = self.takeInfo();
            try self.checkComparison(frame.span, f.a, b);
            f.a = try mergedInfo(self, .boolean, false, .{ f.a, b });
            f.stage = .spine_next;
        },
        .spine_between_lo_done => {
            f.b = self.takeInfo();
            try pushChild(self, f, curSpine(f).kind.between.high, .spine_between_hi_done);
        },
        .spine_between_hi_done => {
            const frame = curSpine(f);
            const hi = self.takeInfo();
            try self.checkComparison(frame.span, f.a, f.b);
            try self.checkComparison(frame.span, f.a, hi);
            f.a = try mergedInfo(self, .boolean, f.a.nullable or f.b.nullable or hi.nullable, .{ f.a, f.b, hi });
            f.stage = .spine_next;
        },
        .spine_like_pat_done => {
            f.b = self.takeInfo();
            f.info = try mergedInfo(self, .boolean, f.a.nullable or f.b.nullable, .{ f.a, f.b });
            const like = curSpine(f).kind.like;
            if (like.escape) |escape| {
                try pushChild(self, f, escape, .spine_like_esc_done);
            } else {
                try likeStrict(self, curSpine(f).span, f.a, f.b);
                f.a = f.info;
                f.stage = .spine_next;
            }
        },
        .spine_like_esc_done => {
            const e = self.takeInfo();
            try f.info.mergeRefs(self.alloc, e);
            f.info.nullable = f.info.nullable or e.nullable;
            try likeStrict(self, curSpine(f).span, f.a, f.b);
            f.a = f.info;
            f.stage = .spine_next;
        },
        .spine_sub_next => {
            const s = curSpine(f).kind.subscript;
            const children = [3]?*Expr{
                s.index,
                if (s.slice) |sl| sl.lower else null,
                if (s.slice) |sl| sl.upper else null,
            };
            while (f.sub_i < children.len) {
                const child = children[f.sub_i];
                f.sub_i += 1;
                if (child) |c| {
                    try pushChild(self, f, c, .spine_sub_done);
                    return;
                }
            }
            try subscriptTail(self, f);
            f.stage = .spine_next;
        },
        .spine_sub_done => {
            const idx_info = self.takeInfo();
            try f.sub_infos.append(self.alloc, idx_info);
            try f.a.mergeRefs(self.alloc, idx_info);
            f.stage = .spine_sub_next;
        },
        .spine_quant_right_done => {
            const frame = curSpine(f);
            const b = self.takeInfo();
            try f.info.mergeRefs(self.alloc, b);
            f.info.nullable = f.info.nullable or b.nullable;
            if (self.dialect.operator_typing == .strict) {
                if (b.class == .array) {
                    try self.checkComparison(frame.span, f.a, .{ .class = b.element_class, .nullable = true, .element_class = .any });
                } else if (b.literal != null and b.literal.?.is_string) {
                    if (!context_mod.literalValidForClass(.array, b.literal.?.text, f.a.class)) {
                        try self.fail(frame.span, .invalid_literal, b.literal.?.text, "invalid input syntax for array: \"{s}\"", .{b.literal.?.text});
                    }
                } else if (b.class != .any and !b.is_param and !isNullLiteral(b)) {
                    try self.fail(frame.span, .type_mismatch, "", "op ANY/ALL requires array on right side, found {s}", .{className(b.class)});
                }
            } else {
                try self.checkComparison(frame.span, f.a, b);
            }
            f.a = f.info;
            f.stage = .spine_next;
        },
        .spine_quant_subq_done => {
            const frame = curSpine(f);
            const outcome = self.takeOutcome();
            f.info.has_subquery = true;
            if (outcome.cols.len != 1) {
                try self.fail(frame.span, .subquery_arity, "", "quantified subquery returns {d} columns, expected 1", .{outcome.cols.len});
            } else {
                try self.checkComparison(frame.span, f.a, .{ .class = outcome.cols[0].class, .nullable = outcome.cols[0].nullable, .element_class = outcome.cols[0].element_class });
            }
            f.a = f.info;
            f.stage = .spine_next;
        },
        else => unreachable,
    }
}

fn textOperandOk(info: ExprInfo) bool {
    return info.class == .text or info.class == .any or info.is_param or
        isNullLiteral(info) or (info.literal != null and info.literal.?.is_string);
}

fn intOperandOk(info: ExprInfo) bool {
    if (info.class == .integer or info.class == .any or info.is_param or isNullLiteral(info)) return true;
    if (info.literal != null and info.literal.?.is_string) {
        return context_mod.literalValidForClass(.integer, info.literal.?.text, .any);
    }
    return false;
}

/// Sequential-form tail: substring/trim/position/
/// overlay operand typing and array element joining
/// under strict typing; SQLite keeps its classes and
/// the array unchecked note.
/// The f1..fn fields of an anonymous record
/// value, from its element infos.
fn recordFields(self: anytype, infos: []const ExprInfo) CheckError![]const ResultColumn {
    var fields: SmallVector(ResultColumn, 4) = .{};
    for (infos, 0..) |ai, i| {
        try fields.append(self.alloc, .{
            .name = try std.fmt.allocPrint(self.alloc, "f{d}", .{i + 1}),
            .class = ai.class,
            .nullable = ai.nullable,
            .element_class = ai.element_class,
            .type_key = ai.type_key,
            .type_schema_key = ai.type_schema_key,
        });
    }
    return self.finish(ResultColumn, 4, &fields);
}

fn seqTail(self: anytype, f: *ExprFrame) CheckError!void {
    const strict = self.dialect.operator_typing == .strict;
    const infos = f.seq_infos.constItems();
    const at = struct {
        fn get(list: []const ExprInfo, i: usize) ExprInfo {
            return if (i < list.len) list[i] else .{ .class = .any, .nullable = true };
        }
    }.get;
    switch (f.expr.kind) {
        .substring => |s| {
            if (strict) {
                const s0 = at(infos, 0);
                if (!textOperandOk(s0) and s0.class != .blob and s0.class != .other) {
                    try self.fail(f.expr.span, .type_mismatch, "", "substring source must be text, found {s}", .{className(s0.class)});
                }
                if (s.similar != null) {
                    if (!textOperandOk(at(infos, 1)) or !textOperandOk(at(infos, 2))) {
                        try self.fail(f.expr.span, .type_mismatch, "", "substring SIMILAR pattern and escape must be text", .{});
                    }
                } else if (!intOperandOk(at(infos, 1)) or !intOperandOk(at(infos, 2))) {
                    try self.fail(f.expr.span, .type_mismatch, "", "substring bounds must be integer", .{});
                }
            }
            f.info.reclassify(.text);
        },
        .trim => {
            if (strict and (!textOperandOk(at(infos, 0)) or !textOperandOk(at(infos, 1)))) {
                try self.fail(f.expr.span, .type_mismatch, "", "trim operands must be text", .{});
            }
            f.info.reclassify(.text);
        },
        .position => {
            if (strict and (!textOperandOk(at(infos, 0)) or !textOperandOk(at(infos, 1)))) {
                try self.fail(f.expr.span, .type_mismatch, "", "position operands must be text", .{});
            }
            f.info.reclassify(.integer);
        },
        .overlay => {
            if (strict and (!textOperandOk(at(infos, 0)) or !textOperandOk(at(infos, 1)) or
                !intOperandOk(at(infos, 2)) or !intOperandOk(at(infos, 3))))
            {
                try self.fail(f.expr.span, .type_mismatch, "", "overlay operands must be text and integer", .{});
            }
            f.info.reclassify(.text);
        },
        .overlaps => {
            if (strict) {
                for (infos) |endpoint| {
                    const ok = endpoint.class == .datetime or endpoint.class == .interval or
                        endpoint.class == .any or endpoint.is_param or isNullLiteral(endpoint) or
                        (endpoint.literal != null and endpoint.literal.?.is_string);
                    if (!ok)
                        try self.fail(f.expr.span, .type_mismatch, "", "OVERLAPS endpoint must be datetime or interval, found {s}", .{className(endpoint.class)});
                }
            }
            f.info.reclassify(.boolean);
        },
        .array => |a| {
            if (!strict) {
                try self.noteUnchecked(f.expr.span, "array value type");
                f.info.reclassify(.any);
                return;
            }
            if (a.elements.len == 0) {
                try self.fail(f.expr.span, .constraint_violation, "", "cannot determine type of empty array", .{});
                f.info.reclassify(.array);
                return;
            }
            var result: ?TypeClass = null;
            var element: TypeClass = .any;
            var literals: SmallVector([]const u8, 4) = .{};
            for (infos) |ai| {
                if (isNullLiteral(ai)) continue;
                if (ai.literal != null and ai.literal.?.is_string) {
                    try literals.append(self.alloc, ai.literal.?.text);
                }
                if (result) |cur| {
                    result = try self.checkJoinPair(f.expr.span, cur, null, ai);
                } else {
                    result = ai.class;
                }
                if (ai.class == .array) element = ai.element_class;
            }
            // All-NULL arguments resolve to text, as
            // PostgreSQL resolves the unknown type.
            const joined: TypeClass = result orelse
                if (self.dialect.operator_typing == .strict) .text else .any;
            if (joined != .text and joined != .any) {
                for (literals.constItems()) |lit| {
                    if (!context_mod.literalValidForClass(joined, lit, element)) {
                        try self.fail(f.expr.span, .invalid_literal, lit, "invalid input syntax for {s}: \"{s}\"", .{ className(joined), lit });
                    }
                }
            }
            f.info.reclassify(.array);
            f.info.element_class = joined;
            f.info.nullable = false;
        },
        .json => |j| try json_mod.tail(self, f.expr, j, infos, &f.info),
        .xml => |x| try xml_mod.tail(self, f.expr, x, infos, &f.info),
        .row => {
            f.info.reclassify(.other);
            f.info.record_fields = try recordFields(self, infos);
            f.info.nullable = false;
        },
        else => {},
    }
}

/// Subscript tail: array element or slice, json
/// member access; other bases reject under strict
/// typing.
fn subscriptTail(self: anytype, f: *ExprFrame) CheckError!void {
    if (self.dialect.operator_typing != .strict) {
        f.a.reclassify(.any);
        return;
    }
    const s = curSpine(f).kind.subscript;
    const base = f.a;
    if (base.class == .array) {
        for (f.sub_infos.constItems()) |idx| {
            if (!intOperandOk(idx)) {
                try self.fail(curSpine(f).span, .type_mismatch, "", "array subscript must have type integer, found {s}", .{className(idx.class)});
            }
        }
        if (s.slice != null) {
            f.a.reclassify(.array);
            f.a.element_class = base.element_class;
        } else {
            f.a.reclassify(base.element_class);
            f.a.element_class = .any;
        }
        return;
    }
    if (base.class == .json) {
        f.a.reclassify(.json);
        return;
    }
    if (base.class == .any or base.class == .other or base.is_param or isNullLiteral(base) or
        (base.literal != null and base.literal.?.is_string))
    {
        f.a.reclassify(.any);
        return;
    }
    try self.fail(curSpine(f).span, .type_mismatch, "", "cannot subscript {s}", .{className(base.class)});
    f.a.reclassify(.any);
}

fn likeStrict(self: anytype, span: Span, a: ExprInfo, pat: ExprInfo) CheckError!void {
    if (self.dialect.operator_typing != .strict) return;
    if (pat.class != .text and pat.class != .any and !pat.is_param and !isNullLiteral(pat)) {
        try self.fail(span, .type_mismatch, "", "LIKE pattern must be text, found {s}", .{className(pat.class)});
    }
    if (a.class != .text and a.class != .any and !a.is_param and !isNullLiteral(a)) {
        try self.fail(span, .type_mismatch, "", "LIKE operand must be text, found {s}", .{className(a.class)});
    }
}

/// Sequential-child forms (substring, trim,
/// position, overlay, row, array elements): the
/// first child of the string forms becomes the
/// info, the rest merge into it; row and array
/// elements all merge.
fn seqTotal(expr: *const Expr) usize {
    return switch (expr.kind) {
        .substring => 3,
        .trim => 2,
        .position => 2,
        .overlay => 4,
        .row => |elems| elems.len,
        .overlaps => 4,
        .array => |a| a.elements.len,
        .json => |j| json_mod.childCount(j),
        .xml => |x| xml_mod.childCount(x),
        // Only sequential-child forms reach here;
        // the explicit list keeps the switch
        // exhaustive over Expr.Kind.
        .literal, .column, .parameter, .unary, .binary, .is_null, .is_truth, .is_distinct_from, .between, .in_, .like, .case_, .cast, .function_call, .extract, .subquery, .exists, .collate, .typed_literal, .subscript, .field, .quantified, .default, .at_time_zone, .row_star, .expand, .is_json, .interval, .variable, .convert_using, .match_against, .json_value => unreachable,
    };
}

fn overlapsEndpoint(expr: *const Expr, index: usize) *Expr {
    const side = if (index < 2) expr.kind.overlaps.left else expr.kind.overlaps.right;
    const slot = index % 2;
    return switch (side.kind) {
        .row => |elems| elems.constItems()[slot],
        .function_call => |call| call.args.constItems()[slot].expr,
        else => unreachable,
    };
}

fn seqChild(expr: *const Expr, index: usize) ?*Expr {
    return switch (expr.kind) {
        .substring => |s| switch (index) {
            0 => s.string,
            1 => if (s.similar) |sim| sim.pattern else s.from,
            else => if (s.similar) |sim| sim.escape else s.for_,
        },
        .trim => |t| switch (index) {
            0 => t.source,
            else => t.chars,
        },
        .position => |p| switch (index) {
            0 => p.substring,
            else => p.string,
        },
        .overlay => |o| switch (index) {
            0 => o.string,
            1 => o.placing,
            2 => o.from,
            else => o.for_,
        },
        .row => |elems| elems.constItems()[index],
        .overlaps => overlapsEndpoint(expr, index),
        .array => |a| a.elements.constItems()[index],
        .json => |j| json_mod.childAt(j, index),
        .xml => |x| xml_mod.childAt(x, index),
        .literal, .column, .parameter, .unary, .binary, .is_null, .is_truth, .is_distinct_from, .between, .in_, .like, .case_, .cast, .function_call, .extract, .subquery, .exists, .collate, .typed_literal, .subscript, .field, .quantified, .default, .at_time_zone, .row_star, .expand, .is_json, .interval, .variable, .convert_using, .match_against, .json_value => unreachable,
    };
}

// -- comparison frame ---------------------------------

pub const ComparisonFrame = struct {
    stage: enum { start, pair_next, pair_left_done, pair_right_done, extra_left_next, extra_left_done, extra_right_next, extra_right_done, subq_done, subq_elem_next, subq_elem_done, row_done, other_done, scalar_left_done, scalar_right_done } = .start,
    expr: *const Expr,
    b: Expr.Binary,
    scope: *Scope,
    ectx: ExprCtx,
    info: ExprInfo = .{ .class = .boolean, .nullable = false },
    index: usize = 0,
    n: usize = 0,
    xi: ExprInfo = .{},
    outcome: QueryOutcome = undefined,
};

fn stepComparison(self: anytype, f: *ComparisonFrame) CheckError!void {
    switch (f.stage) {
        .start => {
            const left_row = f.b.left.kind == .row;
            const right_row = f.b.right.kind == .row;
            if (left_row and right_row) {
                const le = f.b.left.kind.row.constItems();
                const re = f.b.right.kind.row.constItems();
                if (le.len != re.len) {
                    try self.fail(f.expr.span, .arity_mismatch, "", "row comparison arity mismatch: {d} vs {d}", .{ le.len, re.len });
                }
                f.n = @min(le.len, re.len);
                f.index = 0;
                f.stage = .pair_next;
                return;
            }
            if (left_row != right_row) {
                const other_expr = if (left_row) f.b.right else f.b.left;
                if (other_expr.kind == .subquery) {
                    f.stage = .subq_done;
                    try pushFrame(self, .{ .query = .{ .query = other_expr.kind.subquery, .outer = f.scope } });
                    return;
                }
                const row_expr = if (left_row) f.b.left else f.b.right;
                f.stage = .row_done;
                try pushFrame(self, .{ .expr = .{ .expr = row_expr, .scope = f.scope, .ectx = f.ectx } });
                return;
            }
            f.stage = .scalar_left_done;
            try pushFrame(self, .{ .expr = .{ .expr = f.b.left, .scope = f.scope, .ectx = f.ectx } });
        },
        .pair_next => {
            if (f.index >= f.n) {
                f.index = f.n;
                f.stage = .extra_left_next;
                return;
            }
            f.stage = .pair_left_done;
            try pushFrame(self, .{ .expr = .{ .expr = f.b.left.kind.row.constItems()[f.index], .scope = f.scope, .ectx = f.ectx } });
        },
        .pair_left_done => {
            f.xi = self.takeInfo();
            try f.info.mergeRefs(self.alloc, f.xi);
            f.stage = .pair_right_done;
            try pushFrame(self, .{ .expr = .{ .expr = f.b.right.kind.row.constItems()[f.index], .scope = f.scope, .ectx = f.ectx } });
        },
        .pair_right_done => {
            const yi = self.takeInfo();
            try f.info.mergeRefs(self.alloc, yi);
            f.info.nullable = f.info.nullable or f.xi.nullable or yi.nullable;
            try self.checkComparison(f.expr.span, f.xi, yi);
            f.index += 1;
            f.stage = .pair_next;
        },
        .extra_left_next => {
            const le = f.b.left.kind.row.constItems();
            if (f.index >= le.len) {
                f.index = f.n;
                f.stage = .extra_right_next;
                return;
            }
            const e = le[f.index];
            f.index += 1;
            f.stage = .extra_left_done;
            try pushFrame(self, .{ .expr = .{ .expr = e, .scope = f.scope, .ectx = f.ectx } });
        },
        .extra_left_done => {
            try f.info.mergeRefs(self.alloc, self.takeInfo());
            f.stage = .extra_left_next;
        },
        .extra_right_next => {
            const re = f.b.right.kind.row.constItems();
            if (f.index >= re.len) {
                finishExpr(self, f.info);
                return;
            }
            const e = re[f.index];
            f.index += 1;
            f.stage = .extra_right_done;
            try pushFrame(self, .{ .expr = .{ .expr = e, .scope = f.scope, .ectx = f.ectx } });
        },
        .extra_right_done => {
            try f.info.mergeRefs(self.alloc, self.takeInfo());
            f.stage = .extra_right_next;
        },
        .subq_done => {
            f.outcome = self.takeOutcome();
            f.info.has_subquery = true;
            const row_expr = if (f.b.left.kind == .row) f.b.left else f.b.right;
            const row_len = row_expr.kind.row.len;
            if (f.outcome.cols.len != row_len) {
                try self.fail(f.expr.span, .arity_mismatch, "", "row comparison arity mismatch: {d} vs {d}", .{ row_len, f.outcome.cols.len });
            }
            f.n = @min(row_len, f.outcome.cols.len);
            f.index = 0;
            f.stage = .subq_elem_next;
        },
        .subq_elem_next => {
            if (f.index >= f.n) {
                f.info.nullable = true;
                finishExpr(self, f.info);
                return;
            }
            const row_expr = if (f.b.left.kind == .row) f.b.left else f.b.right;
            f.stage = .subq_elem_done;
            try pushFrame(self, .{ .expr = .{ .expr = row_expr.kind.row.constItems()[f.index], .scope = f.scope, .ectx = f.ectx } });
        },
        .subq_elem_done => {
            const xi = self.takeInfo();
            try f.info.mergeRefs(self.alloc, xi);
            const col = f.outcome.cols[f.index];
            try self.checkComparison(f.expr.span, xi, .{ .class = col.class, .nullable = col.nullable });
            f.index += 1;
            f.stage = .subq_elem_next;
        },
        .row_done => {
            try f.info.mergeRefs(self.alloc, self.takeInfo());
            const other_expr = if (f.b.left.kind == .row) f.b.right else f.b.left;
            f.stage = .other_done;
            try pushFrame(self, .{ .expr = .{ .expr = other_expr, .scope = f.scope, .ectx = f.ectx } });
        },
        .other_done => {
            try f.info.mergeRefs(self.alloc, self.takeInfo());
            try self.fail(f.expr.span, .arity_mismatch, "", "row value compared with scalar value", .{});
            finishExpr(self, f.info);
        },
        .scalar_left_done => {
            f.xi = self.takeInfo();
            try f.info.mergeRefs(self.alloc, f.xi);
            f.stage = .scalar_right_done;
            try pushFrame(self, .{ .expr = .{ .expr = f.b.right, .scope = f.scope, .ectx = f.ectx } });
        },
        .scalar_right_done => {
            const r = self.takeInfo();
            try f.info.mergeRefs(self.alloc, r);
            f.info.nullable = f.xi.nullable or r.nullable;
            try self.checkComparison(f.expr.span, f.xi, r);
            finishExpr(self, f.info);
        },
    }
}

// -- IN frame -----------------------------------------

pub const InFrame = struct {
    stage: enum { start, lhs_next, lhs_elem_done, lhs_scalar_done, source, list_next, list_elem_done, list_row_next, list_row_elem_done, list_bad_done, query_done, tf_done } = .start,
    expr: *const Expr,
    in: Expr.In,
    scope: *Scope,
    ectx: ExprCtx,
    lhs_override: ?ExprInfo = null,
    info: ExprInfo = .{ .class = .boolean, .nullable = false },
    lhs_infos: SmallVector(ExprInfo, 4) = .{},
    lhs_is_row: bool = false,
    lhs_arity: usize = 1,
    index: usize = 0,
    sub_index: usize = 0,
};

fn stepIn(self: anytype, f: *InFrame) CheckError!void {
    switch (f.stage) {
        .start => {
            f.lhs_is_row = f.lhs_override == null and f.in.expr.kind == .row;
            f.lhs_arity = if (f.lhs_is_row) f.in.expr.kind.row.len else 1;
            if (f.lhs_override) |li| {
                try f.info.mergeRefs(self.alloc, li);
                f.info.nullable = li.nullable;
                try f.lhs_infos.append(self.alloc, li);
                f.stage = .source;
                return;
            }
            if (f.lhs_is_row) {
                f.index = 0;
                f.stage = .lhs_next;
                return;
            }
            f.stage = .lhs_scalar_done;
            try pushFrame(self, .{ .expr = .{ .expr = f.in.expr, .scope = f.scope, .ectx = f.ectx } });
        },
        .lhs_next => {
            const elems = f.in.expr.kind.row.constItems();
            if (f.index >= elems.len) {
                f.stage = .source;
                return;
            }
            const e = elems[f.index];
            f.index += 1;
            f.stage = .lhs_elem_done;
            try pushFrame(self, .{ .expr = .{ .expr = e, .scope = f.scope, .ectx = f.ectx } });
        },
        .lhs_elem_done => {
            const ei = self.takeInfo();
            try f.info.mergeRefs(self.alloc, ei);
            f.info.nullable = f.info.nullable or ei.nullable;
            try f.lhs_infos.append(self.alloc, ei);
            f.stage = .lhs_next;
        },
        .lhs_scalar_done => {
            const li = self.takeInfo();
            try f.info.mergeRefs(self.alloc, li);
            f.info.nullable = li.nullable;
            try f.lhs_infos.append(self.alloc, li);
            f.stage = .source;
        },
        .source => {
            switch (f.in.source) {
                .list => {
                    f.index = 0;
                    f.stage = .list_next;
                },
                .query => |q| {
                    f.stage = .query_done;
                    try pushFrame(self, .{ .query = .{ .query = q, .outer = f.scope } });
                },
                .table => |qn| {
                    if (try self.resolveTable(qn)) |table| {
                        if (table.columns.len != f.lhs_arity) {
                            try self.fail(f.expr.span, .arity_mismatch, "", "IN table has {d} columns, expected {d}", .{ table.columns.len, f.lhs_arity });
                        } else {
                            for (table.columns, f.lhs_infos.constItems()) |col, li| {
                                try self.checkComparison(f.expr.span, li, .{ .class = col.class, .nullable = col.nullable });
                            }
                        }
                    }
                    finishExpr(self, f.info);
                },
                .table_function => |call| {
                    f.stage = .tf_done;
                    try pushFrame(self, .{ .func = .{ .span = f.expr.span, .call = call, .scope = f.scope, .ectx = f.ectx } });
                },
            }
        },
        .list_next => {
            const elems = f.in.source.list.constItems();
            if (f.index >= elems.len) {
                finishExpr(self, f.info);
                return;
            }
            const e = elems[f.index];
            if (f.lhs_is_row) {
                if (e.kind != .row or e.kind.row.len != f.lhs_arity) {
                    try self.fail(e.span, .arity_mismatch, "", "IN list element arity mismatch", .{});
                    f.stage = .list_bad_done;
                    try pushFrame(self, .{ .expr = .{ .expr = e, .scope = f.scope, .ectx = f.ectx } });
                    return;
                }
                f.sub_index = 0;
                f.stage = .list_row_next;
                return;
            }
            f.stage = .list_elem_done;
            try pushFrame(self, .{ .expr = .{ .expr = e, .scope = f.scope, .ectx = f.ectx } });
        },
        .list_elem_done => {
            const ei = self.takeInfo();
            try f.info.mergeRefs(self.alloc, ei);
            f.info.nullable = f.info.nullable or ei.nullable;
            try self.checkComparison(f.expr.span, f.lhs_infos.constItems()[0], ei);
            f.index += 1;
            f.stage = .list_next;
        },
        .list_bad_done => {
            try f.info.mergeRefs(self.alloc, self.takeInfo());
            f.index += 1;
            f.stage = .list_next;
        },
        .list_row_next => {
            const e = f.in.source.list.constItems()[f.index];
            const row_elems = e.kind.row.constItems();
            if (f.sub_index >= row_elems.len) {
                f.index += 1;
                f.stage = .list_next;
                return;
            }
            const x = row_elems[f.sub_index];
            f.stage = .list_row_elem_done;
            try pushFrame(self, .{ .expr = .{ .expr = x, .scope = f.scope, .ectx = f.ectx } });
        },
        .list_row_elem_done => {
            const xi = self.takeInfo();
            try f.info.mergeRefs(self.alloc, xi);
            f.info.nullable = f.info.nullable or xi.nullable;
            try self.checkComparison(f.expr.span, f.lhs_infos.constItems()[f.sub_index], xi);
            f.sub_index += 1;
            f.stage = .list_row_next;
        },
        .query_done => {
            const outcome = self.takeOutcome();
            f.info.has_subquery = true;
            if (outcome.cols.len != f.lhs_arity) {
                try self.fail(f.expr.span, .arity_mismatch, "", "IN subquery returns {d} columns, expected {d}", .{ outcome.cols.len, f.lhs_arity });
            } else {
                for (outcome.cols, f.lhs_infos.constItems()) |col, li| {
                    try self.checkComparison(f.expr.span, li, .{ .class = col.class, .nullable = col.nullable });
                }
            }
            finishExpr(self, f.info);
        },
        .tf_done => {
            try self.noteUnchecked(f.expr.span, "IN table function");
            finishExpr(self, f.info);
        },
    }
}

// -- CASE frame ---------------------------------------

pub const CaseFrame = struct {
    stage: enum { start, operand_done, when_next, cond_done, result_done, else_done } = .start,
    expr: *const Expr,
    c: Expr.Case,
    scope: *Scope,
    ectx: ExprCtx,
    info: ExprInfo = .{ .class = .any, .nullable = true },
    operand: ?ExprInfo = null,
    result_class: ?TypeClass = null,
    result_element: TypeClass = .any,
    result_declared: []const u8 = "",
    result_declared_rank: u8 = 0,
    result_declared_mixed: bool = false,
    literals: SmallVector([]const u8, 4) = .{},
    index: usize = 0,
};

fn stepCase(self: anytype, f: *CaseFrame) CheckError!void {
    switch (f.stage) {
        .start => {
            f.info = .{ .class = .any, .nullable = f.c.else_ == null };
            if (f.c.operand) |operand| {
                f.stage = .operand_done;
                try pushFrame(self, .{ .expr = .{ .expr = operand, .scope = f.scope, .ectx = f.ectx } });
                return;
            }
            f.stage = .when_next;
        },
        .operand_done => {
            const op = self.takeInfo();
            try f.info.mergeRefs(self.alloc, op);
            f.operand = op;
            f.info.nullable = f.info.nullable or op.nullable;
            f.stage = .when_next;
        },
        .when_next => {
            if (f.index >= f.c.whens.len) {
                if (f.c.else_) |else_expr| {
                    f.stage = .else_done;
                    try pushFrame(self, .{ .expr = .{ .expr = else_expr, .scope = f.scope, .ectx = f.ectx } });
                    return;
                }
                f.info.class = f.result_class orelse
                    if (self.dialect.operator_typing == .strict) .text else .any;
                f.info.element_class = f.result_element;
                f.info.declared = f.result_declared;
                finishExpr(self, f.info);
                return;
            }
            f.stage = .cond_done;
            try pushFrame(self, .{ .expr = .{ .expr = f.c.whens.constItems()[f.index].condition, .scope = f.scope, .ectx = f.ectx } });
        },
        .cond_done => {
            const cond = self.takeInfo();
            try f.info.mergeRefs(self.alloc, cond);
            if (f.operand) |op| {
                try self.checkComparison(f.expr.span, op, cond);
            } else {
                try self.checkBooleanOperand(f.expr.span, cond, "WHEN");
            }
            f.stage = .result_done;
            try pushFrame(self, .{ .expr = .{ .expr = f.c.whens.constItems()[f.index].result, .scope = f.scope, .ectx = f.ectx } });
        },
        .result_done => {
            const res = self.takeInfo();
            try f.info.mergeRefs(self.alloc, res);
            f.info.nullable = f.info.nullable or res.nullable;
            try joinCaseTracked(self, f, res);
            f.index += 1;
            f.stage = .when_next;
        },
        .else_done => {
            const res = self.takeInfo();
            try f.info.mergeRefs(self.alloc, res);
            f.info.nullable = f.info.nullable or res.nullable;
            try joinCaseTracked(self, f, res);
            f.info.class = f.result_class orelse
                if (self.dialect.operator_typing == .strict) .text else .any;
            f.info.element_class = f.result_element;
            f.info.declared = f.result_declared;
            finishExpr(self, f.info);
        },
    }
}

/// CASE result joining with accumulated string
/// literals: every unknown literal branch adapts to
/// the joined type and is validated against it.
fn joinCaseTracked(self: anytype, f: *CaseFrame, res: ExprInfo) CheckError!void {
    if (isNullLiteral(res)) return;
    if (res.literal != null and res.literal.?.is_string) {
        try f.literals.append(self.alloc, res.literal.?.text);
    }
    if (res.class == .array) f.result_element = res.element_class;
    joinDeclared(&f.result_declared, &f.result_declared_rank, &f.result_declared_mixed, res.declared);
    if (f.result_class) |cur| {
        f.result_class = try self.checkJoinPair(f.expr.span, cur, null, res);
    } else {
        f.result_class = res.class;
    }
    const joined = f.result_class.?;
    if (joined != .text and joined != .any) {
        for (f.literals.constItems()) |lit| {
            if (!context_mod.literalValidForClass(joined, lit, f.result_element)) {
                try self.fail(f.expr.span, .invalid_literal, lit, "invalid input syntax for {s}: \"{s}\"", .{ className(joined), lit });
            }
        }
    }
}

// -- function-call frame ------------------------------

pub const FuncFrame = struct {
    stage: enum { start, arg_next, arg_done, order_next, order_done, filter_start, filter_done, wg_next, wg_done, tail, over_done } = .start,
    span: Span,
    call: *const ast.FunctionCall,
    scope: *Scope,
    ectx: ExprCtx,
    info: ExprInfo = .{ .class = .any, .nullable = true },
    arg_infos: SmallVector(ExprInfo, 4) = .{},
    index: usize = 0,
    fn_name: []const u8 = "",
    name_text: []const u8 = "",
    builtin: ?BuiltinFn = null,
    mysql_entry: ?mysql_catalog.Entry = null,
    is_aggregate: bool = false,
    /// PostgreSQL catalog mode for this call.
    pg_mode: bool = false,
    /// Special form parsed as a call but absent from
    /// pg_proc: coalesce, greatest, least, nullif.
    special: enum { none, coalesce, greatest, least, nullif, merge_action, row } = .none,
    qualifier_failed: bool = false,
    /// Normalized schema qualifier of a qualified
    /// PostgreSQL call; null when unqualified.
    qualifier_schema_key: ?[]const u8 = null,
    /// The qualifier is pg_catalog, so only the
    /// catalog resolves.
    qualifier_catalog: bool = false,
    window_only: bool = false,
    wg_infos: SmallVector(ExprInfo, 2) = .{},
    pg_over_ok: bool = false,
    pg_ret_set: bool = false,
    arg_names: SmallVector(?[]const u8, 4) = .{},
    arg_ectx: ExprCtx = .{ .allow_agg = false, .allow_window = false },
    row_ectx: ExprCtx = .{ .allow_agg = false, .allow_window = false },
};

fn stepFunc(self: anytype, f: *FuncFrame) CheckError!void {
    switch (f.stage) {
        .start => {
            const name_parts = f.call.name.parts.constItems();
            f.name_text = self.nameText(name_parts[name_parts.len - 1]);
            f.fn_name = try std.ascii.allocLowerString(self.alloc, f.name_text);

            f.pg_mode = self.dialect.function_catalog == .pg_catalog;
            var qualified_known = true;
            if (name_parts.len > 1) {
                const schema_key = try self.nameKey(name_parts[name_parts.len - 2]);
                if (f.pg_mode) {
                    if (std.mem.eql(u8, schema_key, "pg_catalog")) {
                        qualified_known = true;
                        f.qualifier_catalog = true;
                        f.qualifier_schema_key = schema_key;
                    } else if (self.knownSchema(schema_key)) {
                        qualified_known = true;
                        f.qualifier_schema_key = self.relationSchemaKey(schema_key);
                    } else if (self.dialect.isCatalogSchema(schema_key)) {
                        qualified_known = false;
                        f.qualifier_failed = true;
                    } else {
                        qualified_known = false;
                        f.qualifier_failed = true;
                        try self.fail(f.call.name.span, .unknown_schema, schema_key, "schema does not exist: {s}", .{schema_key});
                    }
                } else {
                    qualified_known = self.dialect.isKnownSchema(schema_key) or
                        std.mem.eql(u8, schema_key, "pg_catalog");
                    if (!qualified_known) {
                        try self.noteUnchecked(f.span, "schema-qualified function");
                    }
                }
            }
            if (f.pg_mode and name_parts.len == 1) {
                if (std.mem.eql(u8, f.fn_name, "coalesce")) f.special = .coalesce;
                if (std.mem.eql(u8, f.fn_name, "greatest")) f.special = .greatest;
                if (std.mem.eql(u8, f.fn_name, "least")) f.special = .least;
                if (std.mem.eql(u8, f.fn_name, "nullif")) f.special = .nullif;
                if (std.mem.eql(u8, f.fn_name, "merge_action")) f.special = .merge_action;
                if (std.mem.eql(u8, f.fn_name, "row")) f.special = .row;
            }
            f.builtin = if (!f.pg_mode and qualified_known) lookupBuiltin(f.fn_name, self.dialect) else null;
            if (self.dialect.function_catalog == .mysql_catalog and qualified_known)
                f.mysql_entry = mysql_catalog.lookup(f.fn_name);

            const arg_count = f.call.args.len;
            if (f.pg_mode) {
                if (f.special == .none and !f.qualifier_failed) {
                    const kinds = self.pgFunctionKinds(f.fn_name, arg_count, f.call.within_group != null);
                    f.is_aggregate = kinds.aggregate;
                    f.window_only = kinds.window_only;
                    if (!f.qualifier_catalog and
                        self.userFunctionNameVisible(try self.nameKey(name_parts[name_parts.len - 1]), f.qualifier_schema_key))
                    {
                        // A modeled user function is
                        // scalar or set-returning, never
                        // an aggregate or window
                        // function.
                        f.is_aggregate = false;
                        f.window_only = false;
                    }
                }
                if (f.call.star and std.mem.eql(u8, f.fn_name, "count")) f.is_aggregate = true;
            } else {
                f.is_aggregate = if (f.builtin) |b|
                    b.aggregate and (!b.minmax or arg_count == 1 or !self.dialect.minmax_scalar_multi_arg)
                else if (f.mysql_entry) |e|
                    e.kind == .aggregate
                else
                    false;
                if (f.mysql_entry) |e| {
                    if (e.kind == .window) f.window_only = true;
                    if (e.kind == .aggregate and f.call.star and std.mem.eql(u8, f.fn_name, "count"))
                        f.is_aggregate = true;
                }
            }

            // Argument contexts follow SQL
            // evaluation order. A plain aggregate's
            // arguments are row-level inputs:
            // aggregates and window functions are
            // forbidden inside them. A window call's
            // arguments are evaluated after grouping,
            // so aggregates are permitted but window
            // functions are not. A scalar call's
            // arguments inherit the surrounding
            // context, so `coalesce(max(x), 0)` is
            // legal wherever `max(x)` is.
            f.arg_ectx = if (f.call.over != null) .{
                .allow_agg = f.ectx.allow_agg,
                .allow_window = false,
                .in_agg_arg = f.ectx.in_agg_arg,
                .alias_mode = f.ectx.alias_mode,
                .allow_set_returning = f.ectx.allow_set_returning,
            } else if (f.is_aggregate) .{
                .allow_agg = false,
                .allow_window = false,
                .in_agg_arg = true,
                .alias_mode = f.ectx.alias_mode,
                .allow_set_returning = false,
            } else .{
                .allow_agg = f.ectx.allow_agg,
                .allow_window = f.ectx.allow_window,
                .in_agg_arg = f.ectx.in_agg_arg,
                .alias_mode = f.ectx.alias_mode,
                .allow_set_returning = f.ectx.allow_set_returning,
            };
            // FILTER and WITHIN GROUP expressions
            // are row-level inputs even on window
            // aggregates.
            f.row_ectx = .{
                .allow_agg = false,
                .allow_window = false,
                .in_agg_arg = true,
                .alias_mode = f.ectx.alias_mode,
                .allow_set_returning = false,
            };
            if (f.call.star) {
                if (!std.mem.eql(u8, f.fn_name, "count")) {
                    try self.fail(f.span, .function_arity, f.name_text, "star argument is only valid for count: {s}", .{f.name_text});
                }
            }
            f.index = 0;
            f.stage = .arg_next;
        },
        .arg_next => {
            if (f.index >= f.call.args.len) {
                f.index = 0;
                f.stage = .order_next;
                return;
            }
            const arg = f.call.args.constItems()[f.index];
            const arg_expr = switch (arg) {
                .expr => |e| blk: {
                    try f.arg_names.append(self.alloc, null);
                    break :blk e;
                },
                .named => |n| blk: {
                    if (!f.pg_mode) try self.noteUnchecked(f.span, "named function argument");
                    try f.arg_names.append(self.alloc, try self.nameKey(n.name));
                    break :blk n.value;
                },
                .variadic => |e| blk: {
                    try f.arg_names.append(self.alloc, null);
                    break :blk e;
                },
            };
            f.stage = .arg_done;
            try pushFrame(self, .{ .expr = .{ .expr = arg_expr, .scope = f.scope, .ectx = f.arg_ectx } });
        },
        .arg_done => {
            const ai = self.takeInfo();
            try f.info.mergeRefs(self.alloc, ai);
            try f.arg_infos.append(self.alloc, ai);
            f.index += 1;
            f.stage = .arg_next;
        },
        .order_next => {
            if (f.index >= f.call.order_by.len) {
                f.stage = .filter_start;
                return;
            }
            const term = f.call.order_by.constItems()[f.index];
            f.stage = .order_done;
            try pushFrame(self, .{ .expr = .{ .expr = term.expr, .scope = f.scope, .ectx = f.arg_ectx } });
        },
        .order_done => {
            const oi = self.takeInfo();
            try self.validateOrderUsing(f.call.order_by.constItems()[f.index], oi);
            try f.info.mergeRefs(self.alloc, oi);
            f.index += 1;
            f.stage = .order_next;
        },
        .filter_start => {
            if (f.call.filter) |filter_expr| {
                f.stage = .filter_done;
                try pushFrame(self, .{ .expr = .{ .expr = filter_expr, .scope = f.scope, .ectx = f.row_ectx } });
                return;
            }
            f.index = 0;
            f.stage = .wg_next;
        },
        .filter_done => {
            const fi = self.takeInfo();
            try f.info.mergeRefs(self.alloc, fi);
            try self.checkBooleanOperand(f.span, fi, "FILTER");
            if (!f.is_aggregate) {
                try self.fail(f.span, .aggregate_misuse, f.name_text, "FILTER requires an aggregate function: {s}", .{f.name_text});
            }
            f.index = 0;
            f.stage = .wg_next;
        },
        .wg_next => {
            if (f.call.within_group) |wg| {
                if (f.index < wg.len) {
                    const term = wg.constItems()[f.index];
                    f.stage = .wg_done;
                    try pushFrame(self, .{ .expr = .{ .expr = term.expr, .scope = f.scope, .ectx = f.row_ectx } });
                    return;
                }
                if (!f.is_aggregate and !f.pg_mode) {
                    try self.fail(f.span, .aggregate_misuse, f.name_text, "WITHIN GROUP requires an aggregate function: {s}", .{f.name_text});
                }
            }
            f.stage = .tail;
        },
        .wg_done => {
            const wi = self.takeInfo();
            try f.wg_infos.append(self.alloc, wi);
            try f.info.mergeRefs(self.alloc, wi);
            f.index += 1;
            f.stage = .wg_next;
        },
        .tail => {
            const arg_count = f.call.args.len;
            // SQLITE_MAX_FUNCTION_ARG (127) caps every
            // function call, known or unknown: SQLite
            // reports the argument count before the
            // unknown-function verdict. PostgreSQL caps
            // plain function calls at 100, but the
            // COALESCE, GREATEST, LEAST, and ROW special
            // forms are not plain calls and take more.
            const special_form = f.pg_mode and switch (f.special) {
                .coalesce, .greatest, .least, .row => true,
                else => false,
            };
            if (!special_form and self.dialect.max_function_args != null and arg_count > self.dialect.max_function_args.?) {
                try self.fail(f.span, .function_arity, f.name_text, "too many arguments on function {s}", .{f.name_text});
            }
            if (f.pg_mode) {
                try pgFuncTail(self, f);
                if (std.mem.eql(u8, f.fn_name, "row") and f.qualifier_schema_key == null) {
                    f.info.class = .other;
                    f.info.record_fields = try recordFields(self, f.arg_infos.constItems());
                    f.info.nullable = false;
                }
            } else if (f.builtin) |b| {
                try self.recordResolution(f.call.name.span, .function, .resolved, f.name_text, "", 0);
                if (!f.call.star) {
                    if (arg_count < b.min_args or (b.max_args != null and arg_count > b.max_args.?)) {
                        try self.fail(f.span, .function_arity, f.name_text, "wrong number of arguments to function {s}: {d}", .{ f.name_text, arg_count });
                    }
                }
                if (f.call.distinct and !f.is_aggregate and self.dialect.distinct_requires_aggregate) {
                    try self.fail(f.span, .aggregate_misuse, f.name_text, "DISTINCT requires an aggregate function: {s}", .{f.name_text});
                }
                f.window_only = b.window_only;
                f.info.class = self.fnReturnClass(b, f.arg_infos.constItems());
                f.info.nullable = self.fnNullable(b, f.arg_infos.constItems());
                if (b.minmax or (f.call.distinct and f.is_aggregate)) {
                    for (f.arg_infos.constItems()) |ai| {
                        try self.validateCollationUse(ai);
                    }
                }
            } else if (f.mysql_entry) |e| {
                try self.recordResolution(f.call.name.span, .function, .resolved, f.name_text, "", 0);
                if (!f.call.star and e.max_args >= 0 and
                    (arg_count < e.min_args or arg_count > @as(usize, @intCast(e.max_args))))
                {
                    try self.fail(f.span, .function_arity, f.name_text, "wrong number of arguments to function {s}: {d}", .{ f.name_text, arg_count });
                }
                if (f.call.distinct and !f.is_aggregate and self.dialect.distinct_requires_aggregate) {
                    try self.fail(f.span, .aggregate_misuse, f.name_text, "DISTINCT requires an aggregate function: {s}", .{f.name_text});
                }
                f.info.class = .any;
                f.info.nullable = true;
            } else {
                try unknownFuncTail(self, f);
            }

            if (f.call.over) |window| {
                f.stage = .over_done;
                try pushFrame(self, .{ .window = .{ .window = window, .scope = f.scope } });
                return;
            }
            if (f.window_only) {
                try self.fail(f.span, .aggregate_misuse, f.name_text, "window function requires OVER: {s}", .{f.name_text});
            }
            if (f.pg_ret_set and !f.ectx.allow_set_returning) {
                try self.fail(f.span, .aggregate_misuse, f.name_text, "set-returning functions are not allowed here: {s}", .{f.name_text});
            }
            if (f.is_aggregate) {
                f.info.has_agg = true;
                if (!f.ectx.allow_agg) {
                    if (f.ectx.in_agg_arg) {
                        try self.fail(f.span, .aggregate_misuse, f.name_text, "nested aggregate function: {s}", .{f.name_text});
                    } else {
                        try self.fail(f.span, .aggregate_misuse, f.name_text, "aggregate function not allowed here: {s}", .{f.name_text});
                    }
                }
            }
            if (f.info.has_window and !f.ectx.allow_window) {
                try self.fail(f.span, .aggregate_misuse, f.name_text, "window function not allowed here: {s}", .{f.name_text});
            }
            finishExpr(self, f.info);
        },
        .over_done => {
            const wi = self.takeInfo();
            try f.info.mergeRefs(self.alloc, wi);
            f.info.has_window = true;
            // A window aggregate does not itself
            // make the query an aggregate query,
            // but aggregates inside its arguments
            // or window specification do; mergeRefs
            // has already propagated those.
            if (f.pg_mode) {
                if (!f.pg_over_ok) {
                    try self.fail(f.span, .aggregate_misuse, f.name_text, "OVER requires an aggregate or window function: {s}", .{f.name_text});
                }
            } else if (f.builtin) |b| {
                if (!b.aggregate and !b.window_only) {
                    try self.fail(f.span, .aggregate_misuse, f.name_text, "OVER requires an aggregate or window function: {s}", .{f.name_text});
                }
            } else if (f.mysql_entry) |e| {
                if (e.kind == .scalar) {
                    try self.fail(f.span, .aggregate_misuse, f.name_text, "OVER requires an aggregate or window function: {s}", .{f.name_text});
                }
            }
            if (f.info.has_window and !f.ectx.allow_window) {
                try self.fail(f.span, .aggregate_misuse, f.name_text, "window function not allowed here: {s}", .{f.name_text});
            }
            finishExpr(self, f.info);
        },
    }
}

fn unknownFuncTail(self: anytype, f: *FuncFrame) CheckError!void {
    return unknownFuncTailForced(self, f, false);
}

fn unknownFuncTailForced(self: anytype, f: *FuncFrame, force_error: bool) CheckError!void {
    switch (if (force_error) .@"error" else self.options.unknown_functions) {
        .unchecked => {
            try self.noteUnchecked(f.span, "unknown function");
            try self.recordResolution(f.call.name.span, .function, .unchecked, "", "", 0);
        },
        .@"error" => {
            try self.fail(f.call.name.span, .unknown_function, f.name_text, "no such function: {s}", .{f.name_text});
            try self.recordResolution(f.call.name.span, .function, .unresolved, "", "", 0);
        },
    }
    f.info.class = .any;
    f.info.nullable = true;
}

/// PostgreSQL function-call tail: special forms, then
/// pg_catalog signature matching. No match is the
/// uniform "function does not exist" verdict, covering
/// unknown names, arity, argument types, and named
/// notation alike.
fn pgFuncTail(self: anytype, f: *FuncFrame) CheckError!void {
    const arg_count = f.call.args.len;
    if (f.special != .none) {
        try self.recordResolution(f.call.name.span, .function, .resolved, f.name_text, "", 0);
        if (f.call.distinct or f.call.order_by.len > 0 or f.call.within_group != null) {
            try self.fail(f.span, .aggregate_misuse, f.name_text, "{s} is not an aggregate function", .{f.name_text});
        }
        if (f.special == .merge_action) {
            if (!self.merge_returning) {
                try self.fail(f.span, .constraint_violation, f.name_text, "MERGE_ACTION() can only be used in the RETURNING list of a MERGE command", .{});
            }
            f.info.class = .text;
            f.info.declared = "text";
            f.info.nullable = true;
            return;
        }
        if (f.special == .row) {
            // ROW(...) is the anonymous record
            // constructor, not a catalog function.
            f.info.class = .other;
            f.info.nullable = false;
            return;
        }
        if (f.special == .nullif) {
            if (arg_count != 2) {
                try self.fail(f.span, .function_arity, f.name_text, "wrong number of arguments to function {s}: {d}", .{ f.name_text, arg_count });
                return;
            }
            const a = f.arg_infos.constItems()[0];
            const b = f.arg_infos.constItems()[1];
            try self.checkComparison(f.span, a, b);
            // nullif(NULL, NULL) resolves the unknown
            // type to text, as the other joins do.
            const all_null = isNullLiteral(a) and isNullLiteral(b) and
                self.dialect.operator_typing == .strict;
            f.info.class = if (all_null) .text else if (isNullLiteral(a)) b.class else a.class;
            f.info.declared = if (all_null) "text" else if (isNullLiteral(a)) b.declared else a.declared;
            f.info.element_class = a.element_class;
            f.info.nullable = true;
            return;
        }
        // coalesce / greatest / least join argument
        // classes; string literals adapt to the joined
        // type and are validated against it.
        var result: ?TypeClass = null;
        var element: TypeClass = .any;
        var literals: SmallVector([]const u8, 4) = .{};
        var all_nullable = true;
        // The joined declared type survives when the
        // arguments agree on it, or widen within one
        // ranked family (smallint < integer < bigint,
        // date < timestamp < timestamptz): operator
        // rules key on it, so greatest(created_at)
        // must stay timestamptz, not bare datetime.
        var declared: []const u8 = "";
        var declared_rank: u8 = 0;
        var declared_mixed = false;
        for (f.arg_infos.constItems()) |ai| {
            if (!ai.nullable) all_nullable = false;
            if (isNullLiteral(ai)) continue;
            joinDeclared(&declared, &declared_rank, &declared_mixed, ai.declared);
            if (ai.literal != null and ai.literal.?.is_string) {
                try literals.append(self.alloc, ai.literal.?.text);
            }
            if (result) |cur| {
                result = try self.checkJoinPair(f.span, cur, null, ai);
            } else {
                result = ai.class;
            }
            if (ai.class == .array) element = ai.element_class;
        }
        // All-NULL arguments resolve to text, as
        // PostgreSQL resolves the unknown type.
        const joined: TypeClass = result orelse
            if (self.dialect.operator_typing == .strict) .text else .any;
        if (joined != .text and joined != .any) {
            for (literals.constItems()) |lit| {
                if (!context_mod.literalValidForClass(joined, lit, element)) {
                    try self.fail(f.span, .invalid_literal, lit, "invalid input syntax for {s}: \"{s}\"", .{ className(joined), lit });
                }
            }
        }
        f.info.class = joined;
        f.info.element_class = element;
        f.info.declared = declared;
        f.info.nullable = all_nullable;
        return;
    }
    if (f.qualifier_failed) {
        try unknownFuncTail(self, f);
        return;
    }
    if (f.call.star) {
        // count(*) only; other star forms failed at
        // frame start.
        try self.recordResolution(f.call.name.span, .function, .resolved, f.name_text, "", 0);
        f.is_aggregate = true;
        f.info.class = .integer;
        f.info.declared = "bigint";
        f.info.nullable = false;
        return;
    }
    if (std.mem.eql(u8, f.fn_name, "count") and arg_count == 0) {
        try self.fail(f.span, .function_arity, f.name_text, "count(*) must be used to call a parameterless aggregate function", .{});
        f.is_aggregate = true;
        f.info.class = .integer;
        f.info.nullable = false;
        return;
    }
    const wg: ?[]const ExprInfo = if (f.call.within_group != null) f.wg_infos.constItems() else null;
    const variadic_last = f.call.args.len > 0 and
        f.call.args.constItems()[f.call.args.len - 1] == .variadic;
    const catalog_match = if (f.qualifier_schema_key == null or f.qualifier_catalog)
        self.matchPgFunction(f.fn_name, f.arg_infos.constItems(), f.arg_names.constItems(), wg, variadic_last)
    else
        null;
    const name_key = try self.nameKey(f.call.name.parts.constItems()[f.call.name.parts.len - 1]);
    const user_match = if (f.qualifier_catalog or wg != null)
        .none
    else
        self.matchUserFunction(name_key, f.qualifier_schema_key, f.arg_infos.constItems(), f.arg_names.constItems(), variadic_last);
    switch (user_match) {
        .ambiguous => {
            try self.fail(f.call.name.span, .constraint_violation, f.name_text, "function is not unique: {s}", .{f.name_text});
            try self.recordResolution(f.call.name.span, .function, .ambiguous, "", "", 0);
            f.info.class = .any;
            f.info.nullable = true;
            return;
        },
        .procedure => |procedure| {
            if (catalog_match == null) {
                try self.fail(f.call.name.span, .constraint_violation, f.name_text, "{s} is a procedure; use CALL", .{procedure.name});
                try self.recordResolution(f.call.name.span, .function, .resolved, procedure.name, "", 0);
                f.info.class = .any;
                f.info.nullable = true;
                return;
            }
        },
        .matched => |matched| {
            if (catalog_match == null or matched.score >= catalog_match.?.score) {
                const function = matched.function;
                try self.recordResolution(f.call.name.span, .function, .resolved, function.name, "", 0);
                if (self.function_ref_collector) |collector| {
                    const identity = try std.fmt.allocPrint(self.alloc, "{s}.{s}", .{ function.schema_key, function.key });
                    var known = false;
                    for (collector.constItems()) |used| {
                        if (std.mem.eql(u8, used, identity)) known = true;
                    }
                    if (!known) try collector.append(self.alloc, identity);
                }
                f.info.class = function.return_class;
                f.info.element_class = function.return_element_class;
                f.info.declared = function.return_declared;
                f.info.nullable = true;
                if (std.mem.indexOfScalar(u8, function.return_type_id, '.')) |dot| {
                    var rest = function.return_type_id[dot + 1 ..];
                    while (std.mem.endsWith(u8, rest, "[]")) rest = rest[0 .. rest.len - 2];
                    f.info.type_schema_key = function.return_type_id[0..dot];
                    f.info.type_key = rest;
                }
                f.is_aggregate = false;
                f.window_only = false;
                f.pg_over_ok = false;
                f.pg_ret_set = function.returns_setof;
                if (f.call.distinct) {
                    try self.fail(f.span, .aggregate_misuse, f.name_text, "DISTINCT requires an aggregate function: {s}", .{f.name_text});
                }
                if (f.call.order_by.len > 0) {
                    try self.fail(f.span, .aggregate_misuse, f.name_text, "ORDER BY requires an aggregate function: {s}", .{f.name_text});
                }
                return;
            }
        },
        .none => {},
    }
    if (catalog_match) |m| {
        try self.recordResolution(f.call.name.span, .function, .resolved, f.name_text, "", 0);
        f.info.class = m.class;
        f.info.element_class = m.element_class;
        f.info.nullable = m.nullable;
        f.info.declared = m.declared;
        f.is_aggregate = m.sig.kind == .aggregate or m.sig.kind == .ordered_set or m.sig.kind == .hypothetical;
        f.window_only = m.sig.kind == .window;
        f.pg_over_ok = m.sig.kind == .aggregate or m.sig.kind == .window;
        f.pg_ret_set = m.sig.ret_set;
        if (f.call.distinct and !f.is_aggregate) {
            try self.fail(f.span, .aggregate_misuse, f.name_text, "DISTINCT requires an aggregate function: {s}", .{f.name_text});
        }
        if (f.call.order_by.len > 0 and m.sig.kind != .aggregate) {
            try self.fail(f.span, .aggregate_misuse, f.name_text, "ORDER BY requires an aggregate function: {s}", .{f.name_text});
        }
        if (f.call.distinct and f.is_aggregate) {
            for (f.arg_infos.constItems()) |ai| {
                try self.validateCollationUse(ai);
            }
        }
        // The sequence family and regclass(text)
        // constant-fold a string literal argument
        // at prepare time.
        const sequence_family = std.mem.eql(u8, f.fn_name, "nextval") or
            std.mem.eql(u8, f.fn_name, "currval") or
            std.mem.eql(u8, f.fn_name, "setval");
        if ((sequence_family or std.mem.eql(u8, f.fn_name, "regclass")) and
            f.arg_infos.len > 0)
        {
            const first = f.arg_infos.constItems()[0];
            if (first.literal != null and first.literal.?.is_string) {
                try self.checkRegclassLiteral(f.span, first.literal.?.text, sequence_family);
            }
        }
        // The text search functions taking a
        // configuration name resolve a string
        // literal first argument at prepare
        // time, as the regconfig coercion does.
        const ts_config_family = std.mem.eql(u8, f.fn_name, "to_tsvector") or
            std.mem.eql(u8, f.fn_name, "to_tsquery") or
            std.mem.eql(u8, f.fn_name, "plainto_tsquery") or
            std.mem.eql(u8, f.fn_name, "phraseto_tsquery") or
            std.mem.eql(u8, f.fn_name, "websearch_to_tsquery") or
            std.mem.eql(u8, f.fn_name, "ts_headline");
        if (ts_config_family and f.arg_infos.len > 1) {
            const first = f.arg_infos.constItems()[0];
            if (first.literal != null and first.literal.?.is_string) {
                try self.checkRegconfigLiteral(f.span, first.literal.?.text);
            }
        }
    } else {
        const described = !f.qualifier_catalog and
            self.userFunctionNameVisible(name_key, f.qualifier_schema_key);
        try unknownFuncTailForced(self, f, described or f.qualifier_schema_key != null);
    }
}

// -- window frame -------------------------------------

pub const WindowFrame = struct {
    stage: enum { start, part_next, part_done, order_next, order_done, frame_start, bound_start_done, frame_end, bound_end_done, frame_finish } = .start,
    window: ast.Window,
    scope: *Scope,
    info: ExprInfo = .{ .class = .any, .nullable = true },
    index: usize = 0,
};

const window_ectx: ExprCtx = .{ .allow_agg = true, .allow_window = false };

fn stepWindow(self: anytype, f: *WindowFrame) CheckError!void {
    switch (f.stage) {
        .start => {
            var def_info: ?ExprInfo = null;
            if (f.window.name) |wname| {
                const wkey = try self.nameKey(wname);
                var found: ?*const WindowDefEntry = null;
                for (self.window_defs) |*entry| {
                    if (std.mem.eql(u8, entry.key, wkey)) found = entry;
                }
                if (found) |entry| {
                    try self.recordResolution(wname.span, .window, .resolved, entry.name, "", 0);
                    def_info = entry.info;
                    if (f.window.partition_by.len > 0 and entry.has_partition) {
                        try self.fail(f.window.span, .constraint_violation, entry.name, "cannot override PARTITION BY clause of window: {s}", .{entry.name});
                    }
                    if (f.window.order_by.len > 0 and entry.has_order) {
                        try self.fail(f.window.span, .constraint_violation, entry.name, "cannot override ORDER BY clause of window: {s}", .{entry.name});
                    }
                    if (f.window.frame != null and entry.has_frame) {
                        try self.fail(f.window.span, .constraint_violation, entry.name, "cannot override frame specification of window: {s}", .{entry.name});
                    }
                } else {
                    try self.fail(wname.span, .constraint_violation, self.nameText(wname), "no such window: {s}", .{self.nameText(wname)});
                    try self.recordResolution(wname.span, .window, .unresolved, "", "", 0);
                }
            }
            // Window specification expressions are
            // evaluated after grouping: aggregates
            // are permitted, window functions are
            // not. Their column references and
            // aggregate presence feed the enclosing
            // query's grouping checks.
            if (def_info) |di| {
                try f.info.mergeRefs(self.alloc, di);
            }
            f.index = 0;
            f.stage = .part_next;
        },
        .part_next => {
            if (f.index >= f.window.partition_by.len) {
                f.index = 0;
                f.stage = .order_next;
                return;
            }
            const e = f.window.partition_by.constItems()[f.index];
            f.stage = .part_done;
            try pushFrame(self, .{ .expr = .{ .expr = e, .scope = f.scope, .ectx = window_ectx } });
        },
        .part_done => {
            const ei = self.takeInfo();
            try self.validateCollationUse(ei);
            try f.info.mergeRefs(self.alloc, ei);
            f.index += 1;
            f.stage = .part_next;
        },
        .order_next => {
            if (f.index >= f.window.order_by.len) {
                f.stage = .frame_start;
                return;
            }
            const term = f.window.order_by.constItems()[f.index];
            f.stage = .order_done;
            try pushFrame(self, .{ .expr = .{ .expr = term.expr, .scope = f.scope, .ectx = window_ectx } });
        },
        .order_done => {
            const ei = self.takeInfo();
            try self.validateCollationUse(ei);
            try self.validateOrderUsing(f.window.order_by.constItems()[f.index], ei);
            try f.info.mergeRefs(self.alloc, ei);
            f.index += 1;
            f.stage = .order_next;
        },
        .frame_start => {
            const frame = f.window.frame orelse {
                finishExpr(self, f.info);
                return;
            };
            // RANGE with an offset bound requires
            // exactly one ORDER BY expression in
            // SQLite.
            if (frame.unit == .range and f.window.order_by.len != 1) {
                const has_offset = switch (frame.start) {
                    .preceding, .following => true,
                    else => if (frame.end) |end| switch (end) {
                        .preceding, .following => true,
                        else => false,
                    } else false,
                };
                if (has_offset) {
                    try self.fail(f.window.span, .constraint_violation, "", "RANGE with offset PRECEDING/FOLLOWING requires one ORDER BY expression", .{});
                }
            }
            switch (frame.start) {
                .preceding, .following => |e| {
                    f.stage = .bound_start_done;
                    try pushFrame(self, .{ .expr = .{ .expr = e, .scope = f.scope, .ectx = window_ectx } });
                },
                else => {
                    try f.info.mergeRefs(self.alloc, .{ .class = .any, .nullable = true });
                    f.stage = .frame_end;
                },
            }
        },
        .bound_start_done => {
            try f.info.mergeRefs(self.alloc, self.takeInfo());
            f.stage = .frame_end;
        },
        .frame_end => {
            const frame = f.window.frame.?;
            if (frame.end) |end| {
                switch (end) {
                    .preceding, .following => |e| {
                        f.stage = .bound_end_done;
                        try pushFrame(self, .{ .expr = .{ .expr = e, .scope = f.scope, .ectx = window_ectx } });
                        return;
                    },
                    else => try f.info.mergeRefs(self.alloc, .{ .class = .any, .nullable = true }),
                }
            }
            f.stage = .frame_finish;
        },
        .bound_end_done => {
            try f.info.mergeRefs(self.alloc, self.takeInfo());
            f.stage = .frame_finish;
        },
        .frame_finish => {
            if (f.window.frame.?.exclude != null) {
                try self.noteUnchecked(f.window.span, "window frame exclusion");
            }
            finishExpr(self, f.info);
        },
    }
}

// -- group frame --------------------------------------

pub const GroupFrame = struct {
    stage: enum { start, next, expr_done } = .start,
    group: *GroupCtx,
    scope: *Scope,
    items: ItemsResult,
    group_items: []const ast.GroupItem,
    stack: SmallVector(ast.GroupItem, 8) = .{},
    cur_expr: *const Expr = undefined,
};

fn stepGroup(self: anytype, f: *GroupFrame) CheckError!void {
    switch (f.stage) {
        .start => {
            var i = f.group_items.len;
            while (i > 0) {
                i -= 1;
                try f.stack.append(self.alloc, f.group_items[i]);
            }
            f.stage = .next;
        },
        .next => {
            if (f.stack.len == 0) {
                f.stack.deinit(self.alloc);
                popFrame(self);
                return;
            }
            const item = f.stack.constItems()[f.stack.len - 1];
            f.stack.len -= 1;
            switch (item) {
                .expr => |e| {
                    // Ordinals (dialect-gated).
                    if (e.kind == .literal and e.kind.literal == .number and self.dialect.group_by_ordinals) {
                        if (parseOrdinal(e.kind.literal.number)) |ordinal| {
                            if (ordinal < 1 or ordinal > f.items.cols.len) {
                                try self.fail(e.span, .ordinal_out_of_range, e.kind.literal.number, "GROUP BY position {d} is out of range (1..{d})", .{ ordinal, f.items.cols.len });
                                return;
                            }
                            // The ordinal groups by the
                            // referenced select item:
                            // its refs and structural
                            // key.
                            const col_index = ordinal - 1;
                            try self.validateCollationUse(.{
                                .collation = f.items.cols[col_index].collation,
                                .collation_span = f.items.cols[col_index].collation_span,
                            });
                            if (f.items.col_info[col_index]) |info_index| {
                                for (f.items.infos[info_index].refs.constItems()) |ref| {
                                    try f.group.cols.append(self.alloc, ref);
                                }
                                try f.group.expr_keys.append(self.alloc, try self.exprKey(f.items.item_exprs[info_index]));
                            } else if (f.items.col_refs[col_index]) |ref| {
                                try f.group.cols.append(self.alloc, .{ .resolved = ref, .in_agg = false });
                            }
                            return;
                        }
                    }
                    const mode: AliasMode = if (self.dialect.group_by_prefers_input) .fallback else .first;
                    f.cur_expr = e;
                    f.stage = .expr_done;
                    try pushFrame(self, .{ .expr = .{ .expr = e, .scope = f.scope, .ectx = .{
                        .allow_agg = false,
                        .allow_window = false,
                        .alias_mode = mode,
                    } } });
                },
                .rollup => |exprs| {
                    var i = exprs.len;
                    while (i > 0) {
                        i -= 1;
                        try f.stack.append(self.alloc, .{ .expr = exprs.constItems()[i] });
                    }
                },
                .cube => |exprs| {
                    var i = exprs.len;
                    while (i > 0) {
                        i -= 1;
                        try f.stack.append(self.alloc, .{ .expr = exprs.constItems()[i] });
                    }
                },
                .grouping_sets => |sets| {
                    var i = sets.len;
                    while (i > 0) {
                        i -= 1;
                        try f.stack.append(self.alloc, sets[i]);
                    }
                },
                .empty => {},
            }
        },
        .expr_done => {
            const group_info = self.takeInfo();
            try self.validateCollationUse(group_info);
            for (group_info.refs.constItems()) |ref| {
                try f.group.cols.append(self.alloc, ref);
            }
            try f.group.expr_keys.append(self.alloc, try self.exprKey(f.cur_expr));
            // When the term resolved through an
            // alias, the aliased item's structural
            // key also counts.
            if (f.cur_expr.kind == .column and f.cur_expr.kind.column.parts.len == 1) {
                const key = try self.nameKey(f.cur_expr.kind.column.parts.constItems()[0]);
                var input_wins = false;
                if (self.dialect.group_by_prefers_input) {
                    for (f.scope.bindings.items()) |*b| {
                        for (b.cols) |c| {
                            if (!c.hidden and std.mem.eql(u8, c.key, key)) input_wins = true;
                        }
                    }
                }
                if (!input_wins) {
                    if (self.findAlias(key)) |entry| {
                        if (f.items.col_info[entry.index]) |info_index| {
                            try f.group.expr_keys.append(self.alloc, try self.exprKey(f.items.item_exprs[info_index]));
                        }
                    }
                }
            }
            f.stage = .next;
        },
    }
}

// -- values frame -------------------------------------

pub const ValuesFrame = struct {
    stage: enum { row_next, cell_next, cell_done } = .row_next,
    rows: []const SmallVector(*Expr, 4),
    scope: *Scope,
    result: SmallVector(ResultColumn, 8) = .{},
    literals: SmallVector(?[]const u8, 8) = .{},
    width: ?usize = null,
    row_i: usize = 0,
    col_i: usize = 0,
};

fn stepValues(self: anytype, f: *ValuesFrame) CheckError!void {
    switch (f.stage) {
        .row_next => {
            if (f.row_i >= f.rows.len) {
                self.res_outcome = .{ .cols = try self.finish(ResultColumn, 8, &f.result) };
                popFrame(self);
                return;
            }
            const row = f.rows[f.row_i];
            if (f.width) |w| {
                if (row.len != w) {
                    const span = if (row.len > 0) row.constItems()[0].span else Span{ .start = 0, .len = 0 };
                    try self.fail(span, .arity_mismatch, "", "VALUES row has {d} expressions, expected {d}", .{ row.len, w });
                }
            } else {
                f.width = row.len;
                for (0..row.len) |i| {
                    const name = try std.fmt.allocPrint(self.alloc, "column{d}", .{i + 1});
                    try f.result.append(self.alloc, .{ .name = name, .class = .any, .nullable = true });
                    try f.literals.append(self.alloc, null);
                }
            }
            f.col_i = 0;
            f.stage = .cell_next;
        },
        .cell_next => {
            const row = f.rows[f.row_i];
            if (f.col_i >= row.len) {
                f.row_i += 1;
                f.stage = .row_next;
                return;
            }
            f.stage = .cell_done;
            try pushFrame(self, .{ .expr = .{ .expr = row.constItems()[f.col_i], .scope = f.scope, .ectx = .{ .allow_agg = false, .allow_window = false } } });
        },
        .cell_done => {
            const info = self.takeInfo();
            if (f.col_i < f.result.len) {
                var slot = &f.result.items()[f.col_i];
                const span = f.rows[f.row_i].constItems()[f.col_i].span;
                if (!isNullLiteral(info)) {
                    slot.class = try self.checkJoinPair(span, slot.class, f.literals.constItems()[f.col_i], info);
                    if (info.class == .array) slot.element_class = info.element_class;
                    if (info.literal != null and info.literal.?.is_string) {
                        if (f.literals.constItems()[f.col_i] == null) {
                            f.literals.items()[f.col_i] = info.literal.?.text;
                            slot.string_literal = info.literal.?.text;
                        } else if (!std.mem.eql(u8, f.literals.constItems()[f.col_i].?, info.literal.?.text)) {
                            slot.string_literal = null;
                        }
                    } else {
                        slot.string_literal = null;
                    }
                }
                slot.nullable = slot.nullable or info.nullable;
            }
            f.col_i += 1;
            f.stage = .cell_next;
        },
    }
}
