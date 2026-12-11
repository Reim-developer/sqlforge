//! Lexer-driven scanning of stored SQL text.
//!
//! The checker stores source text for generated
//! expressions, check constraints, index
//! expressions, and partial-index predicates, and
//! later re-reads that text to answer reference
//! questions: does this text mention column X (DROP
//! COLUMN integrity), which columns does this
//! generated expression read (cycle detection), and
//! what does the text become when a column is
//! renamed. Hand-rolled byte scanners answered
//! those questions before and got them wrong at the
//! edges SQL text actually has: quoted identifiers
//! were invisible (`"my col"` never counted as a
//! reference), names inside comments counted as
//! references, and long identifiers fell off a
//! fixed fold buffer.
//!
//! Every scan here tokenizes the text with the real
//! lexer first. Comments are trivia and never reach
//! the token stream, string and blob literals are
//! single tokens, and quoted identifiers decode
//! through the same unescaping the parser applies.
//! Folding goes through the dialect's allocating
//! name-key path, so no identifier length is capped.

const std = @import("std");
const lexer = @import("lex");
const span_mod = @import("span");
const mem = @import("mem");
const dialect_mod = @import("dialect.zig");

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const Dialect = dialect_mod.Dialect;

pub const ScanError = error{OutOfMemory};

/// One identifier occurrence in scanned text:
/// `text` is the decoded identifier (delimiters
/// removed, doubled delimiters unescaped), `span`
/// covers the raw token in the scanned text, and
/// `followed_by_paren` marks a function name.
pub const Ident = struct {
    span: Span,
    text: []const u8,
    quoted: bool,
    followed_by_paren: bool,
};

fn lexOptions(dialect: Dialect) lexer.Options {
    // Stored text is scanned under the dialect that
    // produced it: SQLite texts get bracket-quoted
    // identifiers and SQLite comment rules, strict
    // (PostgreSQL-modeled) texts keep the unified
    // grammar's switches.
    if (dialect.strict_types) return .{};
    return .{
        .dollar_quoting = false,
        .e_strings = false,
        .pg_operator_runs = false,
        .nested_comments = false,
        .bracket_names = true,
    };
}

fn decodeQuoted(alloc: std.mem.Allocator, token: lexer.Token) ScanError![]const u8 {
    const raw = token.text;
    if (raw.len < 2) return raw;
    const inner = raw[1 .. raw.len - 1];
    if (token.kind == .bracket_ident) return inner;
    const quote = raw[0];
    if (std.mem.indexOfScalar(u8, inner, quote) == null) return inner;
    var out: SmallVector(u8, 16) = .{};
    var i: usize = 0;
    while (i < inner.len) {
        try out.append(alloc, inner[i]);
        if (inner[i] == quote and i + 1 < inner.len and inner[i + 1] == quote) i += 1;
        i += 1;
    }
    return mem.finishSlice(alloc, u8, out.constItems());
}

/// Tokenize `text` and collect its identifier
/// occurrences in source order. Keywords lex as
/// words and are included; callers compare folded
/// keys, so a keyword only matches a column
/// actually named with that key.
pub fn scanIdents(alloc: std.mem.Allocator, dialect: Dialect, text: []const u8) ScanError![]Ident {
    const result = try lexer.lexWithOptions(alloc, text, lexOptions(dialect));
    var out: SmallVector(Ident, 8) = .{};
    for (result.tokens, 0..) |token, i| {
        const quoted = switch (token.kind) {
            .word => false,
            .quoted_ident, .bracket_ident, .backtick_ident => true,
            else => continue,
        };
        const followed = i + 1 < result.tokens.len and result.tokens[i + 1].kind == .lparen;
        try out.append(alloc, .{
            .span = token.span,
            .text = if (quoted) try decodeQuoted(alloc, token) else token.text,
            .quoted = quoted,
            .followed_by_paren = followed,
        });
    }
    return mem.finishSlice(alloc, Ident, out.constItems());
}

/// Whether `text` references the column whose match
/// key is `key`, as an identifier token. String
/// literals and comments never count; quoted
/// identifiers count by their decoded name.
pub fn referencesKey(alloc: std.mem.Allocator, dialect: Dialect, text: []const u8, key: []const u8) ScanError!bool {
    for (try scanIdents(alloc, dialect, text)) |ident| {
        const folded = try dialect.nameKeyAlloc(alloc, ident.text, ident.quoted);
        if (std.mem.eql(u8, folded, key)) return true;
    }
    return false;
}

/// Replace identifier tokens whose match key equals
/// `from_key` with `to_name`, preserving every
/// other byte of the text (spacing, literals,
/// comments) exactly.
pub fn renameKey(alloc: std.mem.Allocator, dialect: Dialect, text: []const u8, from_key: []const u8, to_name: []const u8) ScanError![]const u8 {
    var out: SmallVector(u8, 32) = .{};
    var pos: usize = 0;
    for (try scanIdents(alloc, dialect, text)) |ident| {
        const folded = try dialect.nameKeyAlloc(alloc, ident.text, ident.quoted);
        if (!std.mem.eql(u8, folded, from_key)) continue;
        for (text[pos..ident.span.start]) |c| try out.append(alloc, c);
        for (to_name) |c| try out.append(alloc, c);
        pos = ident.span.end();
    }
    for (text[pos..]) |c| try out.append(alloc, c);
    return mem.finishSlice(alloc, u8, out.constItems());
}

/// Normalize predicate text for storage: tokens are
/// joined with single spaces and ASCII case is
/// folded, except inside string and blob literals,
/// whose text is verbatim. Comments, being trivia,
/// do not survive normalization; quoted identifiers
/// keep their interior spacing. The normalized form
/// re-lexes to the same tokens, so reference scans
/// over it stay exact.
pub fn normalize(alloc: std.mem.Allocator, dialect: Dialect, text: []const u8) ScanError![]const u8 {
    const result = try lexer.lexWithOptions(alloc, text, lexOptions(dialect));
    var out: SmallVector(u8, 32) = .{};
    var first = true;
    for (result.tokens) |token| {
        if (token.kind == .eof or token.kind == .invalid) continue;
        if (!first) try out.append(alloc, ' ');
        first = false;
        switch (token.kind) {
            .string, .e_string, .dollar_string, .blob, .bit_string => {
                for (token.text) |c| try out.append(alloc, c);
            },
            else => {
                for (token.text) |c| try out.append(alloc, std.ascii.toLower(c));
            },
        }
    }
    return mem.finishSlice(alloc, u8, out.constItems());
}
