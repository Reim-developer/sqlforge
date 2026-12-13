//! Regression 171: PostgreSQL text search and
//! transform object kinds rejected.
//!
//! Bug: CREATE, ALTER, and DROP TEXT SEARCH
//! CONFIGURATION, DICTIONARY, PARSER, and
//! TEMPLATE, and CREATE and DROP TRANSFORM,
//! rejected in PostgreSQL mode.
//! Failing behavior: PostgreSQL 19.0 accepts
//! each form, registers the objects, resolves
//! configuration names in to_tsvector, and
//! rejects unknown parsers, templates,
//! dictionaries, token types, handler
//! functions, types, and languages, duplicate
//! registrations, and plain drops of objects
//! with dependents.
//! Fix: each form parses, prints, round-trips,
//! registers in derivation, and checks with
//! the decidable verdicts; dictionary option
//! files and handler behavior are reported
//! unchecked.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const testing = std.testing;

fn roundTrips(sql: []const u8) !void {
    var parsed = try sqlforge.parse(testing.allocator, sql, .postgres);
    defer parsed.deinit();
    const printed = try parsed.printStatementsAlloc(testing.allocator);
    defer testing.allocator.free(printed);
    var reparsed = try sqlforge.parse(testing.allocator, printed, .postgres);
    defer reparsed.deinit();
    try testing.expectEqual(parsed.statements.len, reparsed.statements.len);
    for (parsed.statements, reparsed.statements) |*a, *b| {
        try testing.expect(parsed.eqlStatement(a, &reparsed, b));
    }
}

fn rejectsPostgres(sql: []const u8) !void {
    try testing.expectError(
        error.ParseError,
        sqlforge.parse(testing.allocator, sql, .postgres),
    );
}

fn status(ddl: []const u8, sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

test "171: text search and transform forms round-trip" {
    try roundTrips("CREATE TEXT SEARCH CONFIGURATION c1 (PARSER = pg_catalog.default)");
    try roundTrips("CREATE TEXT SEARCH CONFIGURATION c2 (COPY = english)");
    try roundTrips("CREATE TEXT SEARCH DICTIONARY d1 (TEMPLATE = snowball, LANGUAGE = 'english')");
    try roundTrips("CREATE TEXT SEARCH PARSER p1 (START = prsd_start, GETTOKEN = prsd_nexttoken, END = prsd_end, LEXTYPES = prsd_lextype, HEADLINE = prsd_headline)");
    try roundTrips("CREATE TEXT SEARCH TEMPLATE t1 (INIT = dsimple_init, LEXIZE = dsimple_lexize)");
    try roundTrips("ALTER TEXT SEARCH CONFIGURATION c1 ADD MAPPING FOR asciiword, word WITH d1, simple");
    try roundTrips("ALTER TEXT SEARCH CONFIGURATION c1 ALTER MAPPING REPLACE d1 WITH simple");
    try roundTrips("ALTER TEXT SEARCH CONFIGURATION c1 DROP MAPPING IF EXISTS FOR asciiword");
    try roundTrips("ALTER TEXT SEARCH DICTIONARY d1 (STOPWORDS = 'french')");
    try roundTrips("ALTER TEXT SEARCH PARSER p1 RENAME TO p2");
    try roundTrips("DROP TEXT SEARCH CONFIGURATION IF EXISTS c1, c2 CASCADE");
    try roundTrips("CREATE TRANSFORM FOR int LANGUAGE plpgsql (FROM SQL WITH FUNCTION int4send(int), TO SQL WITH FUNCTION int4recv(internal))");
    try roundTrips("DROP TRANSFORM IF EXISTS FOR int LANGUAGE plpgsql CASCADE");
    try rejectsPostgres("ALTER TEXT SEARCH PARSER p1 OWNER TO app_user");
    try rejectsPostgres("CREATE TEXT SEARCH CONFIGURATION c1 ()");
}

test "171: text search checker verdicts" {
    const ddl = "CREATE TEXT SEARCH CONFIGURATION c1 (PARSER = default); CREATE TEXT SEARCH DICTIONARY d1 (TEMPLATE = simple);";
    try testing.expectEqual(.ok, try status(ddl, "SELECT to_tsvector('c1', 'hello')"));
    try testing.expectEqual(.failed, try status(ddl, "SELECT to_tsvector('nosuchcfg', 'hello')"));
    try testing.expectEqual(.ok, try status(ddl, "ALTER TEXT SEARCH CONFIGURATION c1 ADD MAPPING FOR asciiword WITH d1"));
    try testing.expectEqual(.failed, try status(ddl, "ALTER TEXT SEARCH CONFIGURATION c1 ADD MAPPING FOR bogustoken WITH d1"));
    try testing.expectEqual(.failed, try status(ddl, "CREATE TEXT SEARCH CONFIGURATION c1 (PARSER = default)"));
    try testing.expectEqual(.failed, try status("", "CREATE TEXT SEARCH DICTIONARY d1 (TEMPLATE = snowball)"));
    try testing.expectEqual(.failed, try status("", "DROP TEXT SEARCH PARSER pg_catalog.default"));
    try testing.expectEqual(.failed, try status(
        ddl ++ " ALTER TEXT SEARCH CONFIGURATION c1 ADD MAPPING FOR asciiword WITH d1;",
        "DROP TEXT SEARCH DICTIONARY d1",
    ));
    try testing.expectEqual(.ok, try status(
        ddl ++ " ALTER TEXT SEARCH CONFIGURATION c1 ADD MAPPING FOR asciiword WITH d1;",
        "DROP TEXT SEARCH DICTIONARY d1 CASCADE",
    ));
}

test "171: transform checker verdicts" {
    try testing.expectEqual(.ok_with_unchecked, try status("", "CREATE TRANSFORM FOR int LANGUAGE plpgsql (TO SQL WITH FUNCTION int4recv(internal))"));
    try testing.expectEqual(.failed, try status("", "CREATE TRANSFORM FOR int LANGUAGE plpgsql (FROM SQL WITH FUNCTION int4recv(internal))"));
    try testing.expectEqual(.failed, try status("", "CREATE TRANSFORM FOR nosuchtype LANGUAGE plpgsql (TO SQL WITH FUNCTION int4recv(internal))"));
    try testing.expectEqual(.ok, try status("", "DROP TRANSFORM IF EXISTS FOR nosuchtype LANGUAGE nosuchlang"));
    try testing.expectEqual(.failed, try status("", "DROP TRANSFORM FOR int LANGUAGE plpgsql"));
}
