//! Structural equality of AST values, ignoring spans.
//!
//! The reflective comparator: pointers are followed,
//! slices compare elementwise, span-typed fields are
//! skipped, and interned names compare by resolved
//! text so values from two parses compare correctly.

const std = @import("std");
const ast = @import("ast.zig");
const interner_mod = @import("interner");
const mem = @import("mem");
const SmallVector = mem.SmallVector;
const Span = ast.Span;
const Name = ast.Name;
const Parameter = ast.Parameter;
const Statement = ast.Statement;
const Expr = ast.Expr;

/// Structural equality of two AST values, ignoring source spans.
/// Works for any AST type: pointers are followed, slices compare
/// elementwise, and span-typed fields are skipped. Interned
/// names compare by resolved text, so values from two parses
/// (with different interners) compare correctly.
/// Structural equality of two values, ignoring
/// spans. Comparison runs on an explicit task
/// stack: each task compares one pair shallowly
/// (tags, scalars, interned names) and pushes its
/// child pairs, so call-stack use is constant in
/// tree depth for every AST cycle (expressions,
/// queries, table expressions, grouping sets).
/// If the task stack cannot grow, comparison falls
/// back to the recursive comparator below.
pub fn eql(
    comptime T: type,
    a_interner: *const interner_mod.Interner,
    a: T,
    b_interner: *const interner_mod.Interner,
    b: T,
) bool {
    // The task stack lives inline for ordinary
    // comparisons and spills to the page allocator
    // only for wide trees, so the common path
    // performs no allocation.
    var stack: SmallVector(Task, 64) = .{};
    defer stack.deinit(std.heap.page_allocator);
    var ctx: CompareCtx = .{
        .a_interner = a_interner,
        .b_interner = b_interner,
        .stack = &stack,
    };
    pushTask(&ctx, T, &a, &b);
    while (stack.pop()) |task| {
        if (!task.step(&ctx, task.a, task.b)) return false;
        if (ctx.alloc_failed) return eqlRecursive(T, a_interner, a, b_interner, b);
    }
    return true;
}

const Task = struct {
    a: *const anyopaque,
    b: *const anyopaque,
    step: *const fn (*CompareCtx, *const anyopaque, *const anyopaque) bool,
};

const CompareCtx = struct {
    a_interner: *const interner_mod.Interner,
    b_interner: *const interner_mod.Interner,
    stack: *SmallVector(Task, 64),
    alloc_failed: bool = false,
};

fn pushTask(ctx: *CompareCtx, comptime T: type, a: *const T, b: *const T) void {
    ctx.stack.append(std.heap.page_allocator, .{
        .a = @ptrCast(a),
        .b = @ptrCast(b),
        .step = stepFor(T),
    }) catch {
        ctx.alloc_failed = true;
    };
}

fn stepFor(comptime T: type) *const fn (*CompareCtx, *const anyopaque, *const anyopaque) bool {
    const S = struct {
        fn step(ctx: *CompareCtx, a_op: *const anyopaque, b_op: *const anyopaque) bool {
            const a: *const T = @ptrCast(@alignCast(a_op));
            const b: *const T = @ptrCast(@alignCast(b_op));
            return compareShallow(T, ctx, a, b);
        }
    };
    return &S.step;
}

fn fieldPtr(comptime T: type, comptime FT: type, ptr: *const T, comptime field_name: []const u8) *const FT {
    return @ptrFromInt(@intFromPtr(ptr) + @offsetOf(T, field_name));
}

