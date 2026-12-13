//! SQL/JSON special-form printing, on the
//! printer frame machine. The shared clauses
//! print through one helper set, mirroring the
//! parser's shared clause parsers.

const std = @import("std");
const ast = @import("ast");
const printer_core = @import("printer.zig");
const machine_mod = @import("machine.zig");
const Ctx = printer_core.Ctx;
const Writer = std.Io.Writer;
const JsonExpr = ast.JsonExpr;

const printName = printer_core.printName;
const printTypeName = printer_core.printTypeName;
const enumText = printer_core.enumText;
const pushFrame = machine_mod.pushFrame;
const popFrame = machine_mod.popFrame;

pub fn printFormat(w: *Writer, format: ?JsonExpr.Format) Writer.Error!void {
    const f = format orelse return;
    try w.writeAll(" FORMAT JSON");
    if (f.encoding) |encoding| {
        try w.writeAll(" ENCODING ");
        try w.writeAll(encoding);
    }
}

pub fn printReturning(
    w: *Writer,
    ctx: Ctx,
    returning: ?JsonExpr.Returning,
) Writer.Error!void {
    const r = returning orelse return;
    try w.writeAll(" RETURNING ");
    try printTypeName(w, ctx, &r.type_name);
    try printFormat(w, r.format);
}

pub fn printNullTreatment(
    w: *Writer,
    treatment: ?JsonExpr.NullTreatment,
) Writer.Error!void {
    const t = treatment orelse return;
    try w.writeAll(enumText(@TypeOf(t), t, .{
        .null_on_null = " NULL ON NULL",
        .absent_on_null = " ABSENT ON NULL",
    }));
}

pub fn printUnique(w: *Writer, unique: ?JsonExpr.Unique) Writer.Error!void {
    const u = unique orelse return;
    try w.writeAll(if (u.with) " WITH UNIQUE" else " WITHOUT UNIQUE");
    if (u.keys_word) try w.writeAll(" KEYS");
}

pub fn printWrapper(w: *Writer, wrapper: ?JsonExpr.Wrapper) Writer.Error!void {
    const value = wrapper orelse return;
    try w.writeAll(enumText(@TypeOf(value), value, .{
        .without = " WITHOUT WRAPPER",
        .without_array = " WITHOUT ARRAY WRAPPER",
        .with_conditional = " WITH CONDITIONAL WRAPPER",
        .with_conditional_array = " WITH CONDITIONAL ARRAY WRAPPER",
        .with_unconditional = " WITH UNCONDITIONAL WRAPPER",
        .with_unconditional_array = " WITH UNCONDITIONAL ARRAY WRAPPER",
    }));
}

pub fn printQuotes(w: *Writer, quotes: ?JsonExpr.Quotes) Writer.Error!void {
    const q = quotes orelse return;
    try w.writeAll(if (q.omit) " OMIT QUOTES" else " KEEP QUOTES");
    if (q.on_scalar_string) try w.writeAll(" ON SCALAR STRING");
}

/// The text of a behavior clause up to a DEFAULT
/// expression, which prints as a child frame.
fn behaviorPrefix(empty: bool, behavior: JsonExpr.Behavior) []const u8 {
    _ = empty;
    return switch (behavior) {
        .error_ => " ERROR",
        .null_ => " NULL",
        .true_ => " TRUE",
        .false_ => " FALSE",
        .unknown => " UNKNOWN",
        .empty => " EMPTY",
        .empty_array => " EMPTY ARRAY",
        .empty_object => " EMPTY OBJECT",
        .default => " DEFAULT ",
    };
}

/// The ON EMPTY or ON ERROR suffix of a
/// behavior clause.
fn behaviorSuffix(empty: bool) []const u8 {
    return if (empty) " ON EMPTY" else " ON ERROR";
}

/// One JSON expression form on the printer
/// machine. `index` walks pairs, elements, and
/// PASSING variables; `tail_step` walks the
/// shared clause tail so a behavior DEFAULT can
/// print as a child frame mid-tail.
pub const JsonFrame = struct {
    j: *const JsonExpr,
    stage: enum {
        start,
        pair_key_done,
        pair_value_done,
        elem_done,
        context_done,
        single_done,
        path_done,
        passing_value_done,
        query_done,
        order_done,
        tail,
        behavior_done,
        close,
        filter_done,
        over_done,
    } = .start,
    index: usize = 0,
    tail_step: usize = 0,
};

