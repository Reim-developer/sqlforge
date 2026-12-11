//! Structural equality of AST values, ignoring spans.
//!
//! The reflective comparator: pointers are followed,
//! slices compare elementwise, span-typed fields are
//! skipped, and interned names compare by resolved
//! text so values from two parses compare correctly.

const std = @import("std");
const ast = @import("ast.zig");
const interner_mod = @import("interner");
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
pub fn eql(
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
                    if (!eql(T.Element, a_interner, x, b_interner, y)) return false;
                }
                return true;
            }
            inline for (info.field_names) |field_name| {
                // Spans are positions, not structure: skip fields
                // by type so a span field is excluded whatever it
                // is named.
                if (comptime @FieldType(T, field_name) == Span) continue;
                if (comptime @FieldType(T, field_name) == ?Span) continue;
                if (!eql(@FieldType(T, field_name), a_interner, @field(a, field_name), b_interner, @field(b, field_name)))
                    return false;
            }
            return true;
        },
        .@"union" => |info| {
            if (std.meta.activeTag(a) != std.meta.activeTag(b)) return false;
            inline for (info.field_names) |field_name| {
                if (std.meta.activeTag(a) == @field(std.meta.Tag(T), field_name)) {
                    return eql(@FieldType(T, field_name), a_interner, @field(a, field_name), b_interner, @field(b, field_name));
                }
            }
            unreachable;
        },
        .optional => |info| {
            if (a == null and b == null) return true;
            if (a == null or b == null) return false;
            return eql(info.child, a_interner, a.?, b_interner, b.?);
        },
        .pointer => |info| {
            switch (info.size) {
                .one => return eql(info.child, a_interner, a.*, b_interner, b.*),
                .slice => {
                    if (info.child == u8) return std.mem.eql(u8, a, b);
                    if (a.len != b.len) return false;
                    for (a, b) |x, y| {
                        if (!eql(info.child, a_interner, x, b_interner, y)) return false;
                    }
                    return true;
                },
                else => return a == b,
            }
        },
        .array => |info| {
            for (a, b) |x, y| {
                if (!eql(info.child, a_interner, x, b_interner, y)) return false;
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
    var stack: std.ArrayList(ExprPair) = .empty;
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
    return eql(Expr.Kind, a_interner, a.kind, b_interner, b.kind);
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
        if (!eql(ast.TableExpr.Kind, a_interner, ca.kind, b_interner, cb.kind)) return false;
    }
    for (abuf[0..n], bbuf[0..n]) |an, bn| {
        if (an.lateral != bn.lateral) return false;
        const aj = &an.kind.join;
        const bj = &bn.kind.join;
        if (aj.kind != bj.kind or aj.natural != bj.natural) return false;
        if (!eqlTableExpr(a_interner, aj.right, b_interner, bj.right)) return false;
        if (!eql(?ast.TableExpr.Constraint, a_interner, aj.constraint, b_interner, bj.constraint)) return false;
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
        if (!eql(ast.QueryBody.Kind, a_interner, ca.kind, b_interner, cb.kind)) return false;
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
    stack: *std.ArrayList(ExprPair),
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
