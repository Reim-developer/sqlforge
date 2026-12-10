//! Recursive-descent SQL parser with Pratt expression parsing.
//!
//! The parser is total: hostile input yields a positioned
//! diagnostic, never a panic or an unbounded loop. Recursion depth
//! is capped; exceeding the cap is a clean error.

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const errors = @import("diag");
const interner_mod = @import("interner");
const mem = @import("mem");
const dialect_mod = @import("dialect");
const SmallVector = mem.SmallVector;
const Span = ast.Span;
const Token = lexer.Token;
const Keyword = lexer.Keyword;
const Diagnostic = errors.Diagnostic;
const expr_mod = @import("expr.zig");
const special_mod = @import("special.zig");
const names_mod = @import("names.zig");
const literals_mod = @import("literals.zig");
const query_mod = @import("query.zig");
const dml_mod = @import("dml.zig");
const ddl_mod = @import("ddl.zig");
const constraints_mod = @import("constraints.zig");
const types_mod = @import("types.zig");
const stmt_mod = @import("stmt.zig");

pub const Error = error{ ParseError, OutOfMemory };

/// Maximum expression nesting depth. Expression recursion
/// spends few frames per level, so this budget stays
/// generous; real corpora nest expressions deeply.
pub const max_depth: u32 = 256;

/// Maximum query nesting depth, counted separately:
/// each subquery level recurses through roughly nine
/// parser frames, so this budget is sized for the
/// smallest common thread stack (1 MiB on Windows).
/// Two units are spent per subquery level (query and
/// table expression), giving 32 nested subqueries.
pub const max_query_depth: u32 = 64;

const Expr = ast.Expr;
const Statement = ast.Statement;
const Query = ast.Query;
const QueryBody = ast.QueryBody;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

