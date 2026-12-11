//! Utils tests: identifier extraction correctness.
//!
//! The module's correctness claim is agreement with the
//! schema checker: every name the checker resolves,
//! fails to resolve, or leaves unchecked must appear in
//! utils output with the same state, and every name
//! diagnostic must be explained by an unresolved or
//! ambiguous occurrence. The property tests below run
//! that claim over the schema corpus and the accept
//! corpus, plus span round-trip invariants over the
//! accept and SQLLogicTest corpora.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;
const utils = sqlforge.utils;

const alloc = std.testing.allocator;
const testing = std.testing;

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

fn peopleSchema() !schema.Schema {
    return schema.fromDdl(alloc, people_ddl, schema.sqlite);
}

const Analyzed = struct {
    parsed: sqlforge.Parsed,
    analysis: utils.Analysis,

    fn deinit(self: *Analyzed) void {
        self.analysis.deinit();
        self.parsed.deinit();
    }
};

fn analyzeOne(s: *const schema.Schema, sql: []const u8) !Analyzed {
    var parsed = try sqlforge.parse(alloc, sql, .sqlite);
    errdefer parsed.deinit();
    try testing.expectEqual(@as(usize, 1), parsed.statements.len);
    const analysis = try utils.analyze(
        alloc,
        s,
        &parsed.interner,
        sql,
        &parsed.statements[0],
        .{},
    );
    return .{ .parsed = parsed, .analysis = analysis };
}

fn refsOf(a: *const Analyzed) []const utils.Ref {
    return a.analysis.refs;
}

fn textOf(a: *const Analyzed, ref: utils.Ref) []const u8 {
    return a.parsed.nameText(ref.name);
}

fn findRef(a: *const Analyzed, role: utils.Role, text: []const u8) ?utils.Ref {
    for (refsOf(a)) |ref| {
        if (ref.role == role and std.mem.eql(u8, textOf(a, ref), text)) return ref;
    }
    return null;
}

test "utils: syntactic extraction roles, order, and spans" {
    const sql =
        "WITH recent AS (SELECT author_id FROM posts WHERE likes > :min_likes) " ++
        "SELECT p.name AS author, count(*) AS n FROM people AS p " ++
        "JOIN recent r ON r.author_id = p.id WHERE upper(p.name) = 'X' GROUP BY p.name";
    var parsed = try sqlforge.parse(alloc, sql, .sqlite);
    defer parsed.deinit();
    const refs = try utils.allNames(alloc, &parsed.statements[0]);
    defer alloc.free(refs);

    const Expected = struct { role: utils.Role, text: []const u8, written: []const u8 };
    const expected = [_]Expected{
        .{ .role = .cte_definition, .text = "recent", .written = "recent" },
        .{ .role = .column_reference, .text = "author_id", .written = "author_id" },
        .{ .role = .table_reference, .text = "posts", .written = "posts" },
        .{ .role = .column_reference, .text = "likes", .written = "likes" },
        .{ .role = .parameter, .text = "min_likes", .written = ":min_likes" },
        .{ .role = .column_reference, .text = "name", .written = "p.name" },
        .{ .role = .alias_definition, .text = "author", .written = "author" },
        .{ .role = .function_reference, .text = "count", .written = "count" },
        .{ .role = .alias_definition, .text = "n", .written = "n" },
        .{ .role = .table_reference, .text = "people", .written = "people" },
        .{ .role = .alias_definition, .text = "p", .written = "p" },
        .{ .role = .table_reference, .text = "recent", .written = "recent" },
        .{ .role = .alias_definition, .text = "r", .written = "r" },
        .{ .role = .column_reference, .text = "author_id", .written = "r.author_id" },
        .{ .role = .column_reference, .text = "id", .written = "p.id" },
        .{ .role = .function_reference, .text = "upper", .written = "upper" },
        .{ .role = .column_reference, .text = "name", .written = "p.name" },
        .{ .role = .column_reference, .text = "name", .written = "p.name" },
    };
    try testing.expectEqual(expected.len, refs.len);
    var prev_start: u32 = 0;
    for (expected, refs) |e, ref| {
        try testing.expectEqual(e.role, ref.role);
        try testing.expectEqualStrings(e.text, parsed.nameText(ref.name));
        try testing.expectEqualStrings(e.written, ref.span.slice(sql));
        try testing.expect(ref.span.start >= prev_start);
        prev_start = ref.span.start;
        // Syntactic layer claims no resolution.
        try testing.expectEqual(
            if (e.role.isDefinition()) utils.State.definition else utils.State.syntactic,
            ref.state,
        );
        try testing.expect(ref.target == null);
    }
    // Qualifiers ride on qualified references.
    try testing.expectEqualStrings("p", parsed.nameText(refs[5].qualifier.?));
    try testing.expectEqualStrings("r", parsed.nameText(refs[13].qualifier.?));
    try testing.expect(refs[1].qualifier == null);
}

