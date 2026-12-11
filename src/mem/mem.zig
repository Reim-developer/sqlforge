//! Memory primitives with small-buffer optimization: inline
//! storage for the common small case, heap spill past it.
//!
//! The containers here also work under comptime evaluation,
//! which the schema layer relies on: at comptime, spill storage
//! comes from typed per-instantiation pools instead of an
//! allocator, because allocator byte memory cannot be
//! dereferenced as an arbitrary struct type at comptime.

const std = @import("std");
const small_vector = @import("small_vector.zig");
const sso_string = @import("sso_string.zig");
const frame_stack = @import("frame_stack.zig");

pub const SmallVector = small_vector.SmallVector;
pub const SsoString = sso_string.SsoString;
pub const FrameStack = frame_stack.FrameStack;
pub const FrameStackOptions = frame_stack.FrameStackOptions;
pub const default_comptime_pool_frames = frame_stack.default_comptime_pool_frames;
pub const max_comptime_elements = small_vector.max_comptime_elements;

/// Copy `items` into an owned slice. At runtime the slice is
/// allocated with `alloc`; at comptime it is carved from a
/// typed pool (see the module note).
pub fn finishSlice(
    alloc: std.mem.Allocator,
    comptime T: type,
    items: []const T,
) std.mem.Allocator.Error![]T {
    if (@inComptime()) {
        comptime var storage: [max_comptime_elements]T = undefined;
        if (items.len > storage.len) return error.OutOfMemory;
        const out = storage[0..items.len];
        @memcpy(out, items);
        return out;
    }
    return alloc.dupe(T, items);
}

/// Bump allocator for comptime byte allocations. Standard
/// allocators compute alignment from pointer addresses, which
/// comptime evaluation cannot do; this allocator aligns by
/// offset arithmetic over a caller-provided buffer. It serves
/// byte allocations only (string copies, byte lists): typed
/// storage at comptime goes through the pools in
/// `SmallVector` and `finishSlice`. Freeing is a no-op and
/// growth past the buffer fails with `error.OutOfMemory`.
pub const ComptimeBump = struct {
    buf: []align(64) u8,
    offset: usize = 0,

    pub fn init(buf: []align(64) u8) ComptimeBump {
        return .{ .buf = buf };
    }

    pub fn allocator(self: *ComptimeBump) std.mem.Allocator {
        return .{
            .ptr = self,
            .vtable = &.{
                .alloc = allocFn,
                .resize = resizeFn,
                .remap = remapFn,
                .free = freeFn,
            },
        };
    }

    fn allocFn(ctx: *anyopaque, len: usize, alignment: std.mem.Alignment, ret_addr: usize) ?[*]u8 {
        _ = ret_addr;
        const self: *ComptimeBump = @ptrCast(@alignCast(ctx));
        const aligned = std.mem.alignForward(usize, self.offset, alignment.toByteUnits());
        if (aligned + len > self.buf.len) return null;
        self.offset = aligned + len;
        return self.buf.ptr + aligned;
    }

    fn resizeFn(ctx: *anyopaque, memory: []u8, alignment: std.mem.Alignment, new_len: usize, ret_addr: usize) bool {
        _ = .{ ctx, alignment, ret_addr };
        return new_len <= memory.len;
    }

    fn remapFn(ctx: *anyopaque, memory: []u8, alignment: std.mem.Alignment, new_len: usize, ret_addr: usize) ?[*]u8 {
        _ = .{ ctx, memory, alignment, new_len, ret_addr };
        return null;
    }

    fn freeFn(ctx: *anyopaque, memory: []u8, alignment: std.mem.Alignment, ret_addr: usize) void {
        _ = .{ ctx, memory, alignment, ret_addr };
    }
};

test {
    _ = small_vector;
    _ = sso_string;
    _ = frame_stack;
}

test "finishSlice copies at runtime and comptime" {
    const alloc = std.testing.allocator;
    const rt = try finishSlice(alloc, u32, &.{ 1, 2, 3 });
    defer alloc.free(rt);
    try std.testing.expectEqualSlices(u32, &.{ 1, 2, 3 }, rt);
    const ct_ok = comptime blk: {
        const ct = try finishSlice(std.testing.allocator, u32, &.{ 4, 5 });
        break :blk ct.len == 2 and ct[0] == 4 and ct[1] == 5;
    };
    try std.testing.expect(ct_ok);
}

test "small vector spills at comptime" {
    const total = comptime blk: {
        var v: SmallVector(u32, 2) = .{};
        for (0..10) |i| try v.append(std.testing.allocator, @intCast(i));
        var sum: u32 = 0;
        for (v.constItems()) |x| sum += x;
        break :blk sum;
    };
    try std.testing.expectEqual(@as(u32, 45), total);
}
