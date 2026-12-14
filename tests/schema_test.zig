//! Schema layer tests: derivation, runtime checking,
//! comptime checking, and runtime/comptime parity.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

const alloc = std.testing.allocator;

const people_ddl =
    \\CREATE TABLE people (
    \\  id INTEGER PRIMARY KEY,
    \\  name TEXT NOT NULL,
    \\  age INTEGER,
    \\  salary REAL,
    \\  active BOOLEAN NOT NULL DEFAULT 1,
    \\  created DATETIME,
    \\  data BLOB
    \\);
    \\CREATE TABLE posts (
    \\  id INTEGER PRIMARY KEY,
    \\  author_id INTEGER NOT NULL REFERENCES people(id),
    \\  title TEXT NOT NULL,
    \\  body TEXT,
    \\  likes INTEGER NOT NULL DEFAULT 0
    \\);
;

const people_ddl_pg =
    \\CREATE TABLE people (
    \\  id INTEGER PRIMARY KEY,
    \\  name TEXT NOT NULL,
    \\  age INTEGER,
    \\  salary REAL,
    \\  active BOOLEAN NOT NULL DEFAULT true,
    \\  created TIMESTAMP,
    \\  data BYTEA
    \\);
    \\CREATE TABLE posts (
    \\  id INTEGER PRIMARY KEY,
    \\  author_id INTEGER NOT NULL REFERENCES people(id),
    \\  title TEXT NOT NULL,
    \\  body TEXT,
    \\  likes INTEGER NOT NULL DEFAULT 0
    \\);
;

fn derive(dialect: schema.Dialect) !schema.Schema {
    return schema.fromDdl(alloc, people_ddl, dialect);
}

fn checkOk(s: *const schema.Schema, sql: []const u8) !schema.Report {
    var report = try schema.check(alloc, s, sql, .{});
    errdefer report.deinit();
    if (report.status == .failed) {
        std.debug.print("expected ok for: {s}\n", .{sql});
        for (report.diagnostics) |d| {
            std.debug.print("  {s}: {s}\n", .{ @tagName(d.kind), d.message });
        }
        return error.TestUnexpectedResult;
    }
    return report;
}

fn checkFails(s: *const schema.Schema, sql: []const u8, kind: schema.DiagnosticKind) !void {
    var report = try schema.check(alloc, s, sql, .{});
    defer report.deinit();
    try std.testing.expectEqual(schema.Status.failed, report.status);
    for (report.diagnostics) |d| {
        if (d.kind == kind) return;
    }
    std.debug.print("expected {s} for: {s}\n", .{ @tagName(kind), sql });
    for (report.diagnostics) |d| {
        std.debug.print("  got {s}: {s}\n", .{ @tagName(d.kind), d.message });
    }
    return error.TestUnexpectedResult;
}

fn expectCols(report: *const schema.Report, names: []const []const u8) !void {
    try std.testing.expectEqual(names.len, report.result_columns.len);
    for (names, report.result_columns) |name, col| {
        try std.testing.expectEqualStrings(name, col.name);
    }
}

// ---------------------------------------------------------------------
// Derivation
// ---------------------------------------------------------------------

test "fromDdl derives tables with classes and keys" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    const people = s.table("people").?;
    try std.testing.expectEqual(@as(usize, 7), people.columns.len);
    try std.testing.expectEqual(schema.TypeClass.integer, people.column("id").?.class);
    try std.testing.expect(!people.column("id").?.nullable); // INTEGER PRIMARY KEY
    try std.testing.expect(!people.column("name").?.nullable);
    try std.testing.expect(people.column("age").?.nullable);
    try std.testing.expectEqual(schema.TypeClass.real, people.column("salary").?.class);
    try std.testing.expectEqual(schema.TypeClass.boolean, people.column("active").?.class);
    try std.testing.expect(people.column("active").?.has_default);
    try std.testing.expectEqual(schema.TypeClass.datetime, people.column("created").?.class);
    try std.testing.expectEqual(schema.TypeClass.blob, people.column("data").?.class);
    try std.testing.expect(people.hasIntegerPrimaryKey());
    try std.testing.expect(s.table("posts") != null);
}

