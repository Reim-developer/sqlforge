//! Dialect seam: how SQL dialects plug into the parser
//! and printer.
//!
//! SQLite is the base dialect: the core grammar in
//! `src/parse/` is SQLite-shaped and stays direct. Other
//! dialects (PostgreSQL today; MySQL and T-SQL later)
//! arrive as plugins behind this seam: a comptime
//! descriptor (`Desc`) carrying operator tables, binding
//! powers, fragment flags, and a hooks type implementing
//! the clause-level extension points. The parser is
//! generic over the descriptor; the printer reads the
//! same descriptor for parenthesization. The AST is a
//! superset union of all dialects' node kinds: a
//! dialect's parser simply never produces foreign nodes.
//!
//! Hook points (implemented by each dialect's hooks
//! type, called from core parse logic):
//!
//! - Statement dispatch: hooks register extra statement
//!   handlers by leading keyword (`statement_handlers`).
//! - Expression operators: the descriptor's
//!   `extra_token_ops` table merges over the core
//!   operator table; `bindingPower` resolves per
//!   dialect (the `||` conflict is the motivating case).
//! - Select clauses: `parseDistinct` (DISTINCT ON),
//!   `afterSelectList` (SELECT INTO), `tryParseGroupItem`
//!   (ROLLUP/CUBE/GROUPING SETS), `tryParseTableCommand`
//!   (the TABLE command), `tryParseFetch` (FETCH FIRST).
//! - CTE bodies: `parseCteBody` (data-modifying CTEs).
//! - Type names, parameter styles, and fragment gates
//!   are descriptor flags read by core parse logic.
//!
//! Plugin isolation: dialect plugin files live in this
//! module, whose imports are limited to the AST, lexer,
//! diagnostics, memory, and this seam. A plugin cannot
//! import parser or printer internals; hooks receive a
//! `HookCtx`, the documented context surface. A test in
//! this file mechanically checks the plugin source for
//! forbidden imports.

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const errors = @import("diag");
const mem = @import("mem");

pub const sqlite_mod = @import("sqlite.zig");
pub const postgres_mod = @import("postgres.zig");
pub const mysql_mod = @import("mysql.zig");

/// Errors a dialect hook or descriptor-driven parse
/// step can return. `ParseError` is a syntax failure:
/// the positioned diagnostic travels separately, in
/// the parser state the hook context exposes.
/// `OutOfMemory` is an allocation failure from the
/// parse arena.
pub const Error = error{ ParseError, OutOfMemory };

/// The keyword identity type the descriptor tables
/// use (the lexer's keyword enum).
pub const Keyword = lexer.Keyword;

/// Membership test over a descriptor keyword table.
pub fn keywordIn(table: []const Keyword, kw: Keyword) bool {
    for (table) |entry| {
        if (entry == kw) return true;
    }
    return false;
}

/// The dialect selection. SQLite is complete;
/// PostgreSQL 19.0 is fully supported at the parse
/// and prepare-stage verdict boundary; MySQL is
/// partial (see docs/grammar.md).
pub const Mode = enum { sqlite, postgres, mysql };

/// One token-kind to binary-operator table entry.
pub const OpPair = struct {
    kind: lexer.Kind,
    op: ast.BinaryOp,
};

