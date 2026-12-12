//! Chunked frame stack shared by the parser, printer,
//! and checker machines: inline frames first, then
//! fixed-size chunks from the caller's allocator. Frame
//! addresses never move once pushed, so a step may hold
//! its frame pointer across nested machine runs and
//! entry-point calls. Ordinary nesting performs no
//! allocation.

const std = @import("std");
const small_vector = @import("small_vector.zig");
const SmallVector = small_vector.SmallVector;

/// Frames in the comptime spill pool when the
/// caller does not size its own: the fixed pool the
/// parser and checker machines carve chunks from at
/// comptime.
pub const default_comptime_pool_frames: usize = 8192;

/// Options for `FrameStack`: whether spill chunks
/// may be carved from a comptime pool, the pool size,
/// and which error allocation failure reports. The
/// defaults serve the parser and checker machines,
/// which run at comptime; the printer overrides
/// `write_failed_on_oom`.
pub const FrameStackOptions = struct {
    /// Carve spill chunks from a typed pool at comptime
    /// (the parser and checker run at comptime; the
    /// printer does not).
    comptime_pool: bool = true,
    /// Frames in the comptime spill pool.
    comptime_pool_frames: usize = default_comptime_pool_frames,
    /// Report allocation failure as `error.WriteFailed`
    /// (the printer's error set) instead of
    /// `error.OutOfMemory`.
    write_failed_on_oom: bool = false,
};

/// A stack of `Frame` values with `inline_cap`
/// frames stored inline and spill chunks of
/// `chunk_n` frames carved from the caller's
/// allocator (or, at comptime, from a typed pool
/// when `opts.comptime_pool` is set). Frame addresses
/// never move once pushed, so a caller may hold a
/// frame pointer across nested pushes. Nesting
/// within the inline capacity performs no
/// allocation. Allocation failure on spill is
/// `error.OutOfMemory`, or `error.WriteFailed` when
/// `opts.write_failed_on_oom` is set.
pub fn FrameStack(
    comptime Frame: type,
    comptime inline_cap: usize,
    comptime chunk_n: usize,
    comptime opts: FrameStackOptions,
) type {
    return struct {
        /// The number of frames stored inline.
        pub const inline_capacity = inline_cap;
        /// The number of frames in each spill chunk.
        pub const chunk_len = chunk_n;

        /// Inline frame storage. Slots at or past
        /// `len` are uninitialized; address frames
        /// through `slot`.
        inline_buf: [inline_cap]Frame = undefined,
        /// Spill chunks in push order. Internal
        /// storage; chunk addresses never move.
        chunks: SmallVector(*[chunk_n]Frame, 4) = .{},
        /// The number of live frames on the stack.
        len: usize = 0,

        const Self = @This();
        const PushError = if (opts.write_failed_on_oom) std.Io.Writer.Error else std.mem.Allocator.Error;

        /// The frame at `index`; its address never
        /// moves once pushed.
        pub fn slot(self: *Self, index: usize) *Frame {
            if (index < inline_cap) return &self.inline_buf[index];
            const rel = index - inline_cap;
            return &self.chunks.items()[rel / chunk_n][rel % chunk_n];
        }

        pub fn top(self: *Self) *Frame {
            return self.slot(self.len - 1);
        }

        pub fn push(self: *Self, alloc: std.mem.Allocator, frame: Frame) PushError!void {
            if (self.len >= inline_cap) {
                const rel = self.len - inline_cap;
                if (rel / chunk_n == self.chunks.len) {
                    const chunk = try allocChunk(alloc);
                    self.chunks.append(alloc, chunk) catch |err| {
                        if (!@inComptime()) alloc.destroy(chunk);
                        if (opts.write_failed_on_oom) return error.WriteFailed;
                        return err;
                    };
                }
            }
            self.slot(self.len).* = frame;
            self.len += 1;
        }

        fn allocChunk(alloc: std.mem.Allocator) PushError!*[chunk_n]Frame {
            if (opts.comptime_pool and @inComptime()) {
                // Comptime chunks carve from a typed
                // pool, as in SmallVector growth.
                comptime var pool: [opts.comptime_pool_frames]Frame = undefined;
                comptime var used: usize = 0;
                if (used + chunk_n > pool.len) return error.OutOfMemory;
                const chunk: *[chunk_n]Frame = @ptrCast(&pool[used]);
                used += chunk_n;
                return chunk;
            }
            return alloc.create([chunk_n]Frame) catch |err| {
                if (opts.write_failed_on_oom) return error.WriteFailed;
                return err;
            };
        }

        /// Destroy spill chunks through `alloc`. Stacks
        /// whose chunks come from an arena are reclaimed
        /// with the arena and never call this.
        pub fn deinit(self: *Self, alloc: std.mem.Allocator) void {
            for (self.chunks.constItems()) |chunk| {
                alloc.destroy(chunk);
            }
            self.chunks.deinit(alloc);
            self.len = 0;
        }

        /// True when the stack has spilled past its
        /// inline buffer into allocator chunks.
        pub fn spilled(self: *const Self) bool {
            return self.chunks.len > 0;
        }

        /// Frames that fit without another chunk.
        pub fn capacity(self: *const Self) usize {
            return inline_cap + self.chunks.len * chunk_n;
        }
    };
}

test "frame stack spills past inline capacity" {
    const alloc = std.testing.allocator;
    var stack: FrameStack(u32, 4, 8, .{}) = .{};
    defer stack.deinit(alloc);
    for (0..4) |i| try stack.push(alloc, @intCast(i));
    try std.testing.expect(!stack.spilled());
    try stack.push(alloc, 99);
    try std.testing.expect(stack.spilled());
    try std.testing.expectEqual(@as(u32, 99), stack.top().*);
    try std.testing.expectEqual(@as(usize, 12), stack.capacity());
    stack.len -= 1;
    try std.testing.expectEqual(@as(u32, 3), stack.top().*);
}