test "utils: collect helpers and visitor agree" {
    const sql = "INSERT INTO posts (author_id, title) SELECT id, name FROM people WHERE age > 18";
    var parsed = try sqlforge.parse(alloc, sql, .sqlite);
    defer parsed.deinit();
    const stmt = &parsed.statements[0];

    const all = try utils.allNames(alloc, stmt);
    defer alloc.free(all);
    const cols = try utils.columnRefs(alloc, stmt);
    defer alloc.free(cols);
    const tables = try utils.tableRefs(alloc, stmt);
    defer alloc.free(tables);

    // posts(target) + people; author_id/title targets + id/name/age refs.
    try testing.expectEqual(@as(usize, 2), tables.len);
    try testing.expectEqual(@as(usize, 5), cols.len);
    try testing.expectEqual(@as(usize, 7), all.len);
    for (cols) |ref| {
        try testing.expect(ref.role == .column_reference or ref.role == .column_target);
    }
    for (tables) |ref| try testing.expectEqual(utils.Role.table_reference, ref.role);

    const Counter = struct {
        count: usize = 0,
        fn visit(self: *@This(), ref: utils.Ref) error{OutOfMemory}!void {
            _ = ref;
            self.count += 1;
        }
    };
    var counter: Counter = .{};
    try utils.walkNames(stmt, &counter, Counter.visit);
    try testing.expectEqual(all.len, counter.count);
}

test "utils: resolved states against a schema" {
    var s = try peopleSchema();
    defer s.deinit();

    {
        var a = try analyzeOne(&s, "SELECT p.name, missing FROM people p");
        defer a.deinit();
        const name = findRef(&a, .column_reference, "name").?;
        try testing.expectEqual(utils.State.resolved, name.state);
        try testing.expectEqualStrings("name", name.target.?.column_display);
        const missing = findRef(&a, .column_reference, "missing").?;
        try testing.expectEqual(utils.State.unresolved, missing.state);
        try testing.expect(missing.target == null);
        const people = findRef(&a, .table_reference, "people").?;
        try testing.expectEqual(utils.State.resolved, people.state);
        try testing.expectEqualStrings("people", people.target.?.binding_display);
        const p = findRef(&a, .alias_definition, "p").?;
        try testing.expectEqual(utils.State.definition, p.state);
    }
    {
        var a = try analyzeOne(&s, "SELECT id FROM people, posts");
        defer a.deinit();
        const id = findRef(&a, .column_reference, "id").?;
        try testing.expectEqual(utils.State.ambiguous, id.state);
    }
    {
        var a = try analyzeOne(&s, "SELECT * FROM missing");
        defer a.deinit();
        const t = findRef(&a, .table_reference, "missing").?;
        try testing.expectEqual(utils.State.unresolved, t.state);
    }
    {
        var a = try analyzeOne(&s, "SELECT upper(name), my_fn(name) FROM people");
        defer a.deinit();
        const upper = findRef(&a, .function_reference, "upper").?;
        try testing.expectEqual(utils.State.resolved, upper.state);
        const my_fn = findRef(&a, .function_reference, "my_fn").?;
        try testing.expectEqual(utils.State.unresolved, my_fn.state);
    }
    {
        // Binding identity: same FROM binding shares an id,
        // distinct bindings differ.
        var a = try analyzeOne(&s, "SELECT p.id, p.name, q.id FROM people p, posts q");
        defer a.deinit();
        var ids: [3]u32 = undefined;
        var n: usize = 0;
        for (refsOf(&a)) |ref| {
            if (ref.role == .column_reference) {
                ids[n] = ref.target.?.binding_id;
                n += 1;
            }
        }
        try testing.expectEqual(@as(usize, 3), n);
        try testing.expectEqual(ids[0], ids[1]);
        try testing.expect(ids[0] != ids[2]);
    }
    {
        var a = try analyzeOne(&s, "WITH c AS (SELECT id FROM people) SELECT id FROM c");
        defer a.deinit();
        const c = findRef(&a, .table_reference, "c").?;
        try testing.expectEqual(utils.State.resolved, c.state);
        try testing.expect(c.target.?.kind == .cte);
    }
    {
        var a = try analyzeOne(&s, "SELECT name AS n FROM people ORDER BY n");
        defer a.deinit();
        var n_refs: usize = 0;
        for (refsOf(&a)) |ref| {
            if (ref.role == .column_reference and std.mem.eql(u8, textOf(&a, ref), "n")) {
                try testing.expectEqual(utils.State.resolved, ref.state);
                try testing.expect(ref.target.?.kind == .alias);
                n_refs += 1;
            }
        }
        try testing.expectEqual(@as(usize, 1), n_refs);
    }
    {
        // Trigger bodies are never checked by the checker;
        // their occurrences must say so.
        var a = try analyzeOne(&s, "CREATE TRIGGER trg AFTER INSERT ON people BEGIN UPDATE posts SET likes = missing_col; END");
        defer a.deinit();
        const trg = findRef(&a, .trigger_definition, "trg").?;
        try testing.expectEqual(utils.State.definition, trg.state);
        const posts = findRef(&a, .table_reference, "posts").?;
        try testing.expectEqual(utils.State.unchecked, posts.state);
        const missing = findRef(&a, .column_reference, "missing_col").?;
        try testing.expectEqual(utils.State.unchecked, missing.state);
        for (refsOf(&a)) |ref| {
            try testing.expect(ref.state != .unresolved);
        }
    }
    {
        var a = try analyzeOne(&s, "CREATE TABLE t (id INTEGER PRIMARY KEY, x TEXT COLLATE nocase)");
        defer a.deinit();
        const t = findRef(&a, .table_definition, "t").?;
        try testing.expectEqual(utils.State.definition, t.state);
        const nocase = findRef(&a, .collation_reference, "nocase").?;
        try testing.expectEqual(utils.State.resolved, nocase.state);
        var type_refs: usize = 0;
        for (refsOf(&a)) |ref| {
            if (ref.role == .type_name) {
                try testing.expectEqual(utils.State.resolved, ref.state);
                type_refs += 1;
            }
        }
        try testing.expectEqual(@as(usize, 2), type_refs);
    }
}

