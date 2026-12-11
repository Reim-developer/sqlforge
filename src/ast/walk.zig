//! Comptime AST traversal helpers.
//!
//! One reflective core walks the tree: it recurses
//! through structs, unions, optionals, slices, and
//! pointers by reflection, in pre-order. Two visitor
//! shapes sit on the core:
//!
//! - `walkNodes` visits every node of one target type
//!   (infallible visitor).
//! - `walkCtx` visits every value together with the
//!   context it was reached through: the nearest
//!   enclosing struct (type and pointer), the field of
//!   that struct, and the union type and variant
//!   crossed since that struct, when any. Collections
//!   (slices, arrays, SmallVectors), optionals, and
//!   pointers are transparent: the context passes
//!   through them unchanged. The visitor is fallible
//!   and returns a `WalkAction`; `skip` prunes the
//!   subtree under the visited value.
//!
//! Join and set-operation chains build left-deep
//! trees of unbounded length; reflective recursion
//! over their spines overflows small stacks. The core
//! walks those spines in chunks, preserving exact
//! reflective pre-order, so stack use grows with
//! spine/64 rather than spine. Both visitor shapes
//! share this spine handling: the traversal shape of
//! the AST has exactly one implementation.

const std = @import("std");
const ast = @import("ast.zig");

const Span = ast.Span;
const Expr = ast.Expr;
const Query = ast.Query;
const QueryBody = ast.QueryBody;
const Statement = ast.Statement;
const TableExpr = ast.TableExpr;
const Join = TableExpr.Join;
const JoinKind = TableExpr.JoinKind;
const Constraint = TableExpr.Constraint;
const SetOp = QueryBody.SetOp;

/// What the core does after visiting a value:
/// descend into its children, or prune the subtree.
pub const WalkAction = enum { descend, skip };

/// Visit every `Node` reachable from `root` in pre-order. The
/// visitor is called with the context and a pointer to each node;
/// traversal then continues into that node's children.
pub fn walkNodes(
    comptime Node: type,
    comptime Root: type,
    root: *const Root,
    ctx: anytype,
    comptime visit_fn: fn (@TypeOf(ctx), *const Node) void,
) void {
    const Wrap = struct {
        ctx: @TypeOf(ctx),

        pub const Error = error{};

        pub fn visit(
            comptime T: type,
            comptime P: type,
            comptime U: type,
            self: *@This(),
            node: *const T,
            parent: ?*const P,
            comptime field: ?[]const u8,
            comptime variant: ?[]const u8,
        ) Error!WalkAction {
            _ = U;
            _ = parent;
            _ = field;
            _ = variant;
            if (T == Node) visit_fn(self.ctx, node);
            return .descend;
        }
    };
    var wrap: Wrap = .{ .ctx = ctx };
    walkCtx(root, &wrap) catch unreachable;
}

/// Visit every value reachable from `root` in pre-order,
/// with the context each value was reached through.
///
/// `visitor` points to a struct type declaring
/// `pub const Error` and a generic `visit` called as
/// `visit(T, P, U, visitor, node, parent, field,
/// variant)` where `T` is the visited value's type,
/// `P` the nearest enclosing struct type (`void` at
/// the root), `U` the union type crossed since that
/// struct (`void` when none), `parent` a pointer to
/// the enclosing struct (null at the root), `field`
/// the field of `P` the value was reached through,
/// and `variant` the variant of `U` crossed. `field`
/// and `variant` are comptime-known strings (or
/// null). Any error aborts the walk and propagates.
pub fn walkCtx(root: anytype, visitor: anytype) std.meta.Child(@TypeOf(visitor)).Error!void {
    const Root = @typeInfo(@TypeOf(root)).pointer.child;
    const Visitor = std.meta.Child(@TypeOf(visitor));
    try walkValueCtx(Visitor, Root, void, void, root, null, null, null, visitor);
}

