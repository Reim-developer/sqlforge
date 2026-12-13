//! Regression 203: the 100-argument bound rejected
//! PostgreSQL special forms.
//!
//! Bug: coalesce with 1000 arguments failed checking
//! with too many arguments. PostgreSQL caps plain
//! function calls at 100 arguments, but COALESCE,
//! GREATEST, LEAST, and ROW are special forms and
//! take more; a qualified pg_catalog.coalesce is a
//! plain call and caps. Fix: the checker exempts
//! the unqualified special forms from the bound.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

fn statusOf(sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(
        testing.allocator,
        "CREATE TABLE t (a int);",
        schema.postgres,
    );
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

fn call(name: []const u8, count: usize) ![]u8 {
    var buf: std.ArrayList(u8) = .empty;
    errdefer buf.deinit(testing.allocator);
    try buf.appendSlice(testing.allocator, "SELECT ");
    try buf.appendSlice(testing.allocator, name);
    try buf.appendSlice(testing.allocator, "(");
    for (0..count) |i| {
        if (i > 0) try buf.appendSlice(testing.allocator, ", ");
        try buf.appendSlice(testing.allocator, "1");
    }
    try buf.appendSlice(testing.allocator, ")");
    return buf.toOwnedSlice(testing.allocator);
}

test "203: special forms take more than 100 arguments" {
    for ([_][]const u8{ "coalesce", "greatest", "least", "row" }) |name| {
        const sql = try call(name, 1000);
        defer testing.allocator.free(sql);
        try testing.expectEqual(schema.Status.ok, try statusOf(sql));
    }
    const plain = try call("abs", 101);
    defer testing.allocator.free(plain);
    try testing.expectEqual(schema.Status.failed, try statusOf(plain));
    const qualified = try call("pg_catalog.coalesce", 101);
    defer testing.allocator.free(qualified);
    try testing.expectEqual(schema.Status.failed, try statusOf(qualified));
}
