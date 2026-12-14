//! Differential check tool: reads SQL from stdin, exits 0 when
//! sqlforge parses it, 1 with a rendered diagnostic when it does
//! not. With --multi, parses all statements instead of exactly
//! one. With --schema <ddl-file>, derives a schema from the
//! DDL file (SQLite dialect unless --dialect postgres
//! is given) and schema-checks the stdin SQL,
//! printing the verdict, result columns, diagnostics, and
//! unchecked constructs.
//! one. With --batch, reads statements separated by lines
//! containing only "--#" and prints one verdict line per
//! statement ("OK" or "ERR <diagnostic>"), for scale runs.
//! With --roundtrip, accepted statements must also print
//! and reparse to an equal AST; mismatches report
//! "ERR roundtrip ...". Used by tools/differential.py,
//! tools/schema_differential.py, and
//! the differential harnesses under tools/.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

fn checkOne(alloc: std.mem.Allocator, source: []const u8, multi: bool, roundtrip: bool, mode: sqlforge.Dialect, out: *std.Io.Writer) !bool {
    var diag: sqlforge.Diagnostic = undefined;
    var parsed = (if (multi)
        sqlforge.parseWithOptionsDiagnostic(alloc, source, .{ .dialect = mode }, &diag)
    else
        sqlforge.parseOneWithOptionsDiagnostic(alloc, source, .{ .dialect = mode }, &diag)) catch |err| switch (err) {
        error.ParseError, error.NotImplemented => {
            try diag.render(source, out);
            try out.writeByte('\n');
            return false;
        },
        error.OutOfMemory => return err,
    };
    defer parsed.deinit();
    if (roundtrip) {
        const printed = try parsed.printStatementsAlloc(alloc);
        defer alloc.free(printed);
        var reparsed = sqlforge.parseWithOptionsDiagnostic(alloc, printed, .{ .dialect = mode }, &diag) catch |err| switch (err) {
            error.ParseError, error.NotImplemented => {
                try out.writeAll("roundtrip reparse failed: ");
                try diag.render(printed, out);
                try out.writeByte('\n');
                return false;
            },
            error.OutOfMemory => return err,
        };
        defer reparsed.deinit();
        if (parsed.statements.len != reparsed.statements.len) {
            try out.writeAll("roundtrip statement count mismatch\n");
            return false;
        }
        for (parsed.statements, reparsed.statements) |*a, *b| {
            if (!parsed.eqlStatement(a, &reparsed, b)) {
                try out.writeAll("roundtrip AST mismatch\n");
                return false;
            }
        }
    }
    try out.writeAll("OK\n");
    return true;
}

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var stdin_buf: [8192]u8 = undefined;
    var stdin_reader = std.Io.File.stdin().reader(init.io, &stdin_buf);
    const source = try stdin_reader.interface.allocRemaining(alloc, .unlimited);
    defer alloc.free(source);

    var multi = false;
    var batch = false;
    var roundtrip = false;
    var mode: ?sqlforge.Dialect = null;
    var schema_ddl_path: ?[]const u8 = null;
    var args = init.minimal.args.iterate();
    _ = args.next();
    while (args.next()) |arg| {
        if (std.mem.eql(u8, arg, "--multi")) {
            multi = true;
        } else if (std.mem.eql(u8, arg, "--batch")) {
            batch = true;
        } else if (std.mem.eql(u8, arg, "--roundtrip")) {
            roundtrip = true;
        } else if (std.mem.eql(u8, arg, "--schema")) {
            schema_ddl_path = args.next();
        } else if (std.mem.eql(u8, arg, "--dialect")) {
            const value = args.next() orelse "";
            mode = std.meta.stringToEnum(sqlforge.Dialect, value) orelse {
                std.debug.print("unknown dialect: {s}\n", .{value});
                std.process.exit(2);
            };
        }
    }

    if (schema_ddl_path) |ddl_path| {
        return schemaCheck(init, alloc, ddl_path, source, mode orelse .sqlite, batch);
    }
    const dialect_mode = mode orelse {
        std.debug.print("--dialect is required (sqlite, postgres, or mysql)\n", .{});
        std.process.exit(2);
    };

    var out_buf: [65536]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);

    if (!batch) {
        const ok = try checkOne(alloc, source, multi, roundtrip, dialect_mode, &out.interface);
        try out.interface.flush();
        if (!ok) std.process.exit(1);
        return;
    }

    // Batch mode: statements separated by lines holding only
    // "--#", the corpus shard convention. Each verdict is one
    // line: "OK" or "ERR" plus the rendered diagnostic.
    var chunks = std.mem.splitSequence(u8, source, "\n--#\n");
    var first = true;
    while (chunks.next()) |chunk| {
        const trimmed = std.mem.trim(u8, chunk, " \t\r\n");
        if (first) {
            first = false;
            // Skip a leading file-header chunk of comment
            // lines (shard headers start with the marker).
            if (std.mem.startsWith(u8, trimmed, "-- SQLLogicTest")) continue;
        }
        if (trimmed.len == 0) continue;
        var verdict_buf: [4096]u8 = undefined;
        var verdict: std.Io.Writer = .fixed(&verdict_buf);
        const ok = try checkOne(alloc, trimmed, multi, roundtrip, dialect_mode, &verdict);
        if (ok) {
            try out.interface.writeAll("OK\n");
        } else {
            try out.interface.writeAll("ERR ");
            try out.interface.writeAll(verdict.buffered());
        }
    }
    try out.interface.flush();
}

