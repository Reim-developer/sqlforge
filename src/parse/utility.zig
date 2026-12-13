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

/// Parse a string literal value.
fn parseStringValue(self: anytype) Error![]const u8 {
    if (!self.atStringLiteral()) {
        return self.fail(.expected_expression, "string literal");
    }
    return self.decodeAnyString(self.advance());
}

/// Parse one parenthesized option list, the
/// opening parenthesis current on entry:
/// `(name [value], ...)`. Shared by COPY,
/// VACUUM, ANALYZE, WAIT, REPACK, and IMPORT
/// FOREIGN SCHEMA.
pub fn parseOptionList(
    self: anytype,
) Error!mem.SmallVector(ast.Utility.Option, 2) {
    return parseOptionListMode(self, false);
}

/// Parse one parenthesized option list whose
/// elements require the `name = value` spelling
/// (ALTER SUBSCRIPTION ... SKIP).
pub fn parseOptionListEq(
    self: anytype,
) Error!mem.SmallVector(ast.Utility.Option, 2) {
    return parseOptionListMode(self, true);
}

fn parseOptionListMode(
    self: anytype,
    require_eq: bool,
) Error!mem.SmallVector(ast.Utility.Option, 2) {
    var options: mem.SmallVector(ast.Utility.Option, 2) = .{};
    _ = try self.expect(.lparen, "(");
    while (true) {
        var option: ast.Utility.Option = .{
            .name = try self.parseNameLoose(),
        };
        const ate_eq = if (require_eq) blk: {
            _ = try self.expect(.eq, "'='");
            break :blk true;
        } else self.eat(.eq);
        if (self.at(.lparen)) {
            _ = self.advance();
            var columns: mem.SmallVector(ast.Name, 2) = .{};
            while (true) {
                try columns.append(self.arena, try self.parseColId());
                if (!self.eat(.comma)) break;
            }
            _ = try self.expect(.rparen, ")");
            option.value = .{ .columns = columns };
        } else if (self.eat(.star)) {
            option.value = .star;
        } else if (self.atStringLiteral()) {
            option.value = .{ .string = try parseStringValue(self) };
        } else if (self.at(.number) or self.at(.minus) or self.at(.plus)) {
            option.value = .{ .number = try parseSignedNumberText(self) };
        } else if (self.cur().kind == .word or self.cur().kind == .quoted_ident) {
            option.value = .{ .word = self.advance().text };
        } else if (ate_eq) {
            // name = with no value is a syntax
            // error; the printed form would drop
            // the equals sign.
            return self.fail(.expected_expression, "option value");
        }
        try options.append(self.arena, option);
        if (!self.eat(.comma)) break;
    }
    _ = try self.expect(.rparen, ")");
    return options;
}

/// Parse a possibly signed numeric literal and
/// return its text with the sign.
fn parseSignedNumberText(self: anytype) Error![]const u8 {
    var sign: []const u8 = "";
    if (self.eat(.minus)) {
        sign = "-";
    } else {
        _ = self.eat(.plus);
    }
    const tok = self.cur();
    if (tok.kind != .number) {
        return self.fail(.unexpected_token, "number");
    }
    _ = self.advance();
    if (sign.len == 0) return tok.text;
    return std.mem.concat(self.arena, u8, &.{ sign, tok.text }) catch error.OutOfMemory;
}

/// Append one normalized legacy COPY option.
fn appendCopyOption(
    self: anytype,
    options: *mem.SmallVector(ast.Utility.Option, 2),
    span: Span,
    name: []const u8,
    value: ?ast.Utility.Option.Value,
) Error!void {
    try options.append(self.arena, .{
        .name = try self.internName(span, name),
        .value = value,
    });
}