/// A dialect descriptor: everything the parser and
/// printer need to vary by dialect, as a comptime
/// value. The parser is generic over this type, so
/// disabled fragments cost nothing at runtime.
pub const Desc = struct {
    mode: Mode,
    /// The hooks type implementing the clause-level
    /// extension points (see the module documentation).
    Hooks: type,
    /// PostgreSQL operator set (containment, JSON path,
    /// regex, quantified-comparison operators, `^`,
    /// custom operators) merged over the core table.
    pg_ops: bool,
    /// PostgreSQL grammar fragments: `::` casts, ILIKE
    /// and SIMILAR, quantified comparisons, typed
    /// literals, EXTRACT-class special forms, named
    /// notation, WITHIN GROUP, FILTER, LATERAL, WITH
    /// ORDINALITY, index opclasses and methods, IDENTITY
    /// columns, ON COMMIT, DELETE USING, PostgreSQL
    /// ALTER TABLE actions, DROP behavior, ON CONFLICT
    /// constraint targets, array subscripts.
    pg_fragments: bool,
    /// SQLite grammar fragments: PRAGMA, ATTACH/DETACH,
    /// REINDEX, CREATE VIRTUAL TABLE, VACUUM INTO,
    /// INDEXED BY, GLOB/REGEXP/MATCH, RAISE, OR conflict
    /// algorithms, REPLACE, bracket and backtick
    /// identifiers, string-literal names, STRICT and
    /// WITHOUT ROWID, AUTOINCREMENT, EXPLAIN QUERY
    /// PLAN, UPDATE/DELETE ORDER BY and LIMIT.
    sqlite_fragments: bool,
    /// MySQL grammar fragments: SELECT modifiers
    /// and INTO variables/outfile, INSERT IGNORE
    /// and priorities, SET sources, ON DUPLICATE
    /// KEY UPDATE, multi-table UPDATE and DELETE,
    /// table and index options, AUTO_INCREMENT,
    /// ENUM and SET types, GROUP BY WITH ROLLUP,
    /// LIMIT offset,count, DIV/MOD/XOR/RLIKE/
    /// SOUNDS LIKE, INTERVAL, user variables.
    mysql_fragments: bool,
    /// Backtick-quoted identifiers (SQLite and
    /// MySQL).
    backtick_names: bool,
    /// Hash line comments (MySQL).
    hash_comments: bool,
    /// MySQL string rules: backslash escapes in
    /// single- and double-quoted strings, and
    /// double-quoted strings.
    mysql_strings: bool,
    /// MySQL operator spellings in the lexer
    /// (`&&`, `<=>`, `!`, `:=`).
    mysql_operators: bool,
    /// Dollar-quoted strings ($tag$...$tag$).
    dollar_quoting: bool,
    /// E'...' escape strings.
    e_strings: bool,
    /// PostgreSQL operator runs in the lexer (see
    /// lex.Options.pg_operator_runs).
    pg_operator_runs: bool,
    /// Nested block comments (see
    /// lex.Options.nested_comments).
    nested_comments: bool,
    /// Raw bracket-quoted identifiers (see
    /// lex.Options.bracket_names).
    bracket_names: bool,
    /// PostgreSQL identifier rules: names truncate
    /// to 63 bytes at a character boundary, empty
    /// quoted identifiers and NUL bytes reject, and
    /// U& string and identifier forms lex.
    pg_identifiers: bool,
    /// `?` and `?NNN` parameters.
    question_params: bool,
    /// `:name`, `@name`, and `$name` parameters.
    named_params: bool,
    /// `$n` positional parameters.
    dollar_params: bool,
    /// SELECT INTO (PostgreSQL explicit mode).
    select_into: bool,
    /// Data-modifying CTE bodies (PostgreSQL explicit
    /// mode).
    dml_cte: bool,
    /// Binding power of `||` in this dialect. SQLite
    /// binds it with the multiplicative operators;
    /// PostgreSQL binds it with the other operators.
    concat_bp: u8,
    /// Binding power of `<`, `<=`, `>`, `>=`. SQLite
    /// binds them above equality; PostgreSQL binds
    /// every comparison operator at one level, below
    /// BETWEEN, IN, and the LIKE family.
    relational_bp: u8,
    /// Binding power of `->` and `->>`.
    json_arrow_bp: u8,
    /// Binding powers of the bitwise operators.
    /// SQLite and PostgreSQL bind them at one
    /// level; MySQL binds | below &, & below
    /// the shifts, and ^ (bitwise XOR) above
    /// the multiplicative operators.
    bit_or_bp: u8,
    bit_and_bp: u8,
    shift_bp: u8,
    bit_xor_bp: u8,
    /// Binding power of unary minus/plus operands.
    /// PostgreSQL binds `^` tighter than unary minus.
    unary_minus_bp: u8,
    /// True when `^` is right-associative.
    pow_right_assoc: bool,
    /// Operator table entries merged over the core
    /// (SQLite) operator table.
    extra_token_ops: []const OpPair,
    /// Expression-height limit: the parser rejects
    /// any node whose effective height exceeds it.
    /// SQLite's value is SQLITE_MAX_EXPR_DEPTH (1000).
    max_expr_depth: u32,
    /// How expression heights accumulate. SQLite
    /// checks inner expressions against a base raised
    /// by each enclosing subquery node's height, so
    /// heights accumulate quadratically through
    /// nested subqueries (see parse/expr.zig);
    /// `plain` is ordinary tree depth, where a
    /// subquery contributes only its own height.
    height_mode: HeightMode,
    /// A parenthesized compound arm carrying ORDER
    /// BY or LIMIT prints in its source form,
    /// without wrapping parentheses (SQLite).
    bare_compound_arms: bool,
    /// Keywords that can never be a bare identifier
    /// in a strict (column-identifier) name position
    /// in this dialect. SQLite's set is its reserved
    /// words; PostgreSQL's is its reserved plus
    /// type/function-name keywords, which cannot
    /// name a column or table. Every other keyword
    /// falls back to an identifier in strict name
    /// positions. The printer's quoting set is this
    /// table plus position-sensitive extras.
    hard_reserved: []const Keyword,
    /// Keyword name classes, in PostgreSQL's
    /// categories. A reserved keyword is no bare
    /// identifier in any name position except a
    /// column label (after a dot, or an AS alias).
    /// A col-name keyword may name a column or
    /// table but not a function or type. A
    /// type/function-name keyword may name a
    /// function or type but not a column or table.
    /// Unreserved keywords and ordinary words may
    /// stand in every name position. SQLite has no
    /// such classes; its tables are empty and only
    /// `hard_reserved` decides.
    reserved_keywords: []const Keyword,
    col_name_keywords: []const Keyword,
    type_func_name_keywords: []const Keyword,
    /// Keywords that stand alone as a type name
    /// (INT, BIGINT, TIMESTAMP, BINARY, LEFT):
    /// the type-name col-name keywords and the
    /// type/function-name class. Continuation-only
    /// type words (WITH, TO, PRECISION, NATIONAL)
    /// are in `type_words` but not here.
    type_name_keywords: []const Keyword,
    /// Keywords that can never be a bare select-item
    /// alias: they continue an expression or start a
    /// clause. Position-sensitive cases (WINDOW,
    /// ORDER/GROUP BY, LIMIT/OFFSET) are handled by
    /// the parser alongside this table.
    alias_stop: []const Keyword,
    /// Keywords that can never be a bare table alias.
    /// The WINDOW-clause case is handled alongside.
    table_alias_stop: []const Keyword,
    /// Keywords that may appear inside a type name
    /// (WITH and WITHOUT in TIMESTAMP WITH TIME ZONE).
    type_words: []const Keyword,
    /// Keywords that start join syntax; the typename
    /// rule rejects them as type words.
    join_keywords: []const Keyword,

    /// True when `kw` is in a descriptor keyword
    /// table. The table compiles to a comptime bool
    /// lookup indexed by keyword, so name-position
    /// checks cost one array read.
    fn inTable(comptime table_words: []const Keyword, kw: Keyword) bool {
        const table = comptime blk: {
            @setEvalBranchQuota(100_000);
            var t: [@typeInfo(Keyword).@"enum".field_names.len]bool = @splat(false);
            for (table_words) |entry| t[@backingInt(entry)] = true;
            break :blk t;
        };
        return table[@backingInt(kw)];
    }

    pub fn isHardReserved(self: Desc, kw: Keyword) bool {
        return inTable(self.hard_reserved, kw);
    }

    pub fn isReservedKeyword(self: Desc, kw: Keyword) bool {
        return inTable(self.reserved_keywords, kw);
    }

    pub fn isColNameKeyword(self: Desc, kw: Keyword) bool {
        return inTable(self.col_name_keywords, kw);
    }

    pub fn isTypeFuncNameKeyword(self: Desc, kw: Keyword) bool {
        return inTable(self.type_func_name_keywords, kw);
    }

    pub fn isTypeNameKeyword(self: Desc, kw: Keyword) bool {
        return inTable(self.type_name_keywords, kw);
    }

    /// Expression-height accounting mode.
    pub const HeightMode = enum { sqlite_accumulating, plain };

    /// Pratt binding power of an operator in this
    /// dialect. The parser and printer share this
    /// resolution so the two cannot drift apart.
    pub fn bindingPower(self: Desc, op: ast.BinaryOp) u8 {
        return switch (std.meta.activeTag(op)) {
            .concat => self.concat_bp,
            .lt, .le, .gt, .ge => self.relational_bp,
            .json_arrow, .json_arrow_text => self.json_arrow_bp,
            .bit_or => self.bit_or_bp,
            .bit_and => self.bit_and_bp,
            .shift_left, .shift_right => self.shift_bp,
            .bit_xor => self.bit_xor_bp,
            else => op.bindingPower(),
        };
    }
};

