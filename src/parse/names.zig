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
        .quoted_ident, .u_ident => true,
        // Backtick and bracket identifiers are
        // SQLite forms.
        .backtick_ident => @TypeOf(self.*).dialect_desc.backtick_names,
        .lbracket, .bracket_ident => @TypeOf(self.*).dialect_desc.sqlite_fragments,
        .word => {
            const kw = self.curKw() orelse return true;
            return !@TypeOf(self.*).isHardReserved(kw);
        },
        else => false,
    };
}

/// A PostgreSQL keyword name class: which keyword
/// categories may stand bare in the position. See
/// the category tables on the dialect descriptor.
pub const NameClass = enum {
    /// Column-identifier positions (table, column,
    /// schema, sequence, extension, method, and
    /// constraint names): unreserved and col-name
    /// keywords, never reserved or
    /// type/function-name keywords.
    col_id,
    /// Function, type, and parameter names:
    /// unreserved and type/function-name keywords,
    /// never reserved or col-name keywords.
    type_func_name,
    /// Role, language, and version names: every
    /// keyword except the reserved class.
    non_reserved,
    /// Column-label positions (after a dot, AS
    /// aliases): every keyword.
    col_label,
    /// Type names (DROP TYPE / DOMAIN): unreserved
    /// and type/function-name keywords and the
    /// col-name keywords that are type names (INT,
    /// BIGINT, TIMESTAMP), never reserved keywords
    /// or other col-name keywords (BETWEEN).
    typename,
};

/// True when a keyword of the descriptor's
/// categories may stand bare in `class`.
fn classAllows(self: anytype, class: NameClass, kw: Keyword) bool {
    const desc = @TypeOf(self.*).dialect_desc;
    return switch (class) {
        .col_id => !desc.isReservedKeyword(kw) and
            !desc.isTypeFuncNameKeyword(kw),
        .type_func_name => !desc.isReservedKeyword(kw) and
            !desc.isColNameKeyword(kw),
        .non_reserved => !desc.isReservedKeyword(kw),
        .col_label => true,
        .typename => desc.isTypeNameKeyword(kw) or
            (!desc.isReservedKeyword(kw) and
                !desc.isColNameKeyword(kw)),
    };
}

/// How a bare word is checked in a name position:
/// the strict hard-reserved set, loose (any word),
/// or a PostgreSQL name class.
const NameCheck = union(enum) {
    strict,
    loose,
    class: NameClass,
};

