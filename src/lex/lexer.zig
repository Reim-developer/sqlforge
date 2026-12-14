//! SQL lexer: turns source text into a token array.
//!
//! The lexer is byte-oriented and total: malformed input produces an
//! `invalid` token carrying a positioned diagnostic instead of a
//! panic. Token text borrows from the source; the parser copies what
//! it keeps.

const std = @import("std");
const span_mod = @import("span");
const errors = @import("diag");
const mem = @import("mem");
const Span = span_mod.Span;
const Diagnostic = errors.Diagnostic;

/// Token classification.
const keywords_mod = @import("keywords.zig");
pub const Kind = keywords_mod.Kind;
pub const Token = keywords_mod.Token;
pub const Keyword = keywords_mod.Keyword;
pub const classifyKeyword = keywords_mod.classifyKeyword;
pub const isKeyword = keywords_mod.isKeyword;
pub const keywordText = keywords_mod.keywordText;

/// Whether a comment is a `--` line comment or a
/// `/* */` block comment.
pub const CommentKind = enum { line, block };

/// How a comment attaches to a token: `trailing` when
/// it follows the token on the same line, `leading`
/// when it precedes the token (on an earlier line, or
/// before the first token).
pub const CommentSide = enum { leading, trailing };

/// One comment, recorded as trivia. Comments never
/// enter the token stream; they attach to the token
/// at `token_index` (an index into `Result.tokens`)
/// on the given side. A leading comment before end of
/// input attaches to the `eof` token. `text` is the
/// exact source text, delimiters included; a line
/// comment's text excludes its terminating break.
pub const Comment = struct {
    kind: CommentKind,
    side: CommentSide,
    token_index: u32,
    span: Span,
    text: []const u8,
};

/// Result of lexing: the token array (always ending in `eof`, or in
/// `invalid` followed by `eof`), the first lexing diagnostic, the
/// line-start index tracked during lexing, and the comment trivia
/// in source order. The caller owns `tokens`, `line_starts`, and
/// `trivia`.
pub const Result = struct {
    tokens: []Token,
    diag: ?Diagnostic,
    line_starts: []u32,
    trivia: []Comment,

    /// Line and column of a byte offset, from the
    /// lexer's line index.
    pub fn lineCol(self: Result, offset: u32) span_mod.LineCol {
        return span_mod.linebreak.lineColFromIndex(self.line_starts, offset);
    }

    /// Iterator over the comments attached to one
    /// token on one side, in source order.
    pub const CommentIterator = struct {
        comments: []const Comment,
        pos: usize = 0,
        token_index: u32,
        side: CommentSide,

        pub fn next(self: *CommentIterator) ?Comment {
            while (self.pos < self.comments.len) {
                const c = self.comments[self.pos];
                self.pos += 1;
                if (c.token_index == self.token_index and c.side == self.side) return c;
            }
            return null;
        }
    };

    /// Comments leading the token at `token_index`.
    pub fn leadingComments(self: Result, token_index: u32) CommentIterator {
        return .{ .comments = self.trivia, .token_index = token_index, .side = .leading };
    }

    /// Comments trailing the token at `token_index`.
    pub fn trailingComments(self: Result, token_index: u32) CommentIterator {
        return .{ .comments = self.trivia, .token_index = token_index, .side = .trailing };
    }
};

/// Dialect-dependent lexing switches. The defaults
/// are the SQLite descriptor's switches, stated
/// explicitly: SQLite is the implemented dialect,
/// and bare `lex` calls lex SQLite. Dialect-aware
/// callers build options through `fromDesc` at the
/// dialect seam.
pub const Options = struct {
    /// Dollar-quoted strings ($tag$...$tag$). Without
    /// it, `$tag` lexes as a named parameter.
    dollar_quoting: bool = false,
    /// E'...' escape strings. Without it, E lexes as a
    /// word and the string as a string token.
    e_strings: bool = false,
    /// PostgreSQL operator runs: a run of operator
    /// characters lexes as one operator (with the
    /// trailing +/- rule). Without it, operators lex
    /// as SQLite's known operators only.
    pg_operator_runs: bool = false,
    /// PostgreSQL block comments nest and must
    /// terminate. Without it, a block comment ends
    /// at the first */ and an unterminated comment
    /// runs to end of input (SQLite rules).
    nested_comments: bool = false,
    /// Bracket-quoted identifiers lex raw to the
    /// closing bracket (SQLite). Without it, [ is a
    /// bracket token (subscripts, array literals).
    bracket_names: bool = true,
    /// PostgreSQL identifier rules: empty quoted
    /// identifiers reject, NUL bytes reject in any
    /// position, $n parameters are strict (no $0,
    /// no trailing identifier junk, no $name), and
    /// U& string and identifier forms lex.
    pg_identifiers: bool = false,

    /// Lexing switches from a dialect descriptor
    /// (the dialect seam's `Desc`). The lexer does
    /// not import the dialect module; any value with
    /// the descriptor's lexing fields converts.
    pub fn fromDesc(desc: anytype) Options {
        return .{
            .dollar_quoting = desc.dollar_quoting,
            .e_strings = desc.e_strings,
            .pg_operator_runs = desc.pg_operator_runs,
            .nested_comments = desc.nested_comments,
            .bracket_names = desc.bracket_names,
            .pg_identifiers = desc.pg_identifiers,
        };
    }
};

fn isSpace(c: u8) bool {
    return c == ' ' or c == '\t' or c == '\n' or c == '\r' or c == 0x0b or c == 0x0c;
}

fn isIdentStart(c: u8) bool {
    return std.ascii.isAlphabetic(c) or c == '_' or c >= 0x80;
}

fn isIdentCont(c: u8) bool {
    return std.ascii.isAlphanumeric(c) or c == '_' or c == '$' or c >= 0x80;
}

fn isOpChar(c: u8) bool {
    // Backtick is excluded: it starts a quoted
    // identifier (SQLite), so an operator run must stop
    // before it.
    return switch (c) {
        '+', '-', '*', '/', '%', '<', '>', '=', '~', '!', '@', '#', '^', '&', '|', '?' => true,
        else => false,
    };
}

