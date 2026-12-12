//! String interner for identifiers.
//!
//! Every distinct identifier text maps to a small integer id;
//! AST `Name` nodes store the id instead of a string slice, so
//! name equality is an integer comparison and repeated names
//! cost one entry. Entries are stored as SsoStrings in
//! fixed-size blocks that never move, so the slices handed out
//! by `str` stay valid for the interner's lifetime.

const std = @import("std");
const mem = @import("mem");

/// The identifier of one interned string. Ids are
/// assigned in first-sight order starting at 0 and are
/// meaningful only to the `Interner` that issued them:
/// the same text interned in two interners may carry
/// different ids, and an id from one interner must not
/// be resolved through another.
pub const InternedId = u32;

/// A string interner: each distinct text maps to one
/// `InternedId`, so name equality is an integer
/// comparison. Entries live in fixed-size blocks that
/// never move, so slices returned by `str` stay valid
/// until `deinit`. The interner owns every entry;
/// call `deinit` with the allocator passed to `init`
/// (the same allocator is stored in `alloc`).
pub const Interner = struct {
    /// The allocator that owns all entry storage.
    alloc: std.mem.Allocator,
    /// Text-to-id index. Internal storage; use `intern`
    /// and `str` rather than reading it directly.
    map: std.StringHashMapUnmanaged(InternedId) = .empty,
    /// Entry blocks in id order. Internal storage; the
    /// blocks never move once allocated.
    blocks: std.ArrayListUnmanaged(*Block) = .empty,
    /// The number of distinct interned strings; also
    /// the next id `intern` will assign.
    count: usize = 0,

    const Block = [64]mem.SsoString;

    /// Create an empty interner owning its storage
    /// through `alloc`. No allocation happens until
    /// the first `intern` call.
    pub fn init(alloc: std.mem.Allocator) Interner {
        return .{ .alloc = alloc };
    }

    /// Release every entry and all index storage.
    /// Slices previously returned by `str` and ids
    /// previously issued are invalid afterwards.
    pub fn deinit(self: *Interner) void {
        for (0..self.count) |i| {
            self.entry(@intCast(i)).deinit(self.alloc);
        }
        for (self.blocks.items) |block| self.alloc.destroy(block);
        self.blocks.deinit(self.alloc);
        self.map.deinit(self.alloc);
        self.count = 0;
    }

    /// Return the id for `s`, interning it on first sight.
    /// On allocation failure the interner is left unchanged:
    /// no id is consumed and nothing leaks.
    pub fn intern(self: *Interner, s: []const u8) std.mem.Allocator.Error!InternedId {
        if (self.map.get(s)) |id| return id;
        const id: InternedId = @intCast(self.count);
        const slot = try self.nextSlot();
        slot.* = try mem.SsoString.init(self.alloc, s);
        errdefer slot.deinit(self.alloc);
        try self.map.put(self.alloc, slot.str(), id);
        self.count += 1;
        return id;
    }

    /// The text for an id previously returned by `intern`.
    pub fn str(self: *const Interner, id: InternedId) []const u8 {
        return self.entryConst(id).str();
    }

    /// Number of distinct interned strings.
    pub fn len(self: *const Interner) usize {
        return self.count;
    }

    fn entry(self: *Interner, id: InternedId) *mem.SsoString {
        return &self.blocks.items[id / 64][id % 64];
    }

    fn entryConst(self: *const Interner, id: InternedId) *const mem.SsoString {
        return &self.blocks.items[id / 64][id % 64];
    }

    fn nextSlot(self: *Interner) std.mem.Allocator.Error!*mem.SsoString {
        const idx = self.count;
        if (idx / 64 == self.blocks.items.len) {
            const block = try self.alloc.create(Block);
            errdefer self.alloc.destroy(block);
            for (block) |*slot| slot.* = .{};
            try self.blocks.append(self.alloc, block);
        }
        return &self.blocks.items[idx / 64][idx % 64];
    }
};

