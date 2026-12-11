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
//! spine/1024 rather than spine (chunk frames are
//! fat in Debug builds, so chunks stay large;
//! expression spines fit in a single chunk). Expression trees are
//! depth-bounded by the parser (1000), but the spine
//! forms that reach that bound (binary left operands,
//! postfix chains, and their kin) still overflow a
//! 1 MiB stack under plain reflective recursion, so
//! expression spines are chunked the same way. Both
//! visitor shapes share this spine handling: the
//! traversal shape of the AST has exactly one
//! implementation.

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
    if (T == Expr and spineChild(value) != null) {
        return walkExprSpineCtx(Visitor, value, visitor);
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
    var buf: [1024]*const TableExpr = undefined;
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
    var buf: [1024]*const QueryBody = undefined;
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

/// The spine child of an expression: the operand the
/// parser's iterative loops descend through when
/// building deep trees (binary left operands, postfix
/// bases, and their kin). Null for forms whose depth
/// the parser's recursion budget bounds directly.
fn spineChild(e: *const Expr) ?*const Expr {
    return switch (e.kind) {
        .unary => |*v| v.expr,
        .binary => |*v| v.left,
        .is_null => |*v| v.expr,
        .is_truth => |*v| v.expr,
        .is_distinct_from => |*v| v.left,
        .between => |*v| v.expr,
        .in_ => |*v| v.expr,
        .like => |*v| v.expr,
        .cast => |*v| v.expr,
        .subscript => |*v| v.base,
        .field => |*v| v.base,
        .collate => |*v| v.expr,
        .quantified => |*v| v.left,
        else => null,
    };
}

/// Walk an expression spine in chunks; see
/// walkJoinSpineCtx for the ordering and skip rules.
/// Reflective pre-order for one spine node: the Expr
/// visit (done by the caller for the outermost node),
/// its span, the Kind and variant visits, fields
/// before the spine child, the spine child's subtree,
/// fields after the spine child, then the depth
/// field. A `skip` at the Kind or variant visit
/// prunes the kind subtree but the depth field is
/// still walked, as in the reflective formulation.
fn walkExprSpineCtx(comptime Visitor: type, root: *const Expr, visitor: *Visitor) Visitor.Error!void {
    var buf: [1024]*const Expr = undefined;
    var n: usize = 0;
    var cur = root;
    while (spineChild(cur)) |child| {
        if (n == buf.len) break;
        buf[n] = cur;
        n += 1;
        cur = child;
    }
    var skip_from: ?usize = null;
    for (buf[0..n], 0..) |node, i| {
        if (i > 0) {
            const action = try visitSpineExpr(Visitor, buf[i - 1], node, visitor);
            if (action == .skip) {
                skip_from = i;
                break;
            }
        }
        if (try walkSpineHead(Visitor, node, visitor) == .skip_kind) {
            try walkValueCtx(Visitor, u32, Expr, void, &node.depth, node, "depth", null, visitor);
            skip_from = i;
            break;
        }
    }
    if (skip_from == null) {
        try walkSpineChildSubtree(Visitor, buf[n - 1], cur, visitor);
    }
    var i = skip_from orelse n;
    while (i > 0) {
        i -= 1;
        try walkSpineTail(Visitor, buf[i], visitor);
    }
}

const SpineHeadAction = enum { descend, skip_kind };

fn spineHead(
    comptime Visitor: type,
    comptime vname: []const u8,
    comptime fname: []const u8,
    node: *const Expr,
    v: *const @FieldType(Expr.Kind, vname),
    visitor: *Visitor,
) Visitor.Error!SpineHeadAction {
    const V = @FieldType(Expr.Kind, vname);
    try walkValueCtx(Visitor, Span, Expr, void, &node.span, node, "span", null, visitor);
    const kind_action = try Visitor.visit(Expr.Kind, Expr, void, visitor, &node.kind, node, "kind", null);
    if (kind_action == .skip) return .skip_kind;
    const variant_action = try Visitor.visit(V, Expr, Expr.Kind, visitor, v, node, "kind", vname);
    if (variant_action == .skip) return .skip_kind;
    const spine_idx = comptime std.meta.fieldIndex(V, fname).?;
    inline for (@typeInfo(V).@"struct".field_names, 0..) |field_name, idx| {
        if (idx < spine_idx) {
            try walkValueCtx(Visitor, @FieldType(V, field_name), V, void, &@field(v, field_name), v, field_name, null, visitor);
        }
    }
    return .descend;
}

fn spineTail(
    comptime Visitor: type,
    comptime vname: []const u8,
    comptime fname: []const u8,
    node: *const Expr,
    v: *const @FieldType(Expr.Kind, vname),
    visitor: *Visitor,
) Visitor.Error!void {
    const V = @FieldType(Expr.Kind, vname);
    const spine_idx = comptime std.meta.fieldIndex(V, fname).?;
    inline for (@typeInfo(V).@"struct".field_names, 0..) |field_name, idx| {
        if (idx > spine_idx) {
            try walkValueCtx(Visitor, @FieldType(V, field_name), V, void, &@field(v, field_name), v, field_name, null, visitor);
        }
    }
    try walkValueCtx(Visitor, u32, Expr, void, &node.depth, node, "depth", null, visitor);
}

fn walkSpineHead(comptime Visitor: type, node: *const Expr, visitor: *Visitor) Visitor.Error!SpineHeadAction {
    switch (node.kind) {
        .unary => |*v| return spineHead(Visitor, "unary", "expr", node, v, visitor),
        .binary => |*v| return spineHead(Visitor, "binary", "left", node, v, visitor),
        .is_null => |*v| return spineHead(Visitor, "is_null", "expr", node, v, visitor),
        .is_truth => |*v| return spineHead(Visitor, "is_truth", "expr", node, v, visitor),
        .is_distinct_from => |*v| return spineHead(Visitor, "is_distinct_from", "left", node, v, visitor),
        .between => |*v| return spineHead(Visitor, "between", "expr", node, v, visitor),
        .in_ => |*v| return spineHead(Visitor, "in_", "expr", node, v, visitor),
        .like => |*v| return spineHead(Visitor, "like", "expr", node, v, visitor),
        .cast => |*v| return spineHead(Visitor, "cast", "expr", node, v, visitor),
        .subscript => |*v| return spineHead(Visitor, "subscript", "base", node, v, visitor),
        .field => |*v| return spineHead(Visitor, "field", "base", node, v, visitor),
        .collate => |*v| return spineHead(Visitor, "collate", "expr", node, v, visitor),
        .quantified => |*v| return spineHead(Visitor, "quantified", "left", node, v, visitor),
        else => unreachable,
    }
}

fn walkSpineTail(comptime Visitor: type, node: *const Expr, visitor: *Visitor) Visitor.Error!void {
    switch (node.kind) {
        .unary => |*v| return spineTail(Visitor, "unary", "expr", node, v, visitor),
        .binary => |*v| return spineTail(Visitor, "binary", "left", node, v, visitor),
        .is_null => |*v| return spineTail(Visitor, "is_null", "expr", node, v, visitor),
        .is_truth => |*v| return spineTail(Visitor, "is_truth", "expr", node, v, visitor),
        .is_distinct_from => |*v| return spineTail(Visitor, "is_distinct_from", "left", node, v, visitor),
        .between => |*v| return spineTail(Visitor, "between", "expr", node, v, visitor),
        .in_ => |*v| return spineTail(Visitor, "in_", "expr", node, v, visitor),
        .like => |*v| return spineTail(Visitor, "like", "expr", node, v, visitor),
        .cast => |*v| return spineTail(Visitor, "cast", "expr", node, v, visitor),
        .subscript => |*v| return spineTail(Visitor, "subscript", "base", node, v, visitor),
        .field => |*v| return spineTail(Visitor, "field", "base", node, v, visitor),
        .collate => |*v| return spineTail(Visitor, "collate", "expr", node, v, visitor),
        .quantified => |*v| return spineTail(Visitor, "quantified", "left", node, v, visitor),
        else => unreachable,
    }
}

fn visitSpineExpr(comptime Visitor: type, parent: *const Expr, child: *const Expr, visitor: *Visitor) Visitor.Error!WalkAction {
    switch (parent.kind) {
        .unary => |*v| return Visitor.visit(Expr, Expr.Unary, void, visitor, child, v, "expr", null),
        .binary => |*v| return Visitor.visit(Expr, Expr.Binary, void, visitor, child, v, "left", null),
        .is_null => |*v| return Visitor.visit(Expr, Expr.IsNull, void, visitor, child, v, "expr", null),
        .is_truth => |*v| return Visitor.visit(Expr, Expr.IsTruth, void, visitor, child, v, "expr", null),
        .is_distinct_from => |*v| return Visitor.visit(Expr, Expr.IsDistinctFrom, void, visitor, child, v, "left", null),
        .between => |*v| return Visitor.visit(Expr, Expr.Between, void, visitor, child, v, "expr", null),
        .in_ => |*v| return Visitor.visit(Expr, Expr.In, void, visitor, child, v, "expr", null),
        .like => |*v| return Visitor.visit(Expr, Expr.Like, void, visitor, child, v, "expr", null),
        .cast => |*v| return Visitor.visit(Expr, Expr.Cast, void, visitor, child, v, "expr", null),
        .subscript => |*v| return Visitor.visit(Expr, Expr.Subscript, void, visitor, child, v, "base", null),
        .field => |*v| return Visitor.visit(Expr, Expr.Field, void, visitor, child, v, "base", null),
        .collate => |*v| return Visitor.visit(Expr, Expr.Collate, void, visitor, child, v, "expr", null),
        .quantified => |*v| return Visitor.visit(Expr, Expr.Quantified, void, visitor, child, v, "left", null),
        else => unreachable,
    }
}

fn walkSpineChildSubtree(comptime Visitor: type, parent: *const Expr, child: *const Expr, visitor: *Visitor) Visitor.Error!void {
    switch (parent.kind) {
        .unary => |*v| return walkValueCtx(Visitor, Expr, Expr.Unary, void, child, v, "expr", null, visitor),
        .binary => |*v| return walkValueCtx(Visitor, Expr, Expr.Binary, void, child, v, "left", null, visitor),
        .is_null => |*v| return walkValueCtx(Visitor, Expr, Expr.IsNull, void, child, v, "expr", null, visitor),
        .is_truth => |*v| return walkValueCtx(Visitor, Expr, Expr.IsTruth, void, child, v, "expr", null, visitor),
        .is_distinct_from => |*v| return walkValueCtx(Visitor, Expr, Expr.IsDistinctFrom, void, child, v, "left", null, visitor),
        .between => |*v| return walkValueCtx(Visitor, Expr, Expr.Between, void, child, v, "expr", null, visitor),
        .in_ => |*v| return walkValueCtx(Visitor, Expr, Expr.In, void, child, v, "expr", null, visitor),
        .like => |*v| return walkValueCtx(Visitor, Expr, Expr.Like, void, child, v, "expr", null, visitor),
        .cast => |*v| return walkValueCtx(Visitor, Expr, Expr.Cast, void, child, v, "expr", null, visitor),
        .subscript => |*v| return walkValueCtx(Visitor, Expr, Expr.Subscript, void, child, v, "base", null, visitor),
        .field => |*v| return walkValueCtx(Visitor, Expr, Expr.Field, void, child, v, "base", null, visitor),
        .collate => |*v| return walkValueCtx(Visitor, Expr, Expr.Collate, void, child, v, "expr", null, visitor),
        .quantified => |*v| return walkValueCtx(Visitor, Expr, Expr.Quantified, void, child, v, "left", null, visitor),
        else => unreachable,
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

test "walkCtx: expression spine matches reflective pre-order" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    // Hand-built mixed spine: every spine form nested
    // once, then 150 binary layers so the walk crosses
    // chunk boundaries. The chunked walk must produce
    // exactly the visit sequence of the plain
    // reflective formulation (the reference below).
    const mk = struct {
        fn leaf(a: std.mem.Allocator, start: u32) !*Expr {
            const e = try a.create(Expr);
            e.* = .{ .span = .{ .start = start, .len = 1 }, .kind = .{ .literal = .{ .number = "1" } }, .depth = 1 };
            return e;
        }
        fn wrap(a: std.mem.Allocator, start: u32, kind: Expr.Kind) !*Expr {
            const e = try a.create(Expr);
            e.* = .{ .span = .{ .start = start, .len = 1 }, .kind = kind, .depth = 2 };
            return e;
        }
        fn name(start: u32) ast.Name {
            return .{ .span = .{ .start = start, .len = 1 }, .id = @fromBackingInt(@intCast(0)) };
        }
    };
    var cur = try mk.leaf(arena, 0);
    cur = try mk.wrap(arena, 1, .{ .field = .{ .base = cur, .name = mk.name(1) } });
    cur = try mk.wrap(arena, 2, .{ .subscript = .{ .base = cur, .index = try mk.leaf(arena, 2), .slice = null } });
    cur = try mk.wrap(arena, 3, .{ .collate = .{ .expr = cur, .name = mk.name(3) } });
    cur = try mk.wrap(arena, 4, .{ .is_null = .{ .expr = cur, .negated = true } });
    cur = try mk.wrap(arena, 5, .{ .between = .{ .expr = cur, .negated = false, .low = try mk.leaf(arena, 5), .high = try mk.leaf(arena, 5) } });
    cur = try mk.wrap(arena, 6, .{ .unary = .{ .op = .neg, .expr = cur } });
    {
        var list: Expr.InSource = .{ .list = .{} };
        try list.list.append(arena, try mk.leaf(arena, 7));
        try list.list.append(arena, try mk.leaf(arena, 7));
        cur = try mk.wrap(arena, 7, .{ .in_ = .{ .expr = cur, .negated = false, .source = list } });
    }
    cur = try mk.wrap(arena, 8, .{ .like = .{ .expr = cur, .negated = false, .op = .like, .pattern = try mk.leaf(arena, 8), .escape = try mk.leaf(arena, 8) } });
    cur = try mk.wrap(arena, 9, .{ .is_distinct_from = .{ .left = cur, .right = try mk.leaf(arena, 9), .negated = false } });
    cur = try mk.wrap(arena, 10, .{ .quantified = .{ .op = .eq, .quantifier = .any, .left = cur, .right = try mk.leaf(arena, 10) } });
    {
        var type_name: ast.TypeName = .{ .span = .{ .start = 11, .len = 1 }, .names = .{} };
        try type_name.names.append(arena, mk.name(11));
        cur = try mk.wrap(arena, 11, .{ .cast = .{ .expr = cur, .type_name = type_name } });
    }
    cur = try mk.wrap(arena, 12, .{ .is_truth = .{ .expr = cur, .negated = false, .value = .true_ } });
    for (0..150) |i| {
        cur = try mk.wrap(arena, @intCast(100 + i), .{ .binary = .{ .op = .add, .left = cur, .right = try mk.leaf(arena, @intCast(100 + i)) } });
    }

    const Recorder = struct {
        alloc: std.mem.Allocator,
        entries: std.ArrayList([]const u8) = .empty,

        pub const Error = std.mem.Allocator.Error;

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
            try self.entries.append(self.alloc, try std.fmt.allocPrint(self.alloc, "{s}|{s}|{s}", .{ @typeName(T), field orelse "-", variant orelse "-" }));
            return .descend;
        }
    };
    var actual: Recorder = .{ .alloc = arena };
    try walkCtx(cur, &actual);

    var expected: std.ArrayList([]const u8) = .empty;
    try refWalk(Expr, cur, null, null, arena, &expected);

    try std.testing.expectEqual(expected.items.len, actual.entries.items.len);
    for (expected.items, actual.entries.items) |e, a| {
        try std.testing.expectEqualStrings(e, a);
    }
}

/// Plain reflective reference walk (test oracle):
/// visits every value in pre-order with no spine
/// handling. Only safe at modest depths.
fn refWalk(
    comptime T: type,
    value: *const T,
    comptime field: ?[]const u8,
    comptime variant: ?[]const u8,
    alloc: std.mem.Allocator,
    entries: *std.ArrayList([]const u8),
) std.mem.Allocator.Error!void {
    try entries.append(alloc, try std.fmt.allocPrint(alloc, "{s}|{s}|{s}", .{ @typeName(T), field orelse "-", variant orelse "-" }));
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            if (comptime @hasDecl(T, "is_small_vector")) {
                for (value.constItems()) |*item| try refWalk(T.Element, item, field, variant, alloc, entries);
                return;
            }
            inline for (info.field_names) |field_name| {
                try refWalk(@FieldType(T, field_name), &@field(value, field_name), field_name, null, alloc, entries);
            }
        },
        .@"union" => |info| {
            inline for (info.field_names) |field_name| {
                if (std.meta.activeTag(value.*) == @field(std.meta.Tag(T), field_name)) {
                    try refWalk(@FieldType(T, field_name), &@field(value, field_name), field, field_name, alloc, entries);
                }
            }
        },
        .optional => |info| {
            if (value.*) |*inner| try refWalk(info.child, inner, field, variant, alloc, entries);
        },
        .pointer => |info| {
            switch (info.size) {
                .one => try refWalk(info.child, value.*, field, variant, alloc, entries),
                .slice => {
                    if (info.child != u8) {
                        for (value.*) |*item| try refWalk(info.child, item, field, variant, alloc, entries);
                    }
                },
                else => {},
            }
        },
        .array => |info| {
            for (value) |*item| try refWalk(info.child, item, field, variant, alloc, entries);
        },
        else => {},
    }
}