/// Parse COPY (PostgreSQL). The COPY keyword is
/// current on entry. Legacy options normalize
/// into the WITH option list.
pub fn parseCopy(self: anytype) Error!Statement {
    const start = try self.expectKw(.copy, "COPY");
    var copy: ast.Utility.Copy = .{
        .target = undefined,
        .direction = .to,
        .endpoint = .stdout,
    };
    if (self.at(.lparen)) {
        _ = self.advance();
        const inner = try self.create(Statement, undefined);
        inner.* = try self.parseStatement();
        _ = try self.expect(.rparen, ")");
        copy.target = .{ .statement = inner };
        _ = try self.expectKw(.to, "TO");
        copy.direction = .to;
    } else {
        var table: ast.Utility.Copy.Table = .{
            .name = try self.parsePgQualifiedName(),
        };
        if (self.eat(.lparen)) {
            while (true) {
                try table.columns.append(self.arena, try self.parseColId());
                if (!self.eat(.comma)) break;
            }
            _ = try self.expect(.rparen, ")");
        }
        copy.target = .{ .table = table };
        if (self.eatKw(.to)) {
            copy.direction = .to;
        } else if (self.eatKw(.from)) {
            copy.direction = .from;
        } else {
            return self.fail(.unexpected_token, "TO or FROM");
        }
    }
    if (self.eatWord("stdin")) {
        copy.endpoint = .stdin;
    } else if (self.eatWord("stdout")) {
        copy.endpoint = .stdout;
    } else if (self.eatWord("program")) {
        copy.endpoint = .{ .program = try parseStringValue(self) };
    } else if (self.atStringLiteral()) {
        copy.endpoint = .{ .file = try parseStringValue(self) };
    } else {
        return self.fail(.unexpected_token, "STDIN, STDOUT, PROGRAM, or file");
    }
    if (self.eatKw(.with)) {
        copy.options = try parseOptionList(self);
    } else {
        // Legacy option forms.
        while (true) {
            const span = self.cur().span;
            if (self.eatKw(.binary)) {
                try appendCopyOption(self, &copy.options, span, "format", .{ .word = "binary" });
            } else if (self.eatWord("csv")) {
                try appendCopyOption(self, &copy.options, span, "format", .{ .word = "csv" });
            } else if (self.eatWord("freeze")) {
                try appendCopyOption(self, &copy.options, span, "freeze", null);
            } else if (self.eatWord("header")) {
                try appendCopyOption(self, &copy.options, span, "header", null);
            } else if (self.eatWord("delimiter")) {
                _ = self.eatKw(.as);
                try appendCopyOption(self, &copy.options, span, "delimiter", .{ .string = try parseStringValue(self) });
            } else if (self.eatKw(.null)) {
                _ = self.eatKw(.as);
                try appendCopyOption(self, &copy.options, span, "null", .{ .string = try parseStringValue(self) });
            } else if (self.eatWord("quote")) {
                _ = self.eatKw(.as);
                try appendCopyOption(self, &copy.options, span, "quote", .{ .string = try parseStringValue(self) });
            } else if (self.eatWord("escape")) {
                _ = self.eatKw(.as);
                try appendCopyOption(self, &copy.options, span, "escape", .{ .string = try parseStringValue(self) });
            } else if (self.eatWord("encoding")) {
                try appendCopyOption(self, &copy.options, span, "encoding", .{ .string = try parseStringValue(self) });
            } else if (self.atWord("force")) {
                _ = self.advance();
                if (self.eatWord("quote")) {
                    if (self.eat(.star)) {
                        try appendCopyOption(self, &copy.options, span, "force_quote", .star);
                    } else {
                        var columns: mem.SmallVector(ast.Name, 2) = .{};
                        while (true) {
                            try columns.append(self.arena, try self.parseColId());
                            if (!self.eat(.comma)) break;
                        }
                        try appendCopyOption(self, &copy.options, span, "force_quote", .{ .columns = columns });
                    }
                } else {
                    const not_null = self.eatKw(.not);
                    if (!self.eatKw(.null)) {
                        return self.fail(.unexpected_token, "QUOTE, NOT NULL, or NULL");
                    }
                    var columns: mem.SmallVector(ast.Name, 2) = .{};
                    while (true) {
                        try columns.append(self.arena, try self.parseColId());
                        if (!self.eat(.comma)) break;
                    }
                    try appendCopyOption(self, &copy.options, span, if (not_null) "force_not_null" else "force_null", .{ .columns = columns });
                }
            } else break;
        }
    }
    if (self.eatKw(.where)) {
        copy.where = try self.parseExpr();
    }
    return boxUtility(self, start.span, .{ .copy = copy });
}

/// Parse LOCK (PostgreSQL). The LOCK keyword is
/// current on entry.
pub fn parseLock(self: anytype) Error!Statement {
    const start = try self.expectKw(.lock, "LOCK");
    _ = self.eatKw(.table);
    var lock: ast.Utility.Lock = .{ .tables = .{} };
    while (true) {
        var ref: ast.TableExpr.TableRef = .{
            .name = undefined,
            .alias = null,
        };
        if (self.eatKw(.only)) {
            ref.only = true;
            if (self.eat(.lparen)) ref.only_paren = true;
        }
        ref.name = try self.parsePgQualifiedName();
        if (ref.only_paren) {
            _ = try self.expect(.rparen, "')'");
        } else if (self.eat(.star)) {
            ref.star = true;
        }
        try lock.tables.append(self.arena, ref);
        if (!self.eat(.comma)) break;
    }
    if (self.eatKw(.in_)) {
        lock.mode = try parseLockMode(self);
        if (!self.eatWord("mode")) {
            return self.fail(.unexpected_token, "MODE");
        }
    }
    lock.nowait = self.eatWord("nowait");
    return boxUtility(self, start.span, .{ .lock = lock });
}

