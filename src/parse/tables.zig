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

pub fn parseTableExpr(self: anytype) Error!ast.TableExpr {
    try self.enterQuery();
    defer self.leaveQuery();
    var left = try self.parseTablePrimary();
    while (true) {
        var natural = self.eatKw(.natural);
        var kind: ?ast.TableExpr.JoinKind = null;
        if (self.curKw()) |join_kw| switch (join_kw) {
            .cross => {
                _ = self.advance();
                kind = .cross;
            },
            .inner => {
                _ = self.advance();
                kind = .inner;
            },
            .left => {
                _ = self.advance();
                _ = self.eatKw(.outer);
                if (self.eatKw(.natural)) natural = true;
                kind = .left;
            },
            .right => {
                _ = self.advance();
                _ = self.eatKw(.outer);
                if (self.eatKw(.natural)) natural = true;
                kind = .right;
            },
            .full => {
                _ = self.advance();
                _ = self.eatKw(.outer);
                if (self.eatKw(.natural)) natural = true;
                kind = .full;
            },
            .join => kind = .inner,
            else => {},
        };
        if (kind == null) {
            if (natural) return self.fail(.unexpected_token, "JOIN");
            break;
        }
        _ = try self.expectKw(.join, "JOIN");
        const right = try self.parseTablePrimary();
        var constraint: ?ast.TableExpr.Constraint = null;
        if (!natural) {
            if (self.curKw()) |constraint_kw| switch (constraint_kw) {
                .on => {
                    _ = self.advance();
                    constraint = .{ .on = try self.parseExpr() };
                },
                .using => {
                    _ = self.advance();
                    _ = try self.expect(.lparen, "'('");
                    const cols = try self.parseNameList(2);
                    _ = try self.expect(.rparen, "')'");
                    constraint = .{ .using = cols };
                },
                else => {},
            };
        }
        const left_ptr = try self.create(ast.TableExpr, left);
        const right_ptr = try self.create(ast.TableExpr, right);
        left = .{
            .span = left.span.join(right.span),
            .kind = .{ .join = .{
                .left = left_ptr,
                .kind = kind.?,
                .natural = natural,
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
            const q = try self.parseQuery();
            const close = try self.expect(.rparen, "')'");
            const alias = try self.parseOptionalTableAlias();
            return .{
                .span = open.span.join(close.span),
                .lateral = lateral,
                .kind = .{ .subquery = .{ .query = q, .alias = alias } },
            };
        }
        const inner = try self.parseTableExpr();
        const close = try self.expect(.rparen, "')'");
        const inner_ptr = try self.create(ast.TableExpr, inner);
        return .{
            .span = open.span.join(close.span),
            .lateral = lateral,
            .kind = .{ .paren = inner_ptr },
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