// -- property machinery -------------------------------------

fn spansRelated(a: utils.Span, b: utils.Span) bool {
    return (a.start <= b.start and b.end() <= a.end()) or
        (b.start <= a.start and a.end() <= b.end());
}

/// Diagnostic kinds that report a failed resolution for
/// each role. Roles with an empty set are never resolved
/// by the checker; their occurrences must be unchecked.
fn nameDiagKinds(role: utils.Role) []const schema.DiagnosticKind {
    return switch (role) {
        .column_reference, .column_target => &.{ .unknown_column, .ambiguous_column },
        .table_reference => &.{ .unknown_table, .unknown_schema, .ambiguous_column },
        .index_reference => &.{ .unknown_index, .unknown_table, .unknown_schema },
        .trigger_reference => &.{ .unknown_trigger, .unknown_table, .unknown_schema },
        .window_reference => &.{.constraint_violation},
        .schema_reference => &.{.unknown_schema},
        .function_reference => &.{ .unknown_function, .unknown_table },
        .type_name => &.{.unknown_type},
        .collation_reference, .extract_field => &.{.constraint_violation},
        else => &.{},
    };
}

fn diagMatchesRef(d: schema.Diagnostic, ref: utils.Ref) bool {
    for (nameDiagKinds(ref.role)) |kind| {
        if (d.kind == kind) return spansRelated(d.span, ref.span);
    }
    return false;
}