/// Byte cursor over the source text. The cursor owns
/// position advancement: every lexer step that moves
/// through the input goes through these methods, so
/// position state lives in exactly one place. Local
/// index scans in the token lexers are lookahead only;
/// they commit through `advanceTo` (via `emit`/`fail`).
/// Advancement also tracks line starts under the
/// shared line-break definition (`span.linebreak`), so
/// the lexer and diagnostic rendering agree on lines.
const Cursor = struct {
    source: []const u8,
    alloc: std.mem.Allocator,
    pos: usize = 0,
    line_starts: mem.SmallVector(u32, 16) = .{},

    /// Current byte offset.
    fn position(self: *const Cursor) usize {
        return self.pos;
    }

    /// Mark the start of a token; returns its offset.
    fn startToken(self: *const Cursor) usize {
        return self.pos;
    }

    /// Byte at `off` from the current position, or null
    /// past the end of input.
    fn peek(self: *const Cursor, off: usize) ?u8 {
        const i = self.pos + off;
        if (i >= self.source.len) return null;
        return self.source[i];
    }

    /// Byte at absolute offset `i`, or null past the end.
    fn peekAt(self: *const Cursor, i: usize) ?u8 {
        if (i >= self.source.len) return null;
        return self.source[i];
    }

    /// The unconsumed remainder of the input.
    fn rest(self: *const Cursor) []const u8 {
        return self.source[self.pos..];
    }

    fn atEnd(self: *const Cursor) bool {
        return self.pos >= self.source.len;
    }

    /// Record the line starts crossed between `from`
    /// and `to`. A break split by the boundary (the CR
    /// of a CRLF consumed, the LF not yet) records when
    /// the LF is crossed, so line starts are exact.
    fn recordBreaks(self: *Cursor, from: usize, to: usize) !void {
        var i = from;
        while (i < to) {
            const len = span_mod.linebreak.breakLenAt(self.source, i);
            if (len > 0 and i + len <= to) {
                try self.line_starts.append(self.alloc, @intCast(i + len));
                i += len;
            } else {
                i += 1;
            }
        }
    }

    /// Advance by `n` bytes.
    fn bump(self: *Cursor, n: usize) !void {
        std.debug.assert(self.pos + n <= self.source.len);
        try self.recordBreaks(self.pos, self.pos + n);
        self.pos += n;
    }

    /// Advance to absolute offset `end`.
    fn advanceTo(self: *Cursor, end: usize) !void {
        std.debug.assert(end >= self.pos and end <= self.source.len);
        try self.recordBreaks(self.pos, end);
        self.pos = end;
    }

    /// Consume the rest of the input.
    fn finish(self: *Cursor) !void {
        try self.advanceTo(self.source.len);
    }

    /// Advance while `pred` accepts the current byte;
    /// returns the number of bytes consumed.
    fn eatWhile(self: *Cursor, comptime pred: fn (u8) bool) !usize {
        var n: usize = 0;
        while (self.peek(0)) |c| {
            if (!pred(c)) break;
            try self.bump(1);
            n += 1;
        }
        return n;
    }

    /// Line and column of the current position.
    fn lineCol(self: *const Cursor) span_mod.LineCol {
        return span_mod.linebreak.lineColFromIndex(self.line_starts.constItems(), @intCast(self.pos));
    }

    /// Source text from `start` to the current position.
    fn sliceFrom(self: *const Cursor, start: usize) []const u8 {
        return self.source[start..self.pos];
    }
};

