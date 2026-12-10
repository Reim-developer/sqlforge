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
    return self.unescapeQuoted(tok, '\'');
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
                if (value > 0x10FFFF or (value >= 0xD800 and value <= 0xDFFF))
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
                if (value > 255) return self.failAt(tok.span, .invalid_escape, "");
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
