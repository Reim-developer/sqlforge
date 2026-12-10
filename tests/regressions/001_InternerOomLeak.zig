// Regression 001: interner leaked memory on allocation failure.
//
// Bug: Interner.intern consumed a block slot before the map
// insertion that could fail. When map.put ran out of memory,
// the slot held an initialized SsoString that deinit never
// released (count was not incremented), and nextSlot leaked
// a freshly created block when the block list append failed.
// Failing behavior: interning under a FailingAllocator leaked
// allocations (caught by std.testing.allocator leak checks in
// the OOM sweep test).
// Fix: errdefer paths release the slot string and the block
// on failure, leaving the interner unchanged.

const std = @import("std");
const sqlforge = @import("sqlforge");

test "regression 001: interner does not leak under allocation failure" {
    const names = [_][]const u8{
        "a",
        "a_very_long_identifier_name_beyond_sso_capacity",
        "another_long_name_that_spills_to_the_heap_for_sure",
        "b",
    };
    var fail_index: usize = 0;
    while (fail_index < 300) : (fail_index += 1) {
        var failing = std.testing.FailingAllocator.init(
            std.testing.allocator,
            .{ .fail_index = fail_index },
        );
        var interner = sqlforge.Interner.init(failing.allocator());
        var buf: [32]u8 = undefined;
        // Intern past a block boundary so block creation,
        // block list growth, map growth, and heap strings
        // all take turns failing.
        for (0..80) |i| {
            const name = try std.fmt.bufPrint(&buf, "col_{d}", .{i});
            _ = interner.intern(name) catch {};
        }
        for (names) |name| {
            _ = interner.intern(name) catch {};
        }
        interner.deinit();
        if (!failing.has_induced_failure) break;
    }
}