/// The agreement property for one analyzed statement.
fn expectAgreement(sql: []const u8, analysis: *const utils.Analysis) !void {
    const refs = analysis.refs;
    const diags = analysis.report.diagnostics;
    for (refs) |ref| {
        if (ref.role.isDefinition()) {
            if (ref.state != .definition) {
                std.debug.print("definition ref not in definition state: {s} in {s}\n", .{ @tagName(ref.role), sql });
                return error.TestUnexpectedResult;
            }
            continue;
        }
        const kinds = nameDiagKinds(ref.role);
        if (kinds.len == 0) {
            if (ref.state != .unchecked) {
                std.debug.print("unresolvable role {s} has state {s} in {s}\n", .{ @tagName(ref.role), @tagName(ref.state), sql });
                return error.TestUnexpectedResult;
            }
            continue;
        }
        var matched = false;
        for (diags) |d| {
            if (diagMatchesRef(d, ref)) matched = true;
        }
        switch (ref.state) {
            .unresolved, .ambiguous => if (!matched) {
                std.debug.print("unresolved {s} at {d}..{d} ({s}) without diagnostic; diags:", .{ @tagName(ref.role), ref.span.start, ref.span.end(), sql[ref.span.start..ref.span.end()] });
                for (diags) |d| std.debug.print(" [{s}@{d}..{d}]", .{ @tagName(d.kind), d.span.start, d.span.end() });
                std.debug.print("\n", .{});
                return error.TestUnexpectedResult;
            },
            .resolved, .unchecked => if (matched) {
                std.debug.print("{s} {s} has a name diagnostic in {s}\n", .{ @tagName(ref.state), @tagName(ref.role), sql });
                return error.TestUnexpectedResult;
            },
            .syntactic, .definition => {
                std.debug.print("reference left in state {s} in {s}\n", .{ @tagName(ref.state), sql });
                return error.TestUnexpectedResult;
            },
        }
    }
    // Every name diagnostic is explained by an unresolved
    // or ambiguous occurrence.
    for (diags) |d| {
        var is_name_diag = false;
        for (std.enums.values(utils.Role)) |role| {
            for (nameDiagKinds(role)) |kind| {
                if (d.kind == kind) is_name_diag = true;
            }
        }
        if (!is_name_diag) continue;
        // constraint_violation also reports non-name
        // failures (for example a subquery in a partial
        // index predicate); it is a name diagnostic
        // only when a collation or extract occurrence
        // is in scope of its span.
        if (d.kind == .constraint_violation) {
            var in_scope = false;
            for (refs) |ref| {
                if ((ref.role == .collation_reference or ref.role == .extract_field) and
                    spansRelated(d.span, ref.span))
                {
                    in_scope = true;
                }
            }
            if (!in_scope) continue;
        }
        // The REGEXP operator is a keyword, not an
        // identifier occurrence; its unknown-function
        // diagnostic has no occurrence to carry it.
        if (d.kind == .unknown_function and std.mem.eql(u8, d.name, "REGEXP")) continue;
        // A strict-dialect "column has no type" failure
        // is a definition defect reported at the column
        // definition's span; no type occurrence exists
        // to carry it.
        if (d.kind == .unknown_type) {
            var at_definition = false;
            for (refs) |ref| {
                if (ref.role == .column_definition and ref.span.start == d.span.start and ref.span.len == d.span.len) {
                    at_definition = true;
                }
            }
            if (at_definition) continue;
        }
        var explained = false;
        for (refs) |ref| {
            if (ref.role.isDefinition()) continue;
            if (ref.state != .unresolved and ref.state != .ambiguous) continue;
            if (diagMatchesRef(d, ref)) explained = true;
        }
        if (!explained) {
            std.debug.print("unexplained {s} diagnostic at {d} in {s}\n", .{ @tagName(d.kind), d.span.start, sql });
            return error.TestUnexpectedResult;
        }
    }
}

/// Decode a written name token: strip quoting and
/// resolve doubled-quote escapes.
fn decodeName(buf: []u8, written: []const u8) []const u8 {
    if (written.len >= 2) {
        const first = written[0];
        const last = written[written.len - 1];
        if ((first == '"' and last == '"') or (first == '`' and last == '`') or
            (first == '\'' and last == '\''))
        {
            const inner = written[1 .. written.len - 1];
            var n: usize = 0;
            var i: usize = 0;
            while (i < inner.len) {
                buf[n] = inner[i];
                n += 1;
                if (inner[i] == first and i + 1 < inner.len and inner[i + 1] == first) i += 1;
                i += 1;
            }
            return buf[0..n];
        }
        if (first == '[' and last == ']') return written[1 .. written.len - 1];
    }
    return written;
}

/// Split a dotted written name into segments, respecting
/// quoted segments that may contain dots.
fn segments(written: []const u8, out: *[8][]const u8) usize {
    var n: usize = 0;
    var start: usize = 0;
    var i: usize = 0;
    var quote: u8 = 0;
    while (i < written.len) {
        const c = written[i];
        if (quote != 0) {
            if (c == quote) {
                if (quote != ']' and i + 1 < written.len and written[i + 1] == quote) {
                    i += 1;
                } else {
                    quote = 0;
                }
            }
        } else if (c == '"' or c == '`' or c == '\'') {
            quote = c;
        } else if (c == '[') {
            quote = ']';
        } else if (c == '.') {
            if (n < out.len) {
                out[n] = written[start..i];
                n += 1;
            }
            start = i + 1;
        }
        i += 1;
    }
    if (n < out.len) {
        out[n] = written[start..];
        n += 1;
    }
    return n;
}