test "sqlite legacy primary key columns stay nullable" {
    var s = try schema.fromDdl(alloc,
        \\CREATE TABLE t (a TEXT, b INTEGER, PRIMARY KEY (a, b));
    , schema.sqlite);
    defer s.deinit();
    const t = s.table("t").?;
    // SQLite quirk: composite PK columns of a rowid table
    // are nullable unless declared NOT NULL.
    try std.testing.expect(t.column("a").?.nullable);
    try std.testing.expect(t.column("b").?.nullable);
}

test "compound arm clauses are misplaced" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    try checkFails(&s, "SELECT name FROM people ORDER BY name UNION SELECT name FROM people", .misplaced_clause);
    try checkFails(&s, "SELECT name FROM people LIMIT 1 UNION SELECT name FROM people", .misplaced_clause);
    var ok = try checkOk(&s, "SELECT name FROM people UNION SELECT name FROM people ORDER BY name LIMIT 1");
    defer ok.deinit();
}

test "postgres schema dialect derives and checks" {
    var s = try schema.fromDdl(alloc, people_ddl_pg, schema.postgres);
    defer s.deinit();
    const people = s.table("people").?;
    try std.testing.expectEqual(schema.TypeClass.boolean, people.column("active").?.class);
    try std.testing.expectEqual(schema.TypeClass.datetime, people.column("created").?.class);
    try std.testing.expectEqual(schema.TypeClass.blob, people.column("data").?.class);
    var ok = try checkOk(&s, "SELECT id, name FROM people WHERE active AND age > 18");
    defer ok.deinit();
    try expectCols(&ok, &.{ "id", "name" });
    // PostgreSQL prepare typing: text does not compare
    // with integer, and unknown functions reject.
    try checkFails(&s, "SELECT id FROM people WHERE name = 1", .type_mismatch);
    try checkFails(&s, "SELECT nosuchfn(name) FROM people", .unknown_function);
    try checkFails(&s, "INSERT INTO people (id, name) VALUES ('abc', 'x')", .invalid_literal);
    // NOT NULL omission is a runtime matter, not prepare.
    var omitted = try checkOk(&s, "INSERT INTO people (age) VALUES (36)");
    defer omitted.deinit();
}

const PgS = schema.comptimeSchemaWith(people_ddl_pg, .{ .dialect = schema.postgres });

test "postgres comptime schema derives and checks" {
    const Q = PgS.check("SELECT id, name FROM people WHERE active");
    try std.testing.expectEqual(@as(usize, 2), Q.result_columns.len);
    try std.testing.expectEqual(schema.TypeClass.integer, Q.result_columns[0].class);
    const outcome = PgS.tryCheck("SELECT name = 1 FROM people");
    try std.testing.expect(outcome.diagnostics.len > 0);
    try std.testing.expectEqual(schema.DiagnosticKind.type_mismatch, outcome.diagnostics[0].kind);
}

test "derivation rejects duplicate columns and tables" {
    var report: schema.Report = undefined;
    try std.testing.expectError(error.DeriveFailed, schema.fromDdlWithDiagnostic(alloc,
        \\CREATE TABLE t (a INTEGER, a TEXT);
    , schema.sqlite, &report));
    defer report.deinit();
    try std.testing.expectEqual(schema.DiagnosticKind.duplicate_column, report.diagnostics[0].kind);

    var report2: schema.Report = undefined;
    try std.testing.expectError(error.DeriveFailed, schema.fromDdlWithDiagnostic(alloc,
        \\CREATE TABLE t (a INTEGER);
        \\CREATE TABLE t (b INTEGER);
    , schema.sqlite, &report2));
    defer report2.deinit();
    try std.testing.expectEqual(schema.DiagnosticKind.duplicate_table, report2.diagnostics[0].kind);
}

