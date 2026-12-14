//! Literal decoding: string, E-string, dollar-quoted
//! string, and blob token bodies to values.

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const errors = @import("diag");
const interner_mod = @import("interner");
const mem = @import("mem");
const parser_mod = @import("parser.zig");
const Token = lexer.Token;
const Error = parser_mod.Error;

pub fn decodeString(self: anytype, tok: Token) Error![]const u8 {
    if (@TypeOf(self.*).dialect_desc.mysql_strings) return decodeMysqlString(self, tok);
    return self.unescapeQuoted(tok, '\'');
}

/// Decode a MySQL single- or double-quoted string:
/// backslash escapes and doubled quote escapes.
/// Unknown escapes drop the backslash, except
/// \% and \_ keep it (LIKE pattern escapes).
fn decodeMysqlString(self: anytype, tok: Token) Error![]const u8 {
    const quote = tok.text[0];
    const raw = tok.text[1 .. tok.text.len - 1];
    var out: std.ArrayList(u8) = .empty;
    var i: usize = 0;
    while (i < raw.len) {
        const c = raw[i];
        if (c == quote and i + 1 < raw.len and raw[i + 1] == quote) {
            try out.append(self.arena, quote);
            i += 2;
            continue;
        }
        if (c != '\\' or i + 1 >= raw.len) {
            try out.append(self.arena, c);
            i += 1;
            continue;
        }
        const e = raw[i + 1];
        i += 2;
        switch (e) {
            '0' => try out.append(self.arena, 0),
            'b' => try out.append(self.arena, 0x08),
            'n' => try out.append(self.arena, '\n'),
            'r' => try out.append(self.arena, '\r'),
            't' => try out.append(self.arena, '\t'),
            'Z' => try out.append(self.arena, 0x1a),
            '%', '_' => {
                try out.append(self.arena, '\\');
                try out.append(self.arena, e);
            },
            else => try out.append(self.arena, e),
        }
    }
    return try out.toOwnedSlice(self.arena);
}

/// True when the gap between two string literals
/// carries a line break outside a block comment:
/// PostgreSQL concatenates plain string constants
/// separated by a newline (a line comment ends in
/// one; a newline inside a block comment does not
/// count).
fn gapHasBreak(source: []const u8, from: usize, to: usize) bool {
    var i = from;
    while (i < to) {
        if (source[i] == '\n' or source[i] == '\r') return true;
        if (source[i] == '-' and i + 1 < to and source[i + 1] == '-') {
            // A line comment runs to its break.
            while (i < to and source[i] != '\n' and source[i] != '\r') i += 1;
            continue;
        }
        if (source[i] == '/' and i + 1 < to and source[i + 1] == '*') {
            var depth: usize = 1;
            i += 2;
            while (i < to and depth > 0) {
                if (source[i] == '/' and i + 1 < to and source[i + 1] == '*') {
                    depth += 1;
                    i += 2;
                } else if (source[i] == '*' and i + 1 < to and source[i + 1] == '/') {
                    depth -= 1;
                    i += 2;
                } else {
                    i += 1;
                }
            }
            continue;
        }
        i += 1;
    }
    return false;
}

/// Decode a plain string literal plus any following
/// plain literals PostgreSQL concatenates across a
/// newline. The caller has advanced past `tok`.
/// Other quoting forms never concatenate.
pub fn decodeStringConcat(self: anytype, tok: Token) Error![]const u8 {
    var value = try decodeString(self, tok);
    if (@TypeOf(self.*).dialect_desc.mysql_strings) {
        while (self.cur().kind == .string) {
            const next = self.advance();
            const piece = try decodeString(self, next);
            value = try std.mem.concat(self.arena, u8, &.{ value, piece });
        }
        return value;
    }
    if (!@TypeOf(self.*).dialect_desc.pg_identifiers) return value;
    var end = tok.span.end();
    while (self.cur().kind == .string and
        gapHasBreak(self.source, end, self.cur().span.start))
    {
        const next = self.advance();
        const piece = try decodeString(self, next);
        value = try std.mem.concat(self.arena, u8, &.{ value, piece });
        end = next.span.end();
    }
    return value;
}

