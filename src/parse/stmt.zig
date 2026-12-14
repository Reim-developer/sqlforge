//! Transaction and miscellaneous statement parsing.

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
const Expr = ast.Expr;
const Statement = ast.Statement;
const Query = ast.Query;
const QueryBody = ast.QueryBody;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

pub fn parseBegin(self: anytype) Error!Statement {
    const start = try self.expectKw(.begin, "BEGIN");
    var begin: ast.Begin = .{ .span = start.span };
    // DEFERRED / IMMEDIATE / EXCLUSIVE modes are SQLite
    // forms.
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments) if (self.curKw()) |mode_kw| switch (mode_kw) {
        .deferred => {
            _ = self.advance();
            begin.mode = .deferred;
        },
        .immediate => {
            _ = self.advance();
            begin.mode = .immediate;
        },
        .exclusive => {
            _ = self.advance();
            begin.mode = .exclusive;
        },
        else => {},
    };
    begin.name = try self.parseTransactionName();
    // PostgreSQL transaction modes.
    if (!@TypeOf(self.*).dialect_desc.pg_fragments)
        return .{ .span = start.span, .kind = .{ .begin = begin } };
    modes: while (true) {
        switch (self.curKw() orelse break :modes) {
            .isolation => {
                _ = self.advance();
                _ = try self.expectKw(.level, "LEVEL");
                switch (self.curKw() orelse return self.fail(.unexpected_token, "isolation level")) {
                    .read => {
                        _ = self.advance();
                        if (self.eatKw(.uncommitted)) {
                            begin.isolation = .read_uncommitted;
                        } else {
                            _ = try self.expectKw(.committed, "COMMITTED");
                            begin.isolation = .read_committed;
                        }
                    },
                    .repeatable => {
                        _ = self.advance();
                        _ = try self.expectKw(.read, "READ");
                        begin.isolation = .repeatable_read;
                    },
                    .serializable => {
                        _ = self.advance();
                        begin.isolation = .serializable;
                    },
                    else => return self.fail(.unexpected_token, "isolation level"),
                }
            },
            .read => {
                _ = self.advance();
                switch (self.curKw() orelse return self.fail(.unexpected_token, "ONLY or WRITE")) {
                    .only => {
                        _ = self.advance();
                        begin.access = .read_only;
                    },
                    .write => {
                        _ = self.advance();
                        begin.access = .read_write;
                    },
                    else => return self.fail(.unexpected_token, "ONLY or WRITE"),
                }
            },
            .not => {
                _ = self.advance();
                _ = try self.expectKw(.deferrable, "DEFERRABLE");
                begin.deferrable = false;
            },
            .deferrable => {
                _ = self.advance();
                begin.deferrable = true;
            },
            else => break :modes,
        }
        // Modes may be comma-separated or space-separated.
        _ = self.eat(.comma);
    }
    return .{ .span = start.span, .kind = .{ .begin = begin } };
}

/// Parse the TRANSACTION [name] tail of BEGIN,
/// COMMIT, and ROLLBACK. The name is a SQLite form;
/// WORK is the PostgreSQL synonym for TRANSACTION.
pub fn parseTransactionName(self: anytype) Error!?Name {
    if (!self.eatKw(.transaction)) {
        _ = self.eatKw(.work);
        return null;
    }
    // PostgreSQL mode keywords after TRANSACTION are
    // modes, not a transaction name.
    const mode_kw = if (self.curKw()) |kw| switch (kw) {
        .isolation, .read, .not, .deferrable => true,
        else => false,
    } else false;
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments and !mode_kw and
        (self.atNameStart() or self.at(.string)))
    {
        return try self.parseNameOrString();
    }
    return null;
}

/// Parse the optional AND [NO] CHAIN suffix of COMMIT
/// and ROLLBACK. Returns true for AND CHAIN.
pub fn parseAndChain(self: anytype) Error!bool {
    // AND [NO] CHAIN is a PostgreSQL and MySQL form.
    if (!@TypeOf(self.*).dialect_desc.pg_fragments and
        !@TypeOf(self.*).dialect_desc.mysql_fragments) return false;
    if (!self.eatKw(.and_)) return false;
    if (self.eatKw(.no)) {
        _ = try self.expectKw(.chain, "CHAIN");
        return false;
    }
    _ = try self.expectKw(.chain, "CHAIN");
    return true;
}

/// Parse the optional [NO] RELEASE suffix of COMMIT
/// and ROLLBACK (MySQL). RELEASE with AND CHAIN is
/// a syntax error, as on the oracle.
fn parseOptRelease(self: anytype, chain: bool) Error!?bool {
    if (!@TypeOf(self.*).dialect_desc.mysql_fragments) return null;
    var release: ?bool = null;
    if (self.eatKw(.no)) {
        _ = try self.expectKw(.release, "RELEASE");
        release = false;
    } else if (self.eatKw(.release)) {
        release = true;
    }
    if (chain and release == true) {
        return self.fail(.unexpected_token, "RELEASE without AND CHAIN");
    }
    return release;
}

