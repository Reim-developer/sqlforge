//! Expression parsing: Pratt operators, primaries, function
//! calls, special forms, and window definitions.

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const errors = @import("diag");
const interner_mod = @import("interner");
const mem = @import("mem");
const parser_mod = @import("parser.zig");
const SmallVector = mem.SmallVector;
const Span = ast.Span;
const Token = lexer.Token;
const Keyword = lexer.Keyword;
const Diagnostic = errors.Diagnostic;
const Error = parser_mod.Error;
const Expr = ast.Expr;
const Statement = ast.Statement;
const Query = ast.Query;
const QueryBody = ast.QueryBody;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

/// The expression-height limit and accounting mode
/// live on the dialect descriptor (`max_expr_depth`,
/// `height_mode`). SQLite checks every expression's
/// height against an accumulated base: entering a
/// subquery adds the subquery node's own height to
/// the base its inner expressions are checked
/// against, so nested subqueries consume height
/// quadratically. The parser mirrors that accounting
/// bottom-up (see kindHeights) and rejects any node
/// whose effective height exceeds the limit.
pub fn makeExpr(self: anytype, span: Span, kind: Expr.Kind) Error!*Expr {
    const desc = @TypeOf(self.*).dialect_desc;
    const h = switch (desc.height_mode) {
        .sqlite_accumulating => kindHeights(kind),
        .plain => plainKindHeights(kind),
    };
    if (h.w > desc.max_expr_depth) return self.failAt(span, .too_deep, "");
    return try self.create(Expr, .{ .span = span, .kind = kind, .depth = h.h, .wheight = h.w });
}

/// Plain tree-depth heights: `h` and `w` coincide at
/// one plus the tallest child height. Subqueries
/// contribute their query height without the SQLite
/// accumulation base.
fn plainKindHeights(kind: Expr.Kind) Heights {
    var h: u32 = 0;
    const child = struct {
        fn see(e: *const Expr, acc: *u32) void {
            acc.* = maxU(acc.*, e.depth);
        }
        fn seeOpt(e: ?*Expr, acc: *u32) void {
            if (e) |x| see(x, acc);
        }
    };
    switch (kind) {
        .literal, .parameter, .default, .typed_literal, .column, .row_star => {},
        .unary => |u| child.see(u.expr, &h),
        .binary => |b| {
            child.see(b.left, &h);
            child.see(b.right, &h);
        },
        .is_null => |n| child.see(n.expr, &h),
        .is_truth => |n| child.see(n.expr, &h),
        .is_distinct_from => |n| {
            child.see(n.left, &h);
            child.see(n.right, &h);
        },
        .between => |b| {
            child.see(b.expr, &h);
            child.see(b.low, &h);
            child.see(b.high, &h);
        },
        .in_ => |n| {
            child.see(n.expr, &h);
            switch (n.source) {
                .list => |items| for (items.constItems()) |item| child.see(item, &h),
                .query => |q| h = maxU(h, q.qheight),
                .table => {},
                .table_function => |call| h = maxU(h, callArgW(call)),
            }
        },
        .like => |l| {
            child.see(l.expr, &h);
            child.see(l.pattern, &h);
            child.seeOpt(l.escape, &h);
        },
        .case_ => |c| {
            child.seeOpt(c.operand, &h);
            child.seeOpt(c.else_, &h);
            for (c.whens.constItems()) |when| {
                child.see(when.condition, &h);
                child.see(when.result, &h);
            }
        },
        .cast => |c| child.see(c.expr, &h),
        .function_call => |call| h = maxU(h, callArgW(call)),
        .extract => |x| child.see(x.source, &h),
        .substring => |sub| {
            child.see(sub.string, &h);
            child.seeOpt(sub.from, &h);
            child.seeOpt(sub.for_, &h);
            if (sub.similar) |sim| {
                child.see(sim.pattern, &h);
                child.see(sim.escape, &h);
            }
        },
        .trim => |tr| {
            child.see(tr.source, &h);
            child.seeOpt(tr.chars, &h);
        },
        .position => |pos| {
            child.see(pos.substring, &h);
            child.see(pos.string, &h);
        },
        .overlay => |o| {
            child.see(o.string, &h);
            child.see(o.placing, &h);
            child.see(o.from, &h);
            child.seeOpt(o.for_, &h);
        },
        .subquery => |q| h = maxU(h, q.qheight),
        .exists => |q| h = maxU(h, q.qheight),
        .row => |items| for (items.constItems()) |item| child.see(item, &h),
        .array => |a| switch (a) {
            .elements => |items| for (items.constItems()) |item| child.see(item, &h),
            .query => |q| h = maxU(h, q.qheight),
        },
        .subscript => |sub| {
            child.see(sub.base, &h);
            child.seeOpt(sub.index, &h);
            if (sub.slice) |sl| {
                child.seeOpt(sl.lower, &h);
                child.seeOpt(sl.upper, &h);
            }
        },
        .field => |f| child.see(f.base, &h),
        .expand => |e| child.see(e, &h),
        .collate => |c| child.see(c.expr, &h),
        .quantified => |q| {
            child.see(q.left, &h);
            child.see(q.right, &h);
        },
        .at_time_zone => |a| {
            child.see(a.expr, &h);
            child.seeOpt(a.zone, &h);
        },
        .overlaps => |o| {
            child.see(o.left, &h);
            child.see(o.right, &h);
        },
        .json => |j| h = maxU(h, jsonChildHeight(j)),
        .xml => |x| h = maxU(h, xmlChildHeight(x)),
        .is_json => |n| child.see(n.expr, &h),
        .interval => |n| child.see(n.expr, &h),
        .convert_using => |n| child.see(n.expr, &h),
        .match_against => |n| child.see(n.expr, &h),
        .json_value => |n| {
            child.see(n.expr, &h);
            child.see(n.path, &h);
        },
        .variable => {},
    }
    h += 1;
    return .{ .h = h, .w = h };
}