/// Interner for comptime evaluation. The runtime `Interner`
/// stores entries in allocator-backed hash maps and blocks,
/// whose typed storage cannot be dereferenced at comptime;
/// this variant keeps a fixed-capacity table in the value
/// itself and resolves by linear search. Identifier counts in
/// comptime-checked SQL are small, so linear search is not a
/// practical cost. It exposes the same `intern`/`str`/`len`
/// surface the parser uses.
pub const ComptimeInterner = struct {
    pub const max_entries = 1024;
    pub const max_text_bytes = 64 * 1024;

    const Entry = struct { off: u32, len: u32 };

    entries: [max_entries]Entry = undefined,
    count: usize = 0,
    text_buf: [max_text_bytes]u8 = undefined,
    text_used: usize = 0,

    pub fn init() ComptimeInterner {
        return .{};
    }

    pub fn intern(self: *ComptimeInterner, s: []const u8) std.mem.Allocator.Error!InternedId {
        for (self.entries[0..self.count], 0..) |entry, i| {
            if (std.mem.eql(u8, self.text_buf[entry.off .. entry.off + entry.len], s)) {
                return @intCast(i);
            }
        }
        if (self.count >= max_entries) return error.OutOfMemory;
        if (self.text_used + s.len > max_text_bytes) return error.OutOfMemory;
        const off: u32 = @intCast(self.text_used);
        @memcpy(self.text_buf[off .. off + s.len], s);
        self.text_used += s.len;
        self.entries[self.count] = .{ .off = off, .len = @intCast(s.len) };
        self.count += 1;
        return @intCast(self.count - 1);
    }

    pub fn str(self: *const ComptimeInterner, id: InternedId) []const u8 {
        const entry = self.entries[id];
        return self.text_buf[entry.off .. entry.off + entry.len];
    }

    pub fn len(self: *const ComptimeInterner) usize {
        return self.count;
    }
};

const testing = std.testing;

test "interner deduplicates and resolves" {
    var interner = Interner.init(testing.allocator);
    defer interner.deinit();
    const a = try interner.intern("people");
    const b = try interner.intern("posts");
    const a2 = try interner.intern("people");
    try testing.expectEqual(a, a2);
    try testing.expect(a != b);
    try testing.expectEqualStrings("people", interner.str(a));
    try testing.expectEqualStrings("posts", interner.str(b));
    try testing.expectEqual(@as(usize, 2), interner.len());
}

test "interner handles block boundaries and long names" {
    var interner = Interner.init(testing.allocator);
    defer interner.deinit();
    var ids: [200]InternedId = undefined;
    var buf: [32]u8 = undefined;
    for (0..200) |i| {
        const name = try std.fmt.bufPrint(&buf, "col_{d}", .{i});
        ids[i] = try interner.intern(name);
    }
    for (0..200) |i| {
        const name = try std.fmt.bufPrint(&buf, "col_{d}", .{i});
        try testing.expectEqualStrings(name, interner.str(ids[i]));
        try testing.expectEqual(ids[i], try interner.intern(name));
    }
    const long = try interner.intern("a_very_long_identifier_name_beyond_sso_capacity");
    try testing.expectEqualStrings(
        "a_very_long_identifier_name_beyond_sso_capacity",
        interner.str(long),
    );
    try testing.expectEqual(@as(usize, 201), interner.len());
}

test "comptime interner deduplicates and resolves" {
    const ok = comptime blk: {
        var interner = ComptimeInterner.init();
        const a = try interner.intern("people");
        const b = try interner.intern("posts");
        const a2 = try interner.intern("people");
        break :blk a == a2 and a != b and
            std.mem.eql(u8, interner.str(a), "people") and
            std.mem.eql(u8, interner.str(b), "posts") and
            interner.len() == 2;
    };
    try testing.expect(ok);
}