/// Span invariants for one statement's occurrences.
fn expectSpanInvariants(source: []const u8, parsed: *const sqlforge.Parsed, refs: []const utils.Ref) !void {
    var prev_start: u32 = 0;
    var buf: [512]u8 = undefined;
    for (refs) |ref| {
        if (ref.span.start < prev_start) {
            std.debug.print("occurrences out of source order in {s}\n", .{source});
            return error.TestUnexpectedResult;
        }
        prev_start = ref.span.start;
        // The name span slices the source to the exact
        // written name token, decoding to the interned
        // text (quoted and string-literal names included).
        const written_name = ref.name.span.slice(source);
        const decoded = decodeName(&buf, written_name);
        if (!std.mem.eql(u8, decoded, parsed.nameText(ref.name))) {
            std.debug.print("name span mismatch: wrote '{s}' decoded '{s}' interned '{s}' in {s}\n", .{ written_name, decoded, parsed.nameText(ref.name), source });
            return error.TestUnexpectedResult;
        }
        // The occurrence span contains the name span.
        if (!(ref.span.start <= ref.name.span.start and ref.name.span.end() <= ref.span.end())) {
            std.debug.print("occurrence span does not contain name span in {s}\n", .{source});
            return error.TestUnexpectedResult;
        }
        if (ref.role == .parameter) {
            const written = ref.span.slice(source);
            if (written.len == 0 or (written[0] != ':' and written[0] != '@' and written[0] != '$')) {
                std.debug.print("parameter span lacks sigil in {s}\n", .{source});
                return error.TestUnexpectedResult;
            }
            continue;
        }
        if (ref.role == .type_name) continue;
        // The final dotted segment of the occurrence span
        // decodes to the principal name; the segment
        // before it decodes to the qualifier.
        var segs: [8][]const u8 = undefined;
        const n = segments(ref.span.slice(source), &segs);
        var buf2: [512]u8 = undefined;
        const last_decoded = decodeName(&buf2, segs[n - 1]);
        if (!std.mem.eql(u8, last_decoded, parsed.nameText(ref.name))) {
            std.debug.print("final segment mismatch in {s}\n", .{source});
            return error.TestUnexpectedResult;
        }
        if (ref.qualifier) |q| {
            if (n < 2) {
                std.debug.print("qualifier without dotted span in {s}\n", .{source});
                return error.TestUnexpectedResult;
            }
            var buf3: [512]u8 = undefined;
            const q_decoded = decodeName(&buf3, segs[n - 2]);
            if (!std.mem.eql(u8, q_decoded, parsed.nameText(q))) {
                std.debug.print("qualifier segment mismatch in {s}\n", .{source});
                return error.TestUnexpectedResult;
            }
        }
    }
}

const SchemaCase = struct { ddl: []const u8, sql: []const u8 };

test "utils: checker agreement over the schema corpus" {
    const corpus_json = @embedFile("corpus/schema_corpus.json");
    const parsed_json = try std.json.parseFromSlice([]SchemaCase, alloc, corpus_json, .{});
    defer parsed_json.deinit();

    var ran: usize = 0;
    var skipped: usize = 0;
    for (parsed_json.value) |case| {
        var s = schema.fromDdl(alloc, case.ddl, schema.sqlite) catch {
            skipped += 1;
            continue;
        };
        defer s.deinit();
        var parsed = sqlforge.parse(alloc, case.sql, .sqlite) catch {
            skipped += 1;
            continue;
        };
        defer parsed.deinit();
        if (parsed.statements.len != 1) {
            skipped += 1;
            continue;
        }
        var analysis = try utils.analyze(alloc, &s, &parsed.interner, case.sql, &parsed.statements[0], .{});
        defer analysis.deinit();
        try expectAgreement(case.sql, &analysis);
        try expectSpanInvariants(case.sql, &parsed, analysis.refs);
        ran += 1;
    }
    try testing.expect(ran >= 200);
    std.debug.print("schema corpus agreement: {d} ran, {d} skipped\n", .{ ran, skipped });
}

test "utils: checker agreement over the accept corpus" {
    var s = try peopleSchema();
    defer s.deinit();
    const source = @embedFile("corpus/accept/basic.sql");
    var parsed = try sqlforge.parse(alloc, source, .sqlite);
    defer parsed.deinit();
    try testing.expect(parsed.statements.len > 100);
    for (parsed.statements) |*stmt| {
        // The accept corpus includes REGEXP, which a
        // vanilla connection rejects; it models a
        // connection with user functions registered.
        var analysis = try utils.analyze(alloc, &s, &parsed.interner, source, stmt, .{ .unknown_functions = .unchecked });
        defer analysis.deinit();
        try expectAgreement(source, &analysis);
        try expectSpanInvariants(source, &parsed, analysis.refs);
    }
}

test "utils: span invariants over a SQLLogicTest shard" {
    const source = @embedFile("corpus/sqllogictest/statements-00.sql");
    var chunks = std.mem.splitSequence(u8, source, "\n--#\n");
    var ran: usize = 0;
    while (chunks.next()) |chunk| {
        const trimmed = std.mem.trim(u8, chunk, " \t\r\n");
        if (trimmed.len == 0) continue;
        var parsed = sqlforge.parse(alloc, trimmed, .sqlite) catch continue;
        defer parsed.deinit();
        for (parsed.statements) |*stmt| {
            const refs = try utils.allNames(alloc, stmt);
            defer alloc.free(refs);
            try expectSpanInvariants(trimmed, &parsed, refs);
        }
        ran += 1;
    }
    try testing.expect(ran > 1000);
}