/// Expression heights under SQLite's accounting.
/// `h` is the node's own height (a leaf is 1); `w`
/// is the effective height: the largest accumulated
/// height of any expression in the subtree at base
/// zero. A subquery node's `w` adds its height to
/// the inner query's effective height, because
/// SQLite checks the inner expressions against a
/// base raised by the subquery node's height.
/// Heights were calibrated against the SQLite
/// oracle at each construct's boundary; constructs
/// SQLite checks at base zero (window, FILTER, and
/// aggregate ORDER BY expressions, BETWEEN bounds,
/// row-comparison elements) contribute only their
/// own bounded `w` and do not accumulate.
pub const Heights = struct { h: u32, w: u32 };

fn kindHeights(kind: Expr.Kind) Heights {
    return switch (kind) {
        .literal, .parameter, .default, .typed_literal, .row_star => .{ .h = 1, .w = 1 },
        // A qualified column carries one extra unit:
        // SQLite builds it as a dot node whose height
        // survives resolution to a column reference.
        .column => |qn| blk: {
            const h: u32 = if (qn.parts.len > 1) 2 else 1;
            break :blk .{ .h = h, .w = h };
        },
        .unary => |u| plus1(u.expr),
        .binary => |b| blk: {
            // A comparison against a row value is
            // height-transparent in SQLite: the
            // elements are checked at base zero and
            // the comparison adds nothing to the
            // containing tree. Position adjustments
            // for WHERE, HAVING, and ON clauses ride
            // on the query's side height instead.
            if (b.op.isComparison() and (isRow(b.left) or isRow(b.right))) {
                break :blk .{ .h = 1, .w = 1 };
            }
            break :blk plus1Pair(b.left, b.right);
        },
        .is_null => |n| plus1(n.expr),
        .is_truth => |n| plus1(n.expr),
        .is_distinct_from => |n| blk: {
            if (isRow(n.left) or isRow(n.right)) break :blk .{ .h = 1, .w = 1 };
            break :blk plus1Pair(n.left, n.right);
        },
        .between => |b| blk: {
            // The bounds are checked at base zero;
            // only the operand accumulates.
            const h: u32 = b.expr.depth + 1;
            break :blk .{ .h = h, .w = maxU(h, b.expr.wheight) };
        },
        .in_ => |n| inHeights(&n),
        .like => |l| blk: {
            const h: u32 = maxU(l.expr.depth, maxU(l.pattern.depth, optH(l.escape))) + 1;
            const w = maxU(h, maxU(l.expr.wheight, maxU(l.pattern.wheight, optW(l.escape))));
            break :blk .{ .h = h, .w = w };
        },
        .case_ => |c| blk: {
            var h = maxU(optH(c.operand), optH(c.else_));
            var w = maxU(optW(c.operand), optW(c.else_));
            for (c.whens.constItems()) |when| {
                h = maxU(h, maxU(when.condition.depth, when.result.depth));
                w = maxU(w, maxU(when.condition.wheight, when.result.wheight));
            }
            h += 1;
            break :blk .{ .h = h, .w = maxU(h, w) };
        },
        .cast => |c| plus1(c.expr),
        .function_call => |call| callHeights(call),
        .extract => |x| plus1(x.source),
        .substring => |sub| blk: {
            var h: u32 = maxU(sub.string.depth, maxU(optH(sub.from), optH(sub.for_)));
            var w: u32 = maxU(sub.string.wheight, maxU(optW(sub.from), optW(sub.for_)));
            if (sub.similar) |sim| {
                h = maxU(h, maxU(sim.pattern.depth, sim.escape.depth));
                w = maxU(w, maxU(sim.pattern.wheight, sim.escape.wheight));
            }
            h += 1;
            break :blk .{ .h = h, .w = maxU(h, w) };
        },
        .trim => |tr| blk: {
            const h: u32 = maxU(tr.source.depth, optH(tr.chars)) + 1;
            const w = maxU(h, maxU(tr.source.wheight, optW(tr.chars)));
            break :blk .{ .h = h, .w = w };
        },
        .position => |pos| plus1Pair(pos.substring, pos.string),
        .overlay => |o| blk: {
            const h: u32 = maxU(o.string.depth, maxU(o.placing.depth, maxU(o.from.depth, optH(o.for_)))) + 1;
            const w = maxU(h, maxU(o.string.wheight, maxU(o.placing.wheight, maxU(o.from.wheight, optW(o.for_)))));
            break :blk .{ .h = h, .w = w };
        },
        .subquery => |q| subqueryHeights(q),
        .exists => |q| subqueryHeights(q),
        .row => |items| blk: {
            var h: u32 = 1;
            var w: u32 = 1;
            for (items.constItems()) |item| {
                h = maxU(h, item.depth);
                w = maxU(w, item.wheight);
            }
            break :blk .{ .h = h, .w = w };
        },
        .array => |a| switch (a) {
            .elements => |items| blk: {
                var h: u32 = 0;
                var w: u32 = 0;
                for (items.constItems()) |item| {
                    h = maxU(h, item.depth);
                    w = maxU(w, item.wheight);
                }
                h += 1;
                break :blk .{ .h = h, .w = maxU(h, w) };
            },
            .query => |q| subqueryHeights(q),
        },
        .subscript => |sub| blk: {
            var h = maxU(sub.base.depth, optH(sub.index));
            var w = maxU(sub.base.wheight, optW(sub.index));
            if (sub.slice) |sl| {
                h = maxU(h, maxU(optH(sl.lower), optH(sl.upper)));
                w = maxU(w, maxU(optW(sl.lower), optW(sl.upper)));
            }
            h += 1;
            break :blk .{ .h = h, .w = maxU(h, w) };
        },
        .field => |f| plus1(f.base),
        .expand => |e| plus1(e),
        .collate => |c| .{ .h = c.expr.depth, .w = c.expr.wheight },
        .quantified => |q| plus1Pair(q.left, q.right),
        .at_time_zone => |a| if (a.zone) |zone| plus1Pair(a.expr, zone) else plus1(a.expr),
        .overlaps => |o| plus1Pair(o.left, o.right),
        // SQL/JSON forms are PostgreSQL-only; the
        // SQLite accounting never sees them, and
        // the plain child-height rule keeps the
        // switch exhaustive.
        .json => |j| blk: {
            const h: u32 = jsonChildHeight(j) + 1;
            break :blk .{ .h = h, .w = h };
        },
        .xml => |x| blk: {
            const h: u32 = xmlChildHeight(x) + 1;
            break :blk .{ .h = h, .w = h };
        },
        .is_json => |n| plus1(n.expr),
        .interval => |n| plus1(n.expr),
        .convert_using => |n| plus1(n.expr),
        .match_against => |n| plus1(n.expr),
        .json_value => |n| plus1Pair(n.expr, n.path),
        .variable => .{ .h = 1, .w = 1 },
    };
}