fn parseLockMode(self: anytype) Error!ast.Utility.Lock.Mode {
    if (self.eatWord("access")) {
        if (self.eatWord("share")) return .access_share;
        if (self.eatWord("exclusive")) return .access_exclusive;
        return self.fail(.unexpected_token, "SHARE or EXCLUSIVE");
    }
    if (self.eatWord("row")) {
        if (self.eatWord("share")) return .row_share;
        if (self.eatWord("exclusive")) return .row_exclusive;
        return self.fail(.unexpected_token, "SHARE or EXCLUSIVE");
    }
    if (self.eatWord("share")) {
        if (self.eatWord("update")) {
            if (!self.eatWord("exclusive")) {
                return self.fail(.unexpected_token, "EXCLUSIVE");
            }
            return .share_update_exclusive;
        }
        if (self.eatWord("row")) {
            if (!self.eatWord("exclusive")) {
                return self.fail(.unexpected_token, "EXCLUSIVE");
            }
            return .share_row_exclusive;
        }
        return .share;
    }
    if (self.eatWord("exclusive")) return .exclusive;
    return self.fail(.unexpected_token, "lock mode");
}

/// Parse LISTEN, NOTIFY, and UNLISTEN
/// (PostgreSQL). The keyword is current.
pub fn parseListen(self: anytype) Error!Statement {
    const start = self.advance();
    const channel = try self.parseColId();
    return boxUtility(self, start.span, .{ .listen = channel });
}

pub fn parseNotify(self: anytype) Error!Statement {
    const start = try self.expectKw(.notify, "NOTIFY");
    var notify: ast.Utility.Notify = .{
        .channel = try self.parseColId(),
    };
    if (self.eat(.comma)) {
        notify.payload = try parseStringValue(self);
    }
    return boxUtility(self, start.span, .{ .notify = notify });
}

pub fn parseUnlisten(self: anytype) Error!Statement {
    const start = try self.expectKw(.unlisten, "UNLISTEN");
    if (self.eat(.star)) {
        return boxUtility(self, start.span, .{ .unlisten = null });
    }
    const channel = try self.parseColId();
    return boxUtility(self, start.span, .{ .unlisten = channel });
}

/// Parse DISCARD (PostgreSQL).
pub fn parseDiscard(self: anytype) Error!Statement {
    const start = try self.expectKw(.discard, "DISCARD");
    const target: ast.Utility.Discard = if (self.eatKw(.all))
        .all
    else if (self.eatWord("plans"))
        .plans
    else if (self.eatWord("sequences"))
        .sequences
    else if (self.eatWord("temp") or self.eatWord("temporary"))
        .temp
    else
        return self.fail(.unexpected_token, "ALL, PLANS, SEQUENCES, or TEMP");
    return boxUtility(self, start.span, .{ .discard = target });
}

/// Parse CHECKPOINT (PostgreSQL).
pub fn parseCheckpoint(self: anytype) Error!Statement {
    const start = try self.expectKw(.checkpoint, "CHECKPOINT");
    return boxUtility(self, start.span, .checkpoint);
}

/// Parse LOAD (PostgreSQL).
pub fn parseLoad(self: anytype) Error!Statement {
    const start = try self.expectKw(.load, "LOAD");
    const library = try parseStringValue(self);
    return boxUtility(self, start.span, .{ .load = library });
}

/// Parse CLUSTER (PostgreSQL): an optional
/// VERBOSE keyword or option list, an optional
/// table, and an optional USING index.
pub fn parseCluster(self: anytype) Error!Statement {
    const start = try self.expectKw(.cluster, "CLUSTER");
    var cluster: ast.Utility.Cluster = .{};
    if (self.at(.lparen)) {
        cluster.options = try parseOptionList(self);
    } else if (self.eatWord("verbose")) {
        try appendCopyOption(self, &cluster.options, start.span, "verbose", null);
    }
    if (self.cur().kind == .word or self.cur().kind == .quoted_ident) {
        cluster.table = try self.parsePgQualifiedName();
        if (self.eatKw(.using)) {
            cluster.index = try self.parseColId();
        }
    }
    return boxUtility(self, start.span, .{ .cluster = cluster });
}