// -- reflective coverage -------------------------------------
//
// Extraction is a role-mapping layer over the reflective
// walker, so coverage is a partition claim: every Name
// node the walker reaches is accounted for by exactly
// one occurrence (as principal name or qualifier), or
// lies inside a grouped QualifiedName/TypeName span as
// a non-final part. A future AST field carrying a name
// breaks this test (and the extraction mapping fails
// to compile) instead of being silently missed.

fn spanEq(a: sqlforge.Span, b: sqlforge.Span) bool {
    return a.start == b.start and a.len == b.len;
}

fn spanContains(outer: sqlforge.Span, inner: sqlforge.Span) bool {
    return outer.start <= inner.start and inner.end() <= outer.end();
}

fn expectNameCoverage(stmt: *const sqlforge.Statement, refs: []const utils.Ref) !void {
    const NameSpans = struct {
        spans: std.ArrayList(sqlforge.Span) = .empty,
        fn visit(self: *@This(), name: *const sqlforge.Name) void {
            self.spans.append(alloc, name.span) catch unreachable;
        }
    };
    var names: NameSpans = .{};
    defer names.spans.deinit(alloc);
    sqlforge.walk.walkNodes(sqlforge.Name, sqlforge.Statement, stmt, &names, NameSpans.visit);

    const GroupSpans = struct {
        qn_spans: std.ArrayList(sqlforge.Span) = .empty,
        ty_spans: std.ArrayList(sqlforge.Span) = .empty,
        ty_nonempty: usize = 0,
        named_params: usize = 0,
        fn visitQn(self: *@This(), qn: *const sqlforge.ast.QualifiedName) void {
            self.qn_spans.append(alloc, qn.span) catch unreachable;
        }
        fn visitTy(self: *@This(), ty: *const sqlforge.ast.TypeName) void {
            self.ty_spans.append(alloc, ty.span) catch unreachable;
            if (ty.names.len > 0) self.ty_nonempty += 1;
        }
        fn visitExpr(self: *@This(), expr: *const sqlforge.Expr) void {
            if (expr.kind == .parameter and expr.kind.parameter == .named) self.named_params += 1;
        }
    };
    var groups: GroupSpans = .{};
    defer groups.qn_spans.deinit(alloc);
    defer groups.ty_spans.deinit(alloc);
    sqlforge.walk.walkNodes(sqlforge.ast.QualifiedName, sqlforge.Statement, stmt, &groups, GroupSpans.visitQn);
    sqlforge.walk.walkNodes(sqlforge.ast.TypeName, sqlforge.Statement, stmt, &groups, GroupSpans.visitTy);
    sqlforge.walk.walkNodes(sqlforge.Expr, sqlforge.Statement, stmt, &groups, GroupSpans.visitExpr);

    // Principal spans partition distinct Name nodes,
    // and so do qualifier spans; the one allowed
    // overlap is a qualified definition's schema part,
    // which is both the schema_reference principal and
    // the definition's qualifier. Parameter
    // occurrences have no Name node.
    const used = try alloc.alloc(bool, names.spans.items.len);
    defer alloc.free(used);
    @memset(used, false);
    const used_qualifier = try alloc.alloc(bool, names.spans.items.len);
    defer alloc.free(used_qualifier);
    @memset(used_qualifier, false);
    var principals: usize = 0;
    var parameters: usize = 0;
    var type_names: usize = 0;
    var qn_refs: usize = 0;
    for (refs) |ref| {
        if (ref.role == .parameter) {
            parameters += 1;
            continue;
        }
        if (ref.role == .type_name) type_names += 1;
        for (groups.qn_spans.items) |qn_span| {
            if (spanEq(ref.span, qn_span)) qn_refs += 1;
        }
        var matched = false;
        for (names.spans.items, 0..) |span, i| {
            if (!used[i] and spanEq(span, ref.name.span)) {
                used[i] = true;
                matched = true;
                break;
            }
        }
        try testing.expect(matched);
        principals += 1;
        if (ref.qualifier) |q| {
            var q_matched = false;
            for (names.spans.items, 0..) |span, i| {
                if (!used_qualifier[i] and spanEq(span, q.span)) {
                    used_qualifier[i] = true;
                    q_matched = true;
                    break;
                }
            }
            try testing.expect(q_matched);
        }
    }
    try testing.expectEqual(refs.len, principals + parameters);
    try testing.expectEqual(groups.named_params, parameters);
    try testing.expectEqual(groups.ty_nonempty, type_names);
    try testing.expectEqual(groups.qn_spans.items.len, qn_refs);

    // Every remaining Name node is a non-final part of
    // a grouped QualifiedName or TypeName, and every
    // Name node lies inside some occurrence span.
    for (names.spans.items, 0..) |span, i| {
        var covered = false;
        for (refs) |ref| {
            if (spanContains(ref.span, span)) covered = true;
        }
        try testing.expect(covered);
        if (used[i] or used_qualifier[i]) continue;
        var grouped = false;
        for (groups.qn_spans.items) |qn_span| {
            if (spanContains(qn_span, span)) grouped = true;
        }
        for (groups.ty_spans.items) |ty_span| {
            if (spanContains(ty_span, span)) grouped = true;
        }
        try testing.expect(grouped);
    }
}