fn pushExpr(ctx: Ctx, f: *JsonFrame, e: *const ast.Expr, stage: @TypeOf(f.stage)) Writer.Error!void {
    f.stage = stage;
    try pushFrame(ctx, .{ .expr = .{ .e = e, .ctx_bp = 0 } });
}

/// True when a pair key needs parentheses to
/// re-parse before the VALUE separator: only a
/// primary expression stands bare there.
fn keyNeedsParens(pair: JsonExpr.Pair) bool {
    if (!pair.value_form) return false;
    return switch (pair.key.kind) {
        .literal, .column, .parameter, .function_call, .typed_literal, .case_, .array, .exists, .subquery, .row, .json => false,
        else => true,
    };
}

fn pushPairKey(w: *Writer, ctx: Ctx, f: *JsonFrame) Writer.Error!void {
    const pair = pairsOf(f)[f.index];
    if (keyNeedsParens(pair)) try w.writeByte('(');
    try pushExpr(ctx, f, pair.key, .pair_key_done);
}

fn pairsOf(f: *JsonFrame) []const JsonExpr.Pair {
    return switch (f.j.kind) {
        .object => |o| o.pairs,
        .object_agg => |*o| @as(*const [1]JsonExpr.Pair, @ptrCast(&o.pair)),
        else => &.{},
    };
}

pub fn stepJson(w: *Writer, ctx: Ctx, f: *JsonFrame) Writer.Error!void {
    switch (f.stage) {
        .start => try stepJsonStart(w, ctx, f),
        .pair_key_done => {
            const pair = pairsOf(f)[f.index];
            if (keyNeedsParens(pair)) try w.writeByte(')');
            try w.writeAll(if (pair.value_form) " VALUE " else ": ");
            try pushExpr(ctx, f, pair.value, .pair_value_done);
        },
        .pair_value_done => {
            const pair = pairsOf(f)[f.index];
            try printFormat(w, pair.format);
            f.index += 1;
            if (f.index < pairsOf(f).len) {
                try w.writeAll(", ");
                try pushPairKey(w, ctx, f);
                return;
            }
            f.stage = .tail;
        },
        .elem_done => {
            const elements: []const JsonExpr.Element = switch (f.j.kind) {
                .array => |a| a.elements,
                .array_agg => |*a| @as(*const [1]JsonExpr.Element, @ptrCast(&a.element)),
                else => &.{},
            };
            try printFormat(w, elements[f.index].format);
            f.index += 1;
            if (f.index < elements.len) {
                try w.writeAll(", ");
                try pushExpr(ctx, f, elements[f.index].expr, .elem_done);
                return;
            }
            if (f.j.kind == .array_agg and f.j.kind.array_agg.order_by.len > 0) {
                try w.writeByte(' ');
                f.stage = .order_done;
                try pushFrame(ctx, .{ .order = .{
                    .items = f.j.kind.array_agg.order_by.constItems(),
                } });
                return;
            }
            f.stage = .tail;
        },
        .order_done => {
            f.stage = .tail;
        },
        .query_done => {
            try printFormat(w, f.j.kind.array.query_format);
            f.stage = .tail;
        },
        .single_done => {
            try printFormat(w, switch (f.j.kind) {
                .constructor => |c| c.format,
                .serialize => |s| s.format,
                else => null,
            });
            f.stage = .tail;
        },
        .context_done => {
            const q = queryFuncOf(f);
            try printFormat(w, q.context_format);
            try w.writeAll(", ");
            try pushExpr(ctx, f, q.path, .path_done);
        },
        .path_done => {
            const q = queryFuncOf(f);
            if (q.passing.len > 0) {
                try w.writeAll(" PASSING ");
                f.index = 0;
                try pushExpr(ctx, f, q.passing[0].value, .passing_value_done);
                return;
            }
            f.stage = .tail;
        },
        .passing_value_done => {
            const q = queryFuncOf(f);
            try printFormat(w, q.passing[f.index].format);
            try w.writeAll(" AS ");
            try printName(w, ctx, q.passing[f.index].name);
            f.index += 1;
            if (f.index < q.passing.len) {
                try w.writeAll(", ");
                try pushExpr(ctx, f, q.passing[f.index].value, .passing_value_done);
                return;
            }
            f.stage = .tail;
        },
        .tail => try stepJsonTail(w, ctx, f),
        .behavior_done => {
            try w.writeAll(behaviorSuffix(f.tail_step == 6));
            f.stage = .tail;
        },
        .close => try stepJsonClose(w, ctx, f),
        .filter_done => {
            try w.writeByte(')');
            f.stage = .close;
            // FILTER printed; the close step now
            // only owes OVER.
            f.tail_step = 1;
        },
        .over_done => popFrame(ctx),
    }
}

