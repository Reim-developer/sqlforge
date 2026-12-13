//! SQL/JSON special-form parsing: JSON_OBJECT,
//! JSON_ARRAY, JSON_OBJECTAGG, JSON_ARRAYAGG
//! (PostgreSQL 15 forms), JSON_EXISTS,
//! JSON_VALUE, JSON_QUERY, and JSON_TABLE
//! (PostgreSQL 17 forms in the same grammar).
//! The forms parse on the frame machine, like the
//! other special forms, so nesting spends heap
//! frames, not call-stack frames. The shared
//! clauses (FORMAT JSON, RETURNING, null
//! treatment, uniqueness, PASSING, wrapper,
//! quotes, ON EMPTY and ON ERROR behaviors) are
//! parsed once here with context parameters and
//! reused by every form that admits them,
//! including the JSON_TABLE column clauses.

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const mem = @import("mem");
const parser_mod = @import("parser.zig");
const machine_mod = @import("machine.zig");
const SmallVector = mem.SmallVector;
const Span = ast.Span;
const Error = parser_mod.Error;
const Expr = ast.Expr;
const Name = ast.Name;
const JsonExpr = ast.JsonExpr;

const pushFrame = machine_mod.pushFrame;
const popFrame = machine_mod.popFrame;

/// Which JSON_TABLE column clause set a behavior
/// belongs to: the admitted behavior words are a
/// context parameter of the shared parser.
pub const BehaviorContext = enum {
    /// JSON_EXISTS and EXISTS columns: TRUE,
    /// FALSE, UNKNOWN, ERROR.
    exists,
    /// JSON_VALUE: ERROR, NULL, DEFAULT.
    value,
    /// JSON_QUERY and regular JSON_TABLE
    /// columns: ERROR, NULL, EMPTY ARRAY,
    /// EMPTY OBJECT, DEFAULT.
    query,
    /// JSON_TABLE itself: ERROR, EMPTY.
    table,
};

/// Parse an optional FORMAT JSON [ENCODING name]
/// clause. The clause starts only on the word
/// pair, so a column named format stays an
/// expression where one is expected.
pub fn eatFormat(self: anytype) Error!?JsonExpr.Format {
    if (!self.atWord("format") or !self.peekWordIs(1, "json")) return null;
    _ = self.advance(); // FORMAT
    _ = self.advance(); // JSON
    var format: JsonExpr.Format = .{};
    if (self.eatWord("encoding")) {
        const t = self.cur();
        if (t.kind != .word) return self.fail(.unexpected_token, "encoding name");
        _ = self.advance();
        format.encoding = try self.dupe(t.text);
    }
    return format;
}

/// Parse an optional RETURNING type [FORMAT
/// JSON] clause.
pub fn eatReturning(self: anytype) Error!?JsonExpr.Returning {
    if (!self.eatKw(.returning)) return null;
    const type_name = try self.parseTypeName(true, .pg_type);
    return .{
        .type_name = type_name,
        .format = try eatFormat(self),
    };
}

/// Parse an optional NULL ON NULL or ABSENT ON
/// NULL clause. The word pair must complete, so
/// a trailing NULL element or a column named
/// absent is not consumed as a clause.
pub fn eatNullTreatment(self: anytype) ?JsonExpr.NullTreatment {
    if (self.atKw(.null) and self.peekKw(1) == .on and
        self.peekKw(2) == .null)
    {
        _ = self.advance();
        _ = self.advance();
        _ = self.advance();
        return .null_on_null;
    }
    if (self.atWord("absent") and self.peekKw(1) == .on and
        self.peekKw(2) == .null)
    {
        _ = self.advance();
        _ = self.advance();
        _ = self.advance();
        return .absent_on_null;
    }
    return null;
}

/// Parse an optional WITH UNIQUE [KEYS] or
/// WITHOUT UNIQUE [KEYS] clause.
pub fn eatUnique(self: anytype) ?JsonExpr.Unique {
    const with = if (self.atKw(.with) and self.peekKw(1) == .unique)
        true
    else if (self.atKw(.without) and self.peekKw(1) == .unique)
        false
    else
        return null;
    _ = self.advance();
    _ = self.advance();
    return .{ .with = with, .keys_word = self.eatWord("keys") };
}

