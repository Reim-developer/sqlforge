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
const Span = ast.Span;
const Name = ast.Name;
const Parameter = ast.Parameter;
const Statement = ast.Statement;
const Expr = ast.Expr;

/// Structural equality of two values, ignoring
/// spans and parser-computed height metadata.
/// Comparison runs on a fixed-chunk task stack: each
/// task compares one pair shallowly (tags, scalars,
/// interned names) and pushes its child pairs, so
/// call-stack use is constant in tree depth for every
/// AST cycle (expressions, queries, table
/// expressions, grouping sets). The stack is a fixed
/// inline chunk with no allocation; when it fills,
/// the overflowing pair compares in a nested loop
/// over a fresh chunk (the walker's sub-walker
/// shape), so depth grows by one frame per chunk of
/// pending tasks rather than per tree level.
pub fn eql(
    comptime T: type,
    a_interner: *const interner_mod.Interner,
    a: T,
    b_interner: *const interner_mod.Interner,
    b: T,
) bool {
    var ctx: CompareCtx = .{
        .a_interner = a_interner,
        .b_interner = b_interner,
    };
    return ctx.comparePair(T, &a, &b);
}

const Task = struct {
    a: *const anyopaque,
    b: *const anyopaque,
    step: *const fn (*CompareCtx, *const anyopaque, *const anyopaque) bool,
};

/// Tasks held in one fixed chunk. A chunk covers
/// ordinary comparisons whole; deeper pending-task
/// counts nest one loop per chunk.
const chunk_tasks = 256;

const CompareCtx = struct {
    a_interner: *const interner_mod.Interner,
    b_interner: *const interner_mod.Interner,
    tasks: [chunk_tasks]Task = undefined,
    len: usize = 0,

    /// Compare one pair, running the task loop until
    /// the pair and everything it pushed are decided.
    /// Called recursively for a pair that arrives
    /// while the current chunk is full; the nested
    /// call runs on a fresh chunk and the caller's
    /// pending tasks resume after it.
    fn comparePair(self: *CompareCtx, comptime T: type, a: *const T, b: *const T) bool {
        if (self.len == chunk_tasks) {
            var sub: CompareCtx = .{
                .a_interner = self.a_interner,
                .b_interner = self.b_interner,
            };
            return sub.comparePair(T, a, b);
        }
        const target = self.len;
        self.tasks[self.len] = .{ .a = @ptrCast(a), .b = @ptrCast(b), .step = stepFor(T) };
        self.len += 1;
        while (self.len > target) {
            self.len -= 1;
            const task = self.tasks[self.len];
            if (!task.step(self, task.a, task.b)) {
                self.len = target;
                return false;
            }
        }
        return true;
    }
};

fn pushTask(ctx: *CompareCtx, comptime T: type, a: *const T, b: *const T) bool {
    if (ctx.len == chunk_tasks) {
        // The chunk is full: compare this pair in a
        // nested loop over a fresh chunk now, so the
        // caller's pending tasks resume after it.
        var sub: CompareCtx = .{
            .a_interner = ctx.a_interner,
            .b_interner = ctx.b_interner,
        };
        return sub.comparePair(T, a, b);
    }
    ctx.tasks[ctx.len] = .{ .a = @ptrCast(a), .b = @ptrCast(b), .step = stepFor(T) };
    ctx.len += 1;
    return true;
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

/// Parser-computed height metadata is not structure:
/// two parses of the same tree carry the same values,
/// but a hand-built or edited tree may not, and
/// equality must not depend on them.
fn isMetadataField(comptime field_name: []const u8) bool {
    return std.mem.eql(u8, field_name, "depth") or
        std.mem.eql(u8, field_name, "wheight") or
        std.mem.eql(u8, field_name, "qheight") or
        std.mem.eql(u8, field_name, "side_height");
}

/// Compare one pair shallowly: leaf values compare
/// directly, composite values check tags and lengths
/// and push their child pairs as tasks. Spans are
/// positions, not structure: span fields are skipped
/// by type, whatever they are named, and the height
/// metadata fields are skipped by name.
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
                    if (!pushTask(ctx, T.Element, x, y)) return false;
                }
                return true;
            }
            inline for (info.field_names) |field_name| {
                const FT = @FieldType(T, field_name);
                if (comptime FT == Span or FT == ?Span) continue;
                if (comptime isMetadataField(field_name)) continue;
                if (!pushTask(ctx, FT, fieldPtr(T, FT, a, field_name), fieldPtr(T, FT, b, field_name))) return false;
            }
            return true;
        },
        .@"union" => |info| {
            if (std.meta.activeTag(a.*) != std.meta.activeTag(b.*)) return false;
            inline for (info.field_names) |field_name| {
                if (std.meta.activeTag(a.*) == @field(std.meta.Tag(T), field_name)) {
                    const FT = @FieldType(T, field_name);
                    return pushTask(ctx, FT, &@field(a.*, field_name), &@field(b.*, field_name));
                }
            }
            unreachable;
        },
        .optional => |info| {
            if (a.*) |*pa| {
                if (b.*) |*pb| {
                    return pushTask(ctx, info.child, pa, pb);
                }
                return false;
            }
            return b.* == null;
        },
        .pointer => |info| {
            switch (info.size) {
                .one => return pushTask(ctx, info.child, a.*, b.*),
                .slice => {
                    if (info.child == u8) return std.mem.eql(u8, a.*, b.*);
                    if (a.len != b.len) return false;
                    for (a.*, b.*) |*x, *y| {
                        if (!pushTask(ctx, info.child, x, y)) return false;
                    }
                    return true;
                },
                else => return a.* == b.*,
            }
        },
        .array => |info| {
            for (0..info.len) |i| {
                if (!pushTask(ctx, info.child, &a.*[i], &b.*[i])) return false;
            }
            return true;
        },
        else => return a.* == b.*,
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

test "ast eql ignores height metadata" {
    var interner = interner_mod.Interner.init(std.testing.allocator);
    defer interner.deinit();
    const a: Expr = .{ .span = .{ .start = 0, .len = 4 }, .kind = .{ .literal = .null }, .depth = 1, .wheight = 1 };
    const b: Expr = .{ .span = .{ .start = 9, .len = 4 }, .kind = .{ .literal = .null }, .depth = 7, .wheight = 3 };
    try std.testing.expect(eql(Expr, &interner, a, &interner, b));
    const c: Expr = .{ .span = .{ .start = 0, .len = 4 }, .kind = .{ .literal = .true_ }, .depth = 1, .wheight = 1 };
    try std.testing.expect(!eql(Expr, &interner, a, &interner, c));
}
