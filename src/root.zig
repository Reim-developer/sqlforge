//! sqlforge: SQL parsing and schema-checked query validation for Zig.
//!
//! The parser turns SQL text into a typed AST. The schema layer
//! validates parsed queries against a comptime schema derived from
//! DDL, so invalid tables, columns, and type mismatches fail at
//! compile time instead of at runtime.
//!
//! Ownership: `parse` returns a `Parsed` handle that owns an arena
//! holding every AST node, name, and literal. The source text is
//! not retained. Call `deinit` to release everything at once.

const std = @import("std");

// Subsystem modules. Cross-subsystem imports go through these
// named modules (wired in build.zig); files inside a subsystem
// import each other by relative path.
pub const span = @import("span");
pub const mem = @import("mem");
pub const diag = @import("diag");
pub const lex = @import("lex");
pub const ast = @import("ast");
pub const parse_mod = @import("parser");
pub const print_mod = @import("printer");
pub const walk = ast.walk;

// Descriptive aliases for the subsystem modules.
pub const errors = diag;
pub const lexer = lex;
pub const parser = parse_mod;
pub const printer = print_mod;

pub const Span = span.Span;
pub const Diagnostic = errors.Diagnostic;
pub const Statement = ast.Statement;
pub const Expr = ast.Expr;
pub const Query = ast.Query;

/// Library version.
pub const version = "0.1.0";

/// Errors returned by the parse entry points. `ParseError` covers
/// every syntax failure; use `parseWithDiagnostic` to recover the
/// positioned diagnostic.
pub const Error = error{ ParseError, OutOfMemory };

/// The result of a successful parse: the statements plus the arena
/// that owns them.
pub const Parsed = struct {
    arena: std.heap.ArenaAllocator,
    statements: []Statement,

    /// Release the arena and every AST node it holds.
    pub fn deinit(self: *Parsed) void {
        self.arena.deinit();
    }
};

/// Parse all statements in `source`. Empty input yields zero
/// statements. The first syntax error aborts the parse.
pub fn parse(allocator: std.mem.Allocator, source: []const u8) Error!Parsed {
    var d: Diagnostic = undefined;
    return parseWithDiagnostic(allocator, source, &d);
}

/// Parse all statements in `source`, writing the positioned
/// diagnostic to `out_diag` on failure.
pub fn parseWithDiagnostic(
    allocator: std.mem.Allocator,
    source: []const u8,
    out_diag: *Diagnostic,
) Error!Parsed {
    var arena = std.heap.ArenaAllocator.init(allocator);
    errdefer arena.deinit();
    const alloc = arena.allocator();
    const lexed = try lexer.lex(alloc, source);
    var p = parser.Parser.init(alloc, source, lexed);
    const statements = p.parseStatements() catch |err| {
        if (p.diag) |pd| out_diag.* = pd;
        return err;
    };
    return .{ .arena = arena, .statements = statements };
}

/// Parse exactly one statement. Zero statements is an `empty_input`
/// error; more than one is a `trailing_input` error.
pub fn parseOne(allocator: std.mem.Allocator, source: []const u8) Error!Parsed {
    var d: Diagnostic = undefined;
    return parseOneWithDiagnostic(allocator, source, &d);
}

/// Parse exactly one statement, writing the diagnostic on failure.
pub fn parseOneWithDiagnostic(
    allocator: std.mem.Allocator,
    source: []const u8,
    out_diag: *Diagnostic,
) Error!Parsed {
    var parsed = try parseWithDiagnostic(allocator, source, out_diag);
    if (parsed.statements.len == 0) {
        out_diag.* = .{ .span = .{ .start = 0, .len = 0 }, .kind = .empty_input };
        parsed.deinit();
        return error.ParseError;
    }
    if (parsed.statements.len > 1) {
        out_diag.* = .{
            .span = parsed.statements[1].span,
            .kind = .trailing_input,
            .expected = "end of input",
        };
        parsed.deinit();
        return error.ParseError;
    }
    return parsed;
}

/// Print one statement in canonical form.
pub fn printStatement(writer: *std.Io.Writer, stmt: *const Statement) !void {
    try printer.printStatement(writer, stmt);
}

/// Print all statements, semicolon-separated, into a new string.
pub fn printStatementsAlloc(allocator: std.mem.Allocator, stmts: []const Statement) ![]u8 {
    var aw: std.Io.Writer.Allocating = .init(allocator);
    errdefer aw.deinit();
    try printer.printStatements(&aw.writer, stmts);
    return try aw.toOwnedSlice();
}

/// Structural equality of two statements, ignoring spans.
pub fn eqlStatement(a: *const Statement, b: *const Statement) bool {
    return ast.eqlStatement(a, b);
}

test {
    std.testing.refAllDecls(@This());
}

test "parse and round-trip a select" {
    const alloc = std.testing.allocator;
    var parsed = try parse(alloc, "SELECT a, b + 1 AS c FROM t WHERE a > 2 ORDER BY c LIMIT 10");
    defer parsed.deinit();
    try std.testing.expectEqual(@as(usize, 1), parsed.statements.len);
    const printed = try printStatementsAlloc(alloc, parsed.statements);
    defer alloc.free(printed);
    var reparsed = try parse(alloc, printed);
    defer reparsed.deinit();
    try std.testing.expect(eqlStatement(&parsed.statements[0], &reparsed.statements[0]));
}

test "parse error carries a diagnostic" {
    const alloc = std.testing.allocator;
    var d: Diagnostic = undefined;
    try std.testing.expectError(
        error.ParseError,
        parseWithDiagnostic(alloc, "SELECT * FORM t", &d),
    );
    try std.testing.expectEqual(@as(u32, 9), d.span.start);
}