/// Compare one pair shallowly: leaf values compare
/// directly, composite values check tags and
/// lengths and push their child pairs as tasks.
/// Spans are positions, not structure: span fields
/// are skipped by type, whatever they are named.
fn compareShallow(comptime T: type, ctx: *CompareCtx, a: *const T, b: *const T) bool {
    if (T == Name) {
        return std.mem.eql(u8, ctx.a_interner.str(a.id), ctx.b_interner.str(b.id));
    }
    if (T == Parameter.Named) {
        return a.sigil == b.sigil and
            std.mem.eql(u8, ctx.a_interner.str(a.name), ctx.b_interner.str(b.name));
    }
    if (T == Span or T == ?Span) return true;
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            if (comptime @hasDecl(T, "is_small_vector")) {
                if (a.len != b.len) return false;
                for (a.constItems(), b.constItems()) |*x, *y| {
                    pushTask(ctx, T.Element, x, y);
                }
                return true;
            }
            inline for (info.field_names) |field_name| {
                const FT = @FieldType(T, field_name);
                if (comptime FT == Span or FT == ?Span) continue;
                pushTask(ctx, FT, fieldPtr(T, FT, a, field_name), fieldPtr(T, FT, b, field_name));
            }
            return true;
        },
        .@"union" => |info| {
            if (std.meta.activeTag(a.*) != std.meta.activeTag(b.*)) return false;
            inline for (info.field_names) |field_name| {
                if (std.meta.activeTag(a.*) == @field(std.meta.Tag(T), field_name)) {
                    const FT = @FieldType(T, field_name);
                    pushTask(ctx, FT, &@field(a.*, field_name), &@field(b.*, field_name));
                    return true;
                }
            }
            unreachable;
        },
        .optional => |info| {
            if (a.*) |*pa| {
                if (b.*) |*pb| {
                    pushTask(ctx, info.child, pa, pb);
                    return true;
                }
                return false;
            }
            return b.* == null;
        },
        .pointer => |info| {
            switch (info.size) {
                .one => {
                    pushTask(ctx, info.child, a.*, b.*);
                    return true;
                },
                .slice => {
                    if (info.child == u8) return std.mem.eql(u8, a.*, b.*);
                    if (a.len != b.len) return false;
                    for (a.*, b.*) |*x, *y| {
                        pushTask(ctx, info.child, x, y);
                    }
                    return true;
                },
                else => return a.* == b.*,
            }
        },
        .array => |info| {
            for (0..info.len) |i| {
                pushTask(ctx, info.child, &a.*[i], &b.*[i]);
            }
            return true;
        },
        else => return a.* == b.*,
    }
}

fn eqlRecursive(
    comptime T: type,
    a_interner: *const interner_mod.Interner,
    a: T,
    b_interner: *const interner_mod.Interner,
    b: T,
) bool {
    // Expression trees may be 1000 deep (the parser's
    // tree-depth bound); reflective recursion over
    // them overflows small stacks, so expression
    // pairs compare iteratively below.
    if (T == *Expr or T == *const Expr) {
        return eqlExprIterative(a_interner, a, b_interner, b);
    }
    if (T == Expr) {
        return eqlExprIterative(a_interner, &a, b_interner, &b);
    }
    // Join and set-operation chains build left-deep
    // trees of unbounded length; reflective recursion
    // over their spines overflows small stacks, so
    // those pairs compare spine-iteratively below.
    if (T == ast.TableExpr) {
        return eqlTableExpr(a_interner, &a, b_interner, &b);
    }
    if (T == ast.QueryBody) {
        return eqlQueryBody(a_interner, &a, b_interner, &b);
    }
    if (T == Name) {
        return std.mem.eql(u8, a_interner.str(a.id), b_interner.str(b.id));
    }
    if (T == Parameter.Named) {
        return a.sigil == b.sigil and
            std.mem.eql(u8, a_interner.str(a.name), b_interner.str(b.name));
    }
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            if (comptime @hasDecl(T, "is_small_vector")) {
                if (a.len != b.len) return false;
                for (a.constItems(), b.constItems()) |x, y| {
                    if (!eqlRecursive(T.Element, a_interner, x, b_interner, y)) return false;
                }
                return true;
            }
            inline for (info.field_names) |field_name| {
                // Spans are positions, not structure: skip fields
                // by type so a span field is excluded whatever it
                // is named.
                if (comptime @FieldType(T, field_name) == Span) continue;
                if (comptime @FieldType(T, field_name) == ?Span) continue;
                if (!eqlRecursive(@FieldType(T, field_name), a_interner, @field(a, field_name), b_interner, @field(b, field_name)))
                    return false;
            }
            return true;
        },
        .@"union" => |info| {
            if (std.meta.activeTag(a) != std.meta.activeTag(b)) return false;
            inline for (info.field_names) |field_name| {
                if (std.meta.activeTag(a) == @field(std.meta.Tag(T), field_name)) {
                    return eqlRecursive(@FieldType(T, field_name), a_interner, @field(a, field_name), b_interner, @field(b, field_name));
                }
            }
            unreachable;
        },
        .optional => |info| {
            if (a == null and b == null) return true;
            if (a == null or b == null) return false;
            return eqlRecursive(info.child, a_interner, a.?, b_interner, b.?);
        },
        .pointer => |info| {
            switch (info.size) {
                .one => return eqlRecursive(info.child, a_interner, a.*, b_interner, b.*),
                .slice => {
                    if (info.child == u8) return std.mem.eql(u8, a, b);
                    if (a.len != b.len) return false;
                    for (a, b) |x, y| {
                        if (!eqlRecursive(info.child, a_interner, x, b_interner, y)) return false;
                    }
                    return true;
                },
                else => return a == b,
            }
        },
        .array => |info| {
            for (a, b) |x, y| {
                if (!eqlRecursive(info.child, a_interner, x, b_interner, y)) return false;
            }
            return true;
        },
        else => return a == b,
    }
}