test "derivation applies alter and drop in order" {
    var s = try schema.fromDdl(alloc,
        \\CREATE TABLE t (a INTEGER);
        \\ALTER TABLE t ADD COLUMN b TEXT NOT NULL DEFAULT 'x';
        \\ALTER TABLE t RENAME COLUMN b TO c;
        \\ALTER TABLE t RENAME TO t2;
        \\CREATE TABLE u (x INTEGER);
        \\DROP TABLE u;
    , schema.sqlite);
    defer s.deinit();
    try std.testing.expect(s.table("t") == null);
    try std.testing.expect(s.table("u") == null);
    const t2 = s.table("t2").?;
    try std.testing.expect(t2.column("c") != null);
    try std.testing.expect(!t2.column("c").?.nullable);
}

test "derivation builds views and CTAS tables" {
    var s = try schema.fromDdl(alloc,
        \\CREATE TABLE t (a INTEGER, b TEXT);
        \\CREATE VIEW v AS SELECT a, b AS label FROM t;
        \\CREATE TABLE t2 AS SELECT a FROM t;
    , schema.sqlite);
    defer s.deinit();
    const v = s.table("v").?;
    try std.testing.expect(v.is_view);
    try std.testing.expectEqualStrings("label", v.columns[1].name);
    try std.testing.expectEqual(schema.TypeClass.integer, s.table("t2").?.columns[0].class);
}

test "derivation validates check defaults and generated columns" {
    var report: schema.Report = undefined;
    try std.testing.expectError(error.DeriveFailed, schema.fromDdlWithDiagnostic(alloc,
        \\CREATE TABLE t (a INTEGER CHECK (missing > 0));
    , schema.sqlite, &report));
    defer report.deinit();
    try std.testing.expectEqual(schema.DiagnosticKind.unknown_column, report.diagnostics[0].kind);

    // A parenthesized column reference is not a constant
    // default. (A bare word default parses as a string
    // literal in SQLite and is constant.)
    var report2: schema.Report = undefined;
    try std.testing.expectError(error.DeriveFailed, schema.fromDdlWithDiagnostic(alloc,
        \\CREATE TABLE t (a INTEGER DEFAULT (b));
    , schema.sqlite, &report2));
    defer report2.deinit();
    try std.testing.expectEqual(schema.DiagnosticKind.constraint_violation, report2.diagnostics[0].kind);

    var s = try schema.fromDdl(alloc,
        \\CREATE TABLE t (a INTEGER, b INTEGER GENERATED ALWAYS AS (a + 1) STORED);
    , schema.sqlite);
    defer s.deinit();
    try std.testing.expect(s.table("t").?.column("b").?.generated);
    try std.testing.expectEqual(schema.TypeClass.integer, s.table("t").?.column("b").?.class);
}

test "programmatic builder" {
    var builder = schema.Builder.init(alloc, schema.sqlite);
    defer builder.deinit();
    try builder.addTable("t", &.{
        .{ .name = "id", .declared = "integer", .nullable = false, .primary_key = true },
        .{ .name = "v", .declared = "text" },
    });
    var s = try builder.build();
    defer s.deinit();
    var report = try checkOk(&s, "SELECT v FROM t WHERE id = 1");
    defer report.deinit();
    try expectCols(&report, &.{"v"});
}

// ---------------------------------------------------------------------
// Runtime checking: positive cases
// ---------------------------------------------------------------------

test "select with star expansion and result metadata" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    var report = try checkOk(&s, "SELECT * FROM people");
    defer report.deinit();
    try expectCols(&report, &.{ "id", "name", "age", "salary", "active", "created", "data" });
    try std.testing.expectEqual(schema.TypeClass.integer, report.result_columns[0].class);
    try std.testing.expect(!report.result_columns[0].nullable);
    try std.testing.expect(report.result_columns[2].nullable);
}

test "join with qualified names and outer-join nullability" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    var report = try checkOk(&s,
        \\SELECT p.name, po.title FROM people p
        \\LEFT JOIN posts po ON po.author_id = p.id
    );
    defer report.deinit();
    try expectCols(&report, &.{ "name", "title" });
    try std.testing.expect(!report.result_columns[0].nullable);
    try std.testing.expect(report.result_columns[1].nullable); // nullable side
}