/// The descriptor for a mode.
pub fn descForMode(comptime mode: Mode) Desc {
    return switch (mode) {
        .sqlite => sqlite_mod.sqlite,
        .postgres => postgres_mod.postgres,
        .mysql => mysql_mod.mysql,
    };
}

/// Binding power of an operator in a mode (printer use).
pub fn bindingPowerForMode(mode: Mode, op: ast.BinaryOp) u8 {
    return switch (mode) {
        inline else => |m| descForMode(m).bindingPower(op),
    };
}

/// Lexing switches for a mode, for runtime callers
/// (the descriptor itself is comptime-only).
pub fn lexOptionsForMode(mode: Mode) lexer.Options {
    return switch (mode) {
        inline else => |m| lexer.Options.fromDesc(descForMode(m)),
    };
}

/// Runtime-safe views of descriptor fields for the
/// printer, which selects modes at runtime. The
/// descriptor itself is comptime-only.
pub fn unaryMinusBpForMode(mode: Mode) u8 {
    return switch (mode) {
        inline else => |m| descForMode(m).unary_minus_bp,
    };
}

/// True when `kw` is hard-reserved in `mode`
/// (printer use; the descriptor is comptime-only).
pub fn hardReservedForMode(mode: Mode, kw: Keyword) bool {
    return switch (mode) {
        inline else => |m| descForMode(m).isHardReserved(kw),
    };
}