fn queryFuncOf(f: *JsonFrame) *const JsonExpr.QueryFunc {
    return switch (f.j.kind) {
        .exists => |*q| q,
        .value => |*q| q,
        .query => |*q| q,
        else => unreachable,
    };
}

fn stepJsonStart(w: *Writer, ctx: Ctx, f: *JsonFrame) Writer.Error!void {
    try w.writeAll(switch (f.j.kind) {
        .constructor => "JSON(",
        .serialize => "JSON_SERIALIZE(",
        .scalar => "JSON_SCALAR(",
        .object => "JSON_OBJECT(",
        .array => "JSON_ARRAY(",
        .object_agg => "JSON_OBJECTAGG(",
        .array_agg => "JSON_ARRAYAGG(",
        .exists => "JSON_EXISTS(",
        .value => "JSON_VALUE(",
        .query => "JSON_QUERY(",
    });
    switch (f.j.kind) {
        .constructor => |c| try pushExpr(ctx, f, c.expr, .single_done),
        .serialize => |s| try pushExpr(ctx, f, s.expr, .single_done),
        .scalar => |s| try pushExpr(ctx, f, s.expr, .single_done),
        .object, .object_agg => {
            if (pairsOf(f).len == 0) {
                f.stage = .tail;
                return;
            }
            try pushPairKey(w, ctx, f);
        },
        .array => |a| {
            if (a.query) |q| {
                f.stage = .query_done;
                try pushFrame(ctx, .{ .query = .{ .q = q } });
                return;
            }
            if (a.elements.len == 0) {
                f.stage = .tail;
                return;
            }
            try pushExpr(ctx, f, a.elements[0].expr, .elem_done);
        },
        .array_agg => |a| try pushExpr(ctx, f, a.element.expr, .elem_done),
        .exists, .value, .query => {
            try pushExpr(ctx, f, queryFuncOf(f).context, .context_done);
        },
    }
}

/// The shared clause tail in PostgreSQL clause
/// order. Steps: null treatment, uniqueness,
/// RETURNING, wrapper, quotes, ON EMPTY, ON
/// ERROR; each form sets only its own clauses,
/// so absent clauses print nothing.
fn stepJsonTail(w: *Writer, ctx: Ctx, f: *JsonFrame) Writer.Error!void {
    const step = f.tail_step;
    f.tail_step += 1;
    switch (step) {
        0 => try printNullTreatment(w, switch (f.j.kind) {
            .object => |o| o.null_treatment,
            .array => |a| a.null_treatment,
            .object_agg => |o| o.null_treatment,
            .array_agg => |a| a.null_treatment,
            else => null,
        }),
        1 => try printUnique(w, switch (f.j.kind) {
            .constructor => |c| c.unique,
            .object => |o| o.unique,
            .object_agg => |o| o.unique,
            else => null,
        }),
        2 => try printReturning(w, ctx, switch (f.j.kind) {
            .serialize => |s| s.returning,
            .object => |o| o.returning,
            .array => |a| a.returning,
            .object_agg => |o| o.returning,
            .array_agg => |a| a.returning,
            .exists, .value, .query => queryFuncOf(f).returning,
            else => null,
        }),
        3 => if (f.j.kind == .query)
            try printWrapper(w, queryFuncOf(f).wrapper),
        4 => if (f.j.kind == .query)
            try printQuotes(w, queryFuncOf(f).quotes),
        5 => {
            if (try printBehavior(w, ctx, f, true)) return;
        },
        6 => {
            if (try printBehavior(w, ctx, f, false)) return;
        },
        else => {
            f.tail_step = 0;
            f.stage = .close;
            return;
        },
    }
    f.stage = .tail;
}

/// Print one behavior clause; true when a
/// DEFAULT child frame was pushed.
fn printBehavior(
    w: *Writer,
    ctx: Ctx,
    f: *JsonFrame,
    empty: bool,
) Writer.Error!bool {
    const behavior: ?JsonExpr.Behavior = switch (f.j.kind) {
        .exists, .value, .query => if (empty)
            queryFuncOf(f).on_empty
        else
            queryFuncOf(f).on_error,
        else => null,
    };
    const b = behavior orelse return false;
    try w.writeAll(behaviorPrefix(empty, b));
    switch (b) {
        .default => |e| {
            try pushExpr(ctx, f, e, .behavior_done);
            return true;
        },
        else => {
            try w.writeAll(behaviorSuffix(empty));
            return false;
        },
    }
}

