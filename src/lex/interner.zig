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

    /// Reserve room for at least `min_capacity`
    /// distinct strings in total, so interning that
    /// many names does not grow the index. A request
    /// at or below the current capacity allocates
    /// nothing and never shrinks the interner. On
    /// allocation failure the interned contents are
    /// unchanged; capacity may have grown.
    pub fn reserve(self: *Interner, min_capacity: usize) std.mem.Allocator.Error!void {
        try self.blocks.ensureTotalCapacity(self.alloc, (min_capacity + 63) / 64);
        try self.map.ensureTotalCapacity(
            self.alloc,
            @intCast(@min(min_capacity, std.math.maxInt(u32))),
        );
    }

    /// Reserve index capacity estimated from a
    /// source text length, for a parse about to
    /// intern the identifiers in that source.
    /// Distinct names are a small fraction of the
    /// source bytes, and the cap bounds the waste
    /// when the source repeats the same names or is
    /// mostly literal and comment text; interning
    /// past the reservation grows as usual.
    pub fn reserveForSource(self: *Interner, source_len: usize) std.mem.Allocator.Error!void {
        const estimate = @min(source_len / 16, 512);
        // Below this estimate the index growth it
        // would replace is a single small allocation,
        // so reserving only adds allocation traffic
        // ahead of parses that may intern nothing.
        if (estimate < 16) return;
        try self.reserve(estimate);
    }

    /// Return the id for `s`, interning it on first sight.
    /// On allocation failure the interner is left unchanged:
    /// no id is consumed and nothing leaks.
    pub fn intern(self: *Interner, s: []const u8) std.mem.Allocator.Error!InternedId {
        // One hash probe decides both cases while
        // the index has a free slot. At a growth
        // boundary an existing name must still
        // resolve without an allocation attempt, so
        // only a miss there pays for growth before
        // the probe. A fresh entry first holds the
        // borrowed key `s`; the owned copy replaces
        // it below, once the entry storage exists.
        // Nothing between the probe and the fixup
        // touches the map, so the probe pointers
        // stay valid.
        if (self.map.available == 0) {
            if (self.map.get(s)) |id| return id;
            try self.map.ensureUnusedCapacity(self.alloc, 1);
        }
        const probe = self.map.getOrPutAssumeCapacity(s);
        if (probe.found_existing) return probe.value_ptr.*;
        // Any failure below removes the borrowed-key
        // entry again, leaving the contents unchanged.
        errdefer _ = self.map.remove(s);
        const id: InternedId = @intCast(self.count);
        const slot = try self.nextSlot();
        slot.* = try mem.SsoString.init(self.alloc, s);
        probe.key_ptr.* = slot.str();
        probe.value_ptr.* = id;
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

    /// No-op: the table is fixed-capacity storage in
    /// the value itself. Present so generic callers
    /// can reserve through either interner.
    pub fn reserve(self: *ComptimeInterner, min_capacity: usize) std.mem.Allocator.Error!void {
        _ = self;
        _ = min_capacity;
    }

    /// No-op, like `reserve`.
    pub fn reserveForSource(self: *ComptimeInterner, source_len: usize) std.mem.Allocator.Error!void {
        _ = self;
        _ = source_len;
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

test "interner reserve keeps ids and contents" {
    var interner = Interner.init(testing.allocator);
    defer interner.deinit();
    try interner.reserve(0);
    try interner.reserveForSource(247);
    const a = try interner.intern("people");
    try interner.reserve(200);
    // Reserving past the current contents neither
    // moves entries nor renumbers ids.
    try testing.expectEqual(a, try interner.intern("people"));
    var buf: [32]u8 = undefined;
    for (0..150) |i| {
        const name = try std.fmt.bufPrint(&buf, "col_{d}", .{i});
        const id = try interner.intern(name);
        try testing.expectEqual(@as(InternedId, @intCast(i + 1)), id);
    }
    try testing.expectEqualStrings("people", interner.str(a));
    try testing.expectEqual(@as(usize, 151), interner.len());
    // A smaller reservation is a no-op.
    try interner.reserve(10);
    try testing.expectEqual(@as(usize, 151), interner.len());
}

test "interner failure leaves contents unchanged" {
    // Sweep the failing allocation across reserve,
    // block creation, heap strings, and index
    // growth: after any failure the ids issued so
    // far still resolve, the failed name consumes
    // no id, and a retry interns it at the next id.
    var fail_index: usize = 0;
    while (fail_index < 200) : (fail_index += 1) {
        var failing = std.testing.FailingAllocator.init(
            testing.allocator,
            .{ .fail_index = fail_index },
        );
        var interner = Interner.init(failing.allocator());
        defer interner.deinit();
        interner.reserveForSource(8192) catch {};
        var issued: usize = 0;
        var buf: [48]u8 = undefined;
        for (0..80) |i| {
            const name = try std.fmt.bufPrint(&buf, "a_long_column_name_number_{d}", .{i});
            if (interner.intern(name)) |id| {
                try testing.expectEqual(@as(InternedId, @intCast(issued)), id);
                issued += 1;
            } else |_| {
                try testing.expectEqual(issued, interner.len());
            }
        }
        try testing.expectEqual(issued, interner.len());
        for (0..issued) |i| {
            const name = try std.fmt.bufPrint(&buf, "a_long_column_name_number_{d}", .{i});
            try testing.expectEqualStrings(name, interner.str(@intCast(i)));
            try testing.expectEqual(@as(InternedId, @intCast(i)), try interner.intern(name));
        }
        if (!failing.has_induced_failure) break;
    }
}

fn internNamesTwice(alloc: std.mem.Allocator) !void {
    var interner = Interner.init(alloc);
    defer interner.deinit();
    try interner.reserveForSource(1024);
    // Fill the index to a growth boundary, then
    // repeat an existing name: resolving it must
    // not attempt an allocation that could fail
    // and be swallowed.
    var buf: [48]u8 = undefined;
    var i: usize = 0;
    while (interner.map.available > 0) : (i += 1) {
        const name = try std.fmt.bufPrint(&buf, "a_long_column_name_number_{d}", .{i});
        _ = try interner.intern(name);
    }
    _ = try interner.intern("a_long_column_name_number_0");
}

test "interner allocation failure is never swallowed" {
    try testing.checkAllAllocationFailures(
        testing.allocator,
        internNamesTwice,
        .{},
    );
}