/// True when `kw` is a col-name keyword in `mode`
/// (printer use): it cannot stand bare as a
/// function or type name, so the printer quotes it
/// even though column positions accept it bare.
pub fn colNameKeywordForMode(mode: Mode, kw: Keyword) bool {
    return switch (mode) {
        inline else => |m| descForMode(m).isColNameKeyword(kw),
    };
}

/// True when `kw` is a reserved keyword in `mode`
/// (printer use).
pub fn reservedKeywordForMode(mode: Mode, kw: Keyword) bool {
    return switch (mode) {
        inline else => |m| descForMode(m).isReservedKeyword(kw),
    };
}

/// True when `kw` stands alone as a type name in
/// `mode` (printer use).
pub fn typeNameKeywordForMode(mode: Mode, kw: Keyword) bool {
    return switch (mode) {
        inline else => |m| descForMode(m).isTypeNameKeyword(kw),
    };
}

/// True when `kw` is a type word in `mode`,
/// including continuation words (WITH, TO,
/// PRECISION) that print bare inside a type name.
pub fn typeWordForMode(mode: Mode, kw: Keyword) bool {
    return switch (mode) {
        inline else => |m| keywordIn(descForMode(m).type_words, kw),
    };
}

/// True when `kw` starts join syntax in `mode`
/// (printer use): a join keyword never stands
/// bare as a type name, so the printer quotes it
/// even when its keyword class allows type names
/// (PostgreSQL LEFT).
pub fn joinKeywordForMode(mode: Mode, kw: Keyword) bool {
    return switch (mode) {
        inline else => |m| keywordIn(descForMode(m).join_keywords, kw),
    };
}

