//! Comptime AST traversal helpers.
//!
//! The walker is generic over the node type being visited and the
//! root type it starts from. It recurses through structs, unions,
//! optionals, slices, and pointers by reflection, calling the
//! visitor for every node of the target type in pre-order.

const std = @import("std");
const ast = @import("ast.zig");

/// Visit every `Node` reachable from `root` in pre-order. The
/// visitor is called with the context and a pointer to each node;
/// traversal then continues into that node's children.
pub fn walkNodes(
    comptime Node: type,
    comptime Root: type,
    root: *const Root,
    ctx: anytype,
    comptime visit: fn (@TypeOf(ctx), *const Node) void,
) void {
    walkValue(Node, Root, root, ctx, visit);
}

fn walkValue(
    comptime Node: type,
    comptime T: type,
    value: *const T,
    ctx: anytype,
    comptime visit: fn (@TypeOf(ctx), *const Node) void,
) void {
    if (T == Node) visit(ctx, value);
    // Join and set-operation chains build left-deep
    // trees of unbounded length; reflective recursion
    // over their spines overflows small stacks. Walk
    // those spines in chunks, preserving the exact
    // pre-order of the reflective formulation.
    if (T == ast.TableExpr and value.kind == .join) {
        var buf: [64]*const ast.TableExpr = undefined;
        var n: usize = 0;
        var cur = value;
        while (cur.kind == .join and n < buf.len) {
            buf[n] = cur;
            n += 1;
            cur = cur.kind.join.left;
        }
        for (buf[0..n], 0..) |node, i| {
            if (i > 0 and Node == ast.TableExpr) visit(ctx, node);
            walkValue(Node, ast.Span, &node.span, ctx, visit);
            walkValue(Node, bool, &node.lateral, ctx, visit);
        }
        walkValue(Node, ast.TableExpr, cur, ctx, visit);
        var i = n;
        while (i > 0) {
            i -= 1;
            const j = &buf[i].kind.join;
            walkValue(Node, ast.TableExpr.JoinKind, &j.kind, ctx, visit);
            walkValue(Node, bool, &j.natural, ctx, visit);
            walkValue(Node, ast.TableExpr, j.right, ctx, visit);
            walkValue(Node, ?ast.TableExpr.Constraint, &j.constraint, ctx, visit);
        }
        return;
    }
    if (T == ast.QueryBody and value.kind == .set_op) {
        var buf: [64]*const ast.QueryBody = undefined;
        var n: usize = 0;
        var cur = value;
        while (cur.kind == .set_op and n < buf.len) {
            buf[n] = cur;
            n += 1;
            cur = cur.kind.set_op.left;
        }
        for (buf[0..n], 0..) |node, i| {
            if (i > 0 and Node == ast.QueryBody) visit(ctx, node);
            walkValue(Node, ast.Span, &node.span, ctx, visit);
            walkValue(Node, @TypeOf(node.kind.set_op.op), &node.kind.set_op.op, ctx, visit);
            walkValue(Node, bool, &node.kind.set_op.all, ctx, visit);
        }
        walkValue(Node, ast.QueryBody, cur, ctx, visit);
        var i = n;
        while (i > 0) {
            i -= 1;
            walkValue(Node, ast.QueryBody, buf[i].kind.set_op.right, ctx, visit);
        }
        return;
    }
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            // SmallVector storage past `len` is uninitialized;
            // walk the live elements only.
            if (comptime @hasDecl(T, "is_small_vector")) {
                for (value.constItems()) |*item| {
                    walkValue(Node, T.Element, item, ctx, visit);
                }
                return;
            }
            inline for (info.field_names) |field_name| {
                walkValue(Node, @FieldType(T, field_name), &@field(value, field_name), ctx, visit);
            }
        },
        .@"union" => |info| {
            inline for (info.field_names) |field_name| {
                if (std.meta.activeTag(value.*) == @field(std.meta.Tag(T), field_name)) {
                    walkValue(Node, @FieldType(T, field_name), &@field(value, field_name), ctx, visit);
                }
            }
        },
        .optional => |info| {
            if (value.*) |*inner| walkValue(Node, info.child, inner, ctx, visit);
        },
        .pointer => |info| {
            switch (info.size) {
                .one => walkValue(Node, info.child, value.*, ctx, visit),
                .slice => {
                    if (info.child != u8) {
                        for (value.*) |*item| walkValue(Node, info.child, item, ctx, visit);
                    }
                },
                else => {},
            }
        },
        .array => |info| {
            for (value) |*item| walkValue(Node, info.child, item, ctx, visit);
        },
        else => {},
    }
}

/// Visit every expression in a statement, pre-order.
pub fn walkExprs(
    stmt: *const ast.Statement,
    ctx: anytype,
    comptime visit: fn (@TypeOf(ctx), *const ast.Expr) void,
) void {
    walkNodes(ast.Expr, ast.Statement, stmt, ctx, visit);
}

/// Visit every expression in a query, pre-order.
pub fn walkQueryExprs(
    query: *const ast.Query,
    ctx: anytype,
    comptime visit: fn (@TypeOf(ctx), *const ast.Expr) void,
) void {
    walkNodes(ast.Expr, ast.Query, query, ctx, visit);
}

/// Count the expression nodes in a statement.
pub fn countExprs(stmt: *const ast.Statement) usize {
    var count: usize = 0;
    walkExprs(stmt, &count, struct {
        fn visit(c: *usize, _: *const ast.Expr) void {
            c.* += 1;
        }
    }.visit);
    return count;
}

/// Find the first expression matching a predicate, pre-order.
pub fn findExpr(
    stmt: *const ast.Statement,
    ctx: anytype,
    comptime pred: fn (@TypeOf(ctx), *const ast.Expr) bool,
) ?*const ast.Expr {
    var found: ?*const ast.Expr = null;
    const State = struct {
        ctx: @TypeOf(ctx),
        found: *?*const ast.Expr,
    };
    var state: State = .{ .ctx = ctx, .found = &found };
    walkExprs(stmt, &state, struct {
        fn visit(s: *State, e: *const ast.Expr) void {
            if (s.found.* == null and pred(s.ctx, e)) s.found.* = e;
        }
    }.visit);
    return found;
}
