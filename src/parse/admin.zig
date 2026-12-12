//! PostgreSQL utility statement parsing: SET,
//! SHOW, RESET, TRUNCATE, PREPARE, EXECUTE,
//! DEALLOCATE, GRANT, REVOKE, and COMMENT ON.
//! Every form here is gated on the PostgreSQL
//! fragment flag at the dispatch site; SQLite
//! mode never reaches this module's entry points.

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
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

/// Parse SET (PostgreSQL). The SET keyword is
/// current on entry.
pub fn parseSet(self: anytype) Error!Statement {
    const start = try self.expectKw(.set, "SET");
    var stmt: ast.SetStmt = .{ .span = start.span, .kind = undefined };
    // SESSION CHARACTERISTICS is one phrase; a
    // bare SESSION or LOCAL is the scope.
    if (self.atKw(.session_user) == false and self.atWord("session") and
        self.peekWordIs(1, "characteristics"))
    {
        _ = self.advance();
        _ = self.advance();
        _ = try self.expectKw(.as, "AS");
        _ = try self.expectKw(.transaction, "TRANSACTION");
        stmt.kind = .{ .session_characteristics = try self.parseTransactionModes() };
        return boxSet(self, start.span, stmt);
    }
    if (self.eatWord("session")) {
        stmt.scope = .session;
    } else if (self.eatKw(.local)) {
        stmt.scope = .local;
    }
    if (self.eatWord("role")) {
        if (self.eatWord("none")) {
            stmt.kind = .{ .role = null };
        } else {
            stmt.kind = .{ .role = try self.parseNonReservedName() };
        }
        return boxSet(self, start.span, stmt);
    }
    if (self.atWord("session") and self.peekWordIs(1, "authorization")) {
        _ = self.advance();
        _ = self.advance();
        if (self.eatKw(.default)) {
            stmt.kind = .{ .session_authorization = null };
        } else {
            stmt.kind = .{ .session_authorization = try self.parseNonReservedName() };
        }
        return boxSet(self, start.span, stmt);
    }
    if (self.eatWord("constraints")) {
        var constraints: ast.SetStmt.Constraints = .{ .deferred = undefined };
        if (self.eatKw(.all)) {
            constraints.all = true;
        } else {
            constraints.names = try self.parseCommaList(
                QualifiedName,
                2,
                @TypeOf(self.*).parsePgQualifiedName,
            );
        }
        if (self.eatKw(.deferred)) {
            constraints.deferred = true;
        } else if (self.eatKw(.immediate)) {
            constraints.deferred = false;
        } else {
            return self.fail(.unexpected_token, "DEFERRED or IMMEDIATE");
        }
        stmt.kind = .{ .constraints = constraints };
        return boxSet(self, start.span, stmt);
    }
    if (self.atKw(.transaction)) {
        _ = self.advance();
        if (stmt.scope == .session and self.eatWord("snapshot")) {
            if (!self.atStringLiteral()) {
                return self.fail(.expected_expression, "string literal");
            }
            stmt.kind = .{
                .transaction_snapshot = try self.decodeAnyString(self.advance()),
            };
            return boxSet(self, start.span, stmt);
        }
        stmt.kind = .{ .transaction = try self.parseTransactionModes() };
        return boxSet(self, start.span, stmt);
    }
    if (self.atKw(.time) and self.peekWordIs(1, "zone")) {
        _ = self.advance();
        _ = self.advance();
        stmt.kind = .{ .time_zone = try self.parseTimeZoneValue() };
        return boxSet(self, start.span, stmt);
    }
    stmt.kind = .{ .parameter = try self.parseSetClauseRest(start.span) };
    return boxSet(self, start.span, stmt);
}

fn boxSet(self: anytype, span: Span, stmt: ast.SetStmt) Error!Statement {
    return .{
        .span = span,
        .kind = .{ .set_stmt = try self.create(ast.SetStmt, stmt) },
    };
}