/// The tallest child height inside a SQL/JSON
/// form: pair keys and values, elements, the
/// context and path, PASSING values, behavior
/// defaults, aggregate FILTER and ORDER BY and
/// window expressions, and the JSON_ARRAY query
/// height.
fn jsonChildHeight(j: *const ast.JsonExpr) u32 {
    var h: u32 = 0;
    const see = struct {
        fn expr(e: *const Expr, acc: *u32) void {
            acc.* = maxU(acc.*, e.depth);
        }
        fn opt(e: ?*Expr, acc: *u32) void {
            if (e) |x| expr(x, acc);
        }
        fn behavior(b: ?ast.JsonExpr.Behavior, acc: *u32) void {
            if (b) |x| switch (x) {
                .default => |e| expr(e, acc),
                else => {},
            };
        }
        fn window(w: ?ast.Window, acc: *u32) void {
            if (w) |win| {
                for (win.partition_by.constItems()) |e| expr(e, acc);
                for (win.order_by.constItems()) |item| expr(item.expr, acc);
                if (win.frame) |frame| {
                    switch (frame.start) {
                        .preceding, .following => |e| expr(e, acc),
                        else => {},
                    }
                    if (frame.end) |end| switch (end) {
                        .preceding, .following => |e| expr(e, acc),
                        else => {},
                    };
                }
            }
        }
    };
    switch (j.kind) {
        .constructor => |c| see.expr(c.expr, &h),
        .serialize => |s| see.expr(s.expr, &h),
        .scalar => |s| see.expr(s.expr, &h),
        .object => |o| for (o.pairs) |pair| {
            see.expr(pair.key, &h);
            see.expr(pair.value, &h);
        },
        .array => |a| {
            for (a.elements) |el| see.expr(el.expr, &h);
            if (a.query) |q| h = maxU(h, q.qheight);
        },
        .object_agg => |o| {
            see.expr(o.pair.key, &h);
            see.expr(o.pair.value, &h);
            see.opt(o.filter, &h);
            see.window(o.over, &h);
        },
        .array_agg => |a| {
            see.expr(a.element.expr, &h);
            for (a.order_by.constItems()) |item| see.expr(item.expr, &h);
            see.opt(a.filter, &h);
            see.window(a.over, &h);
        },
        .exists, .value, .query => |q| {
            see.expr(q.context, &h);
            see.expr(q.path, &h);
            for (q.passing) |passing| see.expr(passing.value, &h);
            see.behavior(q.on_empty, &h);
            see.behavior(q.on_error, &h);
        },
    }
    return h;
}

