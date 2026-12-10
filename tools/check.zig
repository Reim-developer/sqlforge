//! Differential check tool: reads SQL from stdin, exits 0 when
//! sqlforge parses it, 1 with a rendered diagnostic when it does
//! not. With --multi, parses all statements instead of exactly
//! one. With --schema <ddl-file>, derives a schema from the
//! DDL file (SQLite dialect) and schema-checks the stdin SQL,
//! printing the verdict, result columns, diagnostics, and
//! unchecked constructs. Used by tools/differential.py and
//! tools/schema_differential.py.

const std = @import("std");
const sqlforge = @import("sqlforge");
const schema = sqlforge.schema;

pub fn main(init: std.process.Init) !void {
    const alloc = init.gpa;
    var stdin_buf: [8192]u8 = undefined;
    var stdin_reader = std.Io.File.stdin().reader(init.io, &stdin_buf);
    const source = try stdin_reader.interface.allocRemaining(alloc, .unlimited);
    defer alloc.free(source);

    var multi = false;
    var schema_ddl_path: ?[]const u8 = null;
    var args = init.minimal.args.iterate();
    _ = args.next();
    while (args.next()) |arg| {
        if (std.mem.eql(u8, arg, "--multi")) {
            multi = true;
        } else if (std.mem.eql(u8, arg, "--schema")) {
            schema_ddl_path = args.next();
        }
    }

    if (schema_ddl_path) |ddl_path| {
        return schemaCheck(init, alloc, ddl_path, source);
    }

    var diag: sqlforge.Diagnostic = undefined;
    var parsed = (if (multi)
        sqlforge.parseWithDiagnostic(alloc, source, &diag)
    else
        sqlforge.parseOneWithDiagnostic(alloc, source, &diag)) catch |err| switch (err) {
        error.ParseError => {
            var out_buf: [4096]u8 = undefined;
            var out = std.Io.File.stdout().writer(init.io, &out_buf);
            try diag.render(source, &out.interface);
            try out.interface.writeByte('\n');
            try out.interface.flush();
            std.process.exit(1);
        },
        error.OutOfMemory => return err,
    };
    defer parsed.deinit();

    var out_buf: [64]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &out_buf);
    try out.interface.writeAll("OK\n");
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
fn schemaCheck(init: std.process.Init, alloc: std.mem.Allocator, ddl_path: []const u8, source: []const u8) !void {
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
    var derived = schema.fromDdlWithDiagnostic(alloc, ddl, schema.sqlite, &derive_report) catch |err| switch (err) {
        error.OutOfMemory => return err,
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