fn walkValueCtx(
    comptime Visitor: type,
    comptime T: type,
    comptime P: type,
    comptime U: type,
    value: *const T,
    parent: ?*const P,
    comptime field: ?[]const u8,
    comptime variant: ?[]const u8,
    visitor: *Visitor,
) Visitor.Error!void {
    const action = try Visitor.visit(T, P, U, visitor, value, parent, field, variant);
    if (action == .skip) return;
    if (T == TableExpr and value.kind == .join) {
        return walkJoinSpineCtx(Visitor, value, visitor);
    }
    if (T == QueryBody and value.kind == .set_op) {
        return walkSetOpSpineCtx(Visitor, value, visitor);
    }
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            // SmallVector storage past `len` is uninitialized;
            // walk the live elements only.
            if (comptime @hasDecl(T, "is_small_vector")) {
                for (value.constItems()) |*item| {
                    try walkValueCtx(Visitor, T.Element, P, U, item, parent, field, variant, visitor);
                }
                return;
            }
            inline for (info.field_names) |field_name| {
                try walkValueCtx(Visitor, @FieldType(T, field_name), T, void, &@field(value, field_name), value, field_name, null, visitor);
            }
        },
        .@"union" => |info| {
            inline for (info.field_names) |field_name| {
                if (std.meta.activeTag(value.*) == @field(std.meta.Tag(T), field_name)) {
                    try walkValueCtx(Visitor, @FieldType(T, field_name), P, T, &@field(value, field_name), parent, field, field_name, visitor);
                }
            }
        },
        .optional => |info| {
            if (value.*) |*inner| try walkValueCtx(Visitor, info.child, P, U, inner, parent, field, variant, visitor);
        },
        .pointer => |info| {
            switch (info.size) {
                .one => try walkValueCtx(Visitor, info.child, P, U, value.*, parent, field, variant, visitor),
                .slice => {
                    if (info.child != u8) {
                        for (value.*) |*item| try walkValueCtx(Visitor, info.child, P, U, item, parent, field, variant, visitor);
                    }
                },
                else => {},
            }
        },
        .array => |info| {
            for (value) |*item| try walkValueCtx(Visitor, info.child, P, U, item, parent, field, variant, visitor);
        },
        else => {},
    }
}

/// Walk a join spine in chunks. `te` itself was
/// already visited by the caller. Reflective
/// pre-order: spine nodes outermost to innermost
/// (each with its span, lateral flag, and join
/// payload head), then the leftmost non-join subtree,
/// then right/constraint pairs innermost to
/// outermost. A `skip` at spine level `i` prunes
/// that node's whole subtree: deeper spine levels,
/// the leftmost subtree, and level `i`'s own
/// right/constraint; shallower levels still unwind.
fn walkJoinSpineCtx(comptime Visitor: type, te: *const TableExpr, visitor: *Visitor) Visitor.Error!void {
    var buf: [64]*const TableExpr = undefined;
    var n: usize = 0;
    var cur = te;
    while (cur.kind == .join and n < buf.len) {
        buf[n] = cur;
        n += 1;
        cur = cur.kind.join.left;
    }
    var skip_from: ?usize = null;
    for (buf[0..n], 0..) |node, i| {
        if (i > 0) {
            const action = try Visitor.visit(TableExpr, Join, void, visitor, node, &buf[i - 1].kind.join, "left", null);
            if (action == .skip) {
                skip_from = i;
                break;
            }
        }
        try walkValueCtx(Visitor, Span, TableExpr, void, &node.span, node, "span", null, visitor);
        try walkValueCtx(Visitor, bool, TableExpr, void, &node.lateral, node, "lateral", null, visitor);
        const kind_action = try Visitor.visit(TableExpr.Kind, TableExpr, void, visitor, &node.kind, node, "kind", null);
        if (kind_action == .skip) {
            skip_from = i;
            break;
        }
        const join = &node.kind.join;
        const join_action = try Visitor.visit(Join, TableExpr, TableExpr.Kind, visitor, join, node, "kind", "join");
        if (join_action == .skip) {
            skip_from = i;
            break;
        }
        try walkValueCtx(Visitor, JoinKind, Join, void, &join.kind, join, "kind", null, visitor);
        try walkValueCtx(Visitor, bool, Join, void, &join.natural, join, "natural", null, visitor);
    }
    if (skip_from == null) {
        try walkValueCtx(Visitor, TableExpr, Join, void, cur, &buf[n - 1].kind.join, "left", null, visitor);
    }
    var i = skip_from orelse n;
    while (i > 0) {
        i -= 1;
        const join = &buf[i].kind.join;
        try walkValueCtx(Visitor, TableExpr, Join, void, join.right, join, "right", null, visitor);
        try walkValueCtx(Visitor, ?Constraint, Join, void, &join.constraint, join, "constraint", null, visitor);
    }
}

