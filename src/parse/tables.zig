//! Table-expression parsing: FROM items, joins,
//! table functions, and table aliases.
//! table expressions, and ORDER BY.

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

pub fn parseTableExprList(self: anytype) Error!SmallVector(ast.TableExpr, 2) {
    var list: SmallVector(ast.TableExpr, 2) = .{};
    while (true) {
        const item = try self.parseTableExpr();
        try list.append(self.arena, item);
        // An ON or USING with no join at all is a
        // semantic error in SQLite, not a syntax
        // error; the constraint is parsed and dropped.
        if (list.len == 1 and list.constItems()[0].kind != .join and
            !(self.atKw(.on) and self.peekKw(1) == .conflict) and
            (self.atKw(.on) or self.atKw(.using)))
        {
            if (self.eatKw(.on)) {
                _ = try self.parseExpr();
            } else {
                _ = try self.expectKw(.using, "USING");
                _ = try self.expect(.lparen, "'('");
                _ = try self.parseNameList(2);
                _ = try self.expect(.rparen, "')'");
            }
        }
        // A second constraint after a join that
        // already carries one is a syntax error.
        if (list.len >= 1 and
            !(self.atKw(.on) and self.peekKw(1) == .conflict) and
            (self.atKw(.on) or self.atKw(.using)))
        {
            const last = list.constItems()[list.len - 1];
            if (last.kind == .join and last.kind.join.constraint != null) {
                return self.fail(.unexpected_token, "JOIN");
            }
        }
        // A comma join may carry an ON or USING
        // constraint in SQLite.
        if (list.len >= 2 and (self.atKw(.on) or self.atKw(.using))) {
            const right = list.constItems()[list.len - 1];
            const left = list.constItems()[list.len - 2];
            list.len -= 2;
            var constraint: ast.TableExpr.Constraint = undefined;
            if (self.eatKw(.on)) {
                constraint = .{ .on = try self.parseExpr() };
            } else {
                _ = try self.expectKw(.using, "USING");
                _ = try self.expect(.lparen, "'('");
                const cols = try self.parseNameList(2);
                _ = try self.expect(.rparen, "')'");
                constraint = .{ .using = cols };
            }
            const left_ptr = try self.create(ast.TableExpr, left);
            const right_ptr = try self.create(ast.TableExpr, right);
            try list.append(self.arena, .{
                .span = left.span.join(right.span),
                .kind = .{ .join = .{
                    .left = left_ptr,
                    .kind = .cross,
                    .natural = false,
                    .right = right_ptr,
                    .constraint = constraint,
                } },
            });
        }
        if (!self.eat(.comma)) break;
    }
    return list;
}

