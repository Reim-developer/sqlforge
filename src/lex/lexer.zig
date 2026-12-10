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
pub const Kind = enum {
    eof,
    invalid,
    word,
    quoted_ident,
    bracket_ident,
    backtick_ident,
    string,
    e_string,
    dollar_string,
    blob,
    bit_string,
    number,
    question,
    dollar_param,
    colon_param,
    at_param,
    lparen,
    rparen,
    lbracket,
    rbracket,
    comma,
    semicolon,
    dot,
    star,
    plus,
    minus,
    slash,
    percent,
    caret,
    tilde,
    amp,
    pipe,
    concat,
    eq,
    ne,
    lt,
    gt,
    le,
    ge,
    shift_left,
    shift_right,
    colon,
    colon_colon,
    colon_eq,
    fat_arrow,
    arrow,
    arrow_text,
    hash_arrow,
    hash_arrow_text,
    at_gt,
    lt_at,
    at_at,
    tilde_star,
    bang_tilde,
    bang_tilde_star,
    caret_at,
    question_pipe,
    question_amp,
    sqrt_op,
    cbrt_op,
    custom_op,
};

/// One token: its kind, source span, and raw source text.
pub const Token = struct {
    kind: Kind,
    span: Span,
    text: []const u8,

    /// Short static description of the token for diagnostics.
    pub fn describe(tok: Token) []const u8 {
        return switch (tok.kind) {
            .eof => "end of input",
            .invalid => "invalid input",
            .word => "identifier",
            .quoted_ident, .bracket_ident, .backtick_ident => "quoted identifier",
            .string, .e_string, .dollar_string => "string literal",
            .blob => "blob literal",
            .bit_string => "bit string literal",
            .number => "numeric literal",
            .question, .dollar_param, .colon_param, .at_param => "parameter",
            .lparen => "'('",
            .rparen => "')'",
            .lbracket => "'['",
            .rbracket => "']'",
            .comma => "','",
            .semicolon => "';'",
            .dot => "'.'",
            .star => "'*'",
            .plus => "'+'",
            .minus => "'-'",
            .slash => "'/'",
            .percent => "'%'",
            .caret => "'^'",
            .tilde => "'~'",
            .amp => "'&'",
            .pipe => "'|'",
            .concat => "'||'",
            .eq => "'='",
            .ne => "'<>'",
            .lt => "'<'",
            .gt => "'>'",
            .le => "'<='",
            .ge => "'>='",
            .shift_left => "'<<'",
            .shift_right => "'>>'",
            .colon => "':'",
            .colon_colon => "'::'",
            .colon_eq => "':='",
            .fat_arrow => "'=>'",
            .arrow => "'->'",
            .arrow_text => "'->>'",
            .hash_arrow => "'#>'",
            .hash_arrow_text => "'#>>'",
            .at_gt => "'@>'",
            .lt_at => "'<@'",
            .at_at => "'@@'",
            .tilde_star => "'~*'",
            .bang_tilde => "'!~'",
            .bang_tilde_star => "'!~*'",
            .caret_at => "'^@'",
            .question_pipe => "'?|'",
            .question_amp => "'?&'",
            .sqrt_op => "'|/'",
            .cbrt_op => "'||/'",
            .custom_op => "operator",
        };
    }
};