/// Walk a set-operation spine in chunks; see
/// walkJoinSpineCtx for the ordering and skip rules.
fn walkSetOpSpineCtx(comptime Visitor: type, body: *const QueryBody, visitor: *Visitor) Visitor.Error!void {
    var buf: [64]*const QueryBody = undefined;
    var n: usize = 0;
    var cur = body;
    while (cur.kind == .set_op and n < buf.len) {
        buf[n] = cur;
        n += 1;
        cur = cur.kind.set_op.left;
    }
    var skip_from: ?usize = null;
    for (buf[0..n], 0..) |node, i| {
        if (i > 0) {
            const action = try Visitor.visit(QueryBody, SetOp, void, visitor, node, &buf[i - 1].kind.set_op, "left", null);
            if (action == .skip) {
                skip_from = i;
                break;
            }
        }
        try walkValueCtx(Visitor, Span, QueryBody, void, &node.span, node, "span", null, visitor);
        const kind_action = try Visitor.visit(QueryBody.Kind, QueryBody, void, visitor, &node.kind, node, "kind", null);
        if (kind_action == .skip) {
            skip_from = i;
            break;
        }
        const set_op = &node.kind.set_op;
        const op_action = try Visitor.visit(SetOp, QueryBody, QueryBody.Kind, visitor, set_op, node, "kind", "set_op");
        if (op_action == .skip) {
            skip_from = i;
            break;
        }
        try walkValueCtx(Visitor, @TypeOf(set_op.op), SetOp, void, &set_op.op, set_op, "op", null, visitor);
        try walkValueCtx(Visitor, bool, SetOp, void, &set_op.all, set_op, "all", null, visitor);
    }
    if (skip_from == null) {
        try walkValueCtx(Visitor, QueryBody, SetOp, void, cur, &buf[n - 1].kind.set_op, "left", null, visitor);
    }
    var i = skip_from orelse n;
    while (i > 0) {
        i -= 1;
        const set_op = &buf[i].kind.set_op;
        try walkValueCtx(Visitor, QueryBody, SetOp, void, set_op.right, set_op, "right", null, visitor);
    }
}

/// Visit every expression in a statement, pre-order.
pub fn walkExprs(
    stmt: *const Statement,
    ctx: anytype,
    comptime visit: fn (@TypeOf(ctx), *const Expr) void,
) void {
    walkNodes(Expr, Statement, stmt, ctx, visit);
}

/// Visit every expression in a query, pre-order.
pub fn walkQueryExprs(
    query: *const Query,
    ctx: anytype,
    comptime visit: fn (@TypeOf(ctx), *const Expr) void,
) void {
    walkNodes(Expr, Query, query, ctx, visit);
}

/// Count the expression nodes in a statement.
pub fn countExprs(stmt: *const Statement) usize {
    var count: usize = 0;
    walkExprs(stmt, &count, struct {
        fn visit(c: *usize, _: *const Expr) void {
            c.* += 1;
        }
    }.visit);
    return count;
}

/// Find the first expression matching a predicate, pre-order.
pub fn findExpr(
    stmt: *const Statement,
    ctx: anytype,
    comptime pred: fn (@TypeOf(ctx), *const Expr) bool,
) ?*const Expr {
    var found: ?*const Expr = null;
    const State = struct {
        ctx: @TypeOf(ctx),
        found: *?*const Expr,
    };
    var state: State = .{ .ctx = ctx, .found = &found };
    walkExprs(stmt, &state, struct {
        fn visit(s: *State, e: *const Expr) void {
            if (s.found.* == null and pred(s.ctx, e)) s.found.* = e;
        }
    }.visit);
    return found;
}

