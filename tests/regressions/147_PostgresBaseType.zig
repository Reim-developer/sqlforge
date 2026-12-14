//! Regression 147: PostgreSQL CREATE TYPE
//! base-type definitions did not parse, and a
//! shell type could not be completed.
//!
//! Bug: the base-type form (INPUT and OUTPUT
//! functions with the physical option list)
//! rejected as trailing input, a shell type
//! rejected in every function signature, and a
//! second CREATE TYPE of a shell name rejected
//! as a duplicate.
//! Failing behavior: the full option list parses
//! and round-trips in canonical order in
//! PostgreSQL mode and rejects in SQLite mode; a
//! repeated recognized option, a non-Boolean
//! Boolean option, and a non-integer
//! INTERNALLENGTH reject at parse stage, while
//! an unrecognized generic option is ignored as
//! PostgreSQL ignores it. In schema checking, a
//! shell type is completed by its I/O functions
//! and the base-type form and is then usable as
//! a column type; the same form without the
//! shell, with a missing or unknown I/O
//! function, with TYPMOD_OUT but no TYPMOD_IN,
//! with ELEMENT but no SUBSCRIPT, and with an
//! invalid physical property combination
//! rejects.
//! Fix: the boxed base-type option payload
//! parses through the generic option grammar,
//! prints in canonical order, and is validated
//! against the shell type, the exact function
//! signatures, and the physical properties.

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

fn printedOf(sql: []const u8) ![]const u8 {
    var parsed = try sqlforge.parse(testing.allocator, sql, .postgres);
    defer parsed.deinit();
    return parsed.printStatementsAlloc(testing.allocator);
}

test "147: base-type definitions parse and round-trip" {
    // The documented complex-number shape.
    try roundTrips(
        "CREATE TYPE complex (internallength = 16, input = complex_in, " ++
            "output = complex_out, alignment = double);",
    );
    // Every recognized option, written out of
    // canonical order.
    try roundTrips(
        "CREATE TYPE bt (COLLATABLE = true, DELIMITER = ';', ELEMENT = int4, " ++
            "DEFAULT = '42', PREFERRED = true, CATEGORY = 'N', STORAGE = plain, " ++
            "ALIGNMENT = int4, PASSEDBYVALUE, INTERNALLENGTH = 4, " ++
            "SUBSCRIPT = raw_array_subscript_handler, ANALYZE = array_typanalyze, " ++
            "TYPMOD_OUT = varchartypmodout, TYPMOD_IN = varchartypmodin, " ++
            "SEND = bt_send, RECEIVE = bt_recv, OUTPUT = bt_out, INPUT = bt_in);",
    );
    try roundTrips("CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, LIKE = int4);");
    try roundTrips(
        "CREATE TYPE bt (INPUT = 'bt_in', OUTPUT = bt_out(bt), " ++
            "INTERNALLENGTH = VARIABLE, PASSEDBYVALUE = false);",
    );
    // An unrecognized generic option is ignored
    // semantically, including a repeated one, and
    // retained in the printed form so the option
    // list round-trips (regression 189).
    const printed = try printedOf(
        "CREATE TYPE bt (BOGUS = 1, INPUT = bt_in, BOGUS = 'x', OUTPUT = bt_out);",
    );
    defer testing.allocator.free(printed);
    try testing.expectEqualStrings(
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, " ++
            "BOGUS = 1, BOGUS = 'x');\n",
        printed,
    );
    // Canonical order regardless of written order.
    const reordered = try printedOf(
        "CREATE TYPE bt (OUTPUT = bt_out, INTERNALLENGTH = 4, INPUT = bt_in);",
    );
    defer testing.allocator.free(reordered);
    try testing.expectEqualStrings(
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, INTERNALLENGTH = 4);\n",
        reordered,
    );
    try testing.expectError(error.ParseError, sqlforge.parse(
        testing.allocator,
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out);",
        .sqlite,
    ));
    // Parse-stage rejections, as PostgreSQL
    // rejects them with a syntax-class error.
    const rejected = [_][]const u8{
        "CREATE TYPE bt (INPUT = bt_in, input = bt_in, OUTPUT = bt_out);",
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, PASSEDBYVALUE, PASSEDBYVALUE);",
        "CREATE TYPE bt ();",
        "CREATE TYPE bt (INPUT, OUTPUT = bt_out);",
        "CREATE TYPE bt (INPUT = 42, OUTPUT = bt_out);",
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, PREFERRED = yes);",
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, INTERNALLENGTH = '4');",
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, INTERNALLENGTH = 4.0);",
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, INTERNALLENGTH = 2147483648);",
    };
    for (rejected) |sql| {
        try testing.expectError(error.ParseError, sqlforge.parse(
            testing.allocator,
            sql,
            .postgres,
        ));
    }
}