test "using join merges columns" {
    var s = try schema.fromDdl(alloc,
        \\CREATE TABLE a (id INTEGER, x TEXT);
        \\CREATE TABLE b (id INTEGER, y TEXT);
    , schema.sqlite);
    defer s.deinit();
    var report = try checkOk(&s, "SELECT * FROM a JOIN b USING (id)");
    defer report.deinit();
    try expectCols(&report, &.{ "id", "x", "y" });
    var report2 = try checkOk(&s, "SELECT id FROM a JOIN b USING (id)");
    defer report2.deinit();
    try expectCols(&report2, &.{"id"});
}

test "cte shadowing and scoped subqueries" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    var report = try checkOk(&s,
        \\WITH adults AS (SELECT id, name FROM people WHERE age >= 18)
        \\SELECT name FROM adults WHERE id IN (SELECT author_id FROM posts)
    );
    defer report.deinit();
    try expectCols(&report, &.{"name"});

    var report2 = try checkOk(&s,
        \\SELECT name FROM people p
        \\WHERE EXISTS (SELECT 1 FROM posts WHERE author_id = p.id)
    );
    defer report2.deinit();

    var report3 = try checkOk(&s,
        \\WITH RECURSIVE cnt(x) AS (SELECT 1 UNION ALL SELECT x + 1 FROM cnt WHERE x < 5)
        \\SELECT x FROM cnt
    );
    defer report3.deinit();
    try expectCols(&report3, &.{"x"});
}

test "grouping aggregates and window functions" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    var report = try checkOk(&s,
        \\SELECT author_id, count(*) AS n, sum(likes) AS total
        \\FROM posts GROUP BY author_id HAVING count(*) > 1 ORDER BY n
    );
    defer report.deinit();
    try expectCols(&report, &.{ "author_id", "n", "total" });
    try std.testing.expect(!report.result_columns[1].nullable); // count
    try std.testing.expect(report.result_columns[2].nullable); // sum

    var report2 = try checkOk(&s,
        \\SELECT name, row_number() OVER (ORDER BY salary DESC) AS rn FROM people
    );
    defer report2.deinit();
    try std.testing.expectEqual(schema.TypeClass.integer, report2.result_columns[1].class);
}

test "set operations and values" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    var report = try checkOk(&s, "SELECT name FROM people UNION SELECT title FROM posts ORDER BY 1");
    defer report.deinit();
    try expectCols(&report, &.{"name"});

    var report2 = try checkOk(&s, "VALUES (1, 'a'), (2, 'b')");
    defer report2.deinit();
    try expectCols(&report2, &.{ "column1", "column2" });
    try std.testing.expectEqual(schema.TypeClass.integer, report2.result_columns[0].class);
}

test "insert update delete with returning" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    var r1 = try checkOk(&s, "INSERT INTO people (name, age) VALUES ('Ada', 36) RETURNING id");
    defer r1.deinit();
    try expectCols(&r1, &.{"id"});
    try std.testing.expectEqual(schema.StatementKind.insert, r1.statement_kind);

    var r2 = try checkOk(&s, "INSERT INTO posts (author_id, title) SELECT id, name FROM people");
    defer r2.deinit();

    var r3 = try checkOk(&s,
        \\INSERT INTO people (id, name) VALUES (1, 'Ada')
        \\ON CONFLICT (id) DO UPDATE SET name = excluded.name
    );
    defer r3.deinit();

    var r4 = try checkOk(&s, "UPDATE people SET age = age + 1 WHERE id = 1 RETURNING name, age");
    defer r4.deinit();
    try expectCols(&r4, &.{ "name", "age" });

    var r5 = try checkOk(&s, "DELETE FROM posts WHERE likes < 0 RETURNING id");
    defer r5.deinit();
    try expectCols(&r5, &.{"id"});
}