const Lexer = struct {
    cursor: Cursor,
    options: Options = .{},
    tokens: mem.SmallVector(Token, 64) = .{},
    comments: mem.SmallVector(Comment, 8) = .{},
    diag: ?Diagnostic = null,

    /// Record a comment spanning `start..end` as
    /// trivia. It trails the previous token when no
    /// line break separates them; otherwise it leads
    /// the next token.
    fn recordComment(self: *Lexer, alloc: std.mem.Allocator, kind: CommentKind, start: usize, end: usize) !void {
        const items = self.tokens.constItems();
        var side: CommentSide = .leading;
        var token_index: u32 = @intCast(items.len);
        if (items.len > 0) {
            const prev_end = items[items.len - 1].span.end();
            if (!span_mod.linebreak.hasBreakBetween(self.cursor.source, prev_end, start)) {
                side = .trailing;
                token_index = @intCast(items.len - 1);
            }
        }
        try self.comments.append(alloc, .{
            .kind = kind,
            .side = side,
            .token_index = token_index,
            .span = self.span(start, end),
            .text = self.cursor.source[start..end],
        });
    }

    fn span(self: *const Lexer, start: usize, end: usize) Span {
        _ = self;
        return .{ .start = @intCast(start), .len = @intCast(end - start) };
    }

    fn fail(self: *Lexer, alloc: std.mem.Allocator, kind: errors.Kind, start: usize, end: usize) !void {
        self.diag = .{ .span = self.span(start, end), .kind = kind };
        try self.tokens.append(alloc, .{
            .kind = .invalid,
            .span = self.span(start, end),
            .text = self.cursor.source[start..end],
        });
        try self.cursor.finish();
    }

    fn emit(self: *Lexer, alloc: std.mem.Allocator, kind: Kind, start: usize, end: usize) !void {
        const text = self.cursor.source[start..end];
        try self.tokens.append(alloc, .{
            .kind = kind,
            .span = self.span(start, end),
            .text = text,
            // Classify a word once, here, so every
            // parser keyword check is a field read.
            .keyword = if (kind == .word) classifyKeyword(text) else null,
        });
        try self.cursor.advanceTo(end);
    }

    fn skipSpaceAndComments(self: *Lexer, alloc: std.mem.Allocator) !bool {
        while (true) {
            const c = self.cursor.peek(0) orelse return true;
            if (isSpace(c)) {
                try self.cursor.bump(1);
                continue;
            }
            if (c == '-' and self.cursor.peek(1) == '-') {
                const start = self.cursor.startToken();
                try self.cursor.bump(2);
                // A line comment ends at the next line
                // break (CRLF, LF, or CR).
                while (span_mod.linebreak.breakLenAt(self.cursor.source, self.cursor.position()) == 0) {
                    if (self.cursor.atEnd()) break;
                    try self.cursor.bump(1);
                }
                try self.recordComment(alloc, .line, start, self.cursor.position());
                continue;
            }
            if (c == '/' and self.cursor.peek(1) == '*') {
                const start = self.cursor.startToken();
                try self.cursor.bump(2);
                var depth: usize = 1;
                while (depth > 0) {
                    const ch = self.cursor.peek(0) orelse {
                        // SQLite accepts an unterminated
                        // comment with at least one byte of
                        // body; a bare /* at end of input
                        // is an error.
                        if (!self.options.nested_comments and self.cursor.position() > start + 2) {
                            try self.recordComment(alloc, .block, start, self.cursor.source.len);
                            return true;
                        }
                        try self.fail(alloc, .unterminated_comment, start, self.cursor.source.len);
                        return false;
                    };
                    if (self.options.nested_comments and ch == '/' and self.cursor.peek(1) == '*') {
                        depth += 1;
                        try self.cursor.bump(2);
                    } else if (ch == '*' and self.cursor.peek(1) == '/') {
                        depth -= 1;
                        try self.cursor.bump(2);
                    } else {
                        try self.cursor.bump(1);
                    }
                }
                try self.recordComment(alloc, .block, start, self.cursor.position());
                continue;
            }
            return true;
        }
    }

    fn lexQuoted(self: *Lexer, alloc: std.mem.Allocator, kind: Kind, quote: u8, err_kind: errors.Kind) !void {
        try self.lexQuotedFrom(alloc, self.cursor.startToken(), kind, quote, err_kind);
    }

    /// Lex a quoted body; the cursor sits on the
    /// opening quote and `start` is the token start
    /// (before a U& prefix, when present).
    fn lexQuotedFrom(self: *Lexer, alloc: std.mem.Allocator, start: usize, kind: Kind, quote: u8, err_kind: errors.Kind) !void {
        try self.cursor.bump(1);
        while (true) {
            const c = self.cursor.peek(0) orelse {
                try self.fail(alloc, err_kind, start, self.cursor.source.len);
                return;
            };
            if (c == quote) {
                if (self.cursor.peek(1) == quote) {
                    try self.cursor.bump(2);
                    continue;
                }
                try self.cursor.bump(1);
                // PostgreSQL rejects a zero-length
                // delimited identifier ("" and
                // U&""); the empty string literal
                // stays valid.
                if (self.options.pg_identifiers and
                    (kind == .quoted_ident or kind == .u_ident) and
                    self.cursor.position() - start == (if (kind == .u_ident) @as(usize, 4) else @as(usize, 2)))
                {
                    try self.fail(alloc, .expected_identifier, start, self.cursor.position());
                    return;
                }
                try self.emit(alloc, kind, start, self.cursor.position());
                return;
            }
            try self.cursor.bump(1);
        }
    }

    fn lexBracketIdent(self: *Lexer, alloc: std.mem.Allocator) !void {
        const start = self.cursor.startToken();
        try self.cursor.bump(1);
        while (true) {
            const c = self.cursor.peek(0) orelse {
                try self.fail(alloc, .unterminated_quoted_ident, start, self.cursor.source.len);
                return;
            };
            if (c == ']') {
                try self.cursor.bump(1);
                try self.emit(alloc, .bracket_ident, start, self.cursor.position());
                return;
            }
            try self.cursor.bump(1);
        }
    }

    fn lexEString(self: *Lexer, alloc: std.mem.Allocator) !void {
        // the cursor is at the opening quote; the E prefix is one byte back.
        const start = self.cursor.position() - 1;
        try self.cursor.bump(1);
        while (true) {
            const c = self.cursor.peek(0) orelse {
                try self.fail(alloc, .unterminated_string, start, self.cursor.source.len);
                return;
            };
            if (c == '\\') {
                try self.cursor.bump(1);
                if (self.cursor.peek(0) == null) {
                    try self.fail(alloc, .unterminated_string, start, self.cursor.source.len);
                    return;
                }
                try self.cursor.bump(1);
                continue;
            }
            if (c == '\'') {
                if (self.cursor.peek(1) == '\'') {
                    try self.cursor.bump(2);
                    continue;
                }
                try self.cursor.bump(1);
                try self.emit(alloc, .e_string, start, self.cursor.position());
                return;
            }
            try self.cursor.bump(1);
        }
    }

    fn lexBlob(self: *Lexer, alloc: std.mem.Allocator) !void {
        const start = self.cursor.position() - 1; // at X, pos at quote
        try self.cursor.bump(1);
        var digits: usize = 0;
        while (true) {
            const c = self.cursor.peek(0) orelse {
                try self.fail(alloc, .unterminated_string, start, self.cursor.source.len);
                return;
            };
            if (c == '\'') {
                try self.cursor.bump(1);
                if (digits % 2 != 0) {
                    try self.fail(alloc, .invalid_blob, start, self.cursor.position());
                    return;
                }
                try self.emit(alloc, .blob, start, self.cursor.position());
                return;
            }
            if (!std.ascii.isHex(c)) {
                try self.fail(alloc, .invalid_blob, start, self.cursor.position() + 1);
                return;
            }
            digits += 1;
            try self.cursor.bump(1);
        }
    }

    fn lexBitString(self: *Lexer, alloc: std.mem.Allocator) !void {
        const start = self.cursor.position() - 1;
        try self.cursor.bump(1);
        while (true) {
            const c = self.cursor.peek(0) orelse {
                try self.fail(alloc, .unterminated_string, start, self.cursor.source.len);
                return;
            };
            if (c == '\'') {
                try self.cursor.bump(1);
                try self.emit(alloc, .bit_string, start, self.cursor.position());
                return;
            }
            if (c != '0' and c != '1') {
                try self.fail(alloc, .invalid_character, self.cursor.position(), self.cursor.position() + 1);
                return;
            }
            try self.cursor.bump(1);
        }
    }

    fn lexDollar(self: *Lexer, alloc: std.mem.Allocator) !void {
        const start = self.cursor.startToken();
        try self.cursor.bump(1);
        // $1 positional parameter
        if (self.cursor.peek(0)) |c| {
            if (std.ascii.isDigit(c)) {
                var value: u64 = 0;
                while (self.cursor.peek(0)) |d| {
                    if (!std.ascii.isDigit(d)) break;
                    // Saturate past the PostgreSQL
                    // parameter bound; the exact
                    // value no longer matters.
                    if (value <= 2147483647) value = value * 10 + (d - '0');
                    try self.cursor.bump(1);
                }
                if (self.options.pg_identifiers) {
                    // PostgreSQL: $0 names no
                    // parameter, numbers past
                    // INT_MAX are too large, and an
                    // identifier character directly
                    // after the number is trailing
                    // junk, not an alias.
                    if (value == 0 or value > 2147483647) {
                        try self.fail(alloc, .invalid_parameter, start, self.cursor.position());
                        return;
                    }
                    if (self.cursor.peek(0)) |junk| {
                        if (isIdentStart(junk)) {
                            var end = self.cursor.position();
                            while (end < self.cursor.source.len and isIdentCont(self.cursor.source[end])) end += 1;
                            try self.cursor.advanceTo(end);
                            try self.fail(alloc, .invalid_parameter, start, end);
                            return;
                        }
                    }
                }
                try self.emit(alloc, .dollar_param, start, self.cursor.position());
                return;
            }
        }
        // $tag$...$tag$ dollar-quoted string; tag may be empty.
        var i = self.cursor.position();
        if (i < self.cursor.source.len and isIdentStart(self.cursor.source[i])) {
            i += 1;
            while (i < self.cursor.source.len and (isIdentCont(self.cursor.source[i]) and self.cursor.source[i] != '$')) i += 1;
        }
        if (!self.options.dollar_quoting) {
            // No dollar quoting in this dialect: $name
            // is a named parameter whose name is a run
            // of identifier-continuation characters
            // (a digit may start it; $ may appear in
            // it). A bare $ is an invalid token.
            var j = self.cursor.position();
            while (j < self.cursor.source.len and isIdentCont(self.cursor.source[j])) j += 1;
            if (j == self.cursor.position()) {
                try self.fail(alloc, .invalid_character, start, self.cursor.position());
                return;
            }
            try self.cursor.advanceTo(j);
            try self.emit(alloc, .dollar_param, start, self.cursor.position());
            return;
        }
        if (i >= self.cursor.source.len or self.cursor.source[i] != '$') {
            // PostgreSQL has no $name parameter: a
            // dollar sign that opens neither a
            // positional parameter nor a quoted
            // string is a syntax error at the $.
            if (self.options.pg_identifiers) {
                try self.fail(alloc, .invalid_character, start, start + 1);
                return;
            }
            // No closing $: a SQLite-style named parameter $name
            // when an identifier follows, otherwise invalid.
            if (i > self.cursor.position()) {
                try self.cursor.advanceTo(i);
                try self.emit(alloc, .dollar_param, start, self.cursor.position());
                return;
            }
            try self.fail(alloc, .invalid_character, start, self.cursor.position());
            return;
        }
        const tag = self.cursor.source[start .. i + 1]; // includes both $ delimiters
        try self.cursor.advanceTo(i + 1);
        // Search for the closing delimiter directly:
        // a body full of near-miss tag prefixes must
        // not cost a tag-length comparison per byte.
        const close = std.mem.indexOfPos(u8, self.cursor.source, self.cursor.position(), tag) orelse {
            try self.fail(alloc, .unterminated_dollar_string, start, self.cursor.source.len);
            return;
        };
        try self.cursor.advanceTo(close + tag.len);
        try self.emit(alloc, .dollar_string, start, self.cursor.position());
    }

    fn lexNumber(self: *Lexer, alloc: std.mem.Allocator) !void {
        const start = self.cursor.startToken();
        const src = self.cursor.source;
        var i = self.cursor.position();
        // Radix-prefixed integers: 0x, 0o, 0b.
        if (src[i] == '0' and i + 1 < src.len and (src[i + 1] == 'x' or src[i + 1] == 'X' or
            src[i + 1] == 'o' or src[i + 1] == 'O' or src[i + 1] == 'b' or src[i + 1] == 'B'))
        {
            const radix: u8 = switch (src[i + 1]) {
                'x', 'X' => 16,
                'o', 'O' => 8,
                else => 2,
            };
            i += 2;
            var digits: usize = 0;
            while (i < src.len and (std.ascii.isDigit(src[i]) or (radix == 16 and std.ascii.isHex(src[i])) or src[i] == '_')) {
                if (src[i] != '_') {
                    const v = std.fmt.charToDigit(src[i], radix) catch {
                        try self.fail(alloc, .invalid_number, start, i + 1);
                        return;
                    };
                    _ = v;
                    digits += 1;
                }
                i += 1;
            }
            if (digits == 0) {
                try self.fail(alloc, .invalid_number, start, i);
                return;
            }
            if (i < src.len and isIdentStart(src[i])) {
                try self.fail(alloc, .invalid_number, start, i + 1);
                return;
            }
            if (!validRadixUnderscores(src[start + 2 .. i], radix)) {
                try self.fail(alloc, .invalid_number, start, i);
                return;
            }
            try self.emit(alloc, .number, start, i);
            return;
        }
        while (i < src.len and (std.ascii.isDigit(src[i]) or src[i] == '_')) i += 1;
        if (i < src.len and src[i] == '.') {
            i += 1;
            while (i < src.len and (std.ascii.isDigit(src[i]) or src[i] == '_')) i += 1;
        }
        if (i < src.len and (src[i] == 'e' or src[i] == 'E')) {
            var j = i + 1;
            if (j < src.len and (src[j] == '+' or src[j] == '-')) j += 1;
            if (j >= src.len or !std.ascii.isDigit(src[j])) {
                try self.fail(alloc, .invalid_number, start, j);
                return;
            }
            i = j;
            while (i < src.len and (std.ascii.isDigit(src[i]) or src[i] == '_')) i += 1;
        }
        if (i < src.len and isIdentStart(src[i])) {
            try self.fail(alloc, .invalid_number, start, i + 1);
            return;
        }
        if (!validUnderscores(src[start..i])) {
            try self.fail(alloc, .invalid_number, start, i);
            return;
        }
        try self.emit(alloc, .number, start, i);
    }

    /// Underscores in numeric literals must sit
    /// between two digits (SQLite 3.47 rule): no
    /// leading, trailing, or doubled underscores in a
    /// digit group.
    fn validUnderscores(text: []const u8) bool {
        for (text, 0..) |c, idx| {
            if (c != '_') continue;
            if (idx == 0 or idx + 1 >= text.len) return false;
            if (!std.ascii.isDigit(text[idx - 1]) or !std.ascii.isDigit(text[idx + 1])) return false;
        }
        return true;
    }

    /// The same rule for radix-prefixed literals: an
    /// underscore must sit between two digits valid in
    /// the radix (hex letters count for 0x).
    fn validRadixUnderscores(text: []const u8, radix: u8) bool {
        for (text, 0..) |c, idx| {
            if (c != '_') continue;
            if (idx == 0 or idx + 1 >= text.len) return false;
            _ = std.fmt.charToDigit(text[idx - 1], radix) catch return false;
            _ = std.fmt.charToDigit(text[idx + 1], radix) catch return false;
        }
        return true;
    }

    fn lexOperator(self: *Lexer, alloc: std.mem.Allocator) !void {
        const start = self.cursor.startToken();
        if (!self.options.pg_operator_runs) {
            // SQLite lexes only its known operators:
            // longest match wins, anything else is a
            // single-character custom operator.
            const rest = self.cursor.source[start..];
            const known = [_][]const u8{
                "->>", "<=", ">=", "<>", "!=", "==", "||", "<<", ">>", "->",
            };
            for (known) |op| {
                if (std.mem.startsWith(u8, rest, op)) {
                    const kind: Kind = if (std.mem.eql(u8, op, "=="))
                        .custom_op
                    else if (std.mem.eql(u8, op, "->>"))
                        .arrow_text
                    else if (std.mem.eql(u8, op, "->"))
                        .arrow
                    else if (std.mem.eql(u8, op, "<="))
                        .le
                    else if (std.mem.eql(u8, op, ">="))
                        .ge
                    else if (std.mem.eql(u8, op, "<>") or std.mem.eql(u8, op, "!="))
                        .ne
                    else if (std.mem.eql(u8, op, "||"))
                        .concat
                    else if (std.mem.eql(u8, op, "<<"))
                        .shift_left
                    else
                        .shift_right;
                    try self.emit(alloc, kind, start, start + op.len);
                    return;
                }
            }
            const single: Kind = switch (rest[0]) {
                '+' => .plus,
                '-' => .minus,
                '*' => .star,
                '/' => .slash,
                '%' => .percent,
                '=' => .eq,
                '<' => .lt,
                '>' => .gt,
                '&' => .amp,
                '|' => .pipe,
                '~' => .tilde,
                // Any other operator character (@, #,
                // ^, ! alone, ...) is an unrecognized
                // token in SQLite.
                else => {
                    try self.fail(alloc, .invalid_character, start, start + 1);
                    return;
                },
            };
            try self.emit(alloc, single, start, start + 1);
            return;
        }
        var i = self.cursor.position();
        // Operator runs are maximal munch in PostgreSQL,
        // so -@x is the single operator -@ applied to x,
        // not negation of the absolute value, and '?'
        // is an ordinary operator character inside a
        // run: @?, @@?, and =? are single operators,
        // never an operator followed by a parameter. A
        // run stops before a comment start (-- or /*),
        // so ~--1 lexes as ~ and a comment, not a
        // chained operator.
        //
        // The scan also tracks whether the run contains
        // a special character (~ ! @ # % ^ & | ` ?), for
        // the trailing-sign rule below: a
        // multi-character operator ending in '+' or '-'
        // is only one operator when it also contains a
        // special character, otherwise the trailing
        // signs are separate. Trailing signs are not
        // special, so one bit from this single pass
        // decides the whole trim; rescanning the prefix
        // per trimmed sign would be quadratic in the
        // run length.
        var has_special = false;
        while (i < self.cursor.source.len and isOpChar(self.cursor.source[i]) and
            !(i > start and i + 1 < self.cursor.source.len and
                ((self.cursor.source[i] == '-' and self.cursor.source[i + 1] == '-') or
                    (self.cursor.source[i] == '/' and self.cursor.source[i + 1] == '*'))))
        {
            switch (self.cursor.source[i]) {
                '~', '!', '@', '#', '%', '^', '&', '|', '`', '?' => has_special = true,
                else => {},
            }
            i += 1;
        }
        if (!has_special) {
            while (i - start > 1 and
                (self.cursor.source[i - 1] == '+' or self.cursor.source[i - 1] == '-')) i -= 1;
        }
        const text = self.cursor.source[start..i];
        // PostgreSQL operator names cap at 63 bytes
        // (NAMEDATALEN - 1); longer runs reject as
        // operator too long rather than truncating.
        if (self.options.pg_identifiers and text.len > 63) {
            try self.cursor.advanceTo(i);
            try self.fail(alloc, .invalid_character, start, i);
            return;
        }
        const kind: Kind = op_kind: {
            const map = std.StaticStringMap(Kind).initComptime(.{
                .{ "+", .plus },
                .{ "-", .minus },
                .{ "*", .star },
                .{ "/", .slash },
                .{ "%", .percent },
                .{ "^", .caret },
                .{ "~", .tilde },
                .{ "&", .amp },
                .{ "|", .pipe },
                .{ "||", .concat },
                .{ "=", .eq },
                .{ "!=", .ne },
                .{ "<>", .ne },
                .{ "<", .lt },
                .{ ">", .gt },
                .{ "<=", .le },
                .{ ">=", .ge },
                .{ "<<", .shift_left },
                .{ ">>", .shift_right },
                .{ "->", .arrow },
                .{ "->>", .arrow_text },
                .{ "#>", .hash_arrow },
                .{ "#>>", .hash_arrow_text },
                .{ "@>", .at_gt },
                .{ "<@", .lt_at },
                .{ "@@", .at_at },
                .{ "~*", .tilde_star },
                .{ "!~", .bang_tilde },
                .{ "!~*", .bang_tilde_star },
                .{ "^@", .caret_at },
                .{ "?|", .question_pipe },
                .{ "?&", .question_amp },
                .{ "|/", .sqrt_op },
                .{ "||/", .cbrt_op },
            });
            break :op_kind map.get(text) orelse .custom_op;
        };
        try self.emit(alloc, kind, start, i);
    }

    const PrefixedLiteral = enum { e_string, blob, bit_string };

    /// The prefixed literal starting at the current
    /// position, if any: E'...', X'...', or B'...'.
    fn prefixedLiteral(self: *const Lexer, c: u8) ?PrefixedLiteral {
        if (self.cursor.peek(1) != '\'') return null;
        return switch (std.ascii.toLower(c)) {
            'e' => if (self.options.e_strings) .e_string else null,
            'x' => .blob,
            'b' => .bit_string,
            else => null,
        };
    }

    fn next(self: *Lexer, alloc: std.mem.Allocator) !void {
        if (!try self.skipSpaceAndComments(alloc)) return;
        const start = self.cursor.startToken();
        const c = self.cursor.peek(0) orelse {
            try self.emit(alloc, .eof, start, start);
            return;
        };
        switch (c) {
            '(' => try self.emit(alloc, .lparen, start, start + 1),
            ')' => try self.emit(alloc, .rparen, start, start + 1),
            '[' => {
                if (self.options.bracket_names) {
                    var i = start + 1;
                    while (i < self.cursor.source.len and self.cursor.source[i] != ']') i += 1;
                    if (i >= self.cursor.source.len) {
                        try self.fail(alloc, .unterminated_quoted_ident, start, self.cursor.source.len);
                        return;
                    }
                    try self.emit(alloc, .bracket_ident, start, i + 1);
                } else {
                    try self.emit(alloc, .lbracket, start, start + 1);
                }
            },
            ']' => try self.emit(alloc, .rbracket, start, start + 1),
            ',' => try self.emit(alloc, .comma, start, start + 1),
            ';' => try self.emit(alloc, .semicolon, start, start + 1),
            '?' => {
                // ?| and ?& are single operators; a bare ? is a
                // parameter placeholder or the key-exists operator.
                // In PostgreSQL a '?' followed by an operator
                // character starts a maximal-munch operator run
                // (??, ?@, ...), as in any other position.
                if (self.cursor.peek(1) == '|' or self.cursor.peek(1) == '&' or
                    (self.options.pg_operator_runs and
                        self.cursor.peek(1) != null and
                        isOpChar(self.cursor.peek(1).?)))
                {
                    try self.lexOperator(alloc);
                } else {
                    try self.emit(alloc, .question, start, start + 1);
                }
            },
            '.' => {
                if (self.cursor.peek(1)) |n| {
                    if (std.ascii.isDigit(n)) {
                        try self.lexNumber(alloc);
                        return;
                    }
                }
                try self.emit(alloc, .dot, start, start + 1);
            },
            ':' => {
                switch (self.cursor.peek(1) orelse 0) {
                    ':' => try self.emit(alloc, .colon_colon, start, start + 2),
                    '=' => try self.emit(alloc, .colon_eq, start, start + 2),
                    else => |n| {
                        // SQLite parameters allow a
                        // digit start (:1) and an
                        // identifier start (:name).
                        // PostgreSQL has no colon
                        // parameter: the colon is the
                        // slice separator, so 1:CAST
                        // lexes as colon then word.
                        if (!self.options.pg_operator_runs and n != 0 and
                            (isIdentStart(n) or isIdentCont(n)))
                        {
                            try self.cursor.bump(1);
                            _ = try self.cursor.eatWhile(isIdentCont);
                            try self.emit(alloc, .colon_param, start, self.cursor.position());
                        } else {
                            try self.emit(alloc, .colon, start, start + 1);
                        }
                    },
                }
            },
            '=' => {
                if (self.cursor.peek(1) == '>') {
                    try self.emit(alloc, .fat_arrow, start, start + 2);
                } else {
                    try self.lexOperator(alloc);
                }
            },
            '@' => {
                if (self.cursor.peek(1)) |n| {
                    // SQLite parameters allow a digit
                    // start (@1) and an identifier start
                    // (@name). PostgreSQL has no @
                    // parameter: @x is the prefix
                    // absolute-value operator applied
                    // to x, and @1 likewise.
                    if (!self.options.pg_operator_runs and
                        (isIdentStart(n) or isIdentCont(n)))
                    {
                        try self.cursor.bump(1);
                        _ = try self.cursor.eatWhile(isIdentCont);
                        try self.emit(alloc, .at_param, start, self.cursor.position());
                        return;
                    }
                }
                try self.lexOperator(alloc);
            },
            '$' => try self.lexDollar(alloc),
            '\'' => try self.lexQuoted(alloc, .string, '\'', .unterminated_string),
            '"' => try self.lexQuoted(alloc, .quoted_ident, '"', .unterminated_quoted_ident),
            '`' => try self.lexQuoted(alloc, .backtick_ident, '`', .unterminated_quoted_ident),
            else => {
                if (std.ascii.isDigit(c)) {
                    try self.lexNumber(alloc);
                } else if (isIdentStart(c)) {
                    // U&'...' and U&"..." Unicode
                    // escape forms (PostgreSQL). The
                    // prefix is exactly U& with the
                    // quote adjacent.
                    if (self.options.pg_identifiers and (c == 'u' or c == 'U') and
                        self.cursor.peek(1) == '&' and
                        (self.cursor.peek(2) == '\'' or self.cursor.peek(2) == '"'))
                    {
                        const quote = self.cursor.peek(2).?;
                        try self.cursor.bump(2);
                        try self.lexQuotedFrom(
                            alloc,
                            start,
                            if (quote == '\'') .u_string else .u_ident,
                            quote,
                            if (quote == '\'') .unterminated_string else .unterminated_quoted_ident,
                        );
                        return;
                    }
                    if (self.prefixedLiteral(c)) |kind| {
                        try self.cursor.bump(1);
                        switch (kind) {
                            .e_string => try self.lexEString(alloc),
                            .blob => try self.lexBlob(alloc),
                            .bit_string => try self.lexBitString(alloc),
                        }
                        return;
                    }
                    try self.cursor.bump(1);
                    _ = try self.cursor.eatWhile(isIdentCont);
                    try self.emit(alloc, .word, start, self.cursor.position());
                } else if (isOpChar(c)) {
                    try self.lexOperator(alloc);
                } else {
                    try self.fail(alloc, .invalid_character, start, start + 1);
                }
            },
        }
    }
};