/// Parse the transaction mode list of SET
/// TRANSACTION and SET SESSION CHARACTERISTICS:
/// the same modes BEGIN takes, comma- or
/// space-separated.
pub fn parseTransactionModes(self: anytype) Error!ast.SetStmt.TransactionModes {
    var modes: ast.SetStmt.TransactionModes = .{};
    var count: usize = 0;
    loop: while (true) {
        switch (self.curKw() orelse break :loop) {
            .isolation => {
                _ = self.advance();
                _ = try self.expectKw(.level, "LEVEL");
                switch (self.curKw() orelse return self.fail(.unexpected_token, "isolation level")) {
                    .read => {
                        _ = self.advance();
                        if (self.eatKw(.uncommitted)) {
                            modes.isolation = .read_uncommitted;
                        } else {
                            _ = try self.expectKw(.committed, "COMMITTED");
                            modes.isolation = .read_committed;
                        }
                    },
                    .repeatable => {
                        _ = self.advance();
                        _ = try self.expectKw(.read, "READ");
                        modes.isolation = .repeatable_read;
                    },
                    .serializable => {
                        _ = self.advance();
                        modes.isolation = .serializable;
                    },
                    else => return self.fail(.unexpected_token, "isolation level"),
                }
            },
            .read => {
                _ = self.advance();
                if (self.eatKw(.only)) {
                    modes.access = .read_only;
                } else if (self.eatKw(.write)) {
                    modes.access = .read_write;
                } else {
                    return self.fail(.unexpected_token, "ONLY or WRITE");
                }
            },
            .not => {
                _ = self.advance();
                _ = try self.expectKw(.deferrable, "DEFERRABLE");
                modes.deferrable = false;
            },
            .deferrable => {
                _ = self.advance();
                modes.deferrable = true;
            },
            else => break :loop,
        }
        count += 1;
        _ = self.eat(.comma);
    }
    if (count == 0) {
        return self.fail(.unexpected_token, "transaction mode");
    }
    return modes;
}

/// Parse a SET TIME ZONE value: LOCAL, DEFAULT,
/// an INTERVAL expression, or a string, number,
/// or word value.
pub fn parseTimeZoneValue(self: anytype) Error!ast.SetStmt.TimeZone {
    if (self.eatKw(.local)) return .local;
    if (self.eatKw(.default)) return .default_;
    _ = self.eatKw(.to) or self.eat(.eq);
    if (self.atKw(.interval)) {
        // SET TIME ZONE INTERVAL '1' HOUR [TO
        // MINUTE]: the field words follow the
        // literal in this grammar position.
        const expr = try self.parseExpr();
        if (expr.kind == .typed_literal and self.eatWord("hour")) {
            var names = expr.kind.typed_literal.type_name.names;
            try names.append(self.arena, .{
                .span = expr.span,
                .id = try self.interner.intern("hour"),
            });
            if (self.eatKw(.to)) {
                if (!self.eatWord("minute")) return self.fail(.unexpected_token, "MINUTE");
                try names.append(self.arena, .{
                    .span = expr.span,
                    .id = try self.interner.intern("to"),
                });
                try names.append(self.arena, .{
                    .span = expr.span,
                    .id = try self.interner.intern("minute"),
                });
            }
            expr.kind.typed_literal.type_name.names = names;
        }
        return .{ .interval = expr };
    }
    return .{ .value = try self.parseSetValue() };
}

/// Parse SHOW (PostgreSQL). The SHOW keyword is
/// current on entry.
pub fn parseShow(self: anytype) Error!Statement {
    const start = try self.expectKw(.show, "SHOW");
    var stmt: ast.ShowStmt = .{ .span = start.span, .kind = undefined };
    if (self.eatKw(.all)) {
        stmt.kind = .all;
    } else if (self.atKw(.time) and self.peekWordIs(1, "zone")) {
        _ = self.advance();
        _ = self.advance();
        stmt.kind = .time_zone;
    } else if (self.atKw(.transaction) and self.peekKw(1) == .isolation) {
        _ = self.advance();
        _ = self.advance();
        _ = try self.expectKw(.level, "LEVEL");
        stmt.kind = .transaction_isolation_level;
    } else if (self.atWord("session") and self.peekWordIs(1, "authorization")) {
        _ = self.advance();
        _ = self.advance();
        stmt.kind = .session_authorization;
    } else {
        stmt.kind = .{ .parameter = try self.parsePgQualifiedName() };
    }
    return .{
        .span = start.span,
        .kind = .{ .show_stmt = try self.create(ast.ShowStmt, stmt) },
    };
}

