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
pub const interner = @import("interner");
pub const schema = @import("schema");
pub const dialect = @import("dialect");
pub const walk = ast.walk;

/// The dialect mode a parse runs in: `unified` (the
/// default; SQLite base plus PostgreSQL fragments),
/// `sqlite`, or `postgres`. See docs/grammar.md.
pub const DialectMode = dialect.Mode;

/// Options for the parse entry points.
pub const ParseOptions = struct {
    dialect: DialectMode = .unified,
};

// Descriptive aliases for the subsystem modules.
pub const errors = diag;
pub const lexer = lex;
pub const parser = parse_mod;
pub const printer = print_mod;

pub const Span = span.Span;
pub const Diagnostic = errors.Diagnostic;
pub const Interner = interner.Interner;
pub const InternedId = interner.InternedId;
pub const Name = ast.Name;
pub const Statement = ast.Statement;
pub const Expr = ast.Expr;
pub const Query = ast.Query;

/// Library version.
pub const version = "0.1.0";

/// Errors returned by the parse entry points. `ParseError` covers
/// every syntax failure; use `parseWithDiagnostic` to recover the
/// positioned diagnostic.
pub const Error = error{ ParseError, OutOfMemory };

/// The result of a successful parse: the statements, the arena
/// that owns every AST node, and the interner that owns every
/// identifier text.
pub const Parsed = struct {
    arena: std.heap.ArenaAllocator,
    interner: Interner,
    statements: []Statement,
    /// The dialect mode this parse ran in. Printing
    /// uses the same mode, so round-trips stay stable.
    dialect: DialectMode = .unified,

    /// Release the arena, the interner, and everything they hold.
    pub fn deinit(self: *Parsed) void {
        self.interner.deinit();
        self.arena.deinit();
    }

    /// The decoded text of a name from this parse.
    pub fn nameText(self: *const Parsed, name: Name) []const u8 {
        return self.interner.str(name.id);
    }

    /// Print one statement of this parse in canonical form.
    pub fn printStatement(self: *const Parsed, writer: *std.Io.Writer, stmt: *const Statement) !void {
        try printer.printStatement(writer, .{ .interner = &self.interner, .mode = self.dialect }, stmt);
    }

    /// Print all statements of this parse into a new string.
    pub fn printStatementsAlloc(self: *const Parsed, allocator: std.mem.Allocator) ![]u8 {
        var aw: std.Io.Writer.Allocating = .init(allocator);
        errdefer aw.deinit();
        try printer.printStatements(&aw.writer, .{ .interner = &self.interner, .mode = self.dialect }, self.statements);
        return try aw.toOwnedSlice();
    }

    /// Structural equality with a statement from another parse,
    /// ignoring spans.
    pub fn eqlStatement(self: *const Parsed, a: *const Statement, other: *const Parsed, b: *const Statement) bool {
        return ast.eqlStatement(&self.interner, a, &other.interner, b);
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
    return parseWithOptionsDiagnostic(allocator, source, .{}, out_diag);
}

/// Parse all statements in `source` with parse options
/// (dialect mode selection).
pub fn parseWithOptions(
    allocator: std.mem.Allocator,
    source: []const u8,
    options: ParseOptions,
) Error!Parsed {
    var d: Diagnostic = undefined;
    return parseWithOptionsDiagnostic(allocator, source, options, &d);
}

/// Parse all statements in `source` in an explicit
/// dialect mode.
pub fn parseWithDialect(
    allocator: std.mem.Allocator,
    source: []const u8,
    mode: DialectMode,
) Error!Parsed {
    return parseWithOptions(allocator, source, .{ .dialect = mode });
}

/// Parse with options, writing the positioned
/// diagnostic to `out_diag` on failure.
pub fn parseWithOptionsDiagnostic(
    allocator: std.mem.Allocator,
    source: []const u8,
    options: ParseOptions,
    out_diag: *Diagnostic,
) Error!Parsed {
    return switch (options.dialect) {
        inline else => |mode| try parseMode(mode, allocator, source, out_diag),
    };
}

fn parseMode(
    comptime mode: DialectMode,
    allocator: std.mem.Allocator,
    source: []const u8,
    out_diag: *Diagnostic,
) Error!Parsed {
    const desc = dialect.descForMode(mode);
    var arena = std.heap.ArenaAllocator.init(allocator);
    errdefer arena.deinit();
    const alloc = arena.allocator();
    var interner_state = Interner.init(allocator);
    errdefer interner_state.deinit();
    const lexed = try lexer.lexWithOptions(alloc, source, .{
        .dollar_quoting = desc.dollar_quoting,
        .e_strings = desc.e_strings,
    });
    var p = parser.ParserFor(mode).init(alloc, &interner_state, source, lexed);
    const statements = p.parseStatements() catch |err| {
        if (p.diag) |pd| out_diag.* = pd;
        return err;
    };
    return .{ .arena = arena, .interner = interner_state, .statements = statements, .dialect = mode };
}

/// Parse exactly one statement. Zero statements is an `empty_input`
/// error; more than one is a `trailing_input` error.
pub fn parseOne(allocator: std.mem.Allocator, source: []const u8) Error!Parsed {
    var d: Diagnostic = undefined;
    return parseOneWithDiagnostic(allocator, source, &d);
}

/// Parse exactly one statement in an explicit dialect
/// mode.
pub fn parseOneWithDialect(
    allocator: std.mem.Allocator,
    source: []const u8,
    mode: DialectMode,
) Error!Parsed {
    var d: Diagnostic = undefined;
    return parseOneWithOptionsDiagnostic(allocator, source, .{ .dialect = mode }, &d);
}

/// Parse exactly one statement, writing the diagnostic on failure.
pub fn parseOneWithDiagnostic(
    allocator: std.mem.Allocator,
    source: []const u8,
    out_diag: *Diagnostic,
) Error!Parsed {
    return parseOneWithOptionsDiagnostic(allocator, source, .{}, out_diag);
}

/// Parse exactly one statement with options, writing
/// the diagnostic on failure.
pub fn parseOneWithOptionsDiagnostic(
    allocator: std.mem.Allocator,
    source: []const u8,
    options: ParseOptions,
    out_diag: *Diagnostic,
) Error!Parsed {
    var parsed = try parseWithOptionsDiagnostic(allocator, source, options, out_diag);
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

/// Print one statement in canonical form. Names resolve through
/// the interner of the parse that produced the statement.
pub fn printStatement(writer: *std.Io.Writer, interner_: *const Interner, stmt: *const Statement) !void {
    try printer.printStatement(writer, .{ .interner = interner_ }, stmt);
}

/// Print one statement in canonical form for a dialect
/// mode (precedence and spellings of that mode).
pub fn printStatementMode(writer: *std.Io.Writer, interner_: *const Interner, mode: DialectMode, stmt: *const Statement) !void {
    try printer.printStatement(writer, .{ .interner = interner_, .mode = mode }, stmt);
}

/// Print all statements, semicolon-separated, into a new string.
pub fn printStatementsAlloc(allocator: std.mem.Allocator, interner_: *const Interner, stmts: []const Statement) ![]u8 {
    return printStatementsAllocMode(allocator, interner_, .unified, stmts);
}

/// Print all statements for a dialect mode into a new
/// string.
pub fn printStatementsAllocMode(allocator: std.mem.Allocator, interner_: *const Interner, mode: DialectMode, stmts: []const Statement) ![]u8 {
    var aw: std.Io.Writer.Allocating = .init(allocator);
    errdefer aw.deinit();
    try printer.printStatements(&aw.writer, .{ .interner = interner_, .mode = mode }, stmts);
    return try aw.toOwnedSlice();
}

/// Structural equality of two statements, ignoring spans. Each
/// statement resolves its names through its own parse's interner.
pub fn eqlStatement(a_interner: *const Interner, a: *const Statement, b_interner: *const Interner, b: *const Statement) bool {
    return ast.eqlStatement(a_interner, a, b_interner, b);
}

test {
    std.testing.refAllDecls(@This());
}

test "parse and round-trip a select" {
    const alloc = std.testing.allocator;
    var parsed = try parse(alloc, "SELECT a, b + 1 AS c FROM t WHERE a > 2 ORDER BY c LIMIT 10");
    defer parsed.deinit();
    try std.testing.expectEqual(@as(usize, 1), parsed.statements.len);
    const printed = try parsed.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    var reparsed = try parse(alloc, printed);
    defer reparsed.deinit();
    try std.testing.expect(parsed.eqlStatement(&parsed.statements[0], &reparsed, &reparsed.statements[0]));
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
