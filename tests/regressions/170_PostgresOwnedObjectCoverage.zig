//! Regression 170: PostgreSQL owned-object
//! coverage for catalog object kinds.
//!
//! Bug: DROP ROLE, DROP OWNED, and REASSIGN
//! OWNED did not account for collations,
//! conversions, languages, and statistics, and
//! COMMENT ON ACCESS METHOD rejected unknown
//! names only by accident of an unchecked
//! path.
//! Failing behavior: PostgreSQL 19.0 blocks
//! DROP ROLE while the role owns a collation,
//! conversion, language, or statistics object,
//! drops those objects under DROP OWNED, and
//! rejects COMMENT ON an unknown access
//! method.
//! Fix: the owned-object sweeps cover the
//! catalog registries, and COMMENT ON
//! validates the modeled kinds.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

fn status(ddl: []const u8, sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

test "170: owned catalog objects block DROP ROLE" {
    try testing.expectEqual(.failed, try status(
        "CREATE ROLE owner1; CREATE COLLATION c1 (locale = 'C'); ALTER COLLATION c1 OWNER TO owner1;",
        "DROP ROLE owner1",
    ));
    try testing.expectEqual(.ok, try status(
        "CREATE ROLE owner1; CREATE COLLATION c1 (locale = 'C'); ALTER COLLATION c1 OWNER TO owner1;",
        "DROP OWNED BY owner1",
    ));
    try testing.expectEqual(.failed, try status(
        "CREATE ROLE owner1; CREATE TABLE st (a int, b int); CREATE STATISTICS stat1 ON a, b FROM st; ALTER STATISTICS stat1 OWNER TO owner1;",
        "DROP ROLE owner1",
    ));
    try testing.expectEqual(.failed, try status(
        "",
        "COMMENT ON ACCESS METHOD nosucham IS 'x'",
    ));
    try testing.expectEqual(.ok, try status(
        "CREATE ACCESS METHOD am1 TYPE INDEX HANDLER bthandler;",
        "COMMENT ON ACCESS METHOD am1 IS 'x'",
    ));
}