/// Shared name parser. Strict positions reject
/// hard-reserved words; loose positions (after a
/// dot, aliases) accept any word; class positions
/// reject the keyword categories the class
/// excludes.
fn parseNameImpl(self: anytype, check: NameCheck) Error!Name {
    const t = self.cur();
    switch (t.kind) {
        .word => {
            if (self.curKw()) |kw| {
                const allowed = switch (check) {
                    .strict => !@TypeOf(self.*).isHardReserved(kw),
                    .loose => true,
                    .class => |class| classAllows(self, class, kw),
                };
                if (!allowed) return self.fail(.expected_identifier, "");
            }
            _ = self.advance();
            return try self.internName(t.span, t.text);
        },
        .quoted_ident => {
            _ = self.advance();
            return try self.internName(t.span, try self.unescapeQuoted(t, '"'));
        },
        .u_ident => {
            _ = self.advance();
            const text = try self.decodeUIdent(t);
            if (text.len == 0) return self.failAt(t.span, .expected_identifier, "");
            return try self.internName(t.span, text);
        },
        .backtick_ident => {
            if (!@TypeOf(self.*).dialect_desc.backtick_names) return self.fail(.expected_identifier, "");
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
    return parseNameImpl(self, .strict);
}

/// Parse an identifier in a loose position (after a
/// dot, alias): any word is accepted.
pub fn parseNameLoose(self: anytype) Error!Name {
    return parseNameImpl(self, .loose);
}

/// Parse an identifier in a PostgreSQL name-class
/// position.
pub fn parseNameClass(self: anytype, class: NameClass) Error!Name {
    return parseNameImpl(self, .{ .class = class });
}

/// Parse a column-identifier name (PostgreSQL
/// ColId).
pub fn parseColId(self: anytype) Error!Name {
    return parseNameClass(self, .col_id);
}

/// Parse a non-reserved name (a role, language, or
/// version name).
pub fn parseNonReservedName(self: anytype) Error!Name {
    return parseNameClass(self, .non_reserved);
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
        .quoted_ident, .u_ident => true,
        .backtick_ident => @TypeOf(self.*).dialect_desc.backtick_names,
        .lbracket, .bracket_ident => @TypeOf(self.*).dialect_desc.sqlite_fragments,
        .word => {
            const kw = t.keyword orelse return true;
            return !@TypeOf(self.*).isHardReserved(kw);
        },
        else => false,
    };
}

pub fn atLooseNameStart(self: anytype) bool {
    return switch (self.cur().kind) {
        .word, .quoted_ident, .u_ident => true,
        .backtick_ident => @TypeOf(self.*).dialect_desc.backtick_names,
        .lbracket, .bracket_ident => @TypeOf(self.*).dialect_desc.sqlite_fragments,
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

/// The later-component parser of a dotted name: a
/// column label in PostgreSQL (t.select, t.left),
/// a string-literal name under SQLite's nm rule
/// (t.'a').
fn parseQualifiedRest(self: anytype) Error!Name {
    if (@TypeOf(self.*).dialect_desc.pg_fragments) {
        return parseNameLoose(self);
    }
    return parseNameOrString(self);
}

/// Parse a dotted name. The first component is
/// strict (a column identifier in PostgreSQL),
/// later components follow `parseQualifiedRest`.
/// A dot before a star is left for callers that
/// allow qualified stars.
pub fn parseQualifiedName(self: anytype) Error!QualifiedName {
    return parseQualifiedImpl(self, parseName, parseQualifiedRest, true);
}

/// Parse a dotted name with all components loose
/// (function names).
pub fn parseQualifiedNameLoose(self: anytype) Error!QualifiedName {
    return parseQualifiedImpl(self, parseNameLoose, parseNameLoose, true);
}

/// Parse a qualified name whose parts may be string
/// literals, as SQLite's nm rule allows. In
/// PostgreSQL mode string parts reject and later
/// components are column labels, as in
/// `parseQualifiedName`.
pub fn parseQualifiedNameOrString(self: anytype) Error!QualifiedName {
    return parseQualifiedImpl(self, parseNameOrString, parseQualifiedRest, true);
}

/// A PostgreSQL qualified-name production. The
/// productions differ in the first component's
/// name class; later components are column labels
/// (any keyword, so `public.select` parses), and
/// no production admits more than three
/// components (catalog, schema, name).
pub const QualifiedNameKind = enum {
    /// A function or procedure name: unqualified, a
    /// type/function name (`add`, `left`); qualified,
    /// the schema is a column identifier
    /// (`between.f` parses, `left.f` does not).
    func_name,
    /// An any-name (CREATE TYPE / DOMAIN, operator
    /// class and family names): the first component
    /// is a column identifier.
    any_name,
    /// A qualified name (CREATE / DROP SEQUENCE):
    /// the first component is a column identifier.
    qualified_name,
    /// A type name in DROP TYPE / DOMAIN: the first
    /// component is a typename even when qualified
    /// (`left.t` and `bigint` parse, `between.t`
    /// does not).
    type_name,
};

/// Parse a PostgreSQL qualified name of the given
/// production.
pub fn parseQualifiedNameKind(
    self: anytype,
    kind: QualifiedNameKind,
) Error!QualifiedName {
    const qualified = self.peek(1).kind == .dot;
    const first_class: NameClass = switch (kind) {
        .func_name => if (qualified) .col_id else .type_func_name,
        .any_name, .qualified_name => .col_id,
        .type_name => .typename,
    };
    const first = try parseNameClass(self, first_class);
    var parts: SmallVector(Name, 2) = .{};
    try parts.append(self.arena, first);
    while (self.at(.dot)) {
        if (parts.len == 3) {
            return self.fail(.unexpected_token, "qualified name");
        }
        _ = self.advance();
        try parts.append(self.arena, try parseNameLoose(self));
    }
    const owned = parts;
    return .{
        .span = owned.constItems()[0].span.join(owned.constItems()[owned.len - 1].span),
        .parts = owned,
    };
}

/// Parse a PostgreSQL function or procedure name.
pub fn parseFuncName(self: anytype) Error!QualifiedName {
    return parseQualifiedNameKind(self, .func_name);
}

/// Parse a PostgreSQL any-name.
pub fn parseAnyName(self: anytype) Error!QualifiedName {
    return parseQualifiedNameKind(self, .any_name);
}

/// Parse a PostgreSQL qualified name (sequence
/// names).
pub fn parsePgQualifiedName(self: anytype) Error!QualifiedName {
    return parseQualifiedNameKind(self, .qualified_name);
}

/// Parse a PostgreSQL type name as a qualified
/// name (DROP TYPE / DOMAIN signatures).
pub fn parseTypeQualifiedName(self: anytype) Error!QualifiedName {
    return parseQualifiedNameKind(self, .type_name);
}

/// Consume an IF NOT EXISTS clause when present.
/// In PostgreSQL IF is unreserved and may itself
/// be the object name (CREATE SCHEMA if), so the
/// clause is taken only when NOT EXISTS follows;
/// in SQLite IF starts the clause and a malformed
/// clause rejects.
pub fn eatIfNotExists(self: anytype) Error!bool {
    if (@TypeOf(self.*).dialect_desc.pg_fragments) {
        if (self.atKw(.if_) and self.peekKw(1) == .not and
            self.peekKw(2) == .exists)
        {
            _ = self.advance();
            _ = self.advance();
            _ = self.advance();
            return true;
        }
        return false;
    }
    if (self.eatKw(.if_)) {
        _ = try self.expectKw(.not, "NOT");
        _ = try self.expectKw(.exists, "EXISTS");
        return true;
    }
    return false;
}

/// Consume an IF EXISTS clause when present, with
/// the same PostgreSQL name lookahead as
/// `eatIfNotExists` (DROP FUNCTION if(int) drops
/// the function named if).
pub fn eatIfExists(self: anytype) Error!bool {
    if (@TypeOf(self.*).dialect_desc.pg_fragments) {
        if (self.atKw(.if_) and self.peekKw(1) == .exists) {
            _ = self.advance();
            _ = self.advance();
            return true;
        }
        return false;
    }
    if (self.eatKw(.if_)) {
        _ = try self.expectKw(.exists, "EXISTS");
        return true;
    }
    return false;
}