const ExprPair = struct { a: *const Expr, b: *const Expr };

/// Iterative expression equality: an explicit stack
/// of node pairs, each compared shallowly (kind tag
/// and non-expression fields) with child pairs pushed
/// for later comparison. Falls back to the reflective
/// comparator only if the stack cannot grow.
fn eqlExprIterative(
    a_interner: *const interner_mod.Interner,
    a: *const Expr,
    b_interner: *const interner_mod.Interner,
    b: *const Expr,
) bool {
    var stack: SmallVector(ExprPair, 64) = .{};
    defer stack.deinit(std.heap.page_allocator);
    stack.append(std.heap.page_allocator, .{ .a = a, .b = b }) catch
        return eqlReflectiveExpr(a_interner, a, b_interner, b);
    while (stack.pop()) |pair| {
        if (std.meta.activeTag(pair.a.kind) != std.meta.activeTag(pair.b.kind)) return false;
        if (!eqlShallow(Expr.Kind, a_interner, pair.a.kind, b_interner, pair.b.kind, &stack)) return false;
    }
    return true;
}

fn eqlReflectiveExpr(
    a_interner: *const interner_mod.Interner,
    a: *const Expr,
    b_interner: *const interner_mod.Interner,
    b: *const Expr,
) bool {
    if (std.meta.activeTag(a.kind) != std.meta.activeTag(b.kind)) return false;
    return eqlRecursive(Expr.Kind, a_interner, a.kind, b_interner, b.kind);
}

/// Table-expression equality with the join spine
/// compared iteratively in chunks (stack use grows
/// with spine/64, not spine). Non-join nodes and join
/// operands compare through the reflective comparator,
/// whose recursion there is bounded by the parser's
/// query-depth budget.
fn eqlTableExpr(
    a_interner: *const interner_mod.Interner,
    a: *const ast.TableExpr,
    b_interner: *const interner_mod.Interner,
    b: *const ast.TableExpr,
) bool {
    var abuf: [64]*const ast.TableExpr = undefined;
    var bbuf: [64]*const ast.TableExpr = undefined;
    var n: usize = 0;
    var ca = a;
    var cb = b;
    while (ca.kind == .join and cb.kind == .join and n < abuf.len) {
        abuf[n] = ca;
        bbuf[n] = cb;
        n += 1;
        ca = ca.kind.join.left;
        cb = cb.kind.join.left;
    }
    if (ca.kind == .join and cb.kind == .join) {
        if (!eqlTableExpr(a_interner, ca, b_interner, cb)) return false;
    } else if (ca.kind == .join or cb.kind == .join) {
        return false;
    } else {
        if (ca.lateral != cb.lateral) return false;
        if (!eqlRecursive(ast.TableExpr.Kind, a_interner, ca.kind, b_interner, cb.kind)) return false;
    }
    for (abuf[0..n], bbuf[0..n]) |an, bn| {
        if (an.lateral != bn.lateral) return false;
        const aj = &an.kind.join;
        const bj = &bn.kind.join;
        if (aj.kind != bj.kind or aj.natural != bj.natural) return false;
        if (!eqlTableExpr(a_interner, aj.right, b_interner, bj.right)) return false;
        if (!eqlRecursive(?ast.TableExpr.Constraint, a_interner, aj.constraint, b_interner, bj.constraint)) return false;
    }
    return true;
}

/// Query-body equality with the set-operation spine
/// compared iteratively in chunks, as in
/// `eqlTableExpr`.
fn eqlQueryBody(
    a_interner: *const interner_mod.Interner,
    a: *const ast.QueryBody,
    b_interner: *const interner_mod.Interner,
    b: *const ast.QueryBody,
) bool {
    var abuf: [64]*const ast.QueryBody = undefined;
    var bbuf: [64]*const ast.QueryBody = undefined;
    var n: usize = 0;
    var ca = a;
    var cb = b;
    while (ca.kind == .set_op and cb.kind == .set_op and n < abuf.len) {
        abuf[n] = ca;
        bbuf[n] = cb;
        n += 1;
        ca = ca.kind.set_op.left;
        cb = cb.kind.set_op.left;
    }
    if (ca.kind == .set_op and cb.kind == .set_op) {
        if (!eqlQueryBody(a_interner, ca, b_interner, cb)) return false;
    } else if (ca.kind == .set_op or cb.kind == .set_op) {
        return false;
    } else {
        if (!eqlRecursive(ast.QueryBody.Kind, a_interner, ca.kind, b_interner, cb.kind)) return false;
    }
    for (abuf[0..n], bbuf[0..n]) |an, bn| {
        const as = &an.kind.set_op;
        const bs = &bn.kind.set_op;
        if (as.op != bs.op or as.all != bs.all) return false;
        if (!eqlQueryBody(a_interner, as.right, b_interner, bs.right)) return false;
    }
    return true;
}

