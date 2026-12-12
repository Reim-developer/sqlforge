//! SmallVector: a comptime-generic vector with inline capacity.
//!
//! Up to `N` elements are stored inline in the vector value
//! itself, so the common small case performs no heap allocation.
//! Growing past `N` spills to a heap buffer owned by the vector;
//! `deinit` releases it. When the allocator is an arena (as in
//! the parser), `deinit` may be skipped and the arena reclaims
//! the spill buffer with everything else.

const std = @import("std");

/// Upper bound on elements carved from comptime spill pools for
/// one element type during a single comptime evaluation. Past
/// this bound, comptime growth fails with `error.OutOfMemory`.
pub const max_comptime_elements = 8192;

/// A vector of `T` with `N` elements of inline
/// storage. Up to `N` elements live in the value
/// itself and perform no heap allocation; growing
/// past `N` spills to a heap buffer owned by the
/// vector. `deinit` releases the spill buffer (with
/// an arena allocator it may be skipped, and the
/// arena reclaims the buffer). Slices from `items`
/// and `constItems` are invalidated by any operation
/// that grows the vector. At comptime, spill storage
/// comes from a typed pool bounded by
/// `max_comptime_elements`; past that bound growth
/// fails with `error.OutOfMemory`.
pub fn SmallVector(comptime T: type, comptime N: usize) type {
    return struct {
        /// Marker for comptime reflection in the AST walker and
        /// structural equality: a SmallVector is compared and
        /// walked through `items()`, never through its raw
        /// storage (slots past `len` are uninitialized).
        pub const is_small_vector = true;
        /// The element type.
        pub const Element = T;
        /// The number of elements stored inline before
        /// spilling to the heap.
        pub const inline_capacity = N;

        /// Inline storage. Slots at or past `len` are
        /// uninitialized; read elements through `items`
        /// or `constItems`, never through this buffer.
        buf: [N]T = undefined,
        /// The spill buffer, once the vector has grown
        /// past `inline_capacity`; null while inline.
        heap: ?[]T = null,
        /// The number of live elements.
        len: usize = 0,

        const Self = @This();

        /// The live elements.
        pub fn items(self: *Self) []T {
            if (self.heap) |h| return h[0..self.len];
            return self.buf[0..self.len];
        }

        /// The live elements, read-only.
        pub fn constItems(self: *const Self) []const T {
            if (self.heap) |h| return h[0..self.len];
            return self.buf[0..self.len];
        }

        /// Current capacity: `N` while inline, the heap buffer
        /// length after spilling.
        pub fn capacity(self: *const Self) usize {
            if (self.heap) |h| return h.len;
            return N;
        }

        /// True when storage has spilled to the heap.
        pub fn spilled(self: *const Self) bool {
            return self.heap != null;
        }

        pub fn append(self: *Self, alloc: std.mem.Allocator, item: T) std.mem.Allocator.Error!void {
            if (self.len == self.capacity()) try self.grow(alloc);
            if (self.heap) |h| {
                h[self.len] = item;
            } else if (comptime N > 0) {
                self.buf[self.len] = item;
            }
            self.len += 1;
        }

        pub fn appendSlice(self: *Self, alloc: std.mem.Allocator, slice: []const T) std.mem.Allocator.Error!void {
            for (slice) |item| try self.append(alloc, item);
        }

        /// Remove and return the last element, or null
        /// when empty.
        pub fn pop(self: *Self) ?T {
            if (self.len == 0) return null;
            const item = self.constItems()[self.len - 1];
            self.len -= 1;
            return item;
        }

        /// Release the heap buffer, if any. The vector is empty
        /// and inline afterwards.
        pub fn deinit(self: *Self, alloc: std.mem.Allocator) void {
            if (!@inComptime()) {
                if (self.heap) |h| alloc.free(h);
            }
            self.heap = null;
            self.len = 0;
        }

        fn grow(self: *Self, alloc: std.mem.Allocator) std.mem.Allocator.Error!void {
            const old_cap = self.capacity();
            const new_cap = if (old_cap == 0) 4 else old_cap * 2;
            if (@inComptime()) {
                // Comptime spill storage: a typed pool local to
                // this call. Allocator byte memory cannot be
                // dereferenced as `T` at comptime when `T` has no
                // well-defined layout, so comptime growth carves
                // the new slice from typed storage instead. Each
                // call gets a fresh pool allocation, retained by
                // the slice the vector keeps.
                comptime var storage: [max_comptime_elements]T = undefined;
                if (new_cap > storage.len) return error.OutOfMemory;
                const new_heap = storage[0..new_cap];
                @memcpy(new_heap[0..self.len], self.constItems());
                self.heap = new_heap;
                return;
            }
            const new_heap = try alloc.alloc(T, new_cap);
            @memcpy(new_heap[0..self.len], self.constItems());
            if (self.heap) |h| alloc.free(h);
            self.heap = new_heap;
        }
    };
}

const testing = std.testing;

test "small vector stays inline up to capacity" {
    var v: SmallVector(u32, 4) = .{};
    defer v.deinit(testing.allocator);
    try testing.expectEqual(@as(usize, 4), v.capacity());
    try testing.expect(!v.spilled());
    for (0..4) |i| try v.append(testing.allocator, @intCast(i * 10));
    try testing.expect(!v.spilled());
    try testing.expectEqualSlices(u32, &.{ 0, 10, 20, 30 }, v.constItems());
}

test "small vector spills past capacity and keeps contents" {
    var v: SmallVector(u32, 2) = .{};
    defer v.deinit(testing.allocator);
    for (0..10) |i| try v.append(testing.allocator, @intCast(i));
    try testing.expect(v.spilled());
    try testing.expectEqual(@as(usize, 10), v.len);
    try testing.expectEqualSlices(u32, &.{ 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 }, v.constItems());
}

test "small vector growth doubles capacity" {
    var v: SmallVector(u8, 3) = .{};
    defer v.deinit(testing.allocator);
    try v.append(testing.allocator, 1);
    try v.append(testing.allocator, 2);
    try v.append(testing.allocator, 3);
    try testing.expectEqual(@as(usize, 3), v.capacity());
    try v.append(testing.allocator, 4);
    try testing.expectEqual(@as(usize, 6), v.capacity());
    try v.appendSlice(testing.allocator, &.{ 5, 6, 7 });
    try testing.expectEqual(@as(usize, 12), v.capacity());
    try testing.expectEqualSlices(u8, &.{ 1, 2, 3, 4, 5, 6, 7 }, v.constItems());
}

test "small vector deinit resets to empty inline" {
    var v: SmallVector(u32, 1) = .{};
    try v.append(testing.allocator, 7);
    try v.append(testing.allocator, 8);
    try testing.expect(v.spilled());
    v.deinit(testing.allocator);
    try testing.expect(!v.spilled());
    try testing.expectEqual(@as(usize, 0), v.len);
    try v.append(testing.allocator, 9);
    try testing.expectEqualSlices(u32, &.{9}, v.constItems());
    v.deinit(testing.allocator);
}

test "small vector of zero inline capacity" {
    var v: SmallVector(u32, 0) = .{};
    defer v.deinit(testing.allocator);
    try v.append(testing.allocator, 42);
    try testing.expect(v.spilled());
    try testing.expectEqualSlices(u32, &.{42}, v.constItems());
}