/// Lex the whole source. On failure the token array holds the valid
/// prefix, an `invalid` token at the failure point, and `eof`; the
/// diagnostic describes the failure.
pub fn lex(allocator: std.mem.Allocator, source: []const u8) !Result {
    return lexWithOptions(allocator, source, .{});
}

/// Lex with dialect-dependent switches.
pub fn lexWithOptions(allocator: std.mem.Allocator, source: []const u8, options: Options) !Result {
    // PostgreSQL rejects a NUL byte in any position
    // (identifier, literal, comment, or bare): text
    // values cannot contain it in any encoding. The
    // scan is one memchr pass; the diagnostic points
    // at the first NUL.
    if (options.pg_identifiers) {
        if (std.mem.indexOfScalar(u8, source, 0)) |nul| {
            const tokens = try allocator.alloc(Token, 2);
            errdefer allocator.free(tokens);
            tokens[0] = .{
                .kind = .invalid,
                .span = .{ .start = @intCast(nul), .len = 1 },
                .text = source[nul .. nul + 1],
            };
            tokens[1] = .{
                .kind = .eof,
                .span = .{ .start = @intCast(source.len), .len = 0 },
                .text = "",
            };
            var starts: mem.SmallVector(u32, 16) = .{};
            errdefer starts.deinit(allocator);
            try starts.append(allocator, 0);
            var i: usize = 0;
            while (i < nul) {
                const len = span_mod.linebreak.breakLenAt(source, i);
                if (len > 0 and i + len <= nul) {
                    try starts.append(allocator, @intCast(i + len));
                    i += len;
                } else {
                    i += 1;
                }
            }
            const line_starts = try mem.finishSlice(allocator, u32, starts.constItems());
            starts.deinit(allocator);
            return .{
                .tokens = tokens,
                .diag = .{
                    .span = .{ .start = @intCast(nul), .len = 1 },
                    .kind = .invalid_character,
                },
                .line_starts = line_starts,
                .trivia = &.{},
            };
        }
    }
    var lexer: Lexer = .{ .cursor = .{ .source = source, .alloc = allocator }, .options = options };
    errdefer lexer.tokens.deinit(allocator);
    errdefer lexer.comments.deinit(allocator);
    errdefer lexer.cursor.line_starts.deinit(allocator);
    try lexer.cursor.line_starts.append(allocator, 0);
    while (true) {
        try lexer.next(allocator);
        const last = lexer.tokens.constItems()[lexer.tokens.len - 1];
        if (last.kind == .eof) break;
        if (last.kind == .invalid) {
            try lexer.tokens.append(allocator, .{
                .kind = .eof,
                .span = .{ .start = @intCast(source.len), .len = 0 },
                .text = "",
            });
            break;
        }
    }
    const tokens = try mem.finishSlice(allocator, Token, lexer.tokens.constItems());
    lexer.tokens.deinit(allocator);
    const line_starts = try mem.finishSlice(allocator, u32, lexer.cursor.line_starts.constItems());
    lexer.cursor.line_starts.deinit(allocator);
    const trivia = try mem.finishSlice(allocator, Comment, lexer.comments.constItems());
    lexer.comments.deinit(allocator);
    return .{
        .tokens = tokens,
        .diag = lexer.diag,
        .line_starts = line_starts,
        .trivia = trivia,
    };
}