pub fn parseCommit(self: anytype) Error!Statement {
    const start = self.advance(); // COMMIT or END
    // COMMIT PREPARED is a PostgreSQL form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and
        start.kind == .word and self.atWord("prepared"))
    {
        _ = self.advance();
        const id = try self.parsePreparedTransactionId();
        return self.boxUtility(start.span, .{ .commit_prepared = id });
    }
    const name = try self.parseTransactionName();
    const chain = try self.parseAndChain();
    const release = try parseOptRelease(self, chain);
    return .{ .span = start.span, .kind = .{ .commit = .{ .span = start.span, .name = name, .chain = chain, .release = release } } };
}

pub fn parseRollback(self: anytype) Error!Statement {
    const start = try self.expectKw(.rollback, "ROLLBACK");
    // ROLLBACK PREPARED is a PostgreSQL form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atWord("prepared")) {
        _ = self.advance();
        const id = try self.parsePreparedTransactionId();
        return self.boxUtility(start.span, .{ .rollback_prepared = id });
    }
    var rb: ast.Rollback = .{ .span = start.span };
    rb.name = try self.parseTransactionName();
    if (self.eatKw(.to)) {
        _ = self.eatKw(.savepoint);
        rb.to_savepoint = try self.parseNameOrString();
    }
    if (rb.to_savepoint == null) {
        rb.chain = try self.parseAndChain();
        rb.release = try parseOptRelease(self, rb.chain);
    }
    return .{ .span = start.span, .kind = .{ .rollback = rb } };
}

pub fn parseExplain(self: anytype) Error!Statement {
    const start = try self.expectKw(.explain, "EXPLAIN");
    var ex: ast.Explain = .{ .span = start.span, .statement = undefined };
    // EXPLAIN QUERY PLAN is a SQLite form.
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments and self.eatKw(.query)) {
        _ = try self.expectKw(.plan, "PLAN");
        ex.query_plan = true;
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments) {
        if (self.atKw(.for_)) {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlExplainForConnection, .{ self, start });
        }
        if (self.eatWord("format")) {
            _ = try self.expect(.eq, "'='");
            if (self.eatWord("json")) {
                ex.format = .json;
            } else if (self.eatWord("tree")) {
                ex.format = .tree;
            } else if (self.eatWord("traditional")) {
                ex.format = .traditional;
            } else {
                return self.fail(.unexpected_token, "JSON, TREE, or TRADITIONAL");
            }
        }
        if (self.eatKw(.analyze)) {
            ex.analyze = true;
        }
        // EXPLAIN table [column] is the DESCRIBE
        // form; a statement keyword starts the
        // explained statement instead.
        const stmt_kw = if (self.curKw()) |kw| switch (kw) {
            .select, .insert, .update, .delete, .replace, .with, .table, .values => true,
            else => false,
        } else false;
        if (ex.format == null and !ex.analyze and !stmt_kw and
            self.atNameStart())
        {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlDescribeTable, .{ self, start });
        }
    }
    // ANALYZE is the PostgreSQL option only when a
    // statement follows it; otherwise it is the SQLite
    // ANALYZE statement itself (EXPLAIN ANALYZE [name]).
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.analyze) and
        (self.peekStatementStart(1) or
            (self.peekKw(1) == .verbose and self.peekStatementStart(2))))
    {
        _ = self.advance();
        ex.analyze = true;
    }
    // EXPLAIN VERBOSE and EXPLAIN ANALYZE VERBOSE
    // are the PostgreSQL keyword forms; VERBOSE
    // before ANALYZE or before an option list is a
    // syntax error, as the inner statement then
    // starts at ANALYZE or the parenthesis.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and
        self.atKw(.verbose) and self.peekStatementStart(1))
    {
        _ = self.advance();
        ex.verbose = true;
    }
    // EXPLAIN option lists are a PostgreSQL form,
    // never combined with the keyword forms.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and
        !ex.analyze and !ex.verbose and self.eat(.lparen))
    {
        ex.options = try self.parseCommaList(ast.Explain.Option, 2, @TypeOf(self.*).parseExplainOption);
        _ = try self.expect(.rparen, "')'");
    }
    // Reject a nested EXPLAIN before recursing: the
    // statement recursion carries no depth budget, so
    // parsing the inner statement first would let a
    // long EXPLAIN chain overflow small stacks before
    // the rejection could unwind.
    if (self.atKw(.explain)) {
        return self.fail(.unexpected_token, "statement after EXPLAIN");
    }
    const inner = try self.parseStatement();
    // PostgreSQL explains only query, DML, EXECUTE,
    // DECLARE CURSOR, CREATE TABLE AS, CREATE
    // MATERIALIZED VIEW, and REFRESH MATERIALIZED
    // VIEW statements.
    if (@TypeOf(self.*).dialect_desc.pg_fragments) {
        const explainable = switch (inner.kind) {
            .query, .insert, .update, .delete, .merge, .execute_stmt, .create_materialized_view, .refresh_materialized_view => true,
            .create_table => |ct| ct.as_query != null or
                ct.as_execute != null,
            .utility => |u| u.kind == .declare_cursor,
            else => false,
        };
        if (!explainable) {
            return self.failAt(inner.span, .unexpected_token, "explainable statement");
        }
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments) {
        const explainable = switch (inner.kind) {
            .query, .insert, .update, .delete => true,
            else => false,
        };
        if (!explainable) {
            return self.failAt(inner.span, .unexpected_token, "explainable statement");
        }
    }
    ex.statement = try self.create(Statement, inner);
    return .{ .span = start.span, .kind = .{ .explain = ex } };
}