/// Schema mode: derive a schema from the DDL file, then
/// check the stdin SQL against it. Output lines:
///   DDL-REJECT            (derivation failed; DIAG lines follow)
///   OK | REJECT           (check verdict)
///   COL <name>            (one per result column)
///   DIAG <kind> <message> (one per diagnostic)
///   UNCHECKED <construct> (one per unchecked construct)
/// Exit 0 when the verdict is OK, 1 otherwise.
fn schemaCheck(init: std.process.Init, alloc: std.mem.Allocator, ddl_path: []const u8, source: []const u8, mode: sqlforge.Dialect, batch: bool) !void {
    var out_buf: [8192]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    const w = &out.interface;

    const ddl = try std.Io.Dir.cwd().readFileAlloc(init.io, ddl_path, alloc, .unlimited);
    defer alloc.free(ddl);

    var derive_report: schema.Report = .{
        .status = .failed,
        .diagnostics = &.{},
        .unchecked = &.{},
        .result_columns = &.{},
        .statement_kind = .ddl,
    };
    var derived = schema.fromDdlWithDiagnostic(alloc, ddl, switch (mode) {
        .postgres => schema.postgres,
        .mysql => schema.mysql,
        .sqlite => schema.sqlite,
    }, &derive_report) catch |err| switch (err) {
        error.OutOfMemory, error.NotImplemented => return err,
        error.DeriveFailed => {
            try w.writeAll("DDL-REJECT\n");
            for (derive_report.diagnostics) |d| {
                try w.print("DIAG {s} {s}\n", .{ @tagName(d.kind), d.message });
            }
            try w.flush();
            derive_report.deinit();
            std.process.exit(1);
        },
    };
    defer derived.deinit();
    derive_report.deinit();

    if (batch) {
        // One verdict line per statement, in input
        // order. Callers shard the input, so memory
        // stays bounded by the shard size.
        var chunks = std.mem.splitSequence(u8, source, "\n--#\n");
        while (chunks.next()) |chunk| {
            const trimmed = std.mem.trim(u8, chunk, " \t\r\n");
            if (trimmed.len == 0) continue;
            var chunk_report = try schema.check(alloc, &derived, trimmed, .{});
            const ok = chunk_report.status != .failed;
            chunk_report.deinit();
            try w.writeAll(if (ok) "OK\n" else "REJECT\n");
        }
        try w.flush();
        return;
    }

    var report = try schema.check(alloc, &derived, source, .{});
    defer report.deinit();
    if (report.status == .failed) {
        try w.writeAll("REJECT\n");
    } else {
        try w.writeAll("OK\n");
        for (report.result_columns) |col| {
            try w.print("COL {s}\n", .{col.name});
        }
    }
    for (report.diagnostics) |d| {
        try w.print("DIAG {s} {s}\n", .{ @tagName(d.kind), d.message });
    }
    for (report.unchecked) |u| {
        try w.print("UNCHECKED {s}\n", .{u.construct});
    }
    try w.flush();
    if (report.status == .failed) std.process.exit(1);
}
