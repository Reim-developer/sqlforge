//! SsoString: a string with small-string optimization.
//!
//! Strings up to `inline_capacity` bytes are stored inline in
//! the value; longer strings spill to a heap buffer owned by
//! the value. Identifiers are typically short, so the interner
//! stores its entries as SsoStrings and the common case needs
//! no per-string allocation.

const std = @import("std");

/// A string with small-string optimization: up to
/// `inline_capacity` bytes are stored inline in the
/// value, and longer strings spill to a heap buffer
/// owned by the value. `init` copies the input;
/// `deinit` releases the heap buffer, if any, with
/// the same allocator. The bytes returned by `str`
/// stay valid until `deinit`.
pub const SsoString = struct {
    /// The largest byte length stored inline, without
    /// a heap allocation.
    pub const inline_capacity = 22;

    /// The string length in bytes.
    len: usize = 0,
    /// Inline storage. Bytes at or past `len` are
    /// uninitialized; read the string through `str`.
    buf: [inline_capacity]u8 = undefined,
    /// The heap buffer holding the string once it has
    /// spilled past `inline_capacity`; null while
    /// inline.
    heap: ?[]u8 = null,

    /// Copy `s` into an SsoString, allocating only when `s`
    /// exceeds the inline capacity.
    pub fn init(alloc: std.mem.Allocator, s: []const u8) std.mem.Allocator.Error!SsoString {
        if (s.len <= inline_capacity) {
            var out: SsoString = .{ .len = s.len };
            @memcpy(out.buf[0..s.len], s);
            return out;
        }
        return .{ .len = s.len, .heap = try alloc.dupe(u8, s) };
    }

    /// The string bytes.
    pub fn str(self: *const SsoString) []const u8 {
        if (self.heap) |h| return h;
        return self.buf[0..self.len];
    }

    /// True when storage has spilled to the heap.
    pub fn spilled(self: *const SsoString) bool {
        return self.heap != null;
    }

    /// True when the stored bytes equal `other`.
    pub fn eql(self: *const SsoString, other: []const u8) bool {
        return std.mem.eql(u8, self.str(), other);
    }

    /// Release the heap buffer, if any.
    pub fn deinit(self: *SsoString, alloc: std.mem.Allocator) void {
        if (self.heap) |h| alloc.free(h);
        self.heap = null;
        self.len = 0;
    }
};

const testing = std.testing;

test "sso string stores short strings inline" {
    var s = try SsoString.init(testing.allocator, "people");
    defer s.deinit(testing.allocator);
    try testing.expect(!s.spilled());
    try testing.expectEqualStrings("people", s.str());
    try testing.expect(s.eql("people"));
    try testing.expect(!s.eql("person"));
}

test "sso string boundary at inline capacity" {
    var buf: [SsoString.inline_capacity + 1]u8 = undefined;
    @memset(&buf, 'x');
    const exact = buf[0..SsoString.inline_capacity];
    var a = try SsoString.init(testing.allocator, exact);
    defer a.deinit(testing.allocator);
    try testing.expect(!a.spilled());
    try testing.expectEqualStrings(exact, a.str());

    const over = buf[0 .. SsoString.inline_capacity + 1];
    var b = try SsoString.init(testing.allocator, over);
    defer b.deinit(testing.allocator);
    try testing.expect(b.spilled());
    try testing.expectEqualStrings(over, b.str());
}

test "sso string empty and long" {
    var empty = try SsoString.init(testing.allocator, "");
    defer empty.deinit(testing.allocator);
    try testing.expectEqualStrings("", empty.str());
    try testing.expect(!empty.spilled());

    const long = "a_very_long_identifier_name_that_exceeds_inline_storage";
    var s = try SsoString.init(testing.allocator, long);
    defer s.deinit(testing.allocator);
    try testing.expect(s.spilled());
    try testing.expectEqualStrings(long, s.str());
    s.deinit(testing.allocator);
    try testing.expectEqualStrings("", s.str());
}