/// Parse an optional wrapper behavior: WITHOUT
/// [ARRAY] WRAPPER or WITH [CONDITIONAL |
/// UNCONDITIONAL] [ARRAY] WRAPPER.
pub fn eatWrapper(self: anytype) Error!?JsonExpr.Wrapper {
    if (self.atKw(.without) and
        (self.peekWordIs(1, "wrapper") or
            (self.peekWordIs(1, "array") and self.peekWordIs(2, "wrapper"))))
    {
        _ = self.advance(); // WITHOUT
        const array = self.eatWord("array");
        _ = self.advance(); // WRAPPER
        return if (array) .without_array else .without;
    }
    if (self.atKw(.with) and
        (self.peekWordIs(1, "wrapper") or self.peekWordIs(1, "array") or
            self.peekWordIs(1, "conditional") or
            self.peekWordIs(1, "unconditional")))
    {
        _ = self.advance(); // WITH
        var conditional = true;
        if (self.eatWord("conditional")) {
            conditional = true;
        } else if (self.eatWord("unconditional")) {
            conditional = false;
        }
        const array = self.eatWord("array");
        if (!self.eatWord("wrapper"))
            return self.fail(.unexpected_token, "WRAPPER");
        return switch (conditional) {
            true => if (array) .with_conditional_array else .with_conditional,
            false => if (array) .with_unconditional_array else .with_unconditional,
        };
    }
    return null;
}

/// Parse an optional KEEP QUOTES or OMIT QUOTES
/// behavior, with the ON SCALAR STRING suffix.
pub fn eatQuotes(self: anytype) Error!?JsonExpr.Quotes {
    const omit = if (self.atWord("keep") and self.peekWordIs(1, "quotes"))
        false
    else if (self.atWord("omit") and self.peekWordIs(1, "quotes"))
        true
    else
        return null;
    _ = self.advance();
    _ = self.advance();
    var quotes: JsonExpr.Quotes = .{ .omit = omit };
    if (self.atKw(.on) and self.peekWordIs(1, "scalar")) {
        _ = self.advance(); // ON
        _ = self.advance(); // SCALAR
        if (!self.eatWord("string"))
            return self.fail(.unexpected_token, "STRING");
        quotes.on_scalar_string = true;
    }
    return quotes;
}

/// The outcome of starting a behavior clause:
/// a complete behavior with its clause, a
/// DEFAULT whose expression the caller parses
/// on the frame machine (the ON EMPTY or
/// ON ERROR clause follows the expression), or
/// no clause.
pub const BehaviorStart = union(enum) {
    none,
    behavior: struct { empty: bool, behavior: JsonExpr.Behavior },
    default_expr,
};

/// Parse the head of a behavior clause:
/// behavior ON EMPTY or behavior ON ERROR, as
/// PostgreSQL spells it (DEFAULT 0 ON EMPTY,
/// ERROR ON ERROR). A DEFAULT behavior returns
/// `default_expr` with the expression still to
/// parse; the caller then reads the clause
/// with eatBehaviorClause. A behavior word
/// outside the context set is a syntax error.
pub fn eatBehaviorHead(
    self: anytype,
    context: BehaviorContext,
) Error!BehaviorStart {
    // DEFAULT always starts a behavior in this
    // position.
    if (self.atKw(.default) and (context == .value or context == .query)) {
        _ = self.advance();
        return .default_expr;
    }
    const candidate: ?struct { words: usize, behavior: JsonExpr.Behavior } =
        if (self.atWord("error"))
            .{ .words = 1, .behavior = .error_ }
        else if (self.atKw(.null))
            .{ .words = 1, .behavior = .null_ }
        else if (self.atKw(.true_))
            .{ .words = 1, .behavior = .true_ }
        else if (self.atKw(.false_))
            .{ .words = 1, .behavior = .false_ }
        else if (self.atKw(.unknown))
            .{ .words = 1, .behavior = .unknown }
        else if (self.atWord("empty") and self.peekWordIs(1, "array"))
            .{ .words = 2, .behavior = .empty_array }
        else if (self.atWord("empty") and self.peekWordIs(1, "object"))
            .{ .words = 2, .behavior = .empty_object }
        else if (self.atWord("empty"))
            .{ .words = 1, .behavior = .empty }
        else
            null;
    const cand = candidate orelse return .none;
    // The behavior must be followed by ON EMPTY
    // or ON ERROR; otherwise the word belongs
    // to the surrounding clause.
    if (!(self.peekKw(cand.words) == .on and
        (self.peekWordIs(cand.words + 1, "empty") or
            self.peekWordIs(cand.words + 1, "error"))))
        return .none;
    const empty = self.peekWordIs(cand.words + 1, "empty");
    const admitted = switch (context) {
        .exists => !empty and switch (cand.behavior) {
            .error_, .true_, .false_, .unknown => true,
            else => false,
        },
        .value => switch (cand.behavior) {
            .error_, .null_ => true,
            else => false,
        },
        .query => switch (cand.behavior) {
            .error_, .null_, .empty_array, .empty_object => true,
            else => false,
        },
        .table => !empty and switch (cand.behavior) {
            .error_, .empty => true,
            else => false,
        },
    };
    if (!admitted)
        return self.fail(.unexpected_token, "behavior ON EMPTY or ON ERROR");
    for (0..cand.words) |_| _ = self.advance();
    _ = self.advance(); // ON
    _ = self.advance(); // EMPTY or ERROR
    return .{ .behavior = .{ .empty = empty, .behavior = cand.behavior } };
}