/// The tallest child height inside an XML form.
fn xmlChildHeight(x: *const ast.XmlExpr) u32 {
    var h: u32 = 0;
    const see = struct {
        fn expr(e: *const Expr, acc: *u32) void {
            acc.* = maxU(acc.*, e.depth);
        }
    };
    switch (x.kind) {
        .element => |e| {
            for (e.attributes) |attr| see.expr(attr.value, &h);
            for (e.content) |content| see.expr(content, &h);
        },
        .forest => |items| for (items) |item| see.expr(item.value, &h),
        .pi => |p| if (p.content) |content| see.expr(content, &h),
        .root => |r| {
            see.expr(r.xml, &h);
            if (r.version == .expr) see.expr(r.version.expr, &h);
        },
        .parse => |p| see.expr(p.expr, &h),
        .serialize => |s| see.expr(s.expr, &h),
        .exists => |e| {
            see.expr(e.path, &h);
            see.expr(e.passing.expr, &h);
        },
    }
    return h;
}

fn maxU(a: u32, b: u32) u32 {
    return if (a > b) a else b;
}

fn isRow(e: *const Expr) bool {
    return e.kind == .row;
}

fn plus1(e: *const Expr) Heights {
    const h: u32 = e.depth + 1;
    return .{ .h = h, .w = maxU(h, e.wheight) };
}

