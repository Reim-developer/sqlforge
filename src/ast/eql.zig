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
