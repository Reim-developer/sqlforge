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

pub const SmallVector = small_vector.SmallVector;
pub const SsoString = sso_string.SsoString;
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

test {
    _ = small_vector;
    _ = sso_string;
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