/// The join operator ahead, if any: its kind, its
/// NATURAL flag, and the number of tokens it spans
/// (including JOIN). SQLite accepts up to three join
/// words before JOIN and validates the combination
/// semantically, so unknown words are collected and
/// ignored; PostgreSQL accepts only the standard
/// combinations.
pub fn scanJoinOp(self: anytype) ?struct { kind: ast.TableExpr.JoinKind, natural: bool, span: usize } {
    const desc = @TypeOf(self.*).dialect_desc;
    var natural = false;
    var left_flag = false;
    var right_flag = false;
    var cross_flag = false;
    const Word = enum { natural, left, right, full, cross, inner, outer, other };
    var words: [3]Word = undefined;
    var word_count: usize = 0;
    var i: usize = 0;
    while (i <= 3) : (i += 1) {
        const kw = self.peekKw(i);
        if (kw == .join) {
            // PostgreSQL accepts only the standard
            // combinations; SQLite validates the
            // combination semantically.
            if (!desc.sqlite_fragments) {
                const seq = words[0..word_count];
                const body: []const Word = if (seq.len > 0 and seq[0] == .natural) seq[1..] else seq;
                const valid = blk: {
                    if (body.len == 0) break :blk true;
                    if (body.len == 1) break :blk switch (body[0]) {
                        .left, .right, .full, .cross, .inner => true,
                        else => false,
                    };
                    if (body.len == 2) break :blk body[1] == .outer and switch (body[0]) {
                        .left, .right, .full => true,
                        else => false,
                    };
                    break :blk false;
                };
                if (!valid) return null;
            }
            const kind: ast.TableExpr.JoinKind = if (left_flag and right_flag)
                .full
            else if (left_flag)
                .left
            else if (right_flag)
                .right
            else if (cross_flag)
                .cross
            else
                .inner;
            return .{ .kind = kind, .natural = natural, .span = i + 1 };
        }
        if (i == 3) return null;
        switch (kw orelse {
            // A bare word counts as a join word only
            // in SQLite mode and only when a JOIN
            // follows within the word budget.
            if (!desc.sqlite_fragments) return null;
            if (self.peek(i).kind != .word) return null;
            words[word_count] = .other;
            word_count += 1;
            continue;
        }) {
            .natural => {
                natural = true;
                words[word_count] = .natural;
            },
            .left => {
                left_flag = true;
                words[word_count] = .left;
            },
            .right => {
                right_flag = true;
                words[word_count] = .right;
            },
            .full => {
                left_flag = true;
                right_flag = true;
                words[word_count] = .full;
            },
            .cross => {
                cross_flag = true;
                words[word_count] = .cross;
            },
            .inner => words[word_count] = .inner,
            .outer => words[word_count] = .outer,
            else => return null,
        }
        word_count += 1;
    }
    return null;
}

pub fn parseTableExpr(self: anytype) Error!ast.TableExpr {
    try self.enterQuery();
    defer self.leaveQuery();
    var left = try self.parseTablePrimary();
    while (true) {
        const op = self.scanJoinOp() orelse break;
        for (0..op.span) |_| _ = self.advance();
        const right = try self.parseTablePrimary();
        var constraint: ?ast.TableExpr.Constraint = null;
        // A NATURAL join with ON or USING is a semantic
        // error in SQLite, not a syntax error: the
        // constraint is parsed and stored.
        if (self.eatKw(.on)) {
            constraint = .{ .on = try self.parseExpr() };
        } else if (self.eatKw(.using)) {
            _ = try self.expect(.lparen, "'('");
            const cols = try self.parseNameList(2);
            _ = try self.expect(.rparen, "')'");
            constraint = .{ .using = cols };
        }
        const left_ptr = try self.create(ast.TableExpr, left);
        const right_ptr = try self.create(ast.TableExpr, right);
        left = .{
            .span = left.span.join(right.span),
            .kind = .{ .join = .{
                .left = left_ptr,
                .kind = op.kind,
                .natural = op.natural,
                .right = right_ptr,
                .constraint = constraint,
            } },
        };
    }
    return left;
}