test "walkCtx: expression spine skip prunes like the reflective walk" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    // (leaf + leaf) + leaf, outermost span start 3.
    const leaf = struct {
        fn make(a: std.mem.Allocator, start: u32) !*Expr {
            const e = try a.create(Expr);
            e.* = .{ .span = .{ .start = start, .len = 1 }, .kind = .{ .literal = .{ .number = "1" } }, .depth = 1 };
            return e;
        }
    }.make;
    const inner = try arena.create(Expr);
    inner.* = .{ .span = .{ .start = 2, .len = 1 }, .kind = .{ .binary = .{ .op = .add, .left = try leaf(arena, 0), .right = try leaf(arena, 1) } }, .depth = 2 };
    const outer = try arena.create(Expr);
    outer.* = .{ .span = .{ .start = 3, .len = 1 }, .kind = .{ .binary = .{ .op = .add, .left = inner, .right = try leaf(arena, 4) } }, .depth = 3 };

    // Skipping the inner Expr prunes its subtree; the
    // outer right leaf and both depth fields remain.
    const Skipper = struct {
        exprs: usize = 0,
        depths: usize = 0,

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
            _ = variant;
            if (T == Expr) {
                self.exprs += 1;
                if (node.span.start == 2) return .skip;
            }
            if (T == u32 and field != null and std.mem.eql(u8, field.?, "depth")) self.depths += 1;
            return .descend;
        }
    };
    var skipper: Skipper = .{};
    try walkCtx(outer, &skipper);
    // Outer Expr, inner Expr (skipped), outer right leaf.
    try std.testing.expectEqual(@as(usize, 3), skipper.exprs);
    // Depth fields: outer Expr and the right leaf; the
    // skipped inner Expr contributes none.
    try std.testing.expectEqual(@as(usize, 2), skipper.depths);
}