/// SQL keywords recognized by the parser. Classification is
/// case-insensitive; whether a keyword may serve as an identifier
/// depends on parser context.
pub const Keyword = enum {
    abort,
    action,
    add,
    after,
    all,
    alter,
    always,
    analyze,
    and_,
    as,
    asc,
    attach,
    autoincrement,
    before,
    begin,
    between,
    both,
    by,
    cascade,
    case,
    cast,
    chain,
    check,
    collate,
    column,
    commit,
    committed,
    conflict,
    constraint,
    create,
    cross,
    cube,
    current,
    current_date,
    current_time,
    current_timestamp,
    current_user,
    data,
    database,
    default,
    deferrable,
    deferred,
    delete,
    desc,
    detach,
    distinct,
    do,
    drop,
    each,
    else_,
    end,
    escape,
    except,
    exclude,
    exclusive,
    execute,
    exists,
    explain,
    extract,
    fail,
    false_,
    fetch,
    filter,
    first,
    following,
    for_,
    foreign,
    from,
    full,
    function,
    generated,
    glob,
    global,
    group,
    grouping,
    groups,
    having,
    identity,
    if_,
    ignore,
    ilike,
    immediate,
    in_,
    include,
    index,
    indexed,
    initially,
    inner,
    insert,
    instead,
    intersect,
    into,
    is,
    isnull,
    isolation,
    join,
    key,
    last,
    leading,
    left,
    level,
    like,
    limit,
    local,
    match,
    materialized,
    natural,
    next,
    no,
    not,
    notnull,
    nothing,
    null,
    nulls,
    of,
    offset,
    on,
    only,
    or_,
    order,
    ordinality,
    others,
    outer,
    over,
    overlay,
    partial,
    partition,
    placing,
    plan,
    position,
    pragma,
    preceding,
    preserve,
    primary,
    procedure,
    query,
    raise,
    range,
    read,
    recursive,
    references,
    regexp,
    reindex,
    release,
    rename,
    repeatable,
    replace,
    restrict,
    returning,
    right,
    rollback,
    rollup,
    row,
    rowid,
    rows,
    savepoint,
    select,
    serializable,
    session_user,
    set,
    sets,
    similar,
    simple,
    statement,
    stored,
    strict,
    substring,
    table,
    temp,
    temporary,
    then,
    ties,
    to,
    trailing,
    transaction,
    trigger,
    trim,
    true_,
    type,
    unbounded,
    uncommitted,
    union_,
    unique,
    unknown,
    update,
    using,
    vacuum,
    values,
    view,
    virtual,
    when,
    where,
    window,
    with,
    within,
    without,
    work,
    write,
};

const keyword_map = std.StaticStringMap(Keyword).initComptime(kv: {
    const names = @typeInfo(Keyword).@"enum".field_names;
    var pairs: [names.len]struct { []const u8, Keyword } = undefined;
    for (names, 0..) |field_name, i| {
        var name: []const u8 = field_name;
        if (std.mem.endsWith(u8, name, "_")) name = name[0 .. name.len - 1];
        pairs[i] = .{ name, @fromBackingInt(@intCast(i)) };
    }
    break :kv pairs;
});

/// Classify a word token's text as a keyword, or null when the word
/// is an ordinary identifier.
pub fn classifyKeyword(text: []const u8) ?Keyword {
    if (text.len == 0 or text.len > 32) return null;
    var buf: [32]u8 = undefined;
    const lower = std.ascii.lowerString(&buf, text);
    return keyword_map.get(lower);
}

/// Case-insensitive keyword test for a token.
pub fn isKeyword(tok: Token, kw: Keyword) bool {
    if (tok.kind != .word) return false;
    const found = classifyKeyword(tok.text) orelse return false;
    return found == kw;
}

/// Result of lexing: the token array (always ending in `eof`, or in
/// `invalid` followed by `eof`) and the first lexing diagnostic.
pub const Result = struct {
    tokens: []Token,
    diag: ?Diagnostic,
};