/// The parser, generic over the interner implementation
/// and the dialect descriptor: the runtime `Parser` uses
/// the allocator-backed `Interner`, while comptime
/// evaluation uses `ComptimeInterner`. The grammar logic
/// is shared; the descriptor (see the dialect module)
/// selects operator tables, binding powers, fragment
/// gates, and clause hooks at comptime, so a disabled
/// fragment costs nothing at runtime. SQLite is the
/// base dialect: core grammar code is SQLite-shaped,
/// and other dialects plug in through the descriptor's
/// hooks.
pub fn ParserType(comptime InternerT: type, comptime desc: dialect_mod.Desc) type {
    return struct {
        /// The dialect descriptor this parser runs.
        pub const dialect_desc = desc;
        /// The dialect hooks type.
        pub const Hooks = desc.Hooks;

        /// Binding power of an operator in this dialect.
        pub fn bindingPower(self: *const @This(), op: ast.BinaryOp) u8 {
            _ = self;
            return desc.bindingPower(op);
        }

        /// The hook context handed to dialect hooks.
        pub fn hookCtx(self: *@This()) dialect_mod.HookCtx(@This()) {
            return .{ .p = self };
        }
        source: []const u8,
        tokens: []const Token,
        lex_diag: ?Diagnostic,
        arena: std.mem.Allocator,
        interner: *InternerT,
        pos: usize = 0,
        depth: u32 = 0,
        query_depth: u32 = 0,
        diag: ?Diagnostic = null,
        allow_default: bool = false,
        in_trigger_body: bool = false,
        /// Set by parseGenerated: the generated form
        /// carried an explicit STORED, VIRTUAL, or
        /// IDENTITY keyword.
        last_generated_explicit: bool = false,
        /// The previous column constraint was a generated
        /// form without an explicit STORED or VIRTUAL.
        prev_generated_implicit: bool = false,

        // -- statement-family methods (defined in sibling modules) ------------
        pub const makeExpr = expr_mod.makeExpr;
        pub const parseExpr = expr_mod.parseExpr;
        pub const startsQuantifiedComparison = expr_mod.startsQuantifiedComparison;
        pub const tokenBinaryOp = expr_mod.tokenBinaryOp;
        pub const parseExprBp = expr_mod.parseExprBp;
        pub const parseIs = expr_mod.parseIs;
        pub const parseInSource = expr_mod.parseInSource;
        pub const parseUnary = expr_mod.parseUnary;
        pub const parsePostfix = expr_mod.parsePostfix;
        pub const parsePrimary = expr_mod.parsePrimary;
        pub const parseNameRest = expr_mod.parseNameRest;
        pub const parseWordPrimary = expr_mod.parseWordPrimary;
        pub const looksLikeFunctionCall = special_mod.looksLikeFunctionCall;
        pub const tryParseTypedLiteral = special_mod.tryParseTypedLiteral;
        pub const parseCase = special_mod.parseCase;
        pub const parseCast = special_mod.parseCast;
        pub const parseRaise = special_mod.parseRaise;
        pub const parseExtract = special_mod.parseExtract;
        pub const parseSubstring = special_mod.parseSubstring;
        pub const parseTrim = special_mod.parseTrim;
        pub const parsePosition = special_mod.parsePosition;
        pub const parseOverlay = special_mod.parseOverlay;
        pub const parseFunctionCallRest = expr_mod.parseFunctionCallRest;
        pub const parseFunctionArg = expr_mod.parseFunctionArg;
        pub const parseExprAsArg = expr_mod.parseExprAsArg;
        pub const parseCallSuffixes = expr_mod.parseCallSuffixes;
        pub const parseWindow = query_mod.parseWindow;
        pub const parseFrame = query_mod.parseFrame;
        pub const parseFrameBound = query_mod.parseFrameBound;
        pub const atQueryStart = query_mod.atQueryStart;
        pub const atSubqueryStart = query_mod.atSubqueryStart;
        pub const parseOrderBy = query_mod.parseOrderBy;
        pub const parseOrderItem = query_mod.parseOrderItem;
        pub const parseWith = query_mod.parseWith;
        pub const parseNameList = query_mod.parseNameList;
        pub const parseNameListOrString = query_mod.parseNameListOrString;
        pub const parseCte = query_mod.parseCte;
        pub const parseQuery = query_mod.parseQuery;
        pub const parseQueryWith = query_mod.parseQueryWith;
        pub const parseLimitClause = query_mod.parseLimitClause;
        pub const setOpPrec = query_mod.setOpPrec;
        pub const parseQueryBodySet = query_mod.parseQueryBodySet;
        pub const parseQueryBodyPrimary = query_mod.parseQueryBodyPrimary;
        pub const parseValuesRows = query_mod.parseValuesRows;
        pub const parseValuesRow = query_mod.parseValuesRow;
        pub const parseSelectCore = query_mod.parseSelectCore;
        pub const parseGroupItem = query_mod.parseGroupItem;
        pub const parseWindowDef = query_mod.parseWindowDef;
        pub const parseSelectList = query_mod.parseSelectList;
        pub const parseSelectItem = query_mod.parseSelectItem;
        pub const parseOptionalAlias = query_mod.parseOptionalAlias;
        pub const parseTableExprList = query_mod.parseTableExprList;
        pub const parseTableExpr = query_mod.parseTableExpr;
        pub const parseTablePrimary = query_mod.parseTablePrimary;
        pub const parseOptionalTableAlias = query_mod.parseOptionalTableAlias;
        pub const parseConflictAlgo = dml_mod.parseConflictAlgo;
        pub const parseReturning = dml_mod.parseReturning;
        pub const parseInsert = dml_mod.parseInsert;
        pub const parseOnConflict = dml_mod.parseOnConflict;
        pub const parseAssignments = dml_mod.parseAssignments;
        pub const parseAssignment = dml_mod.parseAssignment;
        pub const peekQueryStart = dml_mod.peekQueryStart;
        pub const parseTableRef = dml_mod.parseTableRef;
        pub const parseIndexedSuffix = dml_mod.parseIndexedSuffix;
        pub const atOnConflict = dml_mod.atOnConflict;
        pub const startsParenthesizedQuery = dml_mod.startsParenthesizedQuery;
        pub const parseUpdate = dml_mod.parseUpdate;
        pub const parseDelete = dml_mod.parseDelete;
        pub const parseIndexedColumn = constraints_mod.parseIndexedColumn;
        pub const atGeneratedClause = types_mod.atGeneratedClause;
        pub const atOpclassStart = constraints_mod.atOpclassStart;
        pub const parseIndexedColumnList = constraints_mod.parseIndexedColumnList;
        pub const parseFkAction = constraints_mod.parseFkAction;
        pub const parseForeignKeyRest = constraints_mod.parseForeignKeyRest;
        pub const parseColumnConstraint = constraints_mod.parseColumnConstraint;
        pub const parseDeferrableInitially = constraints_mod.parseDeferrableInitially;
        pub const parseDefaultExpr = constraints_mod.parseDefaultExpr;
        pub const parseGenerated = constraints_mod.parseGenerated;
        pub const parseSequenceOptions = constraints_mod.parseSequenceOptions;
        pub const parseColumnDef = constraints_mod.parseColumnDef;
        pub const atTableConstraintStart = constraints_mod.atTableConstraintStart;
        pub const parseTableConstraint = constraints_mod.parseTableConstraint;
        pub const parseCreateTable = ddl_mod.parseCreateTable;
        pub const tryParseAsColumns = ddl_mod.tryParseAsColumns;
        pub const parseTableOptions = ddl_mod.parseTableOptions;
        pub const parseCreateIndex = ddl_mod.parseCreateIndex;
        pub const parseCreateView = ddl_mod.parseCreateView;
        pub const parseCreateVirtualTable = ddl_mod.parseCreateVirtualTable;
        pub const parseVirtualTableArgs = ddl_mod.parseVirtualTableArgs;
        pub const parseCreateTrigger = ddl_mod.parseCreateTrigger;
        pub const parseCreate = ddl_mod.parseCreate;
        pub const parseDrop = ddl_mod.parseDrop;
        pub const parseAlterTable = ddl_mod.parseAlterTable;
        pub const parseAlterAction = ddl_mod.parseAlterAction;
        pub const parseTypeParam = types_mod.parseTypeParam;
        pub const parseTypeName = types_mod.parseTypeName;
        pub const parseBegin = stmt_mod.parseBegin;
        pub const parseCommit = stmt_mod.parseCommit;
        pub const parseAndChain = stmt_mod.parseAndChain;
        pub const parseRollback = stmt_mod.parseRollback;
        pub const parseExplain = stmt_mod.parseExplain;
        pub const unescapeQuoted = names_mod.unescapeQuoted;
        pub const parseBracketName = names_mod.parseBracketName;
        pub const atNameStart = names_mod.atNameStart;
        pub const parseName = names_mod.parseName;
        pub const parseNameLoose = names_mod.parseNameLoose;
        pub const parseNameOrString = names_mod.parseNameOrString;
        pub const peekNameStart = names_mod.peekNameStart;
        pub const atLooseNameStart = names_mod.atLooseNameStart;
        pub const parseQualifiedName = names_mod.parseQualifiedName;
        pub const parseQualifiedNameLoose = names_mod.parseQualifiedNameLoose;
        pub const parseQualifiedNameOrString = names_mod.parseQualifiedNameOrString;
        pub const decodeString = literals_mod.decodeString;
        pub const decodeEString = literals_mod.decodeEString;
        pub const decodeDollarString = literals_mod.decodeDollarString;
        pub const decodeBlob = literals_mod.decodeBlob;
        pub const parsePragma = stmt_mod.parsePragma;
        pub const parseExplainOption = stmt_mod.parseExplainOption;
        pub const parsePragmaValue = stmt_mod.parsePragmaValue;
        pub const parseVacuum = stmt_mod.parseVacuum;
        pub const parseAttach = stmt_mod.parseAttach;

        pub fn init(
            arena: std.mem.Allocator,
            interner: *InternerT,
            source: []const u8,
            lexed: lexer.Result,
        ) @This() {
            return .{
                .source = source,
                .tokens = lexed.tokens,
                .lex_diag = lexed.diag,
                .arena = arena,
                .interner = interner,
            };
        }

        /// Build a Name by interning its decoded text.
        pub fn internName(self: *@This(), span: Span, text: []const u8) Error!Name {
            return .{ .span = span, .id = try self.interner.intern(text) };
        }

        // -- token helpers -------------------------------------------------

        pub fn cur(self: *const @This()) Token {
            return self.tokens[self.pos];
        }

        pub fn peek(self: *const @This(), n: usize) Token {
            const i = @min(self.pos + n, self.tokens.len - 1);
            return self.tokens[i];
        }

        pub fn advance(self: *@This()) Token {
            const t = self.cur();
            if (self.pos + 1 < self.tokens.len) self.pos += 1;
            return t;
        }

        pub fn at(self: *const @This(), kind: lexer.Kind) bool {
            return self.cur().kind == kind;
        }

        pub fn atEof(self: *const @This()) bool {
            return self.cur().kind == .eof;
        }

        pub fn eat(self: *@This(), kind: lexer.Kind) bool {
            if (self.at(kind)) {
                _ = self.advance();
                return true;
            }
            return false;
        }

        pub fn curKw(self: *const @This()) ?Keyword {
            return lexer.classifyKeyword(self.cur().text);
        }

        pub fn peekKw(self: *const @This(), n: usize) ?Keyword {
            const t = self.peek(n);
            if (t.kind != .word) return null;
            return lexer.classifyKeyword(t.text);
        }

        pub fn atKw(self: *const @This(), kw: Keyword) bool {
            return lexer.isKeyword(self.cur(), kw);
        }

        pub fn eatKw(self: *@This(), kw: Keyword) bool {
            if (self.atKw(kw)) {
                _ = self.advance();
                return true;
            }
            return false;
        }

        /// True when the current token is the given word,
        /// compared case-insensitively. For words outside
        /// the keyword table (array, lateral, tablespace).
        pub fn atWord(self: *const @This(), word: []const u8) bool {
            const t = self.cur();
            return t.kind == .word and std.ascii.eqlIgnoreCase(t.text, word);
        }

        pub fn eatWord(self: *@This(), word: []const u8) bool {
            if (self.atWord(word)) {
                _ = self.advance();
                return true;
            }
            return false;
        }

        /// Parse the optional sort-order and nulls-order
        /// enum fields.
        pub fn parseOrderNulls(self: *@This(), order: anytype, nulls: anytype) Error!void {
            switch (self.curKw() orelse return) {
                .asc => {
                    _ = self.advance();
                    order.* = .asc;
                },
                .desc => {
                    _ = self.advance();
                    order.* = .desc;
                },
                else => {},
            }
            if (!self.eatKw(.nulls)) return;
            switch (self.curKw() orelse return self.fail(.unexpected_token, "FIRST or LAST")) {
                .first => {
                    _ = self.advance();
                    nulls.* = .first;
                },
                .last => {
                    _ = self.advance();
                    nulls.* = .last;
                },
                else => return self.fail(.unexpected_token, "FIRST or LAST"),
            }
        }

        /// (CASCADE or RESTRICT) into the caller's field.
        pub fn parseOptBehavior(self: *@This(), out: anytype) void {
            switch (self.curKw() orelse return) {
                .cascade => {
                    _ = self.advance();
                    out.* = .cascade;
                },
                .restrict => {
                    _ = self.advance();
                    out.* = .restrict;
                },
                else => {},
            }
        }

        // -- errors --------------------------------------------------------

        pub fn fail(self: *@This(), kind: errors.Kind, expected: []const u8) Error {
            if (self.diag == null) {
                const t = self.cur();
                if (t.kind == .invalid and self.lex_diag != null) {
                    self.diag = self.lex_diag;
                } else {
                    self.diag = .{
                        .span = t.span,
                        .kind = if (t.kind == .eof and kind == .unexpected_token) .unexpected_eof else kind,
                        .expected = expected,
                        .found = t.describe(),
                    };
                }
            }
            return error.ParseError;
        }

        pub fn failAt(self: *@This(), span: Span, kind: errors.Kind, expected: []const u8) Error {
            if (self.diag == null) {
                self.diag = .{ .span = span, .kind = kind, .expected = expected, .found = "" };
            }
            return error.ParseError;
        }

        pub fn expect(self: *@This(), kind: lexer.Kind, expected: []const u8) Error!Token {
            if (self.at(kind)) return self.advance();
            return self.fail(.unexpected_token, expected);
        }

        pub fn expectKw(self: *@This(), kw: Keyword, expected: []const u8) Error!Token {
            if (self.atKw(kw)) return self.advance();
            return self.fail(.unexpected_token, expected);
        }

        pub fn enter(self: *@This()) Error!void {
            self.depth += 1;
            if (self.depth > max_depth) return self.fail(.too_deep, "");
        }

        pub fn leave(self: *@This()) void {
            self.depth -= 1;
        }

        pub fn enterQuery(self: *@This()) Error!void {
            self.query_depth += 1;
            if (self.query_depth > max_query_depth) return self.fail(.too_deep, "");
        }

        pub fn leaveQuery(self: *@This()) void {
            self.query_depth -= 1;
        }

        // -- allocation helpers ---------------------------------------------

        pub fn create(self: *@This(), comptime T: type, value: T) Error!*T {
            if (@inComptime()) {
                // Typed comptime storage: allocator byte memory
                // cannot be dereferenced as `T` at comptime.
                comptime var storage: [1]T = undefined;
                storage[0] = value;
                return &storage[0];
            }
            const ptr = try self.arena.create(T);
            ptr.* = value;
            return ptr;
        }

        pub fn dupe(self: *@This(), text: []const u8) Error![]const u8 {
            return try self.arena.dupe(u8, text);
        }

        pub fn finishList(self: *@This(), comptime T: type, comptime N: usize, lst: *SmallVector(T, N)) Error![]T {
            return try mem.finishSlice(self.arena, T, lst.constItems());
        }

        // -- comma-separated lists ------------------------------------------

        /// Parse one or more comma-separated items into a small vector.
        pub fn parseCommaList(
            self: *@This(),
            comptime T: type,
            comptime N: usize,
            comptime parseFn: anytype,
        ) Error!SmallVector(T, N) {
            var list: SmallVector(T, N) = .{};
            try self.parseCommaListRest(T, N, parseFn, &list);
            return list;
        }

        /// Append comma-separated items to `list`, parsing at least one
        /// item. Used when earlier items are already parsed and the
        /// separating comma has been consumed.
        pub fn parseCommaListRest(
            self: *@This(),
            comptime T: type,
            comptime N: usize,
            comptime parseFn: anytype,
            list: *SmallVector(T, N),
        ) Error!void {
            while (true) {
                try list.append(self.arena, try parseFn(self));
                if (!self.eat(.comma)) break;
            }
        }

        /// Parse a possibly empty comma-separated list up to a closing
        /// token, which is consumed and returned with the items. The
        /// opening token is already consumed by the caller.
        pub fn parseParenCommaList(
            self: *@This(),
            comptime T: type,
            comptime N: usize,
            comptime parseFn: anytype,
            close: lexer.Kind,
            close_msg: []const u8,
        ) Error!struct { items: SmallVector(T, N), close: Token } {
            var list: SmallVector(T, N) = .{};
            if (!self.at(close)) try self.parseCommaListRest(T, N, parseFn, &list);
            return .{ .items = list, .close = try self.expect(close, close_msg) };
        }

        /// Parse one or more comma-separated items into an owned slice.
        pub fn parseCommaListAlloc(
            self: *@This(),
            comptime T: type,
            comptime parseFn: anytype,
        ) Error![]T {
            var list: SmallVector(T, 4) = .{};
            while (true) {
                try list.append(self.arena, try parseFn(self));
                if (!self.eat(.comma)) break;
            }
            return try self.finishList(T, 4, &list);
        }

        // -- names ----------------------------------------------------------

        /// Keywords that can never be a bare identifier. This is
        /// the SQLite reserved set: every other keyword falls
        /// back to an identifier in name positions (SQLite's
        /// %fallback mechanism), so "SELECT end FROM t" names a
        /// column while "SELECT select FROM t" is a syntax
        /// error. Construct keywords handled before name parsing
        /// (CASE, CAST, EXISTS, literals) keep their dispatch in
        /// expression primaries regardless of this table.
        pub fn isHardReserved(kw: Keyword) bool {
            return switch (kw) {
                .add,
                .all,
                .alter,
                .and_,
                .as,
                .autoincrement,
                .between,
                .case,
                .check,
                .collate,
                .commit,
                .constraint,
                .create,
                .default,
                .deferrable,
                .delete,
                .distinct,
                .drop,
                .else_,
                .escape,
                .except,
                .exists,
                .foreign,
                .from,
                .group,
                .having,
                .in_,
                .index,
                .insert,
                .intersect,
                .into,
                .is,
                .isnull,
                .join,
                .limit,
                .not,
                .notnull,
                .nothing,
                .null,
                .on,
                .or_,
                .order,
                .primary,
                .references,
                .returning,
                .select,
                .set,
                .table,
                .then,
                .to,
                .transaction,
                .union_,
                .unique,
                .update,
                .using,
                .values,
                .when,
                .where,
                => true,
                else => false,
            };
        }

        /// Parse a collation name. SQLite accepts fallback
        /// keywords as collation names except the join-kind
        /// keywords and INDEXED, which its grammar reserves in
        /// this position.
        pub fn parseCollateName(self: *@This()) Error!Name {
            if (self.curKw()) |kw| {
                switch (kw) {
                    .cross, .full, .indexed, .inner, .left, .natural, .outer, .right => {
                        return self.fail(.expected_identifier, "collation name");
                    },
                    else => {},
                }
            }
            return try self.parseNameOrString();
        }

        // -- statement dispatch --------------------------------------------------

        /// Statement handlers dispatched by leading keyword.
        const StatementHandler = *const fn (*@This(), ?ast.With) Error!Statement;

        /// Adapt a dialect hook handler (which takes a
        /// hook context) to the core handler signature.
        fn hookHandler(comptime handler: anytype) StatementHandler {
            const SelfType = @This();
            return &struct {
                fn call(self: *SelfType, _: ?ast.With) Error!Statement {
                    var ctx = self.hookCtx();
                    return handler(&ctx);
                }
            }.call;
        }

        const statement_handlers = blk: {
            var table: [@typeInfo(Keyword).@"enum".field_names.len]?StatementHandler = @splat(null);
            const entries = .{
                .{ .select, &stmtQuery },        .{ .values, &stmtQuery },
                .{ .insert, &stmtInsert },       .{ .update, &stmtUpdate },
                .{ .delete, &stmtDelete },       .{ .create, &stmtCreate },
                .{ .drop, &stmtDrop },           .{ .alter, &stmtAlter },
                .{ .begin, &stmtBegin },         .{ .commit, &stmtCommit },
                .{ .end, &stmtCommit },          .{ .rollback, &stmtRollback },
                .{ .savepoint, &stmtSavepoint }, .{ .release, &stmtRelease },
                .{ .explain, &stmtExplain },     .{ .vacuum, &stmtVacuum },
                .{ .analyze, &stmtAnalyze },
            };
            for (entries) |entry| {
                table[@backingInt(@field(Keyword, @tagName(entry[0])))] = entry[1];
            }
            if (desc.sqlite_fragments) {
                const sqlite_entries = .{
                    .{ .replace, &stmtReplace }, .{ .pragma, &stmtPragma },
                    .{ .reindex, &stmtReindex }, .{ .attach, &stmtAttach },
                    .{ .detach, &stmtDetach },
                };
                for (sqlite_entries) |entry| {
                    table[@backingInt(@field(Keyword, @tagName(entry[0])))] = entry[1];
                }
            }
            for (Hooks.statement_handlers) |entry| {
                table[@backingInt(@field(Keyword, @tagName(entry[0])))] = hookHandler(entry[1]);
            }
            break :blk table;
        };

        /// True when the token at the given offset can
        /// start a statement.
        pub fn peekStatementStart(self: *const @This(), offset: usize) bool {
            const t = self.peek(offset);
            if (t.kind == .lparen) return true;
            const kw = lexer.classifyKeyword(t.text) orelse return false;
            if (kw == .with) return true;
            return statement_handlers[@backingInt(kw)] != null;
        }

        fn stmtQuery(self: *@This(), with: ?ast.With) Error!Statement {
            const q = if (with) |w| try self.parseQueryWith(w) else try self.parseQuery();
            return .{ .span = q.span, .kind = .{ .query = q } };
        }

        fn stmtInsert(self: *@This(), with: ?ast.With) Error!Statement {
            return try self.parseInsert(with, false);
        }

        fn stmtReplace(self: *@This(), with: ?ast.With) Error!Statement {
            return try self.parseInsert(with, true);
        }

        fn stmtUpdate(self: *@This(), with: ?ast.With) Error!Statement {
            return try self.parseUpdate(with);
        }

        fn stmtDelete(self: *@This(), with: ?ast.With) Error!Statement {
            return try self.parseDelete(with);
        }

        fn stmtCreate(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseCreate();
        }

        fn stmtDrop(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseDrop();
        }

        fn stmtAlter(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseAlterTable();
        }

        fn stmtBegin(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseBegin();
        }

        fn stmtCommit(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseCommit();
        }

        fn stmtRollback(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseRollback();
        }

        fn stmtSavepoint(self: *@This(), _: ?ast.With) Error!Statement {
            const start = self.advance();
            return .{ .span = start.span, .kind = .{ .savepoint = try self.parseNameOrString() } };
        }

        fn stmtRelease(self: *@This(), _: ?ast.With) Error!Statement {
            const start = self.advance();
            _ = self.eatKw(.savepoint);
            return .{ .span = start.span, .kind = .{ .release = try self.parseNameOrString() } };
        }

        fn stmtExplain(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseExplain();
        }

        fn stmtPragma(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parsePragma();
        }

        fn stmtVacuum(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseVacuum();
        }

        fn stmtAnalyze(self: *@This(), _: ?ast.With) Error!Statement {
            const start = self.advance();
            var name: ?QualifiedName = null;
            if (self.atNameStart() or self.at(.string)) name = try self.parseQualifiedNameOrString();
            return .{ .span = start.span, .kind = .{ .analyze = .{ .name = name } } };
        }

        fn stmtReindex(self: *@This(), _: ?ast.With) Error!Statement {
            const start = self.advance();
            var name: ?QualifiedName = null;
            if (self.atNameStart() or self.at(.string)) name = try self.parseQualifiedNameOrString();
            return .{ .span = start.span, .kind = .{ .reindex = .{ .name = name } } };
        }

        fn stmtAttach(self: *@This(), _: ?ast.With) Error!Statement {
            return try self.parseAttach();
        }

        fn stmtDetach(self: *@This(), _: ?ast.With) Error!Statement {
            const start = self.advance();
            _ = self.eatKw(.database);
            return .{ .span = start.span, .kind = .{ .detach = try self.parseNameOrString() } };
        }

        pub fn parseStatement(self: *@This()) Error!Statement {
            try self.enter();
            defer self.leave();
            if (self.at(.invalid)) return self.fail(.unexpected_token, "");
            if (self.atKw(.with)) {
                const with = try self.parseWith();
                // After WITH, only DML and query handlers are valid.
                if (self.curKw()) |kw| {
                    switch (kw) {
                        .insert, .replace, .update, .delete => {
                            // SQLite trigger bodies allow WITH
                            // only before SELECT.
                            if (self.in_trigger_body)
                                return self.fail(.unexpected_token, "WITH before INSERT, UPDATE, or DELETE in a trigger body");
                            return try statement_handlers[@backingInt(kw)].?(self, with);
                        },
                        else => {},
                    }
                }
                return try stmtQuery(self, with);
            }
            if (self.at(.lparen)) return try stmtQuery(self, null);
            const kw = self.curKw() orelse return self.fail(.expected_statement, "");
            const handler = statement_handlers[@backingInt(kw)] orelse
                return self.fail(.expected_statement, "");
            return try handler(self, null);
        }

        /// Parse all statements in the input. Empty statements (stray
        /// semicolons) are skipped.
        pub fn parseStatements(self: *@This()) Error![]Statement {
            var stmts: SmallVector(Statement, 4) = .{};
            while (true) {
                while (self.eat(.semicolon)) {}
                if (self.atEof()) break;
                try stmts.append(self.arena, try self.parseStatement());
                if (!self.at(.semicolon) and !self.atEof()) {
                    return self.fail(.unexpected_token, "';' or end of input");
                }
            }
            return try self.finishList(Statement, 4, &stmts);
        }
    };
}