fn plus1Pair(a: *const Expr, b: *const Expr) Heights {
    const h: u32 = maxU(a.depth, b.depth) + 1;
    return .{ .h = h, .w = maxU(h, maxU(a.wheight, b.wheight)) };
}

fn optH(e: ?*Expr) u32 {
    return if (e) |x| x.depth else 0;
}

fn optW(e: ?*Expr) u32 {
    return if (e) |x| x.wheight else 0;
}

fn subqueryHeights(q: *const Query) Heights {
    const h: u32 = q.qheight + 1;
    return .{ .h = h, .w = maxU(h + q.wheight, q.side_height) };
}

fn inHeights(n: *const Expr.In) Heights {
    // A row left operand makes the IN a row
    // comparison: height-transparent, elements and
    // any query source checked at base zero.
    if (isRow(n.expr)) return .{ .h = 1, .w = 1 };
    return switch (n.source) {
        .list => |items| blk: {
            var h = n.expr.depth;
            var w = n.expr.wheight;
            for (items.constItems()) |item| {
                h = maxU(h, item.depth);
                w = maxU(w, item.wheight);
            }
            // A single-element list carries one
            // extra height unit in SQLite.
            h += @as(u32, if (items.len == 1) 2 else 1);
            break :blk .{ .h = h, .w = maxU(h, w) };
        },
        .query => |q| blk: {
            const h: u32 = maxU(n.expr.depth, q.qheight) + 1;
            const w = maxU(h, maxU(n.expr.wheight, maxU(h + q.wheight, q.side_height)));
            break :blk .{ .h = h, .w = w };
        },
        // IN over a bare table reads as IN (SELECT *
        // FROM t): the implicit query contributes
        // height 1 on both measures.
        .table => blk: {
            const h: u32 = n.expr.depth + 1;
            break :blk .{ .h = h, .w = maxU(h + 1, n.expr.wheight) };
        },
        .table_function => |call| blk: {
            const arg_w = callArgW(call);
            const h: u32 = n.expr.depth + 1;
            break :blk .{ .h = h, .w = maxU(h, maxU(n.expr.wheight, maxU(h + arg_w, arg_w + 2))) };
        },
    };
}

/// The largest argument effective height of a call.
/// Window, FILTER, aggregate ORDER BY, and WITHIN
/// GROUP expressions are checked at base zero in
/// SQLite and contribute nothing here; their own
/// effective heights are bounded at construction.
pub fn callArgW(call: *const ast.FunctionCall) u32 {
    var w: u32 = 0;
    for (call.args.constItems()) |arg| {
        w = maxU(w, switch (arg) {
            .expr => |e| e.wheight,
            .named => |n| n.value.wheight,
            .variadic => |e| e.wheight,
        });
    }
    return w;
}

fn callHeights(call: *const ast.FunctionCall) Heights {
    var h: u32 = 0;
    var w: u32 = 0;
    for (call.args.constItems()) |arg| {
        const e = switch (arg) {
            .expr => |x| x,
            .named => |n| n.value,
            .variadic => |x| x,
        };
        h = maxU(h, e.depth);
        w = maxU(w, e.wheight);
    }
    h += 1;
    return .{ .h = h, .w = maxU(h, w) };
}

/// True when a quantified comparison starts at the
/// current operator: a comparison operator followed by
/// a quantifier word and an opening parenthesis.
pub fn startsQuantifiedComparison(self: anytype, op: ast.BinaryOp) bool {
    return op.isComparison() and self.peek(1).kind == .word and
        self.peek(2).kind == .lparen;
}

/// The quantifier named by a word, if any. ANY, SOME,
/// and ALL are not reserved keywords, so they are
/// matched by text against this table.
pub fn quantifierOf(word: []const u8) ?@FieldType(Expr.Quantified, "quantifier") {
    const table = [_]struct { []const u8, @FieldType(Expr.Quantified, "quantifier") }{
        .{ "any", .any },
        .{ "some", .some },
        .{ "all", .all },
    };
    for (table) |entry| {
        if (std.ascii.eqlIgnoreCase(word, entry[0])) return entry[1];
    }
    return null;
}

pub fn parseExpr(self: anytype) Error!*Expr {
    return try self.parseExprBp(0);
}