/// True when `mode` prints a parenthesized compound
/// arm carrying ORDER BY or LIMIT in its source
/// form, without wrapping parentheses (SQLite).
/// Runtime-safe view of the descriptor field for the
/// printer, which selects modes at runtime.
pub fn bareCompoundArmsForMode(mode: Mode) bool {
    return switch (mode) {
        inline else => |m| descForMode(m).bare_compound_arms,
    };
}

/// True when `^` is right-associative in `mode`
/// (SQLite; PostgreSQL associates it to the left).
/// Runtime-safe view of the descriptor field for
/// callers that select modes at runtime.
pub fn powRightAssocForMode(mode: Mode) bool {
    return switch (mode) {
        inline else => |m| descForMode(m).pow_right_assoc,
    };
}

/// The context surface handed to dialect hooks. Hooks
/// parse through these methods only; the parser core
/// constructs one per hook call. `P` is the parser
/// type, which plugins never name.
pub fn HookCtx(comptime P: type) type {
    return struct {
        p: *P,

        const Self = @This();

        /// The active dialect descriptor.
        /// The dialect descriptor, as a comptime
        /// constant of the context type.
        pub const desc = P.dialect_desc;

        // -- tokens ------------------------------------------------

        pub fn cur(self: *const Self) lexer.Token {
            return self.p.cur();
        }

        pub fn peek(self: *const Self, n: usize) lexer.Token {
            return self.p.peek(n);
        }

        pub fn advance(self: *Self) lexer.Token {
            return self.p.advance();
        }

        pub fn at(self: *const Self, kind: lexer.Kind) bool {
            return self.p.at(kind);
        }

        pub fn eat(self: *Self, kind: lexer.Kind) bool {
            return self.p.eat(kind);
        }

        pub fn curKw(self: *const Self) ?lexer.Keyword {
            return self.p.curKw();
        }

        pub fn peekKw(self: *const Self, n: usize) ?lexer.Keyword {
            return self.p.peekKw(n);
        }

        pub fn atKw(self: *const Self, kw: lexer.Keyword) bool {
            return self.p.atKw(kw);
        }

        pub fn eatKw(self: *Self, kw: lexer.Keyword) bool {
            return self.p.eatKw(kw);
        }

        pub fn atWord(self: *const Self, word: []const u8) bool {
            return self.p.atWord(word);
        }

        pub fn eatWord(self: *Self, word: []const u8) bool {
            return self.p.eatWord(word);
        }

        // -- errors ------------------------------------------------

        pub fn fail(self: *Self, kind: errors.Kind, expected: []const u8) Error {
            return self.p.fail(kind, expected);
        }

        pub fn expect(self: *Self, kind: lexer.Kind, expected: []const u8) Error!lexer.Token {
            return self.p.expect(kind, expected);
        }

        pub fn expectKw(self: *Self, kw: lexer.Keyword, expected: []const u8) Error!lexer.Token {
            return self.p.expectKw(kw, expected);
        }

        // -- allocation --------------------------------------------

        pub fn arena(self: *const Self) std.mem.Allocator {
            return self.p.arena;
        }

        pub fn create(self: *Self, comptime T: type, value: T) Error!*T {
            return self.p.create(T, value);
        }

        pub fn makeExpr(self: *Self, span: ast.Span, kind: ast.Expr.Kind) Error!*ast.Expr {
            return self.p.makeExpr(span, kind);
        }

        pub fn internName(self: *Self, span: ast.Span, text: []const u8) Error!ast.Name {
            return self.p.internName(span, text);
        }

        // -- parsing ------------------------------------------------

        pub fn parseExpr(self: *Self) Error!*ast.Expr {
            return self.p.parseExpr();
        }

        pub fn parseExprList(self: *Self, comptime N: usize) Error!mem.SmallVector(*ast.Expr, N) {
            return self.p.parseCommaList(*ast.Expr, N, P.parseExpr);
        }

        pub fn parseParenExprList(self: *Self, comptime N: usize) Error!mem.SmallVector(*ast.Expr, N) {
            const res = try self.p.parseParenCommaList(*ast.Expr, N, P.parseExpr, .rparen, "')'");
            return res.items;
        }

        pub fn parseGroupItemList(self: *Self) Error![]ast.GroupItem {
            return self.p.parseCommaListAlloc(ast.GroupItem, P.parseGroupItem);
        }

        pub fn parseGroupItem(self: *Self) Error!ast.GroupItem {
            return self.p.parseGroupItem();
        }

        pub fn parseQuery(self: *Self) Error!*ast.Query {
            return self.p.parseQuery();
        }

        pub fn parseQueryWith(self: *Self, with: ?ast.With) Error!*ast.Query {
            return self.p.parseQueryWith(with);
        }

        pub fn parseWith(self: *Self) Error!ast.With {
            return self.p.parseWith();
        }

        pub fn parseInsert(self: *Self, with: ?ast.With, replace: bool) Error!ast.Statement {
            return self.p.parseInsert(with, replace);
        }

        pub fn parseUpdate(self: *Self, with: ?ast.With) Error!ast.Statement {
            return self.p.parseUpdate(with);
        }

        pub fn parseDelete(self: *Self, with: ?ast.With) Error!ast.Statement {
            return self.p.parseDelete(with);
        }

        pub fn parseMerge(self: *Self, with: ?ast.With) Error!ast.Statement {
            return self.p.parseMerge(with);
        }

        pub fn parseQualifiedName(self: *Self) Error!ast.QualifiedName {
            return self.p.parseQualifiedName();
        }

        pub fn parseMysqlSelectInto(self: *Self) Error!*ast.MysqlSelectInto {
            return self.p.parseMysqlSelectInto();
        }
    };
}