test "utils: reflective name coverage over the accept corpus" {
    const source = @embedFile("corpus/accept/basic.sql");
    var parsed = try sqlforge.parse(alloc, source, .sqlite);
    defer parsed.deinit();
    try testing.expect(parsed.statements.len > 100);
    for (parsed.statements) |*stmt| {
        const refs = try utils.allNames(alloc, stmt);
        defer alloc.free(refs);
        try expectNameCoverage(stmt, refs);
    }
}

test "utils: reflective name coverage on grouped and qualified forms" {
    const cases = [_][]const u8{
        "SELECT s.t.c, t.* FROM s.t WHERE x IN (SELECT y FROM u) AND z = :p",
        "CREATE TABLE main.t (a unsigned long long, b TEXT COLLATE nocase, CONSTRAINT c1 CHECK (a > 0))",
        "DROP TRIGGER IF EXISTS trg",
        "PRAGMA main.table_info(people)",
        "CREATE INDEX main.i ON t (a COLLATE nocase, b) WHERE a > 0",
        "WITH c(x) AS (SELECT 1) SELECT * FROM c AS d",
        "INSERT INTO t (a) VALUES (1) ON CONFLICT (a) DO UPDATE SET a = excluded.a RETURNING a AS r",
        "SELECT CAST(x AS double precision), y COLLATE nocase FROM t",
        "ALTER TABLE t RENAME COLUMN a TO b",
        "CREATE TRIGGER trg AFTER UPDATE OF a ON t BEGIN SELECT 1; END",
    };
    for (cases) |sql| {
        var parsed = try sqlforge.parse(alloc, sql, .sqlite);
        defer parsed.deinit();
        try testing.expectEqual(@as(usize, 1), parsed.statements.len);
        const refs = try utils.allNames(alloc, &parsed.statements[0]);
        defer alloc.free(refs);
        try expectNameCoverage(&parsed.statements[0], refs);
    }
}

// -- hostile inputs ------------------------------------------

fn repeatAlloc(text: []const u8, n: usize) ![]u8 {
    const out = try alloc.alloc(u8, text.len * n);
    for (0..n) |i| @memcpy(out[i * text.len ..][0..text.len], text);
    return out;
}

fn joinAlloc(parts: []const []const u8) ![]u8 {
    var total: usize = 0;
    for (parts) |p| total += p.len;
    const out = try alloc.alloc(u8, total);
    var at: usize = 0;
    for (parts) |p| {
        @memcpy(out[at..][0..p.len], p);
        at += p.len;
    }
    return out;
}

fn countRole(refs: []const utils.Ref, role: utils.Role) usize {
    var n: usize = 0;
    for (refs) |ref| {
        if (ref.role == role) n += 1;
    }
    return n;
}

test "utils: hostile join and set-operation chains" {
    var s = try peopleSchema();
    defer s.deinit();

    // 60 joins build a 60-deep left spine within
    // SQLite's 64-table join bound; the chunked
    // spine walk must not overflow the stack, and
    // resolutions agree with the checker. A
    // 500-join chain parses (within expression
    // height) but the checker rejects it at the
    // join bound; extraction still completes.
    {
        const chain = try repeatAlloc(" JOIN posts ON posts.author_id = people.id", 60);
        defer alloc.free(chain);
        const sql = try joinAlloc(&.{ "SELECT people.id FROM people", chain });
        defer alloc.free(sql);
        var a = try analyzeOne(&s, sql);
        defer a.deinit();
        try testing.expectEqual(@as(usize, 61), countRole(refsOf(&a), .table_reference));
        try expectAgreement(sql, &a.analysis);
    }
    {
        const chain = try repeatAlloc(" JOIN posts ON posts.author_id = people.id", 500);
        defer alloc.free(chain);
        const sql = try joinAlloc(&.{ "SELECT people.id FROM people", chain });
        defer alloc.free(sql);
        var a = try analyzeOne(&s, sql);
        defer a.deinit();
        try testing.expectEqual(@as(usize, 501), countRole(refsOf(&a), .table_reference));
        try testing.expectEqual(sqlforge.schema.Status.failed, a.analysis.report.status);
    }
    // 5,000 UNION arms build a 5,000-deep set-op spine.
    {
        const chain = try repeatAlloc(" UNION ALL SELECT id FROM people", 5_000);
        defer alloc.free(chain);
        const sql = try joinAlloc(&.{ "SELECT id FROM people", chain });
        defer alloc.free(sql);
        var a = try analyzeOne(&s, sql);
        defer a.deinit();
        try testing.expectEqual(@as(usize, 5_001), countRole(refsOf(&a), .table_reference));
        try testing.expectEqual(@as(usize, 5_001), countRole(refsOf(&a), .column_reference));
    }
}

