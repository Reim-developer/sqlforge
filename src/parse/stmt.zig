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
const Parser = parser_mod.Parser;
const Expr = ast.Expr;
const Statement = ast.Statement;
const Query = ast.Query;
const QueryBody = ast.QueryBody;
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

pub fn parseBegin(self: *Parser) Error!Statement {
    const start = try self.expectKw(.begin, "BEGIN");
    var begin: ast.Begin = .{ .span = start.span };
    if (self.eatKw(.deferred)) {
        begin.mode = .deferred;
    } else if (self.eatKw(.immediate)) {
        begin.mode = .immediate;
    } else if (self.eatKw(.exclusive)) {
        begin.mode = .exclusive;
    }
    _ = self.eatKw(.transaction) or self.eatKw(.work);
    // PostgreSQL transaction modes.
    while (true) {
        if (self.eatKw(.isolation)) {
            _ = try self.expectKw(.level, "LEVEL");
            if (self.eatKw(.read)) {
                if (self.eatKw(.uncommitted)) {
                    begin.isolation = .read_uncommitted;
                } else {
                    _ = try self.expectKw(.committed, "COMMITTED");
                    begin.isolation = .read_committed;
                }
            } else if (self.eatKw(.repeatable)) {
                _ = try self.expectKw(.read, "READ");
                begin.isolation = .repeatable_read;
            } else if (self.eatKw(.serializable)) {
                begin.isolation = .serializable;
            } else {
                return self.fail(.unexpected_token, "isolation level");
            }
        } else if (self.eatKw(.read)) {
            if (self.eatKw(.only)) {
                begin.access = .read_only;
            } else if (self.eatKw(.write)) {
                begin.access = .read_write;
            } else {
                return self.fail(.unexpected_token, "ONLY or WRITE");
            }
        } else if (self.eatKw(.not)) {
            _ = try self.expectKw(.deferrable, "DEFERRABLE");
            begin.deferrable = false;
        } else if (self.eatKw(.deferrable)) {
            begin.deferrable = true;
        } else {
            break;
        }
        // Modes may be comma-separated or space-separated.
        _ = self.eat(.comma);
    }
    return .{ .span = start.span, .kind = .{ .begin = begin } };
}

pub fn parseCommit(self: *Parser) Error!Statement {
    const start = self.advance(); // COMMIT or END
    _ = self.eatKw(.transaction) or self.eatKw(.work);
    var chain = false;
    if (self.eatKw(.and_)) {
        if (self.eatKw(.no)) {
            _ = try self.expectKw(.chain, "CHAIN");
            chain = false;
        } else {
            _ = try self.expectKw(.chain, "CHAIN");
            chain = true;
        }
    }
    return .{ .span = start.span, .kind = .{ .commit = .{ .span = start.span, .chain = chain } } };
}

pub fn parseRollback(self: *Parser) Error!Statement {
    const start = try self.expectKw(.rollback, "ROLLBACK");
    _ = self.eatKw(.transaction) or self.eatKw(.work);
    var rb: ast.Rollback = .{ .span = start.span };
    if (self.eatKw(.to)) {
        _ = self.eatKw(.savepoint);
        rb.to_savepoint = try self.parseName();
    }
    if (self.eatKw(.and_)) {
        if (self.eatKw(.no)) {
            _ = try self.expectKw(.chain, "CHAIN");
            rb.chain = false;
        } else {
            _ = try self.expectKw(.chain, "CHAIN");
            rb.chain = true;
        }
    }
    return .{ .span = start.span, .kind = .{ .rollback = rb } };
}

pub fn parseExplain(self: *Parser) Error!Statement {
    const start = try self.expectKw(.explain, "EXPLAIN");
    var ex: ast.Explain = .{ .span = start.span, .statement = undefined };
    if (self.eatKw(.query)) {
        _ = try self.expectKw(.plan, "PLAN");
        ex.query_plan = true;
    }
    if (self.eatKw(.analyze)) ex.analyze = true;
    if (self.eat(.lparen)) {
        var options: SmallVector(ast.Explain.Option, 2) = .{};
        while (true) {
            const name = try self.parseNameLoose();
            var value: ?[]const u8 = null;
            const t = self.cur();
            if (t.kind == .word or t.kind == .number) {
                value = try self.dupe(t.text);
                _ = self.advance();
            }
            try options.append(self.arena, .{ .name = name, .value = value });
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
        ex.options = options;
    }
    const inner = try self.parseStatement();
    ex.statement = try self.create(Statement, inner);
    return .{ .span = start.span, .kind = .{ .explain = ex } };
}

pub fn parsePragma(self: *Parser) Error!Statement {
    const start = try self.expectKw(.pragma, "PRAGMA");
    const first = try self.parseNameLoose();
    var schema: ?Name = null;
    var name = first;
    if (self.eat(.dot)) {
        schema = first;
        name = try self.parseNameLoose();
    }
    var arg: ast.Pragma.Arg = .none;
    if (self.eat(.eq)) {
        arg = .{ .eq = try self.parsePragmaValue() };
    } else if (self.eat(.lparen)) {
        const e = try self.parsePragmaValue();
        _ = try self.expect(.rparen, "')'");
        arg = .{ .paren = e };
    }
    return .{
        .span = start.span,
        .kind = .{ .pragma = .{ .span = start.span, .schema = schema, .name = name, .arg = arg } },
    };
}

/// PRAGMA values include bare words such as ON and WAL, which
/// are not expression primaries. Accept a loose name as a
/// column expression; anything else goes through the expression
/// grammar.
pub fn parsePragmaValue(self: *Parser) Error!*Expr {
    switch (self.cur().kind) {
        .word, .quoted_ident, .backtick_ident => {
            const qn = try self.parseQualifiedNameLoose();
            return try self.makeExpr(qn.span, .{ .column = qn });
        },
        else => return try self.parseExpr(),
    }
}

pub fn parseVacuum(self: *Parser) Error!Statement {
    const start = try self.expectKw(.vacuum, "VACUUM");
    var vac: Statement.Vacuum = .{ .schema = null, .into = null };
    if (self.atLooseNameStart() and !self.atKw(.into)) {
        vac.schema = try self.parseNameLoose();
    }
    if (self.eatKw(.into)) {
        const t = try self.expect(.string, "string literal");
        vac.into = try self.decodeString(t);
    }
    return .{ .span = start.span, .kind = .{ .vacuum = vac } };
}

pub fn parseAttach(self: *Parser) Error!Statement {
    const start = try self.expectKw(.attach, "ATTACH");
    _ = self.eatKw(.database);
    const e = try self.parseExpr();
    _ = try self.expectKw(.as, "AS");
    const name = try self.parseNameLoose();
    var key: ?*Expr = null;
    if (self.eatKw(.key)) key = try self.parseExpr();
    return .{
        .span = start.span,
        .kind = .{ .attach = .{ .expr = e, .name = name, .key = key } },
    };
}