fn stepJsonClose(w: *Writer, ctx: Ctx, f: *JsonFrame) Writer.Error!void {
    const agg_filter: ?*const ast.Expr = switch (f.j.kind) {
        .object_agg => |o| o.filter,
        .array_agg => |a| a.filter,
        else => null,
    };
    const agg_over: ?*const ast.Window = switch (f.j.kind) {
        .object_agg => |*o| if (o.over) |*win| win else null,
        .array_agg => |*a| if (a.over) |*win| win else null,
        else => null,
    };
    if (f.tail_step == 0) {
        try w.writeByte(')');
        if (agg_filter) |filter| {
            try w.writeAll(" FILTER (WHERE ");
            try pushExpr(ctx, f, filter, .filter_done);
            return;
        }
        f.tail_step = 1;
    }
    if (agg_over) |window| {
        try w.writeAll(" OVER ");
        f.stage = .over_done;
        try pushFrame(ctx, .{ .window = .{ .window = window } });
        return;
    }
    popFrame(ctx);
}

/// JSON_TABLE on the printer machine.
pub const JsonTableFrame = struct {
    t: *const ast.JsonTable,
    stage: enum {
        start,
        context_done,
        path_done,
        passing_value_done,
        columns_done,
    } = .start,
    index: usize = 0,
};

pub fn stepJsonTable(
    w: *Writer,
    ctx: Ctx,
    f: *JsonTableFrame,
) Writer.Error!void {
    switch (f.stage) {
        .start => {
            try w.writeAll("JSON_TABLE(");
            f.stage = .context_done;
            try pushFrame(ctx, .{ .expr = .{ .e = f.t.context, .ctx_bp = 0 } });
        },
        .context_done => {
            try printFormat(w, f.t.context_format);
            try w.writeAll(", ");
            f.stage = .path_done;
            try pushFrame(ctx, .{ .expr = .{ .e = f.t.path, .ctx_bp = 0 } });
        },
        .path_done => {
            if (f.t.path_name) |name| {
                try w.writeAll(" AS ");
                try printName(w, ctx, name);
            }
            if (f.t.passing.len > 0) {
                try w.writeAll(" PASSING ");
                f.index = 0;
                f.stage = .passing_value_done;
                try pushFrame(ctx, .{ .expr = .{
                    .e = f.t.passing[0].value,
                    .ctx_bp = 0,
                } });
                return;
            }
            try printColumnsHead(w, ctx, f);
        },
        .passing_value_done => {
            try printFormat(w, f.t.passing[f.index].format);
            try w.writeAll(" AS ");
            try printName(w, ctx, f.t.passing[f.index].name);
            f.index += 1;
            if (f.index < f.t.passing.len) {
                try w.writeAll(", ");
                try pushFrame(ctx, .{ .expr = .{
                    .e = f.t.passing[f.index].value,
                    .ctx_bp = 0,
                } });
                return;
            }
            try printColumnsHead(w, ctx, f);
        },
        .columns_done => {
            if (f.t.on_error) |behavior| {
                try w.writeAll(behaviorPrefix(false, behavior));
                try w.writeAll(behaviorSuffix(false));
            }
            try w.writeByte(')');
            if (f.t.with_ordinality)
                try w.writeAll(" WITH ORDINALITY");
            if (f.t.alias) |alias|
                try printer_core.printTableAlias(w, ctx, alias);
            popFrame(ctx);
        },
    }
}

fn printColumnsHead(
    w: *Writer,
    ctx: Ctx,
    f: *JsonTableFrame,
) Writer.Error!void {
    try w.writeAll(" COLUMNS (");
    f.stage = .columns_done;
    try pushFrame(ctx, .{ .json_columns = .{ .columns = f.t.columns } });
}

/// One COLUMNS list on the printer machine;
/// NESTED lists run as child frames.
pub const JsonColumnsFrame = struct {
    columns: []const ast.JsonTable.Column,
    stage: enum {
        item,
        nested_path_done,
        nested_columns_done,
        col_path_done,
        behavior_done,
    } = .item,
    index: usize = 0,
    /// Behavior clause phase within one column:
    /// 0 ON EMPTY, 1 ON ERROR, 2 done.
    behavior_phase: u2 = 0,
};