test "dialect plugin isolation: plugin sources import only the seam surface" {
    const pg_src = @embedFile("postgres.zig");
    const sqlite_src = @embedFile("sqlite.zig");
    const mysql_src = @embedFile("mysql.zig");
    const forbidden = [_][]const u8{
        "@import(\"parser\")",
        "@import(\"printer\")",
        "@import(\"schema\")",
        "../parse",
        "../print",
        "../schema",
        "parser.zig",
        "printer.zig",
        "check.zig",
    };
    for (forbidden) |needle| {
        try std.testing.expect(std.mem.indexOf(u8, pg_src, needle) == null);
        try std.testing.expect(std.mem.indexOf(u8, sqlite_src, needle) == null);
        try std.testing.expect(std.mem.indexOf(u8, mysql_src, needle) == null);
    }
    // Hooks go through HookCtx, never the raw parser.
    try std.testing.expect(std.mem.indexOf(u8, pg_src, ".p.") == null);
    try std.testing.expect(std.mem.indexOf(u8, sqlite_src, ".p.") == null);
    try std.testing.expect(std.mem.indexOf(u8, mysql_src, ".p.") == null);
}

test "concat binding power resolves per dialect" {
    try std.testing.expectEqual(@as(u8, 80), descForMode(.sqlite).bindingPower(.concat));
    try std.testing.expectEqual(@as(u8, 45), descForMode(.postgres).bindingPower(.concat));
    try std.testing.expectEqual(@as(u8, 60), descForMode(.postgres).bindingPower(.add));
}