/// Core (SQLite) token-kind to binary-operator pairs.
/// PostgreSQL operators merge over this table from the
/// dialect descriptor's `extra_token_ops`.
const core_token_ops = [_]struct { lexer.Kind, ast.BinaryOp }{
    .{ .plus, .add },              .{ .minus, .sub },
    .{ .star, .mul },              .{ .slash, .div },
    .{ .percent, .mod },           .{ .concat, .concat },
    .{ .eq, .eq },                 .{ .ne, .ne },
    .{ .lt, .lt },                 .{ .le, .le },
    .{ .gt, .gt },                 .{ .ge, .ge },
    .{ .amp, .bit_and },           .{ .pipe, .bit_or },
    .{ .shift_left, .shift_left }, .{ .shift_right, .shift_right },
    .{ .arrow, .json_arrow },      .{ .arrow_text, .json_arrow_text },
};

pub fn tokenBinaryOp(self: anytype, tok: Token) ?ast.BinaryOp {
    const desc = @TypeOf(self.*).dialect_desc;
    if (tok.kind == .custom_op) {
        // SQLite spells equality == as well as =.
        if (desc.sqlite_fragments and std.mem.eql(u8, tok.text, "==")) return .eq;
        // User-defined operators are a PostgreSQL form.
        if (!desc.pg_ops) return null;
        return .{ .custom = self.dupe(tok.text) catch return null };
    }
    const table = comptime blk: {
        var t: [@typeInfo(lexer.Kind).@"enum".field_names.len]?ast.BinaryOp = @splat(null);
        for (core_token_ops) |pair| {
            t[@backingInt(pair[0])] = pair[1];
        }
        for (desc.extra_token_ops) |pair| {
            t[@backingInt(pair.kind)] = pair.op;
        }
        break :blk t;
    };
    return table[@backingInt(tok.kind)];
}

// -- frame-machine entry points -----------------------
// Expression parsing runs on the frame machine
// (machine.zig): each entry point pushes its frame
// and runs the machine back to the entry stack
// length, so expression nesting spends heap frames,
// not call-stack frames. The only expression bound
// is SQLite's height limit, enforced in makeExpr.

pub fn parseExprBp(self: anytype, min_bp: u8) Error!*Expr {
    return try self.runEntry(.{ .bp = .{ .min_bp = min_bp } }, "res_expr");
}

pub fn parseIs(self: anytype, left: *Expr) Error!*Expr {
    return try self.runEntry(.{ .is_ = .{ .left = left } }, "res_expr");
}

pub fn parseInSource(self: anytype) Error!Expr.InSource {
    return try self.runEntry(.{ .in_source = .{} }, "res_in_source");
}

pub fn parseUnary(self: anytype) Error!*Expr {
    return try self.runEntry(.{ .unary = .{} }, "res_expr");
}

pub fn parsePostfix(self: anytype, base: *Expr) Error!*Expr {
    return try self.runEntry(.{ .postfix = .{ .base = base } }, "res_expr");
}

pub fn parsePrimary(self: anytype) Error!*Expr {
    return try self.runEntry(.{ .primary = .{} }, "res_expr");
}

pub fn parseNameRest(self: anytype, first: Name) Error!*Expr {
    return try self.runEntry(.{ .name_rest = .{ .first = first } }, "res_expr");
}

pub fn parseWordPrimary(self: anytype) Error!*Expr {
    // The current token is a word; the primary frame
    // dispatches word primaries.
    return try self.parsePrimary();
}

pub fn parseFunctionCallRest(self: anytype, name: QualifiedName) Error!ast.FunctionCall {
    return try self.runEntry(.{ .call = .{ .name = name } }, "res_call");
}

pub fn parseExprAsArg(self: anytype) Error!ast.FunctionCall.Arg {
    return .{ .expr = try self.parseExpr() };
}

pub fn parseFunctionArg(self: anytype) Error!ast.FunctionCall.Arg {
    return try self.runEntry(.{ .arg = .{} }, "res_arg");
}

pub fn parseCallSuffixes(self: anytype, call: *ast.FunctionCall) Error!void {
    call.* = try self.runEntry(.{ .suffix = .{ .call = call.* } }, "res_call");
}