/// The runtime parser: `ParserType` over the allocator-backed
/// interner in the unified dialect.
pub const Parser = ParserType(interner_mod.Interner, dialect_mod.descForMode(.unified));

/// The parser type for a dialect mode.
pub fn ParserFor(comptime mode: dialect_mod.Mode) type {
    return ParserType(interner_mod.Interner, dialect_mod.descForMode(mode));
}

test "parser runs at comptime" {
    const ok = comptime blk: {
        @setEvalBranchQuota(10_000_000);
        var buf: [256 * 1024]u8 align(64) = undefined;
        var bump = mem.ComptimeBump.init(&buf);
        const alloc = bump.allocator();
        var interner_state = interner_mod.ComptimeInterner.init();
        const src = "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT NOT NULL); " ++
            "SELECT name FROM people WHERE id = 1 AND name <> 'x'";
        const lexed = try lexer.lex(alloc, src);
        var p = ParserType(interner_mod.ComptimeInterner, dialect_mod.descForMode(.unified)).init(alloc, &interner_state, src, lexed);
        const stmts = try p.parseStatements();
        const col = stmts[0].kind.create_table.columns.constItems()[1];
        break :blk stmts.len == 2 and
            std.mem.eql(u8, interner_state.str(col.name.id), "name") and
            stmts[1].kind == .query;
    };
    try std.testing.expect(ok);
}