/// The reflective comparator with expression children
/// deferred: an `*Expr` pair is pushed onto `stack`
/// and treated as equal for now; everything else
/// compares exactly as `eql` does.
fn eqlShallow(
    comptime T: type,
    a_interner: *const interner_mod.Interner,
    a: T,
    b_interner: *const interner_mod.Interner,
    b: T,
    stack: *SmallVector(ExprPair, 64),
) bool {
    if (T == *Expr or T == *const Expr) {
        stack.append(std.heap.page_allocator, .{ .a = a, .b = b }) catch
            return eqlExprIterative(a_interner, a, b_interner, b);
        return true;
    }
    if (T == Name) {
        return std.mem.eql(u8, a_interner.str(a.id), b_interner.str(b.id));
    }
    if (T == Parameter.Named) {
        return a.sigil == b.sigil and
            std.mem.eql(u8, a_interner.str(a.name), b_interner.str(b.name));
    }
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            if (comptime @hasDecl(T, "is_small_vector")) {
                if (a.len != b.len) return false;
                for (a.constItems(), b.constItems()) |x, y| {
                    if (!eqlShallow(T.Element, a_interner, x, b_interner, y, stack)) return false;
                }
                return true;
            }
            inline for (info.field_names) |field_name| {
                if (comptime @FieldType(T, field_name) == Span) continue;
                if (comptime @FieldType(T, field_name) == ?Span) continue;
                if (!eqlShallow(@FieldType(T, field_name), a_interner, @field(a, field_name), b_interner, @field(b, field_name), stack))
                    return false;
            }
            return true;
        },
        .@"union" => |info| {
            if (std.meta.activeTag(a) != std.meta.activeTag(b)) return false;
            inline for (info.field_names) |field_name| {
                if (std.meta.activeTag(a) == @field(std.meta.Tag(T), field_name)) {
                    return eqlShallow(@FieldType(T, field_name), a_interner, @field(a, field_name), b_interner, @field(b, field_name), stack);
                }
            }
            unreachable;
        },
        .optional => |info| {
            if (a == null and b == null) return true;
            if (a == null or b == null) return false;
            return eqlShallow(info.child, a_interner, a.?, b_interner, b.?, stack);
        },
        .pointer => |info| {
            switch (info.size) {
                .one => return eqlShallow(info.child, a_interner, a.*, b_interner, b.*, stack),
                .slice => {
                    if (info.child == u8) return std.mem.eql(u8, a, b);
                    if (a.len != b.len) return false;
                    for (a, b) |x, y| {
                        if (!eqlShallow(info.child, a_interner, x, b_interner, y, stack)) return false;
                    }
                    return true;
                },
                else => return a == b,
            }
        },
        .array => |info| {
            for (a, b) |x, y| {
                if (!eqlShallow(info.child, a_interner, x, b_interner, y, stack)) return false;
            }
            return true;
        },
        else => return a == b,
    }
}

/// Structural equality of two statements, ignoring spans.
pub fn eqlStatement(
    a_interner: *const interner_mod.Interner,
    a: *const Statement,
    b_interner: *const interner_mod.Interner,
    b: *const Statement,
) bool {
    return eql(Statement, a_interner, a.*, b_interner, b.*);
}

/// Structural equality of two expressions, ignoring spans.
pub fn eqlExpr(
    a_interner: *const interner_mod.Interner,
    a: *const Expr,
    b_interner: *const interner_mod.Interner,
    b: *const Expr,
) bool {
    return eql(Expr, a_interner, a.*, b_interner, b.*);
}

test "ast eql ignores spans and resolves interned names" {
    var interner_a = interner_mod.Interner.init(std.testing.allocator);
    defer interner_a.deinit();
    var interner_b = interner_mod.Interner.init(std.testing.allocator);
    defer interner_b.deinit();
    const x_a = try interner_a.intern("x");
    const x_b = try interner_b.intern("x");
    const y_b = try interner_b.intern("y");
    const a: Name = .{ .span = .{ .start = 0, .len = 1 }, .id = x_a };
    const b: Name = .{ .span = .{ .start = 9, .len = 1 }, .id = x_b };
    try std.testing.expect(eql(Name, &interner_a, a, &interner_b, b));
    const c: Name = .{ .span = .{ .start = 0, .len = 1 }, .id = y_b };
    try std.testing.expect(!eql(Name, &interner_a, a, &interner_b, c));
}