/// Read the ON EMPTY or ON ERROR clause after
/// a DEFAULT behavior expression. True for
/// ON EMPTY.
pub fn eatBehaviorClause(self: anytype, context: BehaviorContext) Error!bool {
    if (!self.eatKw(.on))
        return self.fail(.unexpected_token, "ON EMPTY or ON ERROR");
    const empty = if (self.eatWord("empty"))
        true
    else if (self.eatWord("error"))
        false
    else
        return self.fail(.unexpected_token, "ON EMPTY or ON ERROR");
    if ((context == .exists or context == .table) and empty)
        return self.fail(.unexpected_token, "ON ERROR");
    return empty;
}

/// One JSON expression form on the frame
/// machine. Sub-expressions, the JSON_ARRAY
/// query, aggregate ORDER BY, FILTER, and OVER
/// run as child frames; the shared clause tail
/// parses in the frame's own steps.
pub const JsonFrame = struct {
    kind: enum { constructor, serialize, scalar, object, array, object_agg, array_agg, exists, value, query },
    stage: enum {
        start,
        key_done,
        value_done,
        elem_done,
        context_done,
        single_done,
        path_done,
        query_done,
        passing_item,
        passing_value_done,
        behavior_default_done,
        order_done,
        tail,
        close,
        filter_done,
        over_done,
        fallback_arg_done,
        fallback_order_done,
        fallback_suffix_done,
        delegate_done,
    } = .start,
    start_span: Span = undefined,
    name_span: Span = undefined,
    name_text: []const u8 = "json_object",
    pairs: SmallVector(JsonExpr.Pair, 4) = .{},
    elements: SmallVector(JsonExpr.Element, 4) = .{},
    passing: SmallVector(JsonExpr.Passing, 2) = .{},
    pending_key: ?*Expr = null,
    pending_value_form: bool = false,
    /// Token position where the pending key
    /// started; a parenthesized key is a primary
    /// for the VALUE separator.
    key_start_pos: usize = 0,
    context: ?*Expr = null,
    context_format: ?JsonExpr.Format = null,
    path: ?*Expr = null,
    query: ?*ast.Query = null,
    order_by: SmallVector(ast.OrderItem, 2) = .{},
    null_treatment: ?JsonExpr.NullTreatment = null,
    unique: ?JsonExpr.Unique = null,
    returning: ?JsonExpr.Returning = null,
    wrapper: ?JsonExpr.Wrapper = null,
    quotes: ?JsonExpr.Quotes = null,
    on_empty: ?JsonExpr.Behavior = null,
    on_error: ?JsonExpr.Behavior = null,
    behavior_empty: bool = false,
    filter: ?*Expr = null,
    over: ?ast.Window = null,
    fallback_args: SmallVector(ast.FunctionCall.Arg, 4) = .{},
    fallback_order: SmallVector(ast.OrderItem, 2) = .{},
};

fn pushExpr(self: anytype, f: *JsonFrame, stage: @TypeOf(f.stage)) Error!void {
    f.stage = stage;
    try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
}

/// True when a parsed key may stand before the
/// VALUE separator: PostgreSQL admits a primary
/// expression there, not a cast, unary, or
/// binary expression (parenthesized forms count
/// as primaries).
fn valueFormKey(key: *const Expr, parenthesized: bool) bool {
    if (parenthesized) return true;
    return switch (key.kind) {
        .literal, .column, .parameter, .function_call, .typed_literal, .case_, .array, .exists, .subquery, .row, .json => true,
        else => false,
    };
}