test "walkCtx: context reaches names in novel positions" {
    // A synthetic wrapper the AST does not contain:
    // the reflective core must still deliver every
    // embedded Name with its parent context, so new
    // AST fields are traversed without walker changes.
    const Wrapper = struct {
        direct: ast.Name,
        via_union: union(enum) { named: ast.Name, other: u32 },
        via_list: []const ast.Name,
    };
    const names = [_]ast.Name{
        .{ .span = .{ .start = 0, .len = 1 }, .id = @fromBackingInt(@intCast(0)) },
        .{ .span = .{ .start = 2, .len = 1 }, .id = @fromBackingInt(@intCast(0)) },
        .{ .span = .{ .start = 4, .len = 1 }, .id = @fromBackingInt(@intCast(0)) },
    };
    const root: Wrapper = .{
        .direct = names[0],
        .via_union = .{ .named = names[1] },
        .via_list = names[2..3],
    };
    const Seen = struct {
        fields: [3]?[]const u8 = .{ null, null, null },
        variants: [3]?[]const u8 = .{ null, null, null },
        count: usize = 0,

        pub const Error = error{};

        pub fn visit(
            comptime T: type,
            comptime P: type,
            comptime U: type,
            self: *@This(),
            node: *const T,
            parent: ?*const P,
            comptime field: ?[]const u8,
            comptime variant: ?[]const u8,
        ) Error!WalkAction {
            _ = U;
            _ = node;
            _ = parent;
            if (T == ast.Name) {
                self.fields[self.count] = field;
                self.variants[self.count] = variant;
                self.count += 1;
            }
            return .descend;
        }
    };
    var seen: Seen = .{};
    try walkCtx(&root, &seen);
    try std.testing.expectEqual(@as(usize, 3), seen.count);
    try std.testing.expectEqualStrings("direct", seen.fields[0].?);
    try std.testing.expect(seen.variants[0] == null);
    try std.testing.expectEqualStrings("via_union", seen.fields[1].?);
    try std.testing.expectEqualStrings("named", seen.variants[1].?);
    try std.testing.expectEqualStrings("via_list", seen.fields[2].?);
}

test "walkCtx: join spine visits every node in pre-order" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    // Build a 200-deep left-deep join chain by hand:
    // ((t0 JOIN t1) JOIN t2) ... The chunked spine
    // walk must visit every TableExpr exactly once,
    // spine nodes outermost first.
    const depth = 200;
    const leaf: TableExpr = .{
        .span = .{ .start = 0, .len = 1 },
        .kind = .{ .table = .{ .name = .{ .span = .{ .start = 0, .len = 1 }, .parts = .{} }, .alias = null } },
    };
    var cur = try arena.create(TableExpr);
    cur.* = leaf;
    var i: usize = 0;
    while (i < depth) : (i += 1) {
        const right = try arena.create(TableExpr);
        right.* = leaf;
        const node = try arena.create(TableExpr);
        node.* = .{
            .span = .{ .start = @intCast(i + 1), .len = 1 },
            .kind = .{ .join = .{
                .left = cur,
                .kind = .inner,
                .natural = false,
                .right = right,
                .constraint = null,
            } },
        };
        cur = node;
    }
    const Counter = struct {
        tables: usize = 0,
        joins: usize = 0,
        first_join_start: ?u32 = null,

        pub const Error = error{};

        pub fn visit(
            comptime T: type,
            comptime P: type,
            comptime U: type,
            self: *@This(),
            node: *const T,
            parent: ?*const P,
            comptime field: ?[]const u8,
            comptime variant: ?[]const u8,
        ) Error!WalkAction {
            _ = U;
            _ = parent;
            _ = field;
            _ = variant;
            if (T == TableExpr) {
                self.tables += 1;
                if (node.kind == .join) {
                    self.joins += 1;
                    if (self.first_join_start == null) self.first_join_start = node.span.start;
                }
            }
            return .descend;
        }
    };
    var counter: Counter = .{};
    try walkCtx(cur, &counter);
    // depth join nodes + depth right leaves + 1 leftmost leaf.
    try std.testing.expectEqual(@as(usize, 2 * depth + 1), counter.tables);
    try std.testing.expectEqual(@as(usize, depth), counter.joins);
    // Outermost join (span start = depth) visited first.
    try std.testing.expectEqual(@as(u32, depth), counter.first_join_start.?);
}