test "ddl statements check against the schema" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    var r1 = try checkOk(&s, "CREATE INDEX idx_posts_author ON posts (author_id)");
    defer r1.deinit();
    try std.testing.expectEqual(schema.Status.ok, r1.status); // index name modeled
    var r2 = try checkOk(&s, "CREATE VIEW v AS SELECT id, name FROM people");
    defer r2.deinit();
    try expectCols(&r2, &.{ "id", "name" });
    var r3 = try checkOk(&s, "ALTER TABLE people ADD COLUMN email TEXT");
    defer r3.deinit();
    var r4 = try checkOk(&s, "DROP TABLE IF EXISTS missing_table");
    defer r4.deinit();
}

// ---------------------------------------------------------------------
// Runtime checking: negative cases
// ---------------------------------------------------------------------

test "unknown table and column diagnostics" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    try checkFails(&s, "SELECT * FROM missing", .unknown_table);
    try checkFails(&s, "SELECT missing FROM people", .unknown_column);
    try checkFails(&s, "SELECT p.missing FROM people p", .unknown_column);
    try checkFails(&s, "SELECT q.name FROM people p", .unknown_column);
    try checkFails(&s, "SELECT * FROM main.missing", .unknown_table);
    try checkFails(&s, "SELECT * FROM other.people", .unknown_schema);
    try checkFails(&s, "INSERT INTO missing (a) VALUES (1)", .unknown_table);
    try checkFails(&s, "UPDATE people SET missing = 1", .unknown_column);
    try checkFails(&s, "DELETE FROM missing", .unknown_table);
}

test "ambiguous columns" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    try checkFails(&s, "SELECT id FROM people, posts", .ambiguous_column);
    var ok = try checkOk(&s, "SELECT people.id FROM people, posts");
    defer ok.deinit();
}

test "runtime typing is not statically rejected" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    // SQLite affinity converts at runtime; prepare
    // accepts every comparison and assignment below.
    const accepted = [_][]const u8{
        "SELECT * FROM people WHERE name = 42",
        "SELECT * FROM people WHERE data = 1",
        "SELECT * FROM people WHERE age = 'abc'",
        "SELECT * FROM people WHERE data + 1 > 0",
        "INSERT INTO people (name, age) VALUES ('x', 'abc')",
        "UPDATE people SET salary = data",
        "SELECT * FROM people WHERE age = '42'",
    };
    for (accepted) |sql| {
        var ok = try checkOk(&s, sql);
        defer ok.deinit();
    }
}

test "arity diagnostics" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    try checkFails(&s, "INSERT INTO people (name, age) VALUES ('x')", .arity_mismatch);
    try checkFails(&s, "INSERT INTO people (name) VALUES ('x', 1)", .arity_mismatch);
    // SQLite accepts a duplicated INSERT column (later wins).
    var dup_ok = try checkOk(&s, "INSERT INTO people (name, name) VALUES ('x', 'y')");
    defer dup_ok.deinit();
    // NOT NULL is enforced at execution, not prepare.
    var nn1 = try checkOk(&s, "INSERT INTO people (age) VALUES (3)");
    defer nn1.deinit();
    var nn2 = try checkOk(&s, "INSERT INTO people (name) VALUES (NULL)");
    defer nn2.deinit();
    var nn3 = try checkOk(&s, "UPDATE people SET name = NULL");
    defer nn3.deinit();
    try checkFails(&s, "SELECT name FROM people UNION SELECT id, title FROM posts", .arity_mismatch);
    try checkFails(&s, "SELECT * FROM people WHERE id IN (SELECT id, title FROM posts)", .arity_mismatch);
    try checkFails(&s, "SELECT name FROM people ORDER BY 7", .ordinal_out_of_range);
}

test "aggregate misuse diagnostics" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    try checkFails(&s, "SELECT * FROM people WHERE count(*) > 1", .aggregate_misuse);
    try checkFails(&s, "SELECT sum(count(*)) FROM people", .aggregate_misuse);
    try checkFails(&s, "SELECT row_number() FROM people", .aggregate_misuse);
    try checkFails(&s, "SELECT name FROM people GROUP BY count(*)", .aggregate_misuse);
    try checkFails(&s, "SELECT count(name, age) FROM people", .function_arity);
    try checkFails(&s, "SELECT abs() FROM people", .function_arity);
    try checkFails(&s, "SELECT abs(name, age) FROM people", .function_arity);
}

