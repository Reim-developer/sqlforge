//! Identifier parsing: strict and loose names,
//! qualified names, and the dialect identifier forms
//! (quoted, backtick, bracket, string-literal names).

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const errors = @import("diag");
const interner_mod = @import("interner");
const mem = @import("mem");
const parser_mod = @import("parser.zig");
const SmallVector = mem.SmallVector;
const Span = ast.Span;
const Token = lexer.Token;
const Keyword = lexer.Keyword;
const Diagnostic = errors.Diagnostic;
const Error = parser_mod.Error;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

/// Decode a quoted token body, collapsing doubled
/// quote characters. Shared by identifier and string
/// decoding.
pub fn unescapeQuoted(self: anytype, tok: Token, quote: u8) Error![]const u8 {
    const raw = tok.text[1 .. tok.text.len - 1];
    if (std.mem.indexOfScalar(u8, raw, quote) == null) return try self.dupe(raw);
    var out: std.ArrayList(u8) = .empty;
    var i: usize = 0;
    while (i < raw.len) {
        if (raw[i] == quote and i + 1 < raw.len and raw[i + 1] == quote) {
            try out.append(self.arena, quote);
            i += 2;
        } else {
            try out.append(self.arena, raw[i]);
            i += 1;
        }
    }
    return try out.toOwnedSlice(self.arena);
}

pub fn parseBracketName(self: anytype) Error!Name {
    const open = self.cur();
    std.debug.assert(open.kind == .lbracket);
    const close = std.mem.indexOfScalarPos(u8, self.source, open.span.end(), ']') orelse {
        return self.failAt(open.span, .unterminated_quoted_ident, "");
    };
    const span: Span = .{ .start = open.span.start, .len = @intCast(close + 1 - open.span.start) };
    // Skip every token that starts inside the brackets.
    while (self.cur().span.start <= close and !self.atEof()) {
        _ = self.advance();
    }
    return try self.internName(span, self.source[open.span.end()..close]);
}

pub fn atNameStart(self: anytype) bool {
    return switch (self.cur().kind) {
        .quoted_ident => true,
        // Backtick and bracket identifiers are
        // SQLite forms.
        .backtick_ident, .lbracket, .bracket_ident => @TypeOf(self.*).dialect_desc.sqlite_fragments,
        .word => {
            const kw = self.curKw() orelse return true;
            return !@TypeOf(self.*).isHardReserved(kw);
        },
        else => false,
    };
}

/// Shared name parser. Strict positions reject
/// hard-reserved words; loose positions (after a dot,
/// aliases, function names) accept any word.
fn parseNameImpl(self: anytype, comptime loose: bool) Error!Name {
    const t = self.cur();
    switch (t.kind) {
        .word => {
            if (!loose) {
                if (self.curKw()) |kw| {
                    if (@TypeOf(self.*).isHardReserved(kw)) return self.fail(.expected_identifier, "");
                }
            }
            _ = self.advance();
            return try self.internName(t.span, t.text);
        },
        .quoted_ident => {
            _ = self.advance();
            return try self.internName(t.span, try self.unescapeQuoted(t, '"'));
        },
        .backtick_ident => {
            if (!@TypeOf(self.*).dialect_desc.sqlite_fragments) return self.fail(.expected_identifier, "");
            _ = self.advance();
            return try self.internName(t.span, try self.unescapeQuoted(t, '`'));
        },
        .lbracket => {
            if (!@TypeOf(self.*).dialect_desc.sqlite_fragments) return self.fail(.expected_identifier, "");
            return try self.parseBracketName();
        },
        .bracket_ident => {
            if (!@TypeOf(self.*).dialect_desc.sqlite_fragments) return self.fail(.expected_identifier, "");
            _ = self.advance();
            return try self.internName(t.span, t.text[1 .. t.text.len - 1]);
        },
        else => return self.fail(.expected_identifier, ""),
    }
}

/// Parse an identifier in a strict position.
pub fn parseName(self: anytype) Error!Name {
    return parseNameImpl(self, false);
}

/// Parse an identifier in a loose position (after a
/// dot, alias, function name): any word is accepted.
pub fn parseNameLoose(self: anytype) Error!Name {
    return parseNameImpl(self, true);
}

/// Parse a name, also accepting a string literal as
/// SQLite's nm rule does in DDL and table positions.
pub fn parseNameOrString(self: anytype) Error!Name {
    const t = self.cur();
    // String-literal names are a SQLite form.
    if (t.kind == .string and @TypeOf(self.*).dialect_desc.sqlite_fragments) {
        _ = self.advance();
        return try self.internName(t.span, try self.decodeString(t));
    }
    return try self.parseName();
}

/// True when the token at the given offset can start a
/// strict name (a non-reserved word or a quoted name).
pub fn peekNameStart(self: anytype, offset: usize) bool {
    const t = self.peek(offset);
    return switch (t.kind) {
        .quoted_ident => true,
        .backtick_ident, .lbracket, .bracket_ident => @TypeOf(self.*).dialect_desc.sqlite_fragments,
        .word => {
            const kw = lexer.classifyKeyword(t.text) orelse return true;
            return !@TypeOf(self.*).isHardReserved(kw);
        },
        else => false,
    };
}

pub fn atLooseNameStart(self: anytype) bool {
    return switch (self.cur().kind) {
        .word, .quoted_ident => true,
        .backtick_ident, .lbracket, .bracket_ident => @TypeOf(self.*).dialect_desc.sqlite_fragments,
        else => false,
    };
}

/// Shared dotted-name builder: first part from
/// `first_fn`, later parts from `rest_fn`, stopping
/// before a dot that introduces a star when
/// `stop_at_star` holds.
fn parseQualifiedImpl(
    self: anytype,
    comptime first_fn: anytype,
    comptime rest_fn: anytype,
    comptime stop_at_star: bool,
) Error!QualifiedName {
    const first = try first_fn(self);
    var parts: SmallVector(Name, 2) = .{};
    try parts.append(self.arena, first);
    while (self.at(.dot)) {
        if (stop_at_star and self.peek(1).kind == .star) break;
        _ = self.advance();
        try parts.append(self.arena, try rest_fn(self));
    }
    const owned = parts;
    return .{
        .span = owned.constItems()[0].span.join(owned.constItems()[owned.len - 1].span),
        .parts = owned,
    };
}

/// Parse a dotted name. The first component is strict,
/// later components may be string literals (SQLite
/// nm), as in t.'a'. A dot before a star is left for
/// callers that allow qualified stars.
pub fn parseQualifiedName(self: anytype) Error!QualifiedName {
    return parseQualifiedImpl(self, parseName, parseNameOrString, true);
}

/// Parse a dotted name with all components loose
/// (function names).
pub fn parseQualifiedNameLoose(self: anytype) Error!QualifiedName {
    return parseQualifiedImpl(self, parseNameLoose, parseNameLoose, true);
}

/// Parse a qualified name whose parts may be string
/// literals, as SQLite's nm rule allows.
pub fn parseQualifiedNameOrString(self: anytype) Error!QualifiedName {
    return parseQualifiedImpl(self, parseNameOrString, parseNameOrString, false);
}