pub fn decodeEString(self: anytype, tok: Token) Error![]const u8 {
    const raw = tok.text[2 .. tok.text.len - 1];
    var out: std.ArrayList(u8) = .empty;
    var i: usize = 0;
    while (i < raw.len) {
        const c = raw[i];
        if (c == '\'' and i + 1 < raw.len and raw[i + 1] == '\'') {
            try out.append(self.arena, '\'');
            i += 2;
            continue;
        }
        if (c != '\\') {
            try out.append(self.arena, c);
            i += 1;
            continue;
        }
        i += 1;
        if (i >= raw.len) break;
        const e = raw[i];
        i += 1;
        switch (e) {
            'n' => try out.append(self.arena, '\n'),
            't' => try out.append(self.arena, '\t'),
            'r' => try out.append(self.arena, '\r'),
            'b' => try out.append(self.arena, 0x08),
            'f' => try out.append(self.arena, 0x0c),
            '\\' => try out.append(self.arena, '\\'),
            '\'' => try out.append(self.arena, '\''),
            '"' => try out.append(self.arena, '"'),
            'x' => {
                var value: u32 = 0;
                var digits: usize = 0;
                while (digits < 2 and i < raw.len and std.ascii.isHex(raw[i])) {
                    value = value * 16 + (std.fmt.charToDigit(raw[i], 16) catch unreachable);
                    i += 1;
                    digits += 1;
                }
                if (digits == 0) return self.failAt(tok.span, .invalid_escape, "");
                // A decoded NUL is invalid in every
                // PostgreSQL encoding.
                if (value == 0) return self.failAt(tok.span, .invalid_escape, "");
                try out.append(self.arena, @intCast(value));
            },
            'u', 'U' => {
                const want: usize = if (e == 'u') 4 else 8;
                var value: u32 = 0;
                var digits: usize = 0;
                while (digits < want and i < raw.len and std.ascii.isHex(raw[i])) {
                    value = value * 16 + (std.fmt.charToDigit(raw[i], 16) catch unreachable);
                    i += 1;
                    digits += 1;
                }
                if (digits != want) return self.failAt(tok.span, .invalid_escape, "");
                if (value == 0 or value > 0x10FFFF or (value >= 0xD800 and value <= 0xDFFF))
                    return self.failAt(tok.span, .invalid_escape, "");
                var buf: [4]u8 = undefined;
                const n = std.unicode.utf8Encode(@intCast(value), &buf) catch
                    return self.failAt(tok.span, .invalid_escape, "");
                try out.appendSlice(self.arena, buf[0..n]);
            },
            '0'...'7' => {
                var value: u32 = e - '0';
                var digits: usize = 1;
                while (digits < 3 and i < raw.len and raw[i] >= '0' and raw[i] <= '7') {
                    value = value * 8 + (raw[i] - '0');
                    i += 1;
                    digits += 1;
                }
                if (value == 0 or value > 255) return self.failAt(tok.span, .invalid_escape, "");
                try out.append(self.arena, @intCast(value));
            },
            else => try out.append(self.arena, e),
        }
    }
    return try out.toOwnedSlice(self.arena);
}

pub fn decodeDollarString(self: anytype, tok: Token) Error![]const u8 {
    const text = tok.text;
    // Opening delimiter: $tag$ up to and including the second $.
    var i: usize = 1;
    while (text[i] != '$') i += 1;
    const open_len = i + 1;
    return try self.dupe(text[open_len .. text.len - open_len]);
}

pub fn decodeBlob(self: anytype, tok: Token) Error![]const u8 {
    const raw = tok.text[2 .. tok.text.len - 1];
    const out = try self.arena.alloc(u8, raw.len / 2);
    var i: usize = 0;
    while (i < out.len) : (i += 1) {
        out[i] = std.fmt.parseInt(u8, raw[i * 2 .. i * 2 + 2], 16) catch
            return self.failAt(tok.span, .invalid_blob, "");
    }
    return out;
}

