//! sqlforge: SQL parsing and schema-checked query validation for Zig.
//!
//! The parser turns SQL text into a typed AST. The schema layer
//! validates parsed queries against a comptime schema derived from
//! DDL, so the failures SQLite decides at prepare time (unknown
//! tables and columns, arity errors, aggregate misuse) fail at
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
pub const utils = @import("utils");
pub const json = @import("json");
pub const dialect = @import("dialect");
/// Human-readable rendering of parse and schema
/// diagnostics: message, position, source line, and
/// caret label, as plain text.
pub const diagnostic = @import("diagnostic");
pub const walk = ast.walk;

/// The dialect a parse runs in. Selection is explicit
/// and required: accept/reject verdicts and operator
/// precedence are dialect-relative, so the parser does
/// not guess. `sqlite` validates against the SQLite
/// grammar; `postgres` fully supports PostgreSQL
/// 19.0 at the parse and prepare-stage verdict
/// boundary; `mysql` parses the partial MySQL
/// surface (see docs/grammar.md).
pub const Dialect = dialect.Mode;
/// Alias of `Dialect`, retained for callers that
/// name the selection a mode. The two names denote
/// the same type; new code should use `Dialect`.
pub const DialectMode = Dialect;

/// Options for the parse entry points. The dialect is
/// required; there is no default.
pub const ParseOptions = struct {
    dialect: Dialect,
};

// Descriptive aliases for the subsystem modules.
pub const errors = diag;
pub const lexer = lex;
pub const parser = parse_mod;
pub const printer = print_mod;

pub const Span = span.Span;
pub const Comment = lex.Comment;
pub const CommentKind = lex.CommentKind;
pub const CommentSide = lex.CommentSide;
pub const Diagnostic = errors.Diagnostic;
pub const Interner = interner.Interner;
pub const InternedId = interner.InternedId;
pub const Name = ast.Name;
pub const Statement = ast.Statement;
pub const Expr = ast.Expr;
pub const Query = ast.Query;

/// Library version, from build.zig.zon through the
/// generated build-options module (the single source
/// of the version string).
pub const version = @import("build_options").version;

/// Errors returned by the parse entry points. `ParseError` covers
/// every syntax failure; use `parseWithDiagnostic` to recover the
/// positioned diagnostic.
pub const Error = error{ ParseError, NotImplemented, OutOfMemory };

/// Reserve the allocating print writer near the
/// printed size: the statement spans cover the
/// source text the canonical form re-emits, so
/// their total (plus separators and any comment
/// text) lands within a growth step of the output
/// instead of doubling up from empty. Hand-built
/// statements with empty spans reserve the floor.
fn reservePrintCapacity(
    aw: *std.Io.Writer.Allocating,
    stmts: []const Statement,
    extra: usize,
) std.mem.Allocator.Error!void {
    var total: usize = 256 + extra;
    for (stmts) |*stmt| total += stmt.span.len + 2;
    try aw.ensureTotalCapacity(total);
}

/// The result of a successful parse: the statements, the arena
/// that owns every AST node, and the interner that owns every
/// identifier text.
pub const Parsed = struct {
    arena: std.heap.ArenaAllocator,
    interner: Interner,
    statements: []Statement,
    /// Line-start index of the source, tracked by the
    /// lexer under the shared line-break definition
    /// (CRLF, LF, and CR each count as one break).
    line_starts: []u32,
    /// Comment trivia from the source, in source
    /// order, with texts owned by the arena. Comments
    /// attach to token indices of the lexed token
    /// stream; statement-level retrieval is through
    /// the span-based helpers below.
    comments: []lex.Comment,
    /// The dialect this parse ran in. Printing uses
    /// the same dialect, so round-trips stay stable.
    dialect: Dialect,

    /// Line and column of a byte offset in the source.
    pub fn lineCol(self: *const Parsed, offset: u32) span.LineCol {
        return span.linebreak.lineColFromIndex(self.line_starts, offset);
    }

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

    /// Print all statements of this parse into a new
    /// string. Allocation failure is
    /// error.OutOfMemory: the allocating writer and
    /// the printer frame stack are the only failure
    /// sources, and both are allocation.
    pub fn printStatementsAlloc(self: *const Parsed, allocator: std.mem.Allocator) ![]u8 {
        var aw: std.Io.Writer.Allocating = .init(allocator);
        errdefer aw.deinit();
        try reservePrintCapacity(&aw, self.statements, 0);
        printer.printStatements(&aw.writer, .{ .interner = &self.interner, .mode = self.dialect, .alloc = allocator }, self.statements) catch return error.OutOfMemory;
        return try aw.toOwnedSlice();
    }

    /// Print all statements with comment trivia
    /// emitted at statement boundaries: comments
    /// before or inside a statement print ahead of it
    /// in source order, and a comment trailing a
    /// statement on its last line prints after the
    /// semicolon. Re-parsing the output yields equal
    /// statements and the same comments.
    pub fn printStatementsAllocWithComments(self: *const Parsed, allocator: std.mem.Allocator) ![]u8 {
        var aw: std.Io.Writer.Allocating = .init(allocator);
        errdefer aw.deinit();
        var comment_bytes: usize = 0;
        for (self.comments) |comment| comment_bytes += comment.text.len + 1;
        try reservePrintCapacity(&aw, self.statements, comment_bytes);
        printer.printStatements(&aw.writer, .{
            .interner = &self.interner,
            .mode = self.dialect,
            .alloc = allocator,
            .comments = self.comments,
            .line_starts = self.line_starts,
        }, self.statements) catch return error.OutOfMemory;
        return try aw.toOwnedSlice();
    }

    /// Structural equality with a statement from another parse,
    /// ignoring spans.
    pub fn eqlStatement(self: *const Parsed, a: *const Statement, other: *const Parsed, b: *const Statement) bool {
        return ast.eqlStatement(&self.interner, a, &other.interner, b);
    }
};