test "generated column writes are rejected" {
    var s = try schema.fromDdl(alloc,
        \\CREATE TABLE t (a INTEGER, b INTEGER GENERATED ALWAYS AS (a + 1) STORED);
    , schema.sqlite);
    defer s.deinit();
    try checkFails(&s, "INSERT INTO t (a, b) VALUES (1, 2)", .generated_column_write);
    try checkFails(&s, "UPDATE t SET b = 3", .generated_column_write);
    var ok = try checkOk(&s, "INSERT INTO t (a) VALUES (1)");
    defer ok.deinit();
    var ok2 = try checkOk(&s, "INSERT INTO t VALUES (1)"); // implicit list skips generated
    defer ok2.deinit();
}

test "parse errors become parse_error diagnostics" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    try checkFails(&s, "SELECT FROM WHERE", .parse_error);
    try checkFails(&s, "", .parse_error);
}

test "unknown functions fail by default, unchecked on request" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    // A vanilla SQLite prepare rejects unknown
    // functions; modeling a connection with user
    // functions opts into unchecked instead.
    var report = try schema.check(alloc, &s, "SELECT my_func(name) FROM people", .{});
    defer report.deinit();
    try std.testing.expectEqual(schema.Status.failed, report.status);
    try std.testing.expectEqual(schema.DiagnosticKind.unknown_function, report.diagnostics[0].kind);

    var report2 = try schema.check(alloc, &s, "SELECT my_func(name) FROM people", .{ .unknown_functions = .unchecked });
    defer report2.deinit();
    try std.testing.expectEqual(schema.Status.ok_with_unchecked, report2.status);
    try std.testing.expect(report2.unchecked.len > 0);
}

test "table functions and triggers report unchecked constructs" {
    // Alias column lists are a PostgreSQL form; under
    // SQLite the table-function query fails to parse.
    var s = try derive(schema.sqlite);
    var report = try schema.check(alloc, &s, "SELECT * FROM generate_series(1, 10) AS g(x)", .{});
    defer report.deinit();
    try std.testing.expectEqual(schema.Status.failed, report.status);
    try std.testing.expectEqual(schema.DiagnosticKind.parse_error, report.diagnostics[0].kind);

    defer s.deinit();

    var report2 = try schema.check(alloc, &s,
        \\CREATE TRIGGER trg AFTER INSERT ON people BEGIN SELECT 1; END
    , .{});
    defer report2.deinit();
    try std.testing.expectEqual(schema.Status.ok_with_unchecked, report2.status);
}

test "rowid pseudo-columns resolve under sqlite" {
    var s = try schema.fromDdl(alloc, "CREATE TABLE t (a TEXT)", schema.sqlite);
    defer s.deinit();
    var report = try checkOk(&s, "SELECT rowid, a FROM t");
    defer report.deinit();
    try std.testing.expectEqual(schema.TypeClass.integer, report.result_columns[0].class);

    var s2 = try schema.fromDdl(alloc, "CREATE TABLE t (a TEXT PRIMARY KEY) WITHOUT ROWID", schema.sqlite);
    defer s2.deinit();
    try checkFails(&s2, "SELECT rowid FROM t", .unknown_column);
}

// ---------------------------------------------------------------------
// Dialect differences
// ---------------------------------------------------------------------