const io_ddl =
    \\CREATE TYPE bt;
    \\CREATE FUNCTION bt_in(cstring) RETURNS bt
    \\    LANGUAGE internal AS 'int4in' IMMUTABLE STRICT;
    \\CREATE FUNCTION bt_out(bt) RETURNS cstring
    \\    LANGUAGE internal AS 'int4out' IMMUTABLE STRICT;
;

fn checkStatus(ddl: []const u8, sql: []const u8) !schema.Status {
    var s = try schema.fromDdl(testing.allocator, ddl, schema.postgres);
    defer s.deinit();
    var report = try schema.check(testing.allocator, &s, sql, .{});
    defer report.deinit();
    return report.status;
}

test "147: shell completion and base-type checking" {
    const ddl = io_ddl ++
        \\CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out,
        \\    INTERNALLENGTH = 4, PASSEDBYVALUE,
        \\    ALIGNMENT = int4, STORAGE = plain);
        \\CREATE TABLE t (v bt, vs bt[]);
    ;
    try testing.expectEqual(schema.Status.ok, try checkStatus(ddl, "SELECT v FROM t"));
    try testing.expectEqual(schema.Status.ok, try checkStatus(ddl, "SELECT '42'::bt"));
    // No shell type: the base-type form rejects.
    try testing.expectEqual(schema.Status.failed, try checkStatus(
        "",
        "CREATE TYPE bt (INPUT = int4in, OUTPUT = int4out)",
    ));
    // A completed type cannot be defined again.
    try testing.expectEqual(schema.Status.failed, try checkStatus(
        ddl,
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out)",
    ));
    // Missing and unknown I/O functions reject.
    try testing.expectEqual(schema.Status.failed, try checkStatus(
        io_ddl,
        "CREATE TYPE bt (OUTPUT = bt_out)",
    ));
    try testing.expectEqual(schema.Status.failed, try checkStatus(
        io_ddl,
        "CREATE TYPE bt (INPUT = nope_in, OUTPUT = bt_out)",
    ));
    try testing.expectEqual(schema.Status.failed, try checkStatus(
        io_ddl,
        "CREATE TYPE bt (INPUT = int4in, OUTPUT = bt_out)",
    ));
    // TYPMOD_OUT without TYPMOD_IN rejects before
    // the named function is looked up.
    try testing.expectEqual(schema.Status.failed, try checkStatus(
        io_ddl,
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, TYPMOD_OUT = nope)",
    ));
    // ELEMENT requires a subscripting function,
    // and the array handler is not admitted for a
    // user-defined type.
    try testing.expectEqual(schema.Status.failed, try checkStatus(
        io_ddl,
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, ELEMENT = int4)",
    ));
    try testing.expectEqual(schema.Status.failed, try checkStatus(
        io_ddl,
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, " ++
            "SUBSCRIPT = array_subscript_handler, ELEMENT = int4)",
    ));
    try testing.expect(try checkStatus(
        io_ddl,
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, " ++
            "SUBSCRIPT = raw_array_subscript_handler, ELEMENT = int4)",
    ) != .failed);
    // Physical property combinations.
    try testing.expectEqual(schema.Status.failed, try checkStatus(
        io_ddl,
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, INTERNALLENGTH = 0)",
    ));
    try testing.expectEqual(schema.Status.failed, try checkStatus(
        io_ddl,
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, " ++
            "INTERNALLENGTH = 8, PASSEDBYVALUE)",
    ));
    try testing.expectEqual(schema.Status.failed, try checkStatus(
        io_ddl,
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, LIKE = int4, ALIGNMENT = char)",
    ));
    try testing.expectEqual(schema.Status.failed, try checkStatus(
        io_ddl,
        "CREATE TYPE bt (INPUT = bt_in, OUTPUT = bt_out, ALIGNMENT = bogus)",
    ));
    // A shell type completes as an enum too, and
    // a SQL function cannot take a shell type.
    try testing.expectEqual(schema.Status.ok, try checkStatus(
        "CREATE TYPE mood; CREATE TYPE mood AS ENUM ('a'); CREATE TABLE t (v mood);",
        "SELECT v FROM t",
    ));
    try testing.expectEqual(schema.Status.failed, try checkStatus(
        "CREATE TYPE sh;",
        "CREATE FUNCTION f(sh) RETURNS int LANGUAGE sql AS 'SELECT 1'",
    ));
}