/// Parse REPACK (PostgreSQL): an optional option
/// list, an optional table, and an optional
/// USING INDEX index.
pub fn parseRepack(self: anytype) Error!Statement {
    const start = try self.expectKw(.repack, "REPACK");
    var repack: ast.Utility.Cluster = .{};
    if (self.at(.lparen)) {
        repack.options = try parseOptionList(self);
    }
    if (self.cur().kind == .word or self.cur().kind == .quoted_ident) {
        repack.table = try self.parsePgQualifiedName();
        if (self.eatKw(.using)) {
            if (!self.eatKw(.index)) {
                return self.fail(.unexpected_token, "INDEX");
            }
            repack.index = try self.parseColId();
        }
    }
    return boxUtility(self, start.span, .{ .repack = repack });
}

/// Parse WAIT FOR LSN (PostgreSQL).
pub fn parseWait(self: anytype) Error!Statement {
    const start = try self.expectKw(.wait, "WAIT");
    _ = try self.expectKw(.for_, "FOR");
    if (!self.eatWord("lsn")) {
        return self.fail(.unexpected_token, "LSN");
    }
    var wait: ast.Utility.Wait = .{
        .lsn = try parseStringValue(self),
    };
    if (self.eatKw(.with)) {
        wait.options = try parseOptionList(self);
    }
    return boxUtility(self, start.span, .{ .wait_for_lsn = wait });
}

/// Parse a VACUUM or ANALYZE table list
/// (PostgreSQL): `[ONLY] table [*] [(columns)]`
/// entries separated by commas. The caller has
/// established a table starts here.
fn parseMaintenanceTables(
    self: anytype,
) Error!mem.SmallVector(ast.Statement.MaintenanceTable, 2) {
    var tables: mem.SmallVector(ast.Statement.MaintenanceTable, 2) = .{};
    while (true) {
        var table: ast.Statement.MaintenanceTable = .{
            .name = undefined,
        };
        if (self.eatKw(.only)) {
            table.only = true;
            if (self.eat(.lparen)) table.only_paren = true;
        }
        table.name = try self.parsePgQualifiedName();
        if (table.only_paren) {
            _ = try self.expect(.rparen, "')'");
        } else if (self.eat(.star)) {
            table.star = true;
        }
        if (self.eat(.lparen)) {
            while (true) {
                try table.columns.append(self.arena, try self.parseColId());
                if (!self.eat(.comma)) break;
            }
            _ = try self.expect(.rparen, ")");
        }
        try tables.append(self.arena, table);
        if (!self.eat(.comma)) break;
    }
    return tables;
}

/// True when a maintenance table list starts
/// here.
fn atMaintenanceTable(self: anytype) bool {
    return self.atKw(.only) or self.cur().kind == .word or
        self.cur().kind == .quoted_ident;
}

/// Parse PostgreSQL VACUUM: an option list or
/// keyword options, then an optional table list.
/// The VACUUM keyword is current on entry.
pub fn parseVacuumPg(self: anytype) Error!Statement {
    const start = try self.expectKw(.vacuum, "VACUUM");
    var vac: ast.Statement.Vacuum = .{};
    if (self.at(.lparen)) {
        vac.options = try parseOptionList(self);
    } else {
        while (true) {
            const span = self.cur().span;
            if (self.eatWord("verbose")) {
                try appendCopyOption(self, &vac.options, span, "verbose", null);
            } else if (self.eatWord("full")) {
                try appendCopyOption(self, &vac.options, span, "full", null);
            } else if (self.eatWord("freeze")) {
                try appendCopyOption(self, &vac.options, span, "freeze", null);
            } else if (self.eatKw(.analyze)) {
                try appendCopyOption(self, &vac.options, span, "analyze", null);
            } else break;
        }
    }
    if (atMaintenanceTable(self)) {
        vac.tables = try parseMaintenanceTables(self);
    }
    return .{ .span = start.span, .kind = .{ .vacuum = vac } };
}

/// Parse PostgreSQL ANALYZE or ANALYSE: an
/// option list or the VERBOSE keyword, then an
/// optional table list. The keyword is current.
pub fn parseAnalyzePg(self: anytype) Error!Statement {
    const start = self.advance();
    var analyze: ast.Statement.Analyze = .{};
    if (self.at(.lparen)) {
        analyze.options = try parseOptionList(self);
    } else if (self.eatWord("verbose")) {
        try appendCopyOption(self, &analyze.options, start.span, "verbose", null);
    }
    if (atMaintenanceTable(self)) {
        analyze.tables = try parseMaintenanceTables(self);
    }
    return .{ .span = start.span, .kind = .{ .analyze = analyze } };
}