test "utils: hostile expression shapes within budgets" {
    var s = try peopleSchema();
    defer s.deinit();

    // 999-link operator chain: at the parser's depth
    // bound, extraction and analysis stay clean.
    {
        const chain = try repeatAlloc(" + age", 998);
        defer alloc.free(chain);
        const sql = try joinAlloc(&.{ "SELECT age", chain, " FROM people" });
        defer alloc.free(sql);
        var a = try analyzeOne(&s, sql);
        defer a.deinit();
        try testing.expectEqual(@as(usize, 999), countRole(refsOf(&a), .column_reference));
        for (refsOf(&a)) |ref| {
            if (ref.role == .column_reference) {
                try testing.expectEqual(utils.State.resolved, ref.state);
            }
        }
    }
    // A 20,000-item select list.
    {
        const chain = try repeatAlloc(", age", 19_999);
        defer alloc.free(chain);
        const sql = try joinAlloc(&.{ "SELECT age", chain, " FROM people" });
        defer alloc.free(sql);
        var a = try analyzeOne(&s, sql);
        defer a.deinit();
        try testing.expectEqual(@as(usize, 20_000), countRole(refsOf(&a), .column_reference));
    }
    // Nested subqueries and grouping sets: parse may
    // reject at its budgets; extraction must never
    // panic on what parses.
    {
        const opens = try repeatAlloc("(SELECT id FROM people WHERE id IN ", 40);
        defer alloc.free(opens);
        const closes = try repeatAlloc(")", 40);
        defer alloc.free(closes);
        const sql = try joinAlloc(&.{ "SELECT id FROM people WHERE id IN ", opens, "(SELECT id FROM posts)", closes });
        defer alloc.free(sql);
        if (sqlforge.parse(alloc, sql, .sqlite)) |parsed| {
            var p = parsed;
            defer p.deinit();
            const refs = try utils.allNames(alloc, &p.statements[0]);
            defer alloc.free(refs);
            try testing.expect(refs.len > 0);
        } else |_| {}
    }
    {
        const opens = try repeatAlloc("GROUPING SETS ((", 200);
        defer alloc.free(opens);
        const closes = try repeatAlloc("))", 200);
        defer alloc.free(closes);
        const sql = try joinAlloc(&.{ "SELECT age FROM people GROUP BY ", opens, "age", closes });
        defer alloc.free(sql);
        if (sqlforge.parse(alloc, sql, .sqlite)) |parsed| {
            var p = parsed;
            defer p.deinit();
            const refs = try utils.allNames(alloc, &p.statements[0]);
            defer alloc.free(refs);
            try testing.expect(refs.len > 0);
        } else |_| {}
    }
    {
        const explains = try repeatAlloc("EXPLAIN ", 200);
        defer alloc.free(explains);
        const sql = try joinAlloc(&.{ explains, "SELECT id FROM people" });
        defer alloc.free(sql);
        if (sqlforge.parse(alloc, sql, .sqlite)) |parsed| {
            var p = parsed;
            defer p.deinit();
            const refs = try utils.allNames(alloc, &p.statements[0]);
            defer alloc.free(refs);
            try testing.expectEqual(@as(usize, 1), countRole(refs, .table_reference));
        } else |_| {}
    }
}

test "utils: garbage input never panics extraction" {
    const inputs = [_][]const u8{
        "SELECT \x00\xff\xfe FROM t",
        "SELECT \"unterminated",
        "CREATE TABLE \xc3\x28 (x)",
        "SELECT a FROM t WHERE x = 'a\x00b'",
        "\xff\xfe\xfd",
        "SELECT [a]]b] FROM `t``x`",
    };
    for (inputs) |sql| {
        if (sqlforge.parse(alloc, sql, .sqlite)) |parsed| {
            var p = parsed;
            defer p.deinit();
            for (p.statements) |*stmt| {
                const refs = try utils.allNames(alloc, stmt);
                defer alloc.free(refs);
                try expectSpanInvariants(sql, &p, refs);
            }
        } else |_| {}
    }
}
