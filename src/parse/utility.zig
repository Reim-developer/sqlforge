//! PostgreSQL utility statement parsing: ABORT,
//! START TRANSACTION, the prepared-transaction
//! forms, CALL, DO, cursors, COPY, LOCK,
//! notifications, maintenance, SECURITY LABEL,
//! owned-object, and foreign-schema statements.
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

/// Box a utility payload as a statement.
pub fn boxUtility(
    self: anytype,
    span: Span,
    kind: ast.Utility.Kind,
) Error!Statement {
    return .{
        .span = span,
        .kind = .{ .utility = try self.create(ast.Utility, .{
            .span = span,
            .kind = kind,
        }) },
    };
}

/// Parse ABORT (PostgreSQL). The ABORT keyword is
/// current on entry.
pub fn parseAbort(self: anytype) Error!Statement {
    const start = try self.expectKw(.abort, "ABORT");
    _ = try self.parseTransactionName();
    const chain = try self.parseAndChain();
    return boxUtility(self, start.span, .{ .abort = .{ .chain = chain } });
}

/// Parse START TRANSACTION (PostgreSQL). The
/// START keyword is current on entry.
pub fn parseStartTransaction(self: anytype) Error!Statement {
    const start = try self.expectKw(.start, "START");
    _ = try self.expectKw(.transaction, "TRANSACTION");
    var modes: ast.SetStmt.TransactionModes = .{};
    if (self.curKw()) |kw| switch (kw) {
        .isolation, .read, .not, .deferrable => {
            modes = try self.parseTransactionModes();
        },
        else => {},
    };
    return boxUtility(self, start.span, .{ .start_transaction = modes });
}

/// Parse the string identifier of COMMIT PREPARED,
/// ROLLBACK PREPARED, and PREPARE TRANSACTION.
/// The PREPARED or TRANSACTION keyword is already
/// consumed.
pub fn parsePreparedTransactionId(self: anytype) Error![]const u8 {
    if (!self.atStringLiteral()) {
        return self.fail(.expected_expression, "string literal");
    }
    return self.decodeAnyString(self.advance());
}

/// Parse CALL (PostgreSQL). The CALL keyword is
/// current on entry.
pub fn parseCall(self: anytype) Error!Statement {
    const start = try self.expectKw(.call, "CALL");
    var call: ast.Utility.Call = .{ .name = try self.parseFuncName() };
    _ = try self.expect(.lparen, "'('");
    if (!self.eat(.rparen)) {
        var saw_named = false;
        while (true) {
            const arg = try self.parseFunctionArg();
            switch (arg) {
                .named => saw_named = true,
                .expr, .variadic => {
                    // A positional argument cannot
                    // follow a named argument.
                    if (saw_named) {
                        return self.fail(.unexpected_token, "named argument");
                    }
                },
            }
            try call.args.append(self.arena, arg);
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
    }
    return boxUtility(self, start.span, .{ .call = call });
}

/// Parse DO (PostgreSQL). The DO keyword is
/// current on entry. The body is an opaque
/// string; the language clause may precede or
/// follow it.
pub fn parseDo(self: anytype) Error!Statement {
    const start = try self.expectKw(.do, "DO");
    var stmt: ast.Utility.Do = .{ .body = undefined };
    if (self.eatWord("language")) {
        stmt.language = try self.parseNonReservedName();
    }
    if (!self.atStringLiteral()) {
        return self.fail(.expected_expression, "string literal");
    }
    stmt.body = try self.decodeAnyString(self.advance());
    if (stmt.language == null and self.eatWord("language")) {
        stmt.language = try self.parseNonReservedName();
    }
    return boxUtility(self, start.span, .{ .do_ = stmt });
}