pub fn stepJson(self: anytype, f: *JsonFrame) Error!void {
    switch (f.stage) {
        .start => try stepJsonStart(self, f),
        .key_done => try stepJsonKeyDone(self, f),
        .value_done => {
            const value = self.res_expr.?;
            try f.pairs.append(self.arena, .{
                .key = f.pending_key.?,
                .value = value,
                .value_form = f.pending_value_form,
                .format = try eatFormat(self),
            });
            if (f.kind == .object and self.eat(.comma)) {
                f.key_start_pos = self.pos;
                try pushExpr(self, f, .key_done);
                return;
            }
            f.stage = .tail;
        },
        .elem_done => {
            const expr = self.res_expr.?;
            try f.elements.append(self.arena, .{
                .expr = expr,
                .format = try eatFormat(self),
            });
            if (f.kind == .array and self.eat(.comma)) {
                try pushExpr(self, f, .elem_done);
                return;
            }
            if (f.kind == .array_agg and self.atKw(.order)) {
                f.stage = .order_done;
                try pushFrame(self, .{ .order = .{} });
                return;
            }
            f.stage = .tail;
        },
        .order_done => {
            f.order_by = self.res_order_list;
            f.stage = .tail;
        },
        .context_done => {
            f.context = self.res_expr.?;
            f.context_format = try eatFormat(self);
            _ = try self.expect(.comma, "','");
            try pushExpr(self, f, .path_done);
        },
        .single_done => {
            f.context = self.res_expr.?;
            if (f.kind != .scalar)
                f.context_format = try eatFormat(self);
            f.stage = .tail;
        },
        .path_done => {
            f.path = self.res_expr.?;
            f.stage = .passing_item;
        },
        .query_done => {
            f.query = self.res_query.?;
            f.context_format = try eatFormat(self);
            f.stage = .tail;
        },
        .passing_item => try stepJsonPassing(self, f),
        .passing_value_done => {
            const value = self.res_expr.?;
            const format = try eatFormat(self);
            _ = try self.expectKw(.as, "AS");
            const name = try self.parseName();
            try f.passing.append(self.arena, .{
                .value = value,
                .format = format,
                .name = name,
            });
            if (self.eat(.comma)) {
                try pushExpr(self, f, .passing_value_done);
                return;
            }
            f.stage = .tail;
        },
        .behavior_default_done => {
            const behavior: JsonExpr.Behavior = .{ .default = self.res_expr.? };
            const context: BehaviorContext = switch (f.kind) {
                .exists => .exists,
                .value => .value,
                else => .query,
            };
            if (try eatBehaviorClause(self, context)) {
                if (f.on_empty != null or f.on_error != null)
                    return self.fail(.unexpected_token, "duplicate ON EMPTY clause");
                f.on_empty = behavior;
            } else {
                if (f.on_error != null)
                    return self.fail(.unexpected_token, "duplicate ON ERROR clause");
                f.on_error = behavior;
            }
            f.stage = .tail;
        },
        .tail => try stepJsonTail(self, f),
        .close => try stepJsonClose(self, f),
        .filter_done => {
            f.filter = self.res_expr.?;
            _ = try self.expect(.rparen, "')'");
            f.stage = .close;
        },
        .over_done => {
            f.over = self.res_window.?;
            try finishJson(self, f);
        },
        .fallback_arg_done => {
            try f.fallback_args.append(self.arena, .{ .expr = self.res_expr.? });
            if (self.eat(.comma)) {
                try pushExpr(self, f, .fallback_arg_done);
                return;
            }
            if (self.atKw(.order)) {
                f.stage = .fallback_order_done;
                try pushFrame(self, .{ .order = .{} });
                return;
            }
            try finishFallback(self, f);
        },
        .fallback_order_done => {
            f.fallback_order = self.res_order_list;
            try finishFallback(self, f);
        },
        .fallback_suffix_done, .delegate_done => {
            const call = self.res_call.?;
            self.res_expr = try self.makeExpr(call.span, .{
                .function_call = try self.create(ast.FunctionCall, call),
            });
            popFrame(self);
        },
    }
}

fn stepJsonStart(self: anytype, f: *JsonFrame) Error!void {
    const start = self.advance(); // the form name
    f.start_span = start.span;
    f.name_span = start.span;
    f.name_text = start.text;
    _ = try self.expect(.lparen, "'('");
    switch (f.kind) {
        .object => {
            // Named notation, a star, and DISTINCT
            // are ordinary-call grammar, not the
            // constructor form; PostgreSQL reads
            // JSON_OBJECT through the generic call
            // rule when no pair follows.
            if (self.at(.star) or self.atKw(.distinct) or
                (self.atLooseNameStart() and
                    (self.peek(1).kind == .colon_eq or
                        self.peek(1).kind == .fat_arrow)))
            {
                const name = try qualifiedJsonName(self, f);
                f.stage = .delegate_done;
                // The call frame expects the open
                // parenthesis; step back over it.
                self.pos -= 1;
                try pushFrame(self, .{ .call = .{ .name = name } });
                return;
            }
            if (self.at(.rparen) or self.atKw(.returning)) {
                f.stage = .tail;
                return;
            }
            f.key_start_pos = self.pos;
            try pushExpr(self, f, .key_done);
        },
        .object_agg => {
            f.key_start_pos = self.pos;
            try pushExpr(self, f, .key_done);
        },
        .array => {
            if (self.at(.rparen) or self.atKw(.returning)) {
                f.stage = .tail;
                return;
            }
            if (self.atKw(.select) or self.atKw(.values) or
                self.atKw(.table) or self.atKw(.with))
            {
                f.stage = .query_done;
                try pushFrame(self, .{ .query = .{} });
                return;
            }
            try pushExpr(self, f, .elem_done);
        },
        .array_agg => try pushExpr(self, f, .elem_done),
        .exists, .value, .query => try pushExpr(self, f, .context_done),
        .constructor, .serialize, .scalar => try pushExpr(self, f, .single_done),
    }
}