pub fn stepJsonColumns(
    w: *Writer,
    ctx: Ctx,
    f: *JsonColumnsFrame,
) Writer.Error!void {
    switch (f.stage) {
        .item => try stepJsonColumnItem(w, ctx, f),
        .nested_path_done => {
            const nested = f.columns[f.index].nested;
            if (nested.path_name) |name| {
                try w.writeAll(" AS ");
                try printName(w, ctx, name);
            }
            try w.writeAll(" COLUMNS (");
            f.stage = .nested_columns_done;
            try pushFrame(ctx, .{ .json_columns = .{
                .columns = nested.columns,
            } });
        },
        .nested_columns_done => try afterJsonColumn(w, ctx, f),
        .col_path_done => try stepJsonColumnTail(w, ctx, f),
        .behavior_done => {
            try w.writeAll(behaviorSuffix(f.behavior_phase == 0));
            f.behavior_phase += 1;
            try stepJsonColumnTail(w, ctx, f);
        },
    }
}

fn stepJsonColumnItem(
    w: *Writer,
    ctx: Ctx,
    f: *JsonColumnsFrame,
) Writer.Error!void {
    if (f.index >= f.columns.len) {
        try w.writeByte(')');
        popFrame(ctx);
        return;
    }
    if (f.index > 0) try w.writeAll(", ");
    switch (f.columns[f.index]) {
        .ordinality => |name| {
            try printName(w, ctx, name);
            try w.writeAll(" FOR ORDINALITY");
            try afterJsonColumn(w, ctx, f);
        },
        .nested => |nested| {
            try w.writeAll("NESTED ");
            if (nested.path_word) try w.writeAll("PATH ");
            f.stage = .nested_path_done;
            try pushFrame(ctx, .{ .expr = .{
                .e = nested.path,
                .ctx_bp = 0,
            } });
        },
        .regular => |*r| {
            try printName(w, ctx, r.name);
            try w.writeByte(' ');
            try printTypeName(w, ctx, &r.type_name);
            try printFormat(w, r.format);
            f.behavior_phase = 0;
            if (r.path) |path| {
                try w.writeAll(" PATH ");
                f.stage = .col_path_done;
                try pushFrame(ctx, .{ .expr = .{ .e = path, .ctx_bp = 0 } });
                return;
            }
            try stepJsonColumnTail(w, ctx, f);
        },
        .exists => |*e| {
            try printName(w, ctx, e.name);
            try w.writeByte(' ');
            try printTypeName(w, ctx, &e.type_name);
            try w.writeAll(" EXISTS");
            f.behavior_phase = 1;
            if (e.path) |path| {
                try w.writeAll(" PATH ");
                f.stage = .col_path_done;
                try pushFrame(ctx, .{ .expr = .{ .e = path, .ctx_bp = 0 } });
                return;
            }
            try stepJsonColumnTail(w, ctx, f);
        },
    }
}

fn stepJsonColumnTail(
    w: *Writer,
    ctx: Ctx,
    f: *JsonColumnsFrame,
) Writer.Error!void {
    switch (f.columns[f.index]) {
        .regular => |*r| {
            if (f.behavior_phase == 0) {
                try printWrapper(w, r.wrapper);
                try printQuotes(w, r.quotes);
            }
            const behavior = if (f.behavior_phase == 0)
                r.on_empty
            else if (f.behavior_phase == 1)
                r.on_error
            else
                null;
            if (behavior) |b| {
                try w.writeAll(behaviorPrefix(f.behavior_phase == 0, b));
                if (b != .default) {
                    try w.writeAll(behaviorSuffix(f.behavior_phase == 0));
                }
                if (b == .default) {
                    f.stage = .behavior_done;
                    try pushFrame(ctx, .{ .expr = .{
                        .e = b.default,
                        .ctx_bp = 0,
                    } });
                    return;
                }
            }
            if (f.behavior_phase < 2) {
                f.behavior_phase += 1;
                try stepJsonColumnTail(w, ctx, f);
                return;
            }
        },
        .exists => |*e| {
            if (f.behavior_phase == 1) {
                if (e.on_error) |b| {
                    try w.writeAll(behaviorPrefix(false, b));
                    try w.writeAll(behaviorSuffix(false));
                }
                f.behavior_phase = 2;
            }
        },
        else => unreachable,
    }
    try afterJsonColumn(w, ctx, f);
}

fn afterJsonColumn(
    w: *Writer,
    ctx: Ctx,
    f: *JsonColumnsFrame,
) Writer.Error!void {
    _ = w;
    _ = ctx;
    f.index += 1;
    f.stage = .item;
}