test "sqlite leniencies: bare columns and alias visibility" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    var ok = try checkOk(&s, "SELECT name, count(*) FROM people");
    defer ok.deinit();
    var ok2 = try checkOk(&s, "SELECT age + 1 AS next_age FROM people GROUP BY next_age");
    defer ok2.deinit();
    var ok3 = try checkOk(&s, "SELECT count(*) AS n FROM people HAVING n > 0");
    defer ok3.deinit();
    // SQLite resolves output aliases in WHERE as a
    // fallback; an alias carrying an aggregate is misuse.
    var ok4 = try checkOk(&s, "SELECT age + 1 AS next_age FROM people WHERE next_age > 0");
    defer ok4.deinit();
    try checkFails(&s, "SELECT count(*) AS n FROM people WHERE n > 0", .aggregate_misuse);
    // GROUP BY ordinals work under SQLite too.
    var ok5 = try checkOk(&s, "SELECT age + 1, count(*) FROM people GROUP BY 1");
    defer ok5.deinit();
    try checkFails(&s, "SELECT age + 1, count(*) FROM people GROUP BY 5", .ordinal_out_of_range);
}

// ---------------------------------------------------------------------
// Comptime layer
// ---------------------------------------------------------------------

const S = schema.comptimeSchema(people_ddl);

test "comptime schema derives and checks valid queries" {
    const Q = S.check("SELECT id, name FROM people WHERE age > 18");
    try std.testing.expectEqual(@as(usize, 2), Q.result_columns.len);
    try std.testing.expectEqualStrings("id", Q.result_columns[0].name);
    try std.testing.expectEqual(schema.TypeClass.integer, Q.result_columns[0].class);
    try std.testing.expectEqual(schema.TypeClass.text, Q.result_columns[1].class);
    try std.testing.expect(!Q.result_columns[1].nullable);
    try std.testing.expectEqual(schema.StatementKind.query, Q.statement_kind);
    try std.testing.expectEqual(@as(usize, 0), Q.unchecked.len);

    var parsed = try Q.parse(alloc);
    defer parsed.deinit();
    try std.testing.expectEqual(@as(usize, 1), parsed.statements.len);
}

test "comptime checked DML carries RETURNING columns" {
    const Q = S.check("INSERT INTO people (name, age) VALUES ('Ada', 36) RETURNING id, name");
    try std.testing.expectEqual(schema.StatementKind.insert, Q.statement_kind);
    try std.testing.expectEqual(@as(usize, 2), Q.result_columns.len);
    try std.testing.expectEqualStrings("id", Q.result_columns[0].name);
}

test "comptime schema value works with the runtime checker" {
    var report = try schema.check(alloc, &S.schema, "SELECT title FROM posts", .{});
    defer report.deinit();
    try std.testing.expectEqual(schema.Status.ok, report.status);
    try expectCols(&report, &.{"title"});
}

test "tryCheck reports diagnostics without failing compilation" {
    const outcome = S.tryCheck("SELECT missing FROM people");
    try std.testing.expectEqual(@as(usize, 1), outcome.diagnostics.len);
    try std.testing.expectEqual(schema.DiagnosticKind.unknown_column, outcome.diagnostics[0].kind);
    try std.testing.expectEqualStrings("missing", outcome.diagnostics[0].name);

    const outcome2 = S.tryCheck("SELECT my_func(name) FROM people");
    try std.testing.expectEqual(@as(usize, 1), outcome2.diagnostics.len);
    try std.testing.expectEqual(schema.DiagnosticKind.unknown_function, outcome2.diagnostics[0].kind);
}

test "comptime and runtime diagnostics agree" {
    const invalid = [_][]const u8{
        "SELECT missing FROM people",
        "SELECT * FROM missing_table",
        "SELECT id FROM people, posts",
        "INSERT INTO people (name, age) VALUES ('x')",
        "SELECT nosuchfn(name) FROM people",
        "SELECT * FROM people HAVING age > 1",
        "UPDATE people SET missing = 1",
        "SELECT count(name, age) FROM people",
        "SELECT * FROM people WHERE count(*) > 1",
        "SELECT name FROM people ORDER BY 9",
        "SELECT FROM WHERE",
        "DELETE FROM missing",
    };
    var s = try derive(schema.sqlite);
    defer s.deinit();
    inline for (invalid) |sql| {
        const outcome = S.tryCheck(sql);
        var report = try schema.check(alloc, &s, sql, .{});
        defer report.deinit();
        try std.testing.expectEqual(report.diagnostics.len, outcome.diagnostics.len);
        for (report.diagnostics, outcome.diagnostics) |rt, ct| {
            try std.testing.expectEqual(rt.kind, ct.kind);
            try std.testing.expectEqualStrings(rt.message, ct.message);
            try std.testing.expectEqual(rt.span.start, ct.span.start);
        }
    }
}