fn qualifiedJsonName(self: anytype, f: *JsonFrame) Error!ast.QualifiedName {
    var parts: SmallVector(Name, 2) = .{};
    try parts.append(self.arena, try self.internName(f.name_span, f.name_text));
    return .{ .span = f.name_span, .parts = parts };
}

fn stepJsonKeyDone(self: anytype, f: *JsonFrame) Error!void {
    const key = self.res_expr.?;
    if (self.eat(.colon)) {
        f.pending_key = key;
        f.pending_value_form = false;
        try pushExpr(self, f, .value_done);
        return;
    }
    if (self.atWord("value")) {
        if (!valueFormKey(key, self.tokens[f.key_start_pos].kind == .lparen)) {
            return self.fail(.unexpected_token, "':'");
        }
        _ = self.advance(); // VALUE
        f.pending_key = key;
        f.pending_value_form = true;
        try pushExpr(self, f, .value_done);
        return;
    }
    if (f.kind == .object and
        (self.at(.comma) or self.at(.rparen) or self.atKw(.order)))
    {
        // No pair follows: the generic function
        // call reading, as in PostgreSQL.
        try f.fallback_args.append(self.arena, .{ .expr = key });
        if (self.eat(.comma)) {
            try pushExpr(self, f, .fallback_arg_done);
            return;
        }
        if (self.atKw(.order)) {
            f.stage = .fallback_order_done;
            try pushFrame(self, .{ .order = .{} });
            return;
        }
        try finishFallback(self, f);
        return;
    }
    return self.fail(.unexpected_token, "':' or VALUE");
}

fn finishFallback(self: anytype, f: *JsonFrame) Error!void {
    const close = try self.expect(.rparen, "')'");
    const call: ast.FunctionCall = .{
        .span = f.name_span.join(close.span),
        .name = try qualifiedJsonName(self, f),
        .args = f.fallback_args,
        .order_by = f.fallback_order,
    };
    f.stage = .fallback_suffix_done;
    try pushFrame(self, .{ .suffix = .{ .call = call } });
}

fn stepJsonPassing(self: anytype, f: *JsonFrame) Error!void {
    if (self.eatWord("passing")) {
        try pushExpr(self, f, .passing_value_done);
        return;
    }
    f.stage = .tail;
}

/// The shared clause tail, in PostgreSQL clause
/// order per form. A clause out of order is left
/// for the closing parenthesis to reject.
fn stepJsonTail(self: anytype, f: *JsonFrame) Error!void {
    switch (f.kind) {
        .constructor => {
            if (f.unique == null) f.unique = eatUnique(self);
        },
        .serialize => {
            if (f.returning == null)
                f.returning = try eatReturning(self);
        },
        .scalar => {},
        .object, .object_agg => {
            if (f.pairs.len > 0 and f.null_treatment == null)
                f.null_treatment = eatNullTreatment(self);
            if (f.unique == null) f.unique = eatUnique(self);
            if (f.returning == null)
                f.returning = try eatReturning(self);
        },
        .array => {
            if (f.query == null and f.elements.len > 0 and
                f.null_treatment == null)
                f.null_treatment = eatNullTreatment(self);
            if (f.returning == null)
                f.returning = try eatReturning(self);
        },
        .array_agg => {
            if (f.null_treatment == null)
                f.null_treatment = eatNullTreatment(self);
            if (f.returning == null)
                f.returning = try eatReturning(self);
        },
        .exists => {
            if (f.returning == null)
                f.returning = try eatReturning(self);
            if (try behaviorStep(self, f, .exists)) return;
        },
        .value => {
            if (f.returning == null)
                f.returning = try eatReturning(self);
            if (try behaviorStep(self, f, .value)) return;
            if (try behaviorStep(self, f, .value)) return;
        },
        .query => {
            if (f.returning == null)
                f.returning = try eatReturning(self);
            if (f.wrapper == null)
                f.wrapper = try eatWrapper(self);
            if (f.quotes == null)
                f.quotes = try eatQuotes(self);
            if (try behaviorStep(self, f, .query)) return;
            if (try behaviorStep(self, f, .query)) return;
        },
    }
    f.stage = .close;
}