/// Decode a U&'...' string or U&"..." identifier
/// body. The caller has advanced past the token; a
/// following UESCAPE clause is consumed here, the
/// one point every literal consumer shares. The
/// escape character defaults to backslash; an escape
/// is the escape character followed by four hex
/// digits or by '+' and six hex digits. A doubled
/// escape character is a literal one. Surrogate
/// pairs combine; a lone surrogate, code point
/// zero, and values past U+10FFFF reject, as
/// PostgreSQL rejects them.
fn decodeUnicodeEscape(self: anytype, tok: Token, quote: u8) Error![]const u8 {
    var escape: u8 = '\\';
    if (self.cur().kind == .word and
        std.ascii.eqlIgnoreCase(self.cur().text, "uescape"))
    {
        _ = self.advance();
        const esc_tok = self.cur();
        if (esc_tok.kind != .string)
            return self.fail(.unexpected_token, "UESCAPE string");
        _ = self.advance();
        const esc_text = try self.decodeString(esc_tok);
        // The escape character is one character that
        // is not a hex digit, '+', a quote, or
        // whitespace.
        if (esc_text.len != 1 or std.ascii.isHex(esc_text[0]) or
            esc_text[0] == '+' or esc_text[0] == '\'' or
            esc_text[0] == '"' or std.ascii.isWhitespace(esc_text[0]))
            return self.failAt(esc_tok.span, .invalid_escape, "");
        escape = esc_text[0];
    }
    const raw = tok.text[3 .. tok.text.len - 1];
    var out: std.ArrayList(u8) = .empty;
    var i: usize = 0;
    var pending_high: ?u32 = null;
    while (i < raw.len) {
        const c = raw[i];
        if (c == quote and i + 1 < raw.len and raw[i + 1] == quote) {
            if (pending_high != null) return self.failAt(tok.span, .invalid_escape, "");
            try out.append(self.arena, quote);
            i += 2;
            continue;
        }
        if (c != escape) {
            if (pending_high != null) return self.failAt(tok.span, .invalid_escape, "");
            try out.append(self.arena, c);
            i += 1;
            continue;
        }
        i += 1;
        if (i < raw.len and raw[i] == escape) {
            if (pending_high != null) return self.failAt(tok.span, .invalid_escape, "");
            try out.append(self.arena, escape);
            i += 1;
            continue;
        }
        var want: usize = 4;
        if (i < raw.len and raw[i] == '+') {
            want = 6;
            i += 1;
        }
        if (i + want > raw.len) return self.failAt(tok.span, .invalid_escape, "");
        var value: u32 = 0;
        for (raw[i .. i + want]) |h| {
            if (!std.ascii.isHex(h)) return self.failAt(tok.span, .invalid_escape, "");
            value = value * 16 + (std.fmt.charToDigit(h, 16) catch unreachable);
        }
        i += want;
        if (value >= 0xD800 and value <= 0xDBFF) {
            if (pending_high != null) return self.failAt(tok.span, .invalid_escape, "");
            pending_high = value;
            continue;
        }
        if (value >= 0xDC00 and value <= 0xDFFF) {
            const high = pending_high orelse
                return self.failAt(tok.span, .invalid_escape, "");
            pending_high = null;
            value = 0x10000 + ((high - 0xD800) << 10) + (value - 0xDC00);
        } else if (pending_high != null) {
            return self.failAt(tok.span, .invalid_escape, "");
        }
        if (value == 0 or value > 0x10FFFF)
            return self.failAt(tok.span, .invalid_escape, "");
        var buf: [4]u8 = undefined;
        const n = std.unicode.utf8Encode(@intCast(value), &buf) catch
            return self.failAt(tok.span, .invalid_escape, "");
        try out.appendSlice(self.arena, buf[0..n]);
    }
    if (pending_high != null) return self.failAt(tok.span, .invalid_escape, "");
    return try out.toOwnedSlice(self.arena);
}

pub fn decodeUString(self: anytype, tok: Token) Error![]const u8 {
    return decodeUnicodeEscape(self, tok, '\'');
}

pub fn decodeUIdent(self: anytype, tok: Token) Error![]const u8 {
    return decodeUnicodeEscape(self, tok, '"');
}