pub fn parseTablePrimary(self: anytype) Error!ast.TableExpr {
    // LATERAL is a PostgreSQL form.
    const lateral = @TypeOf(self.*).dialect_desc.pg_fragments and self.eatWord("lateral");
    if (self.at(.lparen)) {
        const open = self.advance();
        if (self.atSubqueryStart()) {
            const saved_paren = self.paren_query_ok;
            self.paren_query_ok = true;
            const q = try self.parseQuery();
            self.paren_query_ok = saved_paren;
            const close = try self.expect(.rparen, "')'");
            const alias = try self.parseOptionalTableAlias();
            return .{
                .span = open.span.join(close.span),
                .lateral = lateral,
                .kind = .{ .subquery = .{ .query = q, .alias = alias } },
            };
        }
        var inner = try self.parseTableExpr();
        // A parenthesized comma list of table
        // expressions is a cross-join chain.
        while (self.eat(.comma)) {
            const right = try self.parseTableExpr();
            var constraint: ?ast.TableExpr.Constraint = null;
            if (self.eatKw(.on)) {
                constraint = .{ .on = try self.parseExpr() };
            } else if (self.eatKw(.using)) {
                _ = try self.expect(.lparen, "'('");
                const cols = try self.parseNameList(2);
                _ = try self.expect(.rparen, "')'");
                constraint = .{ .using = cols };
            }
            const left_ptr = try self.create(ast.TableExpr, inner);
            const right_ptr = try self.create(ast.TableExpr, right);
            inner = .{
                .span = inner.span.join(right.span),
                .kind = .{ .join = .{
                    .left = left_ptr,
                    .kind = .cross,
                    .natural = false,
                    .right = right_ptr,
                    .constraint = constraint,
                } },
            };
        }
        // A parenthesized join may carry its alias
        // inside the parentheses; a parenthesized
        // table expression may carry it after them.
        var alias = try self.parseOptionalTableAlias();
        const close = try self.expect(.rparen, "')'");
        if (alias == null) alias = try self.parseOptionalTableAlias();
        const inner_ptr = try self.create(ast.TableExpr, inner);
        return .{
            .span = open.span.join(close.span),
            .lateral = lateral,
            .kind = .{ .paren = .{ .inner = inner_ptr, .alias = alias } },
        };
    }
    // A bare VALUES table expression is a PostgreSQL
    // form; SQLite requires parentheses.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.values)) {
        const rows = try self.parseValuesRows();
        const alias = try self.parseOptionalTableAlias();
        return .{
            .span = self.cur().span,
            .lateral = lateral,
            .kind = .{ .values = .{ .rows = rows, .alias = alias } },
        };
    }
    const name = try self.parseQualifiedNameOrString();
    if (self.at(.lparen)) {
        const call = try self.parseFunctionCallRest(name);
        var with_ordinality = false;
        // WITH ORDINALITY is a PostgreSQL form.
        if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.with)) {
            _ = try self.expectKw(.ordinality, "ORDINALITY");
            with_ordinality = true;
        }
        const alias = try self.parseOptionalTableAlias();
        return .{
            .span = call.span,
            .lateral = lateral,
            .kind = .{ .function = .{ .call = call, .alias = alias, .with_ordinality = with_ordinality } },
        };
    }
    const alias = try self.parseOptionalTableAlias();
    var ref: ast.TableExpr.TableRef = .{ .name = name, .alias = alias };
    try self.parseIndexedSuffix(&ref);
    return .{
        .span = name.span,
        .lateral = lateral,
        .kind = .{ .table = ref },
    };
}

pub fn parseOptionalTableAlias(self: anytype) Error!?ast.TableAlias {
    var name: Name = undefined;
    if (self.eatKw(.as)) {
        name = try self.parseNameOrString();
    } else if (self.at(.string)) {
        name = try self.parseNameOrString();
    } else {
        if (!self.atLooseNameStart()) return null;
        if (self.curKw()) |k| {
            switch (k) {
                .where,
                .group,
                .order,
                .having,
                .limit,
                .offset,
                .union_,
                .intersect,
                .except,
                .join,
                .inner,
                .left,
                .right,
                .full,
                .cross,
                .natural,
                .on,
                .using,
                .fetch,
                .returning,
                .values,
                .indexed,
                .not,
                .with,
                .set,
                .from,
                => return null,
                .window => {
                    if ((self.peekNameStart(1) or self.peek(1).kind == .string) and self.peekKw(2) == .as and
                        self.peek(3).kind == .lparen) return null;
                },
                else => {},
            }
        }
        name = try self.parseName();
    }
    var alias: ast.TableAlias = .{ .span = name.span, .name = name };
    // Alias column-name lists are a PostgreSQL form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eat(.lparen)) {
        alias.columns = try self.parseNameList(4);
        const close = try self.expect(.rparen, "')'");
        alias.span = name.span.join(close.span);
    }
    return alias;
}

// -- DML ---------------------------------------------------------------
