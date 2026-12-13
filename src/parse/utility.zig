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

/// Parse DECLARE CURSOR (PostgreSQL). The
/// DECLARE keyword is current on entry. Cursor
/// options may be written in any order and
/// repeated, as PostgreSQL admits.
pub fn parseDeclareCursor(self: anytype) Error!Statement {
    const start = try self.expectKw(.declare, "DECLARE");
    var decl: ast.Utility.DeclareCursor = .{
        .name = try self.parseColId(),
        .query = undefined,
    };
    while (true) {
        if (self.eatKw(.binary)) {
            decl.binary = true;
        } else if (self.eatWord("insensitive")) {
            decl.insensitive = true;
        } else if (self.eatWord("scroll")) {
            decl.scroll = true;
        } else if (self.atKw(.no) and self.peekWordIs(1, "scroll")) {
            _ = self.advance();
            _ = self.advance();
            decl.scroll = false;
        } else break;
    }
    if (!self.eatWord("cursor")) {
        return self.fail(.unexpected_token, "CURSOR");
    }
    if (self.eatKw(.with)) {
        if (!self.eatWord("hold")) return self.fail(.unexpected_token, "HOLD");
        decl.hold = true;
    } else if (self.eatKw(.without)) {
        if (!self.eatWord("hold")) return self.fail(.unexpected_token, "HOLD");
        decl.hold = false;
    }
    _ = try self.expectKw(.for_, "FOR");
    decl.query = try self.parseQuery();
    return boxUtility(self, start.span, .{ .declare_cursor = decl });
}

/// Parse a signed integer literal count.
fn parseSignedCount(self: anytype) Error!i64 {
    var sign: i64 = 1;
    if (self.eat(.minus)) {
        sign = -1;
    } else {
        _ = self.eat(.plus);
    }
    const tok = self.cur();
    if (tok.kind != .number) {
        return self.fail(.unexpected_token, "integer count");
    }
    _ = self.advance();
    const value = std.fmt.parseInt(i64, tok.text, 10) catch {
        return self.failAt(tok.span, .unexpected_token, "integer count");
    };
    return sign * value;
}

/// Parse FETCH or MOVE (PostgreSQL). The FETCH
/// or MOVE keyword is current on entry.
pub fn parseFetch(self: anytype) Error!Statement {
    const start = self.advance();
    var fetch: ast.Utility.Fetch = .{
        .move = start.kind == .word and
            std.ascii.eqlIgnoreCase(start.text, "move"),
        .cursor = undefined,
    };
    if (self.eatKw(.next)) {
        fetch.direction = .next;
    } else if (self.eatWord("prior")) {
        fetch.direction = .prior;
    } else if (self.eatKw(.first)) {
        fetch.direction = .first;
    } else if (self.eatKw(.last)) {
        fetch.direction = .last;
    } else if (self.eatWord("absolute")) {
        fetch.direction = .absolute;
        fetch.count = try parseSignedCount(self);
    } else if (self.eatWord("relative")) {
        fetch.direction = .relative;
        fetch.count = try parseSignedCount(self);
    } else if (self.eatWord("forward")) {
        fetch.direction = .forward;
        if (self.eatKw(.all)) {
            fetch.all = true;
        } else if (self.at(.number) or self.at(.minus) or self.at(.plus)) {
            fetch.count = try parseSignedCount(self);
        }
    } else if (self.eatWord("backward")) {
        fetch.direction = .backward;
        if (self.eatKw(.all)) {
            fetch.all = true;
        } else if (self.at(.number) or self.at(.minus) or self.at(.plus)) {
            fetch.count = try parseSignedCount(self);
        }
    } else if (self.eatKw(.all)) {
        fetch.direction = .forward;
        fetch.all = true;
    } else if (self.at(.number) or self.at(.minus) or self.at(.plus)) {
        fetch.direction = .forward;
        fetch.count = try parseSignedCount(self);
    }
    _ = self.eatKw(.from) or self.eatKw(.in_);
    fetch.cursor = try self.parseColId();
    return boxUtility(self, start.span, .{ .fetch = fetch });
}

/// Parse CLOSE (PostgreSQL). The CLOSE keyword
/// is current on entry.
pub fn parseCloseCursor(self: anytype) Error!Statement {
    const start = try self.expectKw(.close, "CLOSE");
    if (self.eatKw(.all)) {
        return boxUtility(self, start.span, .{ .close_cursor = null });
    }
    const name = try self.parseColId();
    return boxUtility(self, start.span, .{ .close_cursor = name });
}
