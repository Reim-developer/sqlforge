// Regression 091: the checker resolution log grew
// with the wrong allocator (found by the utils
// agreement tests).
//
// Bug: `recordResolution` appended to the caller's
// log with the checker's arena allocator. A log that
// spilled past its inline capacity therefore held
// arena-owned storage; freeing it with the caller's
// allocator was an invalid free, and the storage
// dangled after the report arena was released.
//
// Fix: the log grows with an explicit log allocator
// threaded from `checkStatementWithResolutions` (the
// caller's allocator), so the caller owns the log
// storage end to end.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

test "regression 091: resolution log ownership" {
    const alloc = testing.allocator;
    var s = try sqlforge.schema.fromDdl(alloc,
        \\CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT, age INTEGER);
    , sqlforge.schema.sqlite);
    defer s.deinit();

    // Far more than eight resolutions: the log spills
    // to heap storage, which the caller then frees.
    const sql = "SELECT id, name, age, id, name, age, id, name, age, id, name, age FROM people";
    var parsed = try sqlforge.parse(alloc, sql, .sqlite);
    defer parsed.deinit();

    var log: sqlforge.mem.SmallVector(sqlforge.schema.Resolution, 8) = .{};
    defer log.deinit(alloc);
    var report = try sqlforge.schema.checkStatementWithResolutions(
        alloc,
        &s,
        &parsed.interner,
        sql,
        &parsed.statements[0],
        .{},
        &log,
    );
    errdefer report.deinit();
    try testing.expect(log.len > 8);
    // The log stays readable after the report arena is
    // released: its storage is the caller's.
    report.deinit();
    var resolved: usize = 0;
    for (log.constItems()) |record| {
        if (record.state == .resolved) resolved += 1;
    }
    try testing.expect(resolved > 8);
}