/// Parse SECURITY LABEL (PostgreSQL). The
/// SECURITY keyword is current on entry. The
/// object kinds PostgreSQL admits here are a
/// subset of the COMMENT ON kinds.
pub fn parseSecurityLabel(self: anytype) Error!Statement {
    const start = try self.expectKw(.security, "SECURITY");
    if (!self.eatWord("label")) {
        return self.fail(.unexpected_token, "LABEL");
    }
    var label: ast.Utility.SecurityLabel = .{
        .target = undefined,
        .label = null,
    };
    if (self.eatKw(.for_)) {
        label.provider = try self.parseColId();
    }
    _ = try self.expectKw(.on, "ON");
    label.target = try self.parseCommentTarget();
    switch (label.target) {
        .cast,
        .constraint_on_table,
        .constraint_on_domain,
        .operator,
        .operator_class,
        .operator_family,
        .policy_on_table,
        .rule_on_table,
        .transform,
        .trigger_on_table,
        => return self.fail(.unexpected_token, "object kind"),
        else => {},
    }
    _ = try self.expectKw(.is, "IS");
    if (!self.eatKw(.null)) {
        label.label = try parseStringValue(self);
    }
    return boxUtility(self, start.span, .{ .security_label = label });
}

/// Parse a comma-separated role list.
fn parseOwnedRoles(
    self: anytype,
) Error!mem.SmallVector(ast.Grant.Grantee, 2) {
    var roles: mem.SmallVector(ast.Grant.Grantee, 2) = .{};
    while (true) {
        try roles.append(self.arena, try self.parseGrantee());
        if (!self.eat(.comma)) break;
    }
    return roles;
}

/// Parse REASSIGN OWNED BY (PostgreSQL).
pub fn parseReassignOwned(self: anytype) Error!Statement {
    const start = try self.expectKw(.reassign, "REASSIGN");
    if (!self.eatWord("owned")) {
        return self.fail(.unexpected_token, "OWNED");
    }
    _ = try self.expectKw(.by, "BY");
    const from = try parseOwnedRoles(self);
    _ = try self.expectKw(.to, "TO");
    const to = try self.parseGrantee();
    return boxUtility(self, start.span, .{ .reassign_owned = .{
        .from = from,
        .to = to,
    } });
}

/// Parse DROP OWNED BY (PostgreSQL). The DROP
/// keyword is consumed and OWNED is current.
pub fn parseDropOwned(self: anytype, start: Token) Error!Statement {
    if (!self.eatWord("owned")) {
        return self.fail(.unexpected_token, "OWNED");
    }
    _ = try self.expectKw(.by, "BY");
    var drop: ast.Utility.DropOwned = .{
        .roles = try parseOwnedRoles(self),
    };
    if (self.eatKw(.cascade)) {
        drop.cascade = true;
    } else {
        _ = self.eatKw(.restrict);
    }
    return boxUtility(self, start.span, .{ .drop_owned = drop });
}

/// Parse IMPORT FOREIGN SCHEMA (PostgreSQL).
pub fn parseImportForeignSchema(self: anytype) Error!Statement {
    const start = try self.expectKw(.import, "IMPORT");
    if (!self.eatWord("foreign")) {
        return self.fail(.unexpected_token, "FOREIGN");
    }
    if (!self.eatWord("schema")) {
        return self.fail(.unexpected_token, "SCHEMA");
    }
    var import: ast.Utility.ImportForeignSchema = .{
        .remote = try self.parseColId(),
        .server = undefined,
        .local = undefined,
    };
    if (self.eatWord("limit")) {
        _ = try self.expectKw(.to, "TO");
        import.limit = .limit_to;
    } else if (self.eatWord("except")) {
        import.limit = .except;
    }
    if (import.limit != .none) {
        _ = try self.expect(.lparen, "'('");
        while (true) {
            try import.tables.append(self.arena, try self.parseColId());
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
    }
    _ = try self.expectKw(.from, "FROM");
    if (!self.eatWord("server")) {
        return self.fail(.unexpected_token, "SERVER");
    }
    import.server = try self.parseColId();
    _ = try self.expectKw(.into, "INTO");
    import.local = try self.parseColId();
    if (self.eatWord("options")) {
        import.options = try parseOptionList(self);
    }
    return boxUtility(self, start.span, .{ .import_foreign_schema = import });
}