const testing = std.testing;

/// The PostgreSQL descriptor's lexing switches,
/// stated literally: the lexer does not import the
/// dialect module.
const pg_options: Options = .{
    .dollar_quoting = true,
    .e_strings = true,
    .pg_operator_runs = true,
    .nested_comments = true,
    .bracket_names = false,
    .pg_identifiers = true,
};

fn kindsOf(source: []const u8) ![]Kind {
    return kindsOfOpts(source, .{});
}

fn kindsOfOpts(source: []const u8, options: Options) ![]Kind {
    const alloc = testing.allocator;
    const res = try lexWithOptions(alloc, source, options);
    defer alloc.free(res.tokens);
    defer alloc.free(res.line_starts);
    defer alloc.free(res.trivia);
    var out = try alloc.alloc(Kind, res.tokens.len);
    for (res.tokens, 0..) |t, i| out[i] = t.kind;
    return out;
}

test "cursor advancement" {
    var c: Cursor = .{ .source = "ab12 cd", .alloc = testing.allocator };
    defer c.line_starts.deinit(testing.allocator);
    try c.line_starts.append(testing.allocator, 0);
    try testing.expectEqual(@as(usize, 0), c.startToken());
    _ = try c.eatWhile(isIdentCont);
    try testing.expectEqualStrings("ab12", c.sliceFrom(0));
    try testing.expectEqual(@as(?u8, ' '), c.peek(0));
    try c.bump(1);
    try c.advanceTo(7);
    try testing.expect(c.atEnd());
    try c.finish();
    try testing.expectEqual(@as(?u8, null), c.peek(0));
}