/// Dialect-dependent lexing switches. The defaults are
/// the unified grammar; explicit dialect modes turn off
/// the constructs their dialect does not have, so the
/// tokens never form.
pub const Options = struct {
    /// Dollar-quoted strings ($tag$...$tag$). Without
    /// it, `$tag` lexes as a named parameter.
    dollar_quoting: bool = true,
    /// E'...' escape strings. Without it, E lexes as a
    /// word and the string as a string token.
    e_strings: bool = true,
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

const Lexer = struct {
    source: []const u8,
    options: Options = .{},
    pos: usize = 0,
    tokens: mem.SmallVector(Token, 64) = .{},
    diag: ?Diagnostic = null,

    fn span(self: *const Lexer, start: usize, end: usize) Span {
        _ = self;
        return .{ .start = @intCast(start), .len = @intCast(end - start) };
    }

    fn fail(self: *Lexer, alloc: std.mem.Allocator, kind: errors.Kind, start: usize, end: usize) !void {
        self.diag = .{ .span = self.span(start, end), .kind = kind };
        try self.tokens.append(alloc, .{
            .kind = .invalid,
            .span = self.span(start, end),
            .text = self.source[start..end],
        });
        self.pos = self.source.len;
    }

    fn emit(self: *Lexer, alloc: std.mem.Allocator, kind: Kind, start: usize, end: usize) !void {
        try self.tokens.append(alloc, .{
            .kind = kind,
            .span = self.span(start, end),
            .text = self.source[start..end],
        });
        self.pos = end;
    }

    fn peekByte(self: *const Lexer, off: usize) ?u8 {
        const i = self.pos + off;
        if (i >= self.source.len) return null;
        return self.source[i];
    }

    fn skipSpaceAndComments(self: *Lexer, alloc: std.mem.Allocator) !bool {
        while (true) {
            const c = self.peekByte(0) orelse return true;
            if (isSpace(c)) {
                self.pos += 1;
                continue;
            }
            if (c == '-' and self.peekByte(1) == '-') {
                self.pos += 2;
                while (self.peekByte(0)) |ch| {
                    if (ch == '\n') break;
                    self.pos += 1;
                }
                continue;
            }
            if (c == '/' and self.peekByte(1) == '*') {
                const start = self.pos;
                self.pos += 2;
                var depth: usize = 1;
                while (depth > 0) {
                    const ch = self.peekByte(0) orelse {
                        try self.fail(alloc, .unterminated_comment, start, self.source.len);
                        return false;
                    };
                    if (ch == '/' and self.peekByte(1) == '*') {
                        depth += 1;
                        self.pos += 2;
                    } else if (ch == '*' and self.peekByte(1) == '/') {
                        depth -= 1;
                        self.pos += 2;
                    } else {
                        self.pos += 1;
                    }
                }
                continue;
            }
            return true;
        }
    }

    fn lexQuoted(self: *Lexer, alloc: std.mem.Allocator, kind: Kind, quote: u8, err_kind: errors.Kind) !void {
        const start = self.pos;
        self.pos += 1;
        while (true) {
            const c = self.peekByte(0) orelse {
                try self.fail(alloc, err_kind, start, self.source.len);
                return;
            };
            if (c == quote) {
                if (self.peekByte(1) == quote) {
                    self.pos += 2;
                    continue;
                }
                self.pos += 1;
                try self.emit(alloc, kind, start, self.pos);
                return;
            }
            self.pos += 1;
        }
    }

    fn lexBracketIdent(self: *Lexer, alloc: std.mem.Allocator) !void {
        const start = self.pos;
        self.pos += 1;
        while (true) {
            const c = self.peekByte(0) orelse {
                try self.fail(alloc, .unterminated_quoted_ident, start, self.source.len);
                return;
            };
            if (c == ']') {
                self.pos += 1;
                try self.emit(alloc, .bracket_ident, start, self.pos);
                return;
            }
            self.pos += 1;
        }
    }

    fn lexEString(self: *Lexer, alloc: std.mem.Allocator) !void {
        // self.pos is at the opening quote; the E prefix is one byte back.
        const start = self.pos - 1;
        self.pos += 1;
        while (true) {
            const c = self.peekByte(0) orelse {
                try self.fail(alloc, .unterminated_string, start, self.source.len);
                return;
            };
            if (c == '\\') {
                self.pos += 1;
                if (self.peekByte(0) == null) {
                    try self.fail(alloc, .unterminated_string, start, self.source.len);
                    return;
                }
                self.pos += 1;
                continue;
            }
            if (c == '\'') {
                if (self.peekByte(1) == '\'') {
                    self.pos += 2;
                    continue;
                }
                self.pos += 1;
                try self.emit(alloc, .e_string, start, self.pos);
                return;
            }
            self.pos += 1;
        }
    }

    fn lexBlob(self: *Lexer, alloc: std.mem.Allocator) !void {
        const start = self.pos - 1; // at X, pos at quote
        self.pos += 1;
        var digits: usize = 0;
        while (true) {
            const c = self.peekByte(0) orelse {
                try self.fail(alloc, .unterminated_string, start, self.source.len);
                return;
            };
            if (c == '\'') {
                self.pos += 1;
                if (digits % 2 != 0) {
                    try self.fail(alloc, .invalid_blob, start, self.pos);
                    return;
                }
                try self.emit(alloc, .blob, start, self.pos);
                return;
            }
            if (!std.ascii.isHex(c)) {
                try self.fail(alloc, .invalid_blob, start, self.pos + 1);
                return;
            }
            digits += 1;
            self.pos += 1;
        }
    }

    fn lexBitString(self: *Lexer, alloc: std.mem.Allocator) !void {
        const start = self.pos - 1;
        self.pos += 1;
        while (true) {
            const c = self.peekByte(0) orelse {
                try self.fail(alloc, .unterminated_string, start, self.source.len);
                return;
            };
            if (c == '\'') {
                self.pos += 1;
                try self.emit(alloc, .bit_string, start, self.pos);
                return;
            }
            if (c != '0' and c != '1') {
                try self.fail(alloc, .invalid_character, self.pos, self.pos + 1);
                return;
            }
            self.pos += 1;
        }
    }

    fn lexDollar(self: *Lexer, alloc: std.mem.Allocator) !void {
        const start = self.pos;
        self.pos += 1;
        // $1 positional parameter
        if (self.peekByte(0)) |c| {
            if (std.ascii.isDigit(c)) {
                while (self.peekByte(0)) |d| {
                    if (!std.ascii.isDigit(d)) break;
                    self.pos += 1;
                }
                try self.emit(alloc, .dollar_param, start, self.pos);
                return;
            }
        }
        // $tag$...$tag$ dollar-quoted string; tag may be empty.
        var i = self.pos;
        if (i < self.source.len and isIdentStart(self.source[i])) {
            i += 1;
            while (i < self.source.len and (isIdentCont(self.source[i]) and self.source[i] != '$')) i += 1;
        }
        if (!self.options.dollar_quoting) {
            // No dollar quoting in this dialect: $tag is
            // a named parameter.
            if (i > self.pos) {
                self.pos = i;
                try self.emit(alloc, .dollar_param, start, self.pos);
                return;
            }
            try self.fail(alloc, .invalid_character, start, self.pos);
            return;
        }
        if (i >= self.source.len or self.source[i] != '$') {
            // No closing $: a SQLite-style named parameter $name
            // when an identifier follows, otherwise invalid.
            if (i > self.pos) {
                self.pos = i;
                try self.emit(alloc, .dollar_param, start, self.pos);
                return;
            }
            try self.fail(alloc, .invalid_character, start, self.pos);
            return;
        }
        const tag = self.source[start .. i + 1]; // includes both $ delimiters
        self.pos = i + 1;
        while (true) {
            if (self.pos >= self.source.len) {
                try self.fail(alloc, .unterminated_dollar_string, start, self.source.len);
                return;
            }
            if (self.source[self.pos] == '$' and std.mem.startsWith(u8, self.source[self.pos..], tag)) {
                self.pos += tag.len;
                try self.emit(alloc, .dollar_string, start, self.pos);
                return;
            }
            self.pos += 1;
        }
    }

    fn lexNumber(self: *Lexer, alloc: std.mem.Allocator) !void {
        const start = self.pos;
        const src = self.source;
        var i = self.pos;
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
        try self.emit(alloc, .number, start, i);
    }

    fn lexOperator(self: *Lexer, alloc: std.mem.Allocator) !void {
        const start = self.pos;
        var i = self.pos;
        // A '?' continues a run only as its first
        // character (the ?| and ?& operators); elsewhere
        // it starts a parameter, as in a=?. An '@' followed
        // by an identifier start likewise starts a
        // parameter when it is not part of an operator
        // ending in '@' (@@), as in -@p1. A run also stops
        // before a comment start (-- or /*), so ~--1
        // lexes as ~ and a comment, not a chained operator.
        while (i < self.source.len and isOpChar(self.source[i]) and
            !(i > start and i + 1 < self.source.len and
                ((self.source[i] == '-' and self.source[i + 1] == '-') or
                    (self.source[i] == '/' and self.source[i + 1] == '*'))) and
            !(self.source[i] == '?' and i > start) and
            !(self.source[i] == '@' and i > start and self.source[i - 1] != '@' and
                i + 1 < self.source.len and isIdentStart(self.source[i + 1]))) i += 1;
        // PostgreSQL rule: a multi-character operator ending in '+' or
        // '-' is only one operator when it also contains one of
        // ~ ! @ # % ^ & | ` ?. Otherwise the trailing sign is separate.
        while (i - start > 1 and (self.source[i - 1] == '+' or self.source[i - 1] == '-')) {
            var has_special = false;
            for (self.source[start .. i - 1]) |c| {
                switch (c) {
                    '~', '!', '@', '#', '%', '^', '&', '|', '`', '?' => has_special = true,
                    else => {},
                }
            }
            if (has_special) break;
            i -= 1;
        }
        const text = self.source[start..i];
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
        if (self.peekByte(1) != '\'') return null;
        return switch (std.ascii.toLower(c)) {
            'e' => if (self.options.e_strings) .e_string else null,
            'x' => .blob,
            'b' => .bit_string,
            else => null,
        };
    }

    fn next(self: *Lexer, alloc: std.mem.Allocator) !void {
        if (!try self.skipSpaceAndComments(alloc)) return;
        const start = self.pos;
        const c = self.peekByte(0) orelse {
            try self.emit(alloc, .eof, start, start);
            return;
        };
        switch (c) {
            '(' => try self.emit(alloc, .lparen, start, start + 1),
            ')' => try self.emit(alloc, .rparen, start, start + 1),
            '[' => try self.emit(alloc, .lbracket, start, start + 1),
            ']' => try self.emit(alloc, .rbracket, start, start + 1),
            ',' => try self.emit(alloc, .comma, start, start + 1),
            ';' => try self.emit(alloc, .semicolon, start, start + 1),
            '?' => {
                // ?| and ?& are single operators; a bare ? is a
                // parameter placeholder or the key-exists operator.
                if (self.peekByte(1) == '|' or self.peekByte(1) == '&') {
                    try self.lexOperator(alloc);
                } else {
                    try self.emit(alloc, .question, start, start + 1);
                }
            },
            '.' => {
                if (self.peekByte(1)) |n| {
                    if (std.ascii.isDigit(n)) {
                        try self.lexNumber(alloc);
                        return;
                    }
                }
                try self.emit(alloc, .dot, start, start + 1);
            },
            ':' => {
                switch (self.peekByte(1) orelse 0) {
                    ':' => try self.emit(alloc, .colon_colon, start, start + 2),
                    '=' => try self.emit(alloc, .colon_eq, start, start + 2),
                    else => |n| {
                        if (n != 0 and isIdentStart(n)) {
                            self.pos += 1;
                            while (self.peekByte(0)) |ch| {
                                if (!isIdentCont(ch)) break;
                                self.pos += 1;
                            }
                            try self.emit(alloc, .colon_param, start, self.pos);
                        } else {
                            try self.emit(alloc, .colon, start, start + 1);
                        }
                    },
                }
            },
            '=' => {
                if (self.peekByte(1) == '>') {
                    try self.emit(alloc, .fat_arrow, start, start + 2);
                } else {
                    try self.lexOperator(alloc);
                }
            },
            '@' => {
                if (self.peekByte(1)) |n| {
                    if (isIdentStart(n)) {
                        self.pos += 1;
                        while (self.peekByte(0)) |ch| {
                            if (!isIdentCont(ch)) break;
                            self.pos += 1;
                        }
                        try self.emit(alloc, .at_param, start, self.pos);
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
                    if (self.prefixedLiteral(c)) |kind| {
                        self.pos += 1;
                        switch (kind) {
                            .e_string => try self.lexEString(alloc),
                            .blob => try self.lexBlob(alloc),
                            .bit_string => try self.lexBitString(alloc),
                        }
                        return;
                    }
                    self.pos += 1;
                    while (self.peekByte(0)) |ch| {
                        if (!isIdentCont(ch)) break;
                        self.pos += 1;
                    }
                    try self.emit(alloc, .word, start, self.pos);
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
    var lexer: Lexer = .{ .source = source, .options = options };
    errdefer lexer.tokens.deinit(allocator);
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
    return .{
        .tokens = tokens,
        .diag = lexer.diag,
    };
}

const testing = std.testing;

fn kindsOf(source: []const u8) ![]Kind {
    const alloc = testing.allocator;
    const res = try lex(alloc, source);
    defer alloc.free(res.tokens);
    var out = try alloc.alloc(Kind, res.tokens.len);
    for (res.tokens, 0..) |t, i| out[i] = t.kind;
    return out;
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
    const ks = try kindsOf("E'a\\n' X'0A' B'101' $$body$$ $tag$x$tag$ $1 :nm @nm");
    defer testing.allocator.free(ks);
    try testing.expectEqualSlices(Kind, &.{
        .e_string,     .blob,        .bit_string, .dollar_string, .dollar_string,
        .dollar_param, .colon_param, .at_param,   .eof,
    }, ks);
}

test "lexer nested comment" {
    const ks = try kindsOf("a /* outer /* inner */ still */ b");
    defer testing.allocator.free(ks);
    try testing.expectEqualSlices(Kind, &.{ .word, .word, .eof }, ks);
}

test "lexer errors are values" {
    const alloc = testing.allocator;
    const res = try lex(alloc, "SELECT 'oops");
    defer alloc.free(res.tokens);
    try testing.expect(res.diag != null);
    try testing.expectEqual(errors.Kind.unterminated_string, res.diag.?.kind);
    try testing.expectEqual(Kind.invalid, res.tokens[res.tokens.len - 2].kind);
}

test "lexer operators" {
    const ks = try kindsOf("a->'b'->>'c' #> '{x}' @> y::int a+-b");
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