/// Parse RESET (PostgreSQL). The RESET keyword
/// is current on entry.
pub fn parseReset(self: anytype) Error!Statement {
    const start = try self.expectKw(.reset, "RESET");
    var stmt: ast.ResetStmt = .{ .span = start.span, .kind = undefined };
    if (self.eatKw(.all)) {
        stmt.kind = .all;
    } else if (self.atKw(.time) and self.peekWordIs(1, "zone")) {
        _ = self.advance();
        _ = self.advance();
        stmt.kind = .time_zone;
    } else if (self.atWord("session") and self.peekWordIs(1, "authorization")) {
        _ = self.advance();
        _ = self.advance();
        stmt.kind = .session_authorization;
    } else if (self.atWord("role") and
        (self.peek(1).kind == .semicolon or self.peek(1).kind == .eof))
    {
        _ = self.advance();
        stmt.kind = .role;
    } else {
        stmt.kind = .{ .parameter = try self.parsePgQualifiedName() };
    }
    return .{
        .span = start.span,
        .kind = .{ .reset_stmt = try self.create(ast.ResetStmt, stmt) },
    };
}

/// Parse TRUNCATE (PostgreSQL). The TRUNCATE
/// keyword is current on entry.
pub fn parseTruncate(self: anytype) Error!Statement {
    const start = try self.expectKw(.truncate, "TRUNCATE");
    _ = self.eatKw(.table);
    var tables: SmallVector(ast.TableExpr.TableRef, 2) = .{};
    while (true) {
        const only = self.eatKw(.only);
        const name = try self.parseQualifiedNameOrString();
        const star = self.eat(.star);
        try tables.append(self.arena, .{
            .only = only,
            .star = star,
            .name = name,
            .alias = null,
        });
        if (!self.eat(.comma)) break;
    }
    var stmt: ast.Truncate = .{
        .span = start.span,
        .tables = tables,
    };
    if (self.eatWord("restart")) {
        _ = try self.expectKw(.identity, "IDENTITY");
        stmt.restart_identity = true;
    } else if (self.eatWord("continue")) {
        _ = try self.expectKw(.identity, "IDENTITY");
        stmt.restart_identity = false;
    }
    self.parseOptBehavior(&stmt.behavior);
    return .{
        .span = start.span,
        .kind = .{ .truncate = try self.create(ast.Truncate, stmt) },
    };
}

/// Parse PREPARE (PostgreSQL). The PREPARE
/// keyword is current on entry. The prepared
/// statement forms are a query, INSERT, UPDATE,
/// DELETE, and MERGE; other forms are a syntax
/// error, as in PostgreSQL.
pub fn parsePrepare(self: anytype) Error!Statement {
    const start = try self.expectKw(.prepare, "PREPARE");
    const name = try self.parseColId();
    var param_types: SmallVector(ast.TypeName, 2) = .{};
    if (self.eat(.lparen)) {
        param_types = try self.parseCommaList(
            ast.TypeName,
            2,
            @TypeOf(self.*).parsePgTypeName,
        );
        _ = try self.expect(.rparen, "')'");
    }
    _ = try self.expectKw(.as, "AS");
    const inner = try self.parseStatement();
    switch (inner.kind) {
        .query, .insert, .update, .delete, .merge => {},
        else => return self.failAt(inner.span, .unexpected_token, "prepared statement"),
    }
    const stmt = try self.create(ast.Prepare, .{
        .span = start.span,
        .name = name,
        .param_types = param_types,
        .statement = try self.create(Statement, inner),
    });
    return .{ .span = start.span, .kind = .{ .prepare = stmt } };
}

/// Parse EXECUTE (PostgreSQL). The EXECUTE
/// keyword is current on entry.
pub fn parseExecute(self: anytype) Error!Statement {
    const start = try self.expectKw(.execute, "EXECUTE");
    const name = try self.parseColId();
    var args: SmallVector(*Expr, 2) = .{};
    if (self.eat(.lparen)) {
        args = try self.parseCommaList(*Expr, 2, @TypeOf(self.*).parseExpr);
        _ = try self.expect(.rparen, "')'");
    }
    const stmt = try self.create(ast.ExecuteStmt, .{
        .span = start.span,
        .name = name,
        .args = args,
    });
    return .{ .span = start.span, .kind = .{ .execute_stmt = stmt } };
}

/// Parse DEALLOCATE (PostgreSQL). The
/// DEALLOCATE keyword is current on entry.
pub fn parseDeallocate(self: anytype) Error!Statement {
    const start = try self.expectKw(.deallocate, "DEALLOCATE");
    var stmt: ast.Deallocate = .{ .span = start.span };
    stmt.prepare_word = self.eatKw(.prepare);
    if (!self.eatKw(.all)) {
        stmt.name = try self.parseColId();
    }
    return .{
        .span = start.span,
        .kind = .{ .deallocate = try self.create(ast.Deallocate, stmt) },
    };
}