test "lexer line index tracks all break forms" {
    const alloc = testing.allocator;
    const src = "SELECT a\r\nFROM t\rWHERE x\n= 1";
    const res = try lex(alloc, src);
    defer alloc.free(res.tokens);
    defer alloc.free(res.line_starts);
    defer alloc.free(res.trivia);
    try testing.expectEqualSlices(u32, &.{ 0, 10, 17, 25 }, res.line_starts);
    var off: u32 = 0;
    while (off <= src.len) : (off += 1) {
        try testing.expectEqual(span_mod.lineCol(src, off), res.lineCol(off));
    }
}

test "lexer basic tokens" {
    const ks = try kindsOf("SELECT a, 'x''y', 1.5e3, 0x1F FROM t WHERE a >= ?");
    defer testing.allocator.free(ks);
    try testing.expectEqualSlices(Kind, &.{
        .word, .word, .comma, .string, .comma, .number,   .comma, .number,
        .word, .word, .word,  .word,   .ge,    .question, .eof,
    }, ks);
}

test "lexer prefixed literals and dollar quoting" {
    const ks = try kindsOfOpts("E'a\\n' X'0A' B'101' $$body$$ $tag$x$tag$ $1 :nm @nm", pg_options);
    defer testing.allocator.free(ks);
    // PostgreSQL has no colon or at-sign parameter:
    // :nm lexes as the slice colon and a word, @nm
    // as the prefix operator and a word.
    try testing.expectEqualSlices(Kind, &.{
        .e_string,     .blob,  .bit_string, .dollar_string, .dollar_string,
        .dollar_param, .colon, .word,       .custom_op,     .word,
        .eof,
    }, ks);
}