pub fn parseExplainOption(self: anytype) Error!ast.Explain.Option {
    const name = try self.parseNameLoose();
    var value: ?[]const u8 = null;
    const t = self.cur();
    if (t.kind == .word or t.kind == .number) {
        value = try self.dupe(t.text);
        _ = self.advance();
    }
    return .{ .name = name, .value = value };
}

pub fn parsePragma(self: anytype) Error!Statement {
    const start = try self.expectKw(.pragma, "PRAGMA");
    const first = try self.parseNameOrString();
    var schema: ?Name = null;
    var name = first;
    if (self.eat(.dot)) {
        schema = first;
        name = try self.parseNameOrString();
    }
    var arg: ast.Pragma.Arg = .none;
    switch (self.cur().kind) {
        .eq => {
            _ = self.advance();
            arg = .{ .eq = try self.parsePragmaValue() };
        },
        .lparen => {
            _ = self.advance();
            const e = try self.parsePragmaValue();
            _ = try self.expect(.rparen, "')'");
            arg = .{ .paren = e };
        },
        else => {},
    }
    return .{
        .span = start.span,
        .kind = .{ .pragma = .{ .span = start.span, .schema = schema, .name = name, .arg = arg } },
    };
}

/// A PRAGMA value is a signed number, a name, or a
/// string literal (SQLite's pragma-value rule),
/// never an expression: PRAGMA journal_mode=(WAL)
/// and PRAGMA user_version=1+2 are syntax errors.
/// Names include bare words such as ON and WAL,
/// which are not expression primaries; a name
/// value is kept as a single-part column
/// expression.
pub fn parsePragmaValue(self: anytype) Error!*Expr {
    const t = self.cur();
    switch (t.kind) {
        .plus, .minus => {
            _ = self.advance();
            const n = self.cur();
            if (n.kind != .number) {
                return self.fail(.unexpected_token, "pragma value");
            }
            _ = self.advance();
            const operand = try self.makeExpr(n.span, .{
                .literal = .{ .number = try self.dupe(n.text) },
            });
            return try self.makeExpr(t.span.join(n.span), .{
                .unary = .{
                    .op = if (t.kind == .minus) .neg else .pos,
                    .expr = operand,
                },
            });
        },
        .number => {
            _ = self.advance();
            return try self.makeExpr(t.span, .{
                .literal = .{ .number = try self.dupe(t.text) },
            });
        },
        .string => {
            _ = self.advance();
            return try self.makeExpr(t.span, .{
                .literal = .{ .string = try self.decodeString(t) },
            });
        },
        .word, .quoted_ident, .backtick_ident, .bracket_ident, .lbracket => {
            // ON, DELETE, and DEFAULT are pragma values
            // although they are reserved elsewhere.
            if (self.curKw()) |kw| {
                if (kw == .on or kw == .delete or kw == .default) {
                    const word = self.advance();
                    var parts: SmallVector(Name, 2) = .{};
                    try parts.append(self.arena, try self.internName(word.span, word.text));
                    return try self.makeExpr(word.span, .{ .column = .{ .span = word.span, .parts = parts } });
                }
            }
            const name = try self.parseName();
            var parts: SmallVector(Name, 2) = .{};
            try parts.append(self.arena, name);
            return try self.makeExpr(name.span, .{ .column = .{ .span = name.span, .parts = parts } });
        },
        else => return self.fail(.unexpected_token, "pragma value"),
    }
}

pub fn parseVacuum(self: anytype) Error!Statement {
    const start = try self.expectKw(.vacuum, "VACUUM");
    var vac: Statement.Vacuum = .{ .schema = null, .into = null };
    if (self.atLooseNameStart() and !self.atKw(.into)) {
        vac.schema = try self.parseName();
    }
    // VACUUM INTO is a SQLite form.
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments and self.eatKw(.into)) {
        vac.into = try self.parseExpr();
    }
    return .{ .span = start.span, .kind = .{ .vacuum = vac } };
}

pub fn parseAttach(self: anytype) Error!Statement {
    const start = try self.expectKw(.attach, "ATTACH");
    _ = self.eatKw(.database);
    const e = try self.parseExpr();
    _ = try self.expectKw(.as, "AS");
    const name = try self.parseAttachName();
    var key: ?*Expr = null;
    if (self.eatKw(.key)) key = try self.parseExpr();
    return .{
        .span = start.span,
        .kind = .{ .attach = .{ .expr = e, .name = name, .key = key } },
    };
}