test "resolution log records checker resolutions" {
    var s = try derive(schema.sqlite);
    defer s.deinit();
    const Case = struct {
        sql: []const u8,
        kind: schema.Resolution.Kind,
        state: schema.Resolution.State,
        binding: []const u8 = "",
        column: []const u8 = "",
    };
    const cases = [_]Case{
        .{ .sql = "SELECT name FROM people", .kind = .column, .state = .resolved, .binding = "people", .column = "name" },
        .{ .sql = "SELECT missing FROM people", .kind = .column, .state = .unresolved },
        .{ .sql = "SELECT id FROM people, posts", .kind = .column, .state = .ambiguous },
        .{ .sql = "SELECT * FROM missing_table", .kind = .table, .state = .unresolved },
        .{ .sql = "SELECT * FROM people", .kind = .table, .state = .resolved, .binding = "people" },
        .{ .sql = "SELECT upper(name) FROM people", .kind = .function, .state = .resolved, .binding = "upper" },
        .{ .sql = "SELECT my_fn(name) FROM people", .kind = .function, .state = .unresolved },
    };
    for (cases) |case| {
        var parsed = try sqlforge.parseOne(alloc, case.sql, .sqlite);
        defer parsed.deinit();
        var log: sqlforge.mem.SmallVector(schema.Resolution, 8) = .{};
        defer log.deinit(alloc);
        var report = try schema.checkStatementWithResolutions(
            alloc,
            &s,
            &parsed.interner,
            case.sql,
            &parsed.statements[0],
            .{},
            &log,
        );
        defer report.deinit();
        var found = false;
        for (log.constItems()) |r| {
            if (r.kind == case.kind and r.state == case.state and
                std.mem.eql(u8, r.binding_display, case.binding) and
                std.mem.eql(u8, r.column_display, case.column)) found = true;
        }
        try std.testing.expect(found);
        // Every unresolved/ambiguous record corresponds
        // to a name diagnostic at the same span.
        for (log.constItems()) |r| {
            if (r.state != .unresolved and r.state != .ambiguous) continue;
            var matched = false;
            for (report.diagnostics) |d| {
                if (d.span.start == r.span.start and d.span.len == r.span.len) matched = true;
            }
            try std.testing.expect(matched);
        }
    }
}

test "mysql schema dialect derives and checks core forms" {
    var s = try schema.fromDdl(alloc,
        \\CREATE TABLE t (id INT AUTO_INCREMENT PRIMARY KEY, a VARCHAR(20), b INT) ENGINE = InnoDB;
    , schema.mysql);
    defer s.deinit();
    const t = s.table("t").?;
    try std.testing.expectEqual(schema.TypeClass.integer, t.column("id").?.class);
    try std.testing.expect(!t.column("id").?.nullable);
    try std.testing.expectEqual(schema.TypeClass.text, t.column("a").?.class);
    var ok = try checkOk(&s, "SELECT SQL_CALC_FOUND_ROWS id, a FROM t LIMIT 1, 1");
    defer ok.deinit();
    var agg = try checkOk(&s, "SELECT a, COUNT(*) FROM t GROUP BY a");
    defer agg.deinit();
    var fn_ok = try checkOk(&s, "SELECT NOW(), GROUP_CONCAT(a SEPARATOR ';') FROM t");
    defer fn_ok.deinit();
    // ONLY_FULL_GROUP_BY: b is neither grouped nor
    // functionally dependent on the group key.
    try checkFails(&s, "SELECT a, b FROM t GROUP BY a", .ungrouped_column);
    // Derived tables require an alias in MySQL.
    try checkFails(&s, "SELECT * FROM (SELECT id FROM t)", .missing_alias);
}