test "lexer comment trivia" {
    const alloc = testing.allocator;
    const src = "-- lead\nSELECT a /* mid */ FROM t -- trail\n/* own */ WHERE a > 1";
    const res = try lex(alloc, src);
    defer alloc.free(res.tokens);
    defer alloc.free(res.line_starts);
    defer alloc.free(res.trivia);
    try testing.expectEqual(@as(usize, 4), res.trivia.len);
    // -- lead leads token 0 (SELECT).
    try testing.expectEqual(CommentKind.line, res.trivia[0].kind);
    try testing.expectEqual(CommentSide.leading, res.trivia[0].side);
    try testing.expectEqual(@as(u32, 0), res.trivia[0].token_index);
    try testing.expectEqualStrings("-- lead", res.trivia[0].text);
    // /* mid */ trails token 1 (a) on the same line.
    try testing.expectEqual(CommentKind.block, res.trivia[1].kind);
    try testing.expectEqual(CommentSide.trailing, res.trivia[1].side);
    try testing.expectEqual(@as(u32, 1), res.trivia[1].token_index);
    // -- trail trails token 3 (t).
    try testing.expectEqual(CommentSide.trailing, res.trivia[2].side);
    try testing.expectEqual(@as(u32, 3), res.trivia[2].token_index);
    // /* own */ leads token 4 (WHERE) across a break.
    try testing.expectEqual(CommentSide.leading, res.trivia[3].side);
    try testing.expectEqual(@as(u32, 4), res.trivia[3].token_index);
    var it = res.trailingComments(1);
    try testing.expectEqualStrings("/* mid */", it.next().?.text);
    try testing.expect(it.next() == null);
}