/// Start one behavior clause; true when a
/// DEFAULT expression frame was pushed and the
/// tail resumes after it.
fn behaviorStep(
    self: anytype,
    f: *JsonFrame,
    context: BehaviorContext,
) Error!bool {
    switch (try eatBehaviorHead(self, context)) {
        .none => return false,
        .behavior => |b| {
            if (b.empty) {
                if (f.on_empty != null or f.on_error != null)
                    return self.fail(.unexpected_token, "duplicate ON EMPTY clause");
                f.on_empty = b.behavior;
            } else {
                if (f.on_error != null)
                    return self.fail(.unexpected_token, "duplicate ON ERROR clause");
                f.on_error = b.behavior;
            }
            return false;
        },
        .default_expr => {
            try pushExpr(self, f, .behavior_default_done);
            return true;
        },
    }
}

fn stepJsonClose(self: anytype, f: *JsonFrame) Error!void {
    if (f.filter == null and f.over == null and
        (f.kind == .object_agg or f.kind == .array_agg))
    {
        // The closing parenthesis comes first;
        // FILTER and OVER are suffixes.
        if (self.at(.rparen)) {
            _ = self.advance();
            if (self.atKw(.filter) and self.peek(1).kind == .lparen) {
                _ = self.advance(); // FILTER
                _ = try self.expect(.lparen, "'('");
                _ = try self.expectKw(.where, "WHERE");
                try pushExpr(self, f, .filter_done);
                return;
            }
            if (self.atKw(.over) and
                (self.peek(1).kind == .lparen or self.peekNameStart(1)))
            {
                _ = self.advance(); // OVER
                f.stage = .over_done;
                try pushFrame(self, .{ .window = .{} });
                return;
            }
            try finishJson(self, f);
            return;
        }
    }
    if (f.kind == .object_agg or f.kind == .array_agg) {
        // FILTER was parsed; OVER may follow.
        if (self.atKw(.over) and
            (self.peek(1).kind == .lparen or self.peekNameStart(1)))
        {
            _ = self.advance(); // OVER
            f.stage = .over_done;
            try pushFrame(self, .{ .window = .{} });
            return;
        }
        try finishJson(self, f);
        return;
    }
    _ = try self.expect(.rparen, "')'");
    try finishJson(self, f);
}

fn finishJson(self: anytype, f: *JsonFrame) Error!void {
    const span = f.start_span.join(self.tokens[self.pos - 1].span);
    const kind: JsonExpr.Kind = switch (f.kind) {
        .constructor => .{ .constructor = .{
            .expr = f.context.?,
            .format = f.context_format,
            .unique = f.unique,
        } },
        .serialize => .{ .serialize = .{
            .expr = f.context.?,
            .format = f.context_format,
            .returning = f.returning,
        } },
        .scalar => .{ .scalar = .{ .expr = f.context.? } },
        .object => .{ .object = .{
            .pairs = try self.finishList(JsonExpr.Pair, 4, &f.pairs),
            .null_treatment = f.null_treatment,
            .unique = f.unique,
            .returning = f.returning,
        } },
        .array => .{ .array = .{
            .elements = try self.finishList(JsonExpr.Element, 4, &f.elements),
            .query = f.query,
            .query_format = f.context_format,
            .null_treatment = f.null_treatment,
            .returning = f.returning,
        } },
        .object_agg => .{ .object_agg = .{
            .pair = f.pairs.constItems()[0],
            .null_treatment = f.null_treatment,
            .unique = f.unique,
            .returning = f.returning,
            .filter = f.filter,
            .over = f.over,
        } },
        .array_agg => .{ .array_agg = .{
            .element = f.elements.constItems()[0],
            .order_by = f.order_by,
            .null_treatment = f.null_treatment,
            .returning = f.returning,
            .filter = f.filter,
            .over = f.over,
        } },
        .exists => .{ .exists = queryFunc(f) },
        .value => .{ .value = queryFunc(f) },
        .query => .{ .query = queryFunc(f) },
    };
    // PASSING variables finish into the payload
    // slice; the frame vector is the source.
    const payload = try self.create(JsonExpr, .{ .span = span, .kind = kind });
    if (f.kind == .exists or f.kind == .value or f.kind == .query) {
        const passing = try self.finishList(JsonExpr.Passing, 2, &f.passing);
        switch (payload.kind) {
            .exists => |*q| q.passing = passing,
            .value => |*q| q.passing = passing,
            .query => |*q| q.passing = passing,
            else => unreachable,
        }
    }
    self.res_expr = try self.makeExpr(span, .{ .json = payload });
    popFrame(self);
}

fn queryFunc(f: *JsonFrame) JsonExpr.QueryFunc {
    return .{
        .context = f.context.?,
        .context_format = f.context_format,
        .path = f.path.?,
        .returning = f.returning,
        .wrapper = f.wrapper,
        .quotes = f.quotes,
        .on_empty = f.on_empty,
        .on_error = f.on_error,
    };
}