/// Parse all statements in `source` in the given
/// dialect. Empty input yields zero statements. The
/// first syntax error aborts the parse.
pub fn parse(allocator: std.mem.Allocator, source: []const u8, dialect_: Dialect) Error!Parsed {
    var d: Diagnostic = undefined;
    return parseWithDiagnostic(allocator, source, dialect_, &d);
}

/// Parse all statements in `source`, writing the positioned
/// diagnostic to `out_diag` on failure.
pub fn parseWithDiagnostic(
    allocator: std.mem.Allocator,
    source: []const u8,
    dialect_: Dialect,
    out_diag: *Diagnostic,
) Error!Parsed {
    return parseWithOptionsDiagnostic(allocator, source, .{ .dialect = dialect_ }, out_diag);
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
    comptime mode: Dialect,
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
    try interner_state.reserveForSource(source.len);
    const lexed = try lexer.lexWithOptions(alloc, source, lexer.Options.fromDesc(desc));
    // Comment texts borrow the source; copy them into
    // the arena so the parse outlives the source text.
    const comments = try alloc.alloc(lex.Comment, lexed.trivia.len);
    for (lexed.trivia, 0..) |c, i| {
        comments[i] = c;
        comments[i].text = try alloc.dupe(u8, c.text);
    }
    // The parser carries its frame stack inline
    // (hundreds of KiB), so it lives in the arena,
    // not on the call stack.
    const p = try alloc.create(parser.ParserFor(mode));
    p.* = parser.ParserFor(mode).init(alloc, &interner_state, source, lexed);
    const statements = p.parseStatements() catch |err| {
        if (p.diag) |pd| out_diag.* = pd;
        return err;
    };
    return .{ .arena = arena, .interner = interner_state, .statements = statements, .line_starts = lexed.line_starts, .comments = comments, .dialect = mode };
}

/// Parse exactly one statement in the given dialect.
/// Zero statements is an `empty_input` error; more
/// than one is a `trailing_input` error.
pub fn parseOne(allocator: std.mem.Allocator, source: []const u8, dialect_: Dialect) Error!Parsed {
    var d: Diagnostic = undefined;
    return parseOneWithDiagnostic(allocator, source, dialect_, &d);
}

/// Parse exactly one statement, writing the diagnostic on failure.
pub fn parseOneWithDiagnostic(
    allocator: std.mem.Allocator,
    source: []const u8,
    dialect_: Dialect,
    out_diag: *Diagnostic,
) Error!Parsed {
    return parseOneWithOptionsDiagnostic(allocator, source, .{ .dialect = dialect_ }, out_diag);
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

/// Print one statement in canonical form for a dialect
/// (precedence and spellings of that dialect). Names
/// resolve through the interner of the parse that
/// produced the statement.
pub fn printStatement(writer: *std.Io.Writer, interner_: *const Interner, dialect_: Dialect, stmt: *const Statement) !void {
    try printer.printStatement(writer, .{ .interner = interner_, .mode = dialect_ }, stmt);
}

/// Print all statements for a dialect,
/// semicolon-separated, into a new string.
pub fn printStatementsAlloc(allocator: std.mem.Allocator, interner_: *const Interner, dialect_: Dialect, stmts: []const Statement) ![]u8 {
    var aw: std.Io.Writer.Allocating = .init(allocator);
    errdefer aw.deinit();
    try reservePrintCapacity(&aw, stmts, 0);
    printer.printStatements(&aw.writer, .{ .interner = interner_, .mode = dialect_, .alloc = allocator }, stmts) catch return error.OutOfMemory;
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
    var parsed = try parse(alloc, "SELECT a, b + 1 AS c FROM t WHERE a > 2 ORDER BY c LIMIT 10", .sqlite);
    defer parsed.deinit();
    try std.testing.expectEqual(@as(usize, 1), parsed.statements.len);
    const printed = try parsed.printStatementsAlloc(alloc);
    defer alloc.free(printed);
    var reparsed = try parse(alloc, printed, .sqlite);
    defer reparsed.deinit();
    try std.testing.expect(parsed.eqlStatement(&parsed.statements[0], &reparsed, &reparsed.statements[0]));
}

test "parse error carries a diagnostic" {
    const alloc = std.testing.allocator;
    var d: Diagnostic = undefined;
    try std.testing.expectError(
        error.ParseError,
        parseWithDiagnostic(alloc, "SELECT * FORM t", .sqlite, &d),
    );
    try std.testing.expectEqual(@as(u32, 9), d.span.start);
}