test "lexer nested comment" {
    const ks = try kindsOfOpts("a /* outer /* inner */ still */ b", pg_options);
    defer testing.allocator.free(ks);
    try testing.expectEqualSlices(Kind, &.{ .word, .word, .eof }, ks);
}

test "lexer errors are values" {
    const alloc = testing.allocator;
    const res = try lex(alloc, "SELECT 'oops");
    defer alloc.free(res.tokens);
    defer alloc.free(res.line_starts);
    defer alloc.free(res.trivia);
    try testing.expect(res.diag != null);
    try testing.expectEqual(errors.Kind.unterminated_string, res.diag.?.kind);
    try testing.expectEqual(Kind.invalid, res.tokens[res.tokens.len - 2].kind);
}

test "lexer operators" {
    const ks = try kindsOfOpts("a->'b'->>'c' #> '{x}' @> y::int a+-b", pg_options);
    defer testing.allocator.free(ks);
    try testing.expectEqualSlices(Kind, &.{
        .word,   .arrow, .string, .arrow_text,  .string, .hash_arrow,
        .string, .at_gt, .word,   .colon_colon, .word,   .word,
        .plus,   .minus, .word,   .eof,
    }, ks);
}

test "keyword classification" {
    try testing.expectEqual(Keyword.select, classifyKeyword("SeLeCt").?);
    try testing.expectEqual(Keyword.and_, classifyKeyword("AND").?);
    try testing.expectEqual(Keyword.union_, classifyKeyword("union").?);
    try testing.expectEqual(Keyword.escape, classifyKeyword("ESCAPE").?);
    try testing.expectEqual(Keyword.like, classifyKeyword("Like").?);
    try testing.expect(classifyKeyword("banana") == null);
    try testing.expect(classifyKeyword("current_timestamp") == .current_timestamp);
}

test "word tokens carry the cached keyword" {
    const alloc = testing.allocator;
    const res = try lex(alloc, "SeLeCt banana \"from\" 1");
    defer alloc.free(res.tokens);
    defer alloc.free(res.line_starts);
    defer alloc.free(res.trivia);
    try testing.expectEqual(@as(?Keyword, .select), res.tokens[0].keyword);
    try testing.expect(isKeyword(res.tokens[0], .select));
    try testing.expect(!isKeyword(res.tokens[0], .from));
    // A non-keyword word and non-word kinds cache null.
    try testing.expectEqual(@as(?Keyword, null), res.tokens[1].keyword);
    try testing.expectEqual(@as(?Keyword, null), res.tokens[2].keyword);
    try testing.expectEqual(@as(?Keyword, null), res.tokens[3].keyword);
    try testing.expectEqual(@as(?Keyword, null), res.tokens[4].keyword);
    // The cached keyword fits the token's existing
    // padding on 64-bit targets: no size growth.
    if (@sizeOf(usize) == 8) {
        try testing.expectEqual(@as(usize, 32), @sizeOf(Token));
    }
}