/// JSON_TABLE on the frame machine: context and
/// path expressions, PASSING values, and the
/// COLUMNS list run as child frames.
pub const JsonTableFrame = struct {
    stage: enum {
        start,
        context_done,
        path_done,
        passing_item,
        passing_value_done,
        columns_done,
    } = .start,
    lateral: bool = false,
    start_span: Span = undefined,
    context: *Expr = undefined,
    context_format: ?JsonExpr.Format = null,
    path: *Expr = undefined,
    path_name: ?Name = null,
    passing: SmallVector(JsonExpr.Passing, 2) = .{},
};

pub fn stepJsonTable(self: anytype, f: *JsonTableFrame) Error!void {
    switch (f.stage) {
        .start => {
            const name = try self.expectKw(.json_table, "JSON_TABLE");
            f.start_span = name.span;
            _ = try self.expect(.lparen, "'('");
            f.stage = .context_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .context_done => {
            f.context = self.res_expr.?;
            f.context_format = try eatFormat(self);
            _ = try self.expect(.comma, "','");
            f.stage = .path_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .path_done => {
            f.path = self.res_expr.?;
            if (self.eatKw(.as)) f.path_name = try self.parseName();
            if (self.eatWord("passing")) {
                f.stage = .passing_item;
                return;
            }
            try expectColumns(self, f);
        },
        .passing_item => {
            f.stage = .passing_value_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .passing_value_done => {
            const value = self.res_expr.?;
            const format = try eatFormat(self);
            _ = try self.expectKw(.as, "AS");
            const name = try self.parseName();
            try f.passing.append(self.arena, .{
                .value = value,
                .format = format,
                .name = name,
            });
            if (self.eat(.comma)) {
                f.stage = .passing_item;
                return;
            }
            try expectColumns(self, f);
        },
        .columns_done => {
            const columns = self.res_json_columns.?;
            var on_error: ?JsonExpr.Behavior = null;
            switch (try eatBehaviorHead(self, .table)) {
                .none => {},
                .behavior => |b| on_error = b.behavior,
                .default_expr => unreachable,
            }
            const close = try self.expect(.rparen, "')'");
            const alias = try self.parseOptionalTableAlias();
            const payload = try self.create(ast.JsonTable, .{
                .span = f.start_span.join(close.span),
                .context = f.context,
                .context_format = f.context_format,
                .path = f.path,
                .path_name = f.path_name,
                .passing = try self.finishList(JsonExpr.Passing, 2, &f.passing),
                .columns = columns,
                .on_error = on_error,
                .alias = alias,
            });
            self.res_table = .{
                .span = payload.span,
                .lateral = f.lateral,
                .kind = .{ .json_table = payload },
            };
            popFrame(self);
        },
    }
}

fn expectColumns(self: anytype, f: *JsonTableFrame) Error!void {
    if (!self.eatWord("columns"))
        return self.fail(.unexpected_token, "COLUMNS");
    _ = try self.expect(.lparen, "'('");
    f.stage = .columns_done;
    try pushFrame(self, .{ .json_columns = .{} });
}

/// One COLUMNS list on the frame machine. NESTED
/// column lists run as child frames of the same
/// kind, so nesting depth spends heap frames.
pub const JsonColumnsFrame = struct {
    stage: enum {
        item,
        nested_path_done,
        nested_columns_done,
        col_path_done,
        col_tail,
        col_behavior_default_done,
    } = .item,
    columns: SmallVector(ast.JsonTable.Column, 4) = .{},
    /// The column under construction.
    pending_name: Name = undefined,
    pending_type: ast.TypeName = undefined,
    pending_exists: bool = false,
    pending_format: ?JsonExpr.Format = null,
    pending_path: ?*Expr = null,
    pending_wrapper: ?JsonExpr.Wrapper = null,
    pending_quotes: ?JsonExpr.Quotes = null,
    pending_on_empty: ?JsonExpr.Behavior = null,
    pending_on_error: ?JsonExpr.Behavior = null,
    /// Behavior clause phase: 0 ON EMPTY,
    /// 1 ON ERROR, 2 done.
    behavior_phase: u2 = 0,
    nested_span: Span = undefined,
    nested_path: *Expr = undefined,
    nested_path_word: bool = false,
    nested_path_name: ?Name = null,
};

pub fn stepJsonColumns(self: anytype, f: *JsonColumnsFrame) Error!void {
    switch (f.stage) {
        .item => try stepJsonColumnItem(self, f),
        .nested_path_done => {
            f.nested_path = self.res_expr.?;
            if (self.eatKw(.as))
                f.nested_path_name = try self.parseName();
            if (!self.eatWord("columns"))
                return self.fail(.unexpected_token, "COLUMNS");
            _ = try self.expect(.lparen, "'('");
            f.stage = .nested_columns_done;
            try pushFrame(self, .{ .json_columns = .{} });
        },
        .nested_columns_done => {
            const nested = try self.create(ast.JsonTable.Nested, .{
                .span = f.nested_span,
                .path = f.nested_path,
                .path_word = f.nested_path_word,
                .path_name = f.nested_path_name,
                .columns = self.res_json_columns.?,
            });
            try f.columns.append(self.arena, .{ .nested = nested });
            try afterJsonColumn(self, f);
        },
        .col_path_done => {
            f.pending_path = self.res_expr.?;
            f.stage = .col_tail;
        },
        .col_tail => try stepJsonColumnTail(self, f),
        .col_behavior_default_done => {
            const behavior: JsonExpr.Behavior =
                .{ .default = self.res_expr.? };
            if (try eatBehaviorClause(self, .query)) {
                if (f.pending_on_empty != null or f.pending_on_error != null)
                    return self.fail(.unexpected_token, "duplicate ON EMPTY clause");
                f.pending_on_empty = behavior;
            } else {
                if (f.pending_on_error != null)
                    return self.fail(.unexpected_token, "duplicate ON ERROR clause");
                f.pending_on_error = behavior;
            }
            f.behavior_phase += 1;
            f.stage = .col_tail;
        },
    }
}

fn stepJsonColumnItem(self: anytype, f: *JsonColumnsFrame) Error!void {
    if (self.atWord("nested")) {
        f.nested_span = self.advance().span;
        f.nested_path_word = self.eatWord("path");
        f.nested_path_name = null;
        f.stage = .nested_path_done;
        try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        return;
    }
    const name = try self.parseName();
    if (self.eatKw(.for_)) {
        _ = try self.expectKw(.ordinality, "ORDINALITY");
        try f.columns.append(self.arena, .{ .ordinality = name });
        try afterJsonColumn(self, f);
        return;
    }
    f.pending_name = name;
    f.pending_type = try self.parseTypeName(true, .pg_type);
    f.pending_exists = self.eatWord("exists");
    f.pending_format = if (f.pending_exists)
        null
    else
        try eatFormat(self);
    f.pending_path = null;
    f.pending_wrapper = null;
    f.pending_quotes = null;
    f.pending_on_empty = null;
    f.pending_on_error = null;
    f.behavior_phase = if (f.pending_exists) 1 else 0;
    if (self.eatWord("path")) {
        f.stage = .col_path_done;
        try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        return;
    }
    f.stage = .col_tail;
}

fn stepJsonColumnTail(self: anytype, f: *JsonColumnsFrame) Error!void {
    if (!f.pending_exists) {
        if (f.pending_wrapper == null)
            f.pending_wrapper = try eatWrapper(self);
        if (f.pending_quotes == null)
            f.pending_quotes = try eatQuotes(self);
    }
    while (f.behavior_phase < 2) {
        const context: BehaviorContext =
            if (f.pending_exists) .exists else .query;
        switch (try eatBehaviorHead(self, context)) {
            .none => break,
            .behavior => |b| {
                if (b.empty) {
                    if (f.pending_on_empty != null or f.pending_on_error != null)
                        return self.fail(.unexpected_token, "duplicate ON EMPTY clause");
                    f.pending_on_empty = b.behavior;
                } else {
                    if (f.pending_on_error != null)
                        return self.fail(.unexpected_token, "duplicate ON ERROR clause");
                    f.pending_on_error = b.behavior;
                }
                f.behavior_phase += 1;
            },
            .default_expr => {
                f.stage = .col_behavior_default_done;
                try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
                return;
            },
        }
    }
    if (f.pending_exists) {
        try f.columns.append(self.arena, .{ .exists = .{
            .name = f.pending_name,
            .type_name = f.pending_type,
            .path = f.pending_path,
            .on_error = f.pending_on_error,
        } });
    } else {
        try f.columns.append(self.arena, .{ .regular = .{
            .name = f.pending_name,
            .type_name = f.pending_type,
            .format = f.pending_format,
            .path = f.pending_path,
            .wrapper = f.pending_wrapper,
            .quotes = f.pending_quotes,
            .on_empty = f.pending_on_empty,
            .on_error = f.pending_on_error,
        } });
    }
    try afterJsonColumn(self, f);
}

fn afterJsonColumn(self: anytype, f: *JsonColumnsFrame) Error!void {
    if (self.eat(.comma)) {
        f.stage = .item;
        return;
    }
    _ = try self.expect(.rparen, "')'");
    self.res_json_columns = try self.finishList(ast.JsonTable.Column, 4, &f.columns);
    popFrame(self);
}
