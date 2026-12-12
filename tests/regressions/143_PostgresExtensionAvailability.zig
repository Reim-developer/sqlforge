//! Regression 143: CREATE EXTENSION availability
//! was hardcoded from one server installation.
//!
//! Bug: the checker rejected every extension
//! outside a hardcoded availability list
//! (`plpgsql`, `vector`), so `CREATE EXTENSION
//! pgcrypto` rejected where PostgreSQL with the
//! contrib modules accepts it, and `CREATE
//! EXTENSION vector` accepted where the server
//! has no pgvector installed. Availability is a
//! property of the server installation, not of
//! the language.
//! Failing behavior: creating an extension the
//! modeled schema does not yet hold is accepted
//! with availability reported unchecked; the
//! decidable verdicts (duplicate creation, a
//! nonexistent target schema, dropping an unknown
//! or dependent extension, IF EXISTS and
//! IF NOT EXISTS) keep PostgreSQL's verdicts.
//! Fix: the availability list is removed;
//! availability and control-file schema placement
//! are inventoried as unchecked constructs.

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

test "143: extension availability is unchecked, not hardcoded" {
    // Accepted with an unchecked note, whichever
    // extensions the server happens to install.
    var s = try schema.fromDdl(testing.allocator, "", schema.postgres);
    defer s.deinit();
    var report = try schema.check(
        testing.allocator,
        &s,
        "CREATE EXTENSION pgcrypto",
        .{},
    );
    defer report.deinit();
    try testing.expectEqual(.ok_with_unchecked, report.status);
    var noted = false;
    for (report.unchecked) |u| {
        if (std.mem.eql(u8, u.construct, "extension availability")) {
            noted = true;
        }
    }
    try testing.expect(noted);
    // Derivation registers the extension, so the
    // duplicate verdict stays decidable.
    try testing.expectEqual(.failed, try status(
        "CREATE EXTENSION pgcrypto;",
        "CREATE EXTENSION pgcrypto",
    ));
    try testing.expectEqual(.ok_with_unchecked, try status(
        "CREATE EXTENSION pgcrypto;",
        "CREATE EXTENSION IF NOT EXISTS pgcrypto",
    ));
    try testing.expectEqual(.failed, try status(
        "CREATE EXTENSION pgcrypto;",
        "DROP EXTENSION nosuch",
    ));
    try testing.expectEqual(.ok, try status(
        "CREATE EXTENSION pgcrypto;",
        "DROP EXTENSION IF EXISTS nosuch",
    ));
}

test "143: extension schema target verdicts" {
    // A nonexistent target schema rejects whether
    // or not the extension is available.
    try testing.expectEqual(.failed, try status(
        "DROP EXTENSION plpgsql;",
        "CREATE EXTENSION plpgsql WITH SCHEMA nosuch",
    ));
    // Catalog schemas exist as targets.
    try testing.expectEqual(.ok_with_unchecked, try status(
        "DROP EXTENSION plpgsql;",
        "CREATE EXTENSION plpgsql WITH SCHEMA pg_catalog",
    ));
    // An installed extension with IF NOT EXISTS
    // skips before the schema is looked up.
    try testing.expectEqual(.ok_with_unchecked, try status(
        "",
        "CREATE EXTENSION IF NOT EXISTS plpgsql WITH SCHEMA nosuch",
    ));
    try testing.expectEqual(.failed, try status(
        "",
        "CREATE EXTENSION plpgsql WITH SCHEMA nosuch",
    ));
}
