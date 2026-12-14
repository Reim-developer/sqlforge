//! MySQL utility and administrative statement
//! parsing: SHOW, DESCRIBE, SET, transaction
//! control, LOCK TABLES, CALL, PREPARE, database
//! forms, FLUSH, RESET, and the rest of the
//! MysqlUtility surface. Every entry point is gated
//! on the MySQL fragment flag at the dispatch site;
//! SQLite and PostgreSQL modes never reach here.
//! Forms MySQL 9.7 removed (the MASTER and SLAVE
//! spellings, EXPLAIN EXTENDED, FLUSH HOSTS) are
//! rejected, as on the oracle.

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
const Utility = ast.MysqlUtility;

fn box(self: anytype, span: Span, kind: Utility.Kind) Error!Statement {
    return .{
        .span = span,
        .kind = .{ .mysql_utility = try self.create(Utility, .{
            .span = span,
            .kind = kind,
        }) },
    };
}

/// Parse a string literal token, decoded.
pub fn parseMysqlString(self: anytype) Error![]const u8 {
    const t = self.cur();
    if (t.kind != .string) {
        return self.fail(.unexpected_token, "string literal");
    }
    _ = self.advance();
    return try self.decodeString(t);
}

/// Parse one account part: a bare or quoted name,
/// or a string literal.
fn parseAccountPart(self: anytype) Error!ast.MysqlAccount.Part {
    if (self.at(.string)) {
        return .{ .string = try parseMysqlString(self) };
    }
    return .{ .name = try self.parseNameLoose() };
}

/// Parse a MySQL account name: user[@host], each
/// part a name or string, or CURRENT_USER with an
/// optional host. The host may also be written as
/// a bare % or a dotted numeric address.
pub fn parseMysqlAccount(self: anytype) Error!ast.MysqlAccount {
    const start = self.cur();
    var account: ast.MysqlAccount = .{ .span = start.span };
    if (self.eatWord("current_user")) {
        if (self.eat(.lparen)) {
            _ = try self.expect(.rparen, "')'");
        }
    } else {
        account.user = try parseAccountPart(self);
    }
    // Host part: @host lexes as one at_param token
    // when the host is a bare word; @'host' and @%
    // lex as at_sign followed by the host token.
    if (self.at(.at_param)) {
        const t = self.advance();
        account.host = .{ .name = try self.internName(t.span, t.text[1..]) };
    } else if (self.eat(.at_sign)) {
        if (self.at(.string)) {
            account.host = .{ .string = try parseMysqlString(self) };
        } else if (self.eat(.percent)) {
            account.host = .{ .string = try self.dupe("%") };
        } else if (self.at(.number)) {
            // A dotted numeric host: 127.0.0.1.
            var text: SmallVector(u8, 16) = .{};
            while (true) {
                const t = self.advance();
                try text.appendSlice(self.arena, t.text);
                if (!self.eat(.dot)) break;
                try text.append(self.arena, '.');
                if (!self.at(.number)) {
                    return self.fail(.unexpected_token, "host name");
                }
            }
            account.host = .{ .string = try self.finishList(u8, 16, &text) };
        } else {
            account.host = .{ .name = try self.parseNameLoose() };
        }
    }
    return account;
}

fn parseAccountList(self: anytype) Error!SmallVector(ast.MysqlAccount, 2) {
    return try self.parseCommaList(
        ast.MysqlAccount,
        2,
        parseMysqlAccount,
    );
}

/// Parse the optional LIKE pattern or WHERE
/// expression tail of a SHOW form.
fn parseLikeWhere(self: anytype) Error!Utility.LikeWhere {
    var tail: Utility.LikeWhere = .{};
    if (self.eatKw(.like)) {
        tail.like = try self.parseExpr();
    } else if (self.eatKw(.where)) {
        tail.where = try self.parseExpr();
    }
    return tail;
}

/// Parse the optional FROM or IN database plus
/// LIKE or WHERE tail of a SHOW form.
fn parseLikeWhereDb(self: anytype) Error!Utility.LikeWhereDb {
    var tail: Utility.LikeWhereDb = .{};
    if (self.eatKw(.from) or self.eatKw(.in_)) {
        tail.database = try self.parseNameLoose();
    }
    const lw = try parseLikeWhere(self);
    tail.like = lw.like;
    tail.where = lw.where;
    return tail;
}

/// Parse a SHOW or HANDLER LIMIT clause. The
/// LIMIT keyword is current on entry.
fn parseLimitClause(self: anytype) Error!Utility.LimitClause {
    _ = try self.expectKw(.limit, "LIMIT");
    const first = try self.parseExpr();
    if (self.eat(.comma)) {
        return .{ .offset = first, .count = try self.parseExpr() };
    }
    if (self.eatKw(.offset)) {
        return .{ .offset = try self.parseExpr(), .count = first };
    }
    return .{ .count = first };
}

fn parseOptLimitClause(self: anytype) Error!?Utility.LimitClause {
    if (!self.atKw(.limit)) return null;
    return try parseLimitClause(self);
}

/// Parse an optional FOR CHANNEL 'name' tail.
fn parseOptChannel(self: anytype) Error!?[]const u8 {
    if (!self.atKw(.for_)) return null;
    _ = self.advance();
    _ = try self.expectKw(.channel, "CHANNEL");
    return try parseMysqlString(self);
}

/// Parse SHOW (MySQL). The SHOW keyword is current
/// on entry.
pub fn parseMysqlShow(self: anytype) Error!Statement {
    const start = try self.expectKw(.show, "SHOW");
    var show: Utility.Show = .{ .form = undefined };
    show.full = self.eatKw(.full);
    if (self.eatKw(.global)) {
        show.scope = .global;
    } else if (self.eatKw(.session) or self.eatKw(.local)) {
        show.scope = .session;
    }
    show.form = try parseShowForm(self, &show);
    return try box(self, start.span, .{ .show = show });
}

fn parseShowForm(self: anytype, show: *Utility.Show) Error!Utility.Show.Form {
    if (self.eatKw(.tables)) {
        return .{ .tables = try parseLikeWhereDb(self) };
    }
    if (self.eatKw(.table)) {
        _ = try self.expectKw(.status, "STATUS");
        return .{ .table_status = try parseLikeWhereDb(self) };
    }
    if (self.eatKw(.open)) {
        _ = try self.expectKw(.tables, "TABLES");
        return .{ .open_tables = try parseLikeWhereDb(self) };
    }
    const columns_kind: ?@FieldType(Utility.Show.Columns, "kind") =
        if (self.atKw(.columns)) .columns else if (self.atKw(.fields)) .fields else if (self.atKw(.index)) .index else if (self.atKw(.indexes)) .indexes else if (self.atKw(.keys)) .keys else null;
    if (columns_kind) |kind| {
        _ = self.advance();
        if (!self.eatKw(.from) and !self.eatKw(.in_)) {
            return self.fail(.unexpected_token, "FROM");
        }
        var columns: Utility.Show.Columns = .{
            .kind = kind,
            .table = try self.parseQualifiedNameLoose(),
        };
        if (self.eatKw(.from) or self.eatKw(.in_)) {
            columns.database = try self.parseNameLoose();
        }
        const lw = try parseLikeWhere(self);
        columns.like = lw.like;
        columns.where = lw.where;
        return .{ .columns = columns };
    }
    if (self.eatKw(.create)) {
        return try parseShowCreate(self);
    }
    if (self.eatKw(.databases)) {
        return .{ .databases = try parseLikeWhere(self) };
    }
    if (self.eatWord("schemas")) {
        return .{ .schemas = try parseLikeWhere(self) };
    }
    if (self.eatKw(.variables)) {
        return .{ .variables = try parseLikeWhere(self) };
    }
    if (self.eatKw(.status)) {
        return .{ .status = try parseLikeWhere(self) };
    }
    if (self.eatWord("warnings")) {
        return .{ .warnings = try parseOptLimitClause(self) };
    }
    if (self.eatWord("errors")) {
        return .{ .errors = try parseOptLimitClause(self) };
    }
    if (self.eatWord("count")) {
        _ = try self.expect(.lparen, "'('");
        _ = try self.expect(.star, "'*'");
        _ = try self.expect(.rparen, "')'");
        if (self.eatWord("warnings")) return .count_warnings;
        if (self.eatWord("errors")) return .count_errors;
        return self.fail(.unexpected_token, "WARNINGS or ERRORS");
    }
    if (self.eatWord("processlist")) {
        return .processlist;
    }
    if (self.eatKw(.grants)) {
        var grants: Utility.Show.Grants = .{};
        if (self.eatKw(.for_)) {
            grants.user = try parseMysqlAccount(self);
            if (self.eatKw(.using)) {
                grants.using_roles = try parseAccountList(self);
            }
        }
        return .{ .grants = grants };
    }
    if (self.eatKw(.character)) {
        _ = try self.expectKw(.set, "SET");
        return .{ .character_set = try parseLikeWhere(self) };
    }
    if (self.eatKw(.collation)) {
        return .{ .collation = try parseLikeWhere(self) };
    }
    if (self.eatKw(.storage)) {
        _ = try self.expectKw(.engines, "ENGINES");
        return .storage_engines;
    }
    if (self.eatKw(.engines)) return .engines;
    if (self.eatKw(.plugins)) return .plugins;
    if (self.eatWord("privileges")) return .privileges;
    if (self.eatWord("profiles")) return .profiles;
    if (self.eatWord("profile")) {
        return .{ .profile = try parseShowProfile(self) };
    }
    if (self.eatKw(.procedure)) {
        if (self.eatKw(.status)) {
            return .{ .procedure_status = try parseLikeWhere(self) };
        }
        if (self.eatWord("code")) {
            return .{ .procedure_code = try self.parseQualifiedNameLoose() };
        }
        return self.fail(.unexpected_token, "STATUS or CODE");
    }
    if (self.eatKw(.function)) {
        if (self.eatKw(.status)) {
            return .{ .function_status = try parseLikeWhere(self) };
        }
        if (self.eatWord("code")) {
            return .{ .function_code = try self.parseQualifiedNameLoose() };
        }
        return self.fail(.unexpected_token, "STATUS or CODE");
    }
    if (self.eatWord("events")) {
        return .{ .events = try parseLikeWhereDb(self) };
    }
    if (self.eatWord("triggers")) {
        return .{ .triggers = try parseLikeWhereDb(self) };
    }
    if (self.eatKw(.binary)) {
        if (self.eatKw(.logs)) return .binary_logs;
        if (self.eatKw(.log)) {
            _ = try self.expectKw(.status, "STATUS");
            return .binary_log_status;
        }
        return self.fail(.unexpected_token, "LOGS or LOG STATUS");
    }
    if (self.eatWord("replicas")) return .replicas;
    if (self.eatWord("replica")) {
        _ = try self.expectKw(.status, "STATUS");
        return .{ .replica_status = .{
            .channel = try parseOptChannel(self),
        } };
    }
    if (self.eatWord("binlog")) {
        _ = try expectWord(self, "events");
        return .{ .binlog_events = try parseLogEvents(self) };
    }
    if (self.eatWord("relaylog")) {
        _ = try expectWord(self, "events");
        return .{ .relaylog_events = try parseLogEvents(self) };
    }
    if (self.eatKw(.engine)) {
        const engine = try self.parseNameLoose();
        if (self.eatKw(.status)) return .{ .engine_status = engine };
        if (self.eatWord("mutex")) return .{ .engine_mutex = engine };
        return self.fail(.unexpected_token, "STATUS or MUTEX");
    }
    _ = show;
    return self.fail(.unexpected_token, "SHOW form");
}

fn expectWord(self: anytype, word: []const u8) Error!Token {
    if (self.atWord(word)) return self.advance();
    return self.fail(.unexpected_token, word);
}

fn parseShowCreate(self: anytype) Error!Utility.Show.Form {
    if (self.eatKw(.user)) {
        return .{ .create_user = try parseMysqlAccount(self) };
    }
    const object: @FieldType(Utility.Show.Create, "object") =
        if (self.atWord("database")) .database else if (self.atWord("schema")) .schema else if (self.atKw(.table)) .table else if (self.atKw(.view)) .view else if (self.atKw(.procedure)) .procedure else if (self.atKw(.function)) .function else if (self.atKw(.trigger)) .trigger else if (self.atWord("event")) .event else return self.fail(.unexpected_token, "object kind");
    _ = self.advance();
    return .{ .create = .{
        .object = object,
        .name = try self.parseQualifiedNameLoose(),
    } };
}

fn parseShowProfile(self: anytype) Error!Utility.Show.Profile {
    var profile: Utility.Show.Profile = .{};
    // Profile type names: ALL, BLOCK IO, CONTEXT
    // SWITCHES, CPU, IPC, MEMORY, PAGE FAULTS,
    // SOURCE, SWAPS. Multiword types are stored as
    // one name with a space.
    const types = [_][]const u8{
        "all",         "block io", "context switches",
        "cpu",         "ipc",      "memory",
        "page faults", "source",   "swaps",
    };
    while (true) {
        var matched = false;
        for (types) |type_name| {
            var words = std.mem.splitScalar(u8, type_name, ' ');
            const first = words.next().?;
            if (!self.atWord(first)) continue;
            const second = words.next();
            if (second != null and !self.peekWordIs(1, second.?)) continue;
            const tok = self.advance();
            if (second != null) _ = self.advance();
            try profile.types.append(
                self.arena,
                try self.internName(tok.span, type_name),
            );
            matched = true;
            break;
        }
        if (!matched) break;
        if (!self.eat(.comma)) break;
    }
    if (self.eatKw(.for_)) {
        _ = try self.expectKw(.query, "QUERY");
        profile.for_query = try self.parseExpr();
    }
    profile.limit = try parseOptLimitClause(self);
    return profile;
}

fn parseLogEvents(self: anytype) Error!Utility.Show.LogEvents {
    var events: Utility.Show.LogEvents = .{};
    events.channel = try parseOptChannel(self);
    if (self.eatKw(.in_)) {
        events.log_name = try parseMysqlString(self);
    }
    if (self.eatKw(.from)) {
        events.from_pos = try self.parseExpr();
    }
    events.limit = try parseOptLimitClause(self);
    if (events.channel == null) {
        events.channel = try parseOptChannel(self);
    }
    return events;
}

/// Parse DESCRIBE, DESC, or the EXPLAIN table form.
/// The leading keyword is current on entry; the
/// caller has established that a table name
/// follows.
pub fn parseMysqlDescribe(self: anytype) Error!Statement {
    const start = self.advance();
    return try parseMysqlDescribeTable(self, start);
}

/// Parse the table and optional column of a
/// DESCRIBE or EXPLAIN table form. The leading
/// keyword is already consumed.
pub fn parseMysqlDescribeTable(
    self: anytype,
    start: Token,
) Error!Statement {
    var describe: Utility.Describe = .{
        .table = try self.parseQualifiedNameLoose(),
    };
    if (self.at(.string)) {
        describe.column = .{ .string = try parseMysqlString(self) };
    } else if (self.atNameStart()) {
        describe.column = .{ .name = try self.parseNameLoose() };
    }
    return try box(self, start.span, .{ .describe = describe });
}

/// Parse SET (MySQL). The SET keyword is current
/// on entry.
pub fn parseMysqlSet(self: anytype) Error!Statement {
    const start = try self.expectKw(.set, "SET");
    const assignments = try self.parseCommaList(
        Utility.Set.Assignment,
        2,
        parseSetAssignment,
    );
    return try box(self, start.span, .{ .set = .{
        .assignments = assignments,
    } });
}

fn parseSetAssignment(self: anytype) Error!Utility.Set.Assignment {
    // SET NAMES and SET CHARACTER SET / CHARSET.
    if (self.eatWord("names")) {
        var names: Utility.Set.Names = .{};
        if (!self.eatKw(.default)) {
            names.charset = try self.parseNameLoose();
        }
        if (self.eatKw(.collate)) {
            names.collate = try self.parseNameLoose();
        }
        return .{ .names = names };
    }
    if (self.atKw(.character) or self.atWord("charset")) {
        if (self.eatKw(.character)) {
            _ = try self.expectKw(.set, "SET");
        } else {
            _ = self.advance();
        }
        var names: Utility.Set.Names = .{};
        if (!self.eatKw(.default)) {
            names.charset = try self.parseNameLoose();
        }
        return .{ .character_set = names };
    }
    // SET PASSWORD [FOR user] = value.
    if (self.atWord("password") and
        (self.peek(1).kind == .eq or self.peekKw(1) == .for_))
    {
        _ = self.advance();
        var password: Utility.Set.Password = .{ .value = undefined };
        if (self.eatKw(.for_)) {
            password.user = try parseMysqlAccount(self);
        }
        _ = try self.expect(.eq, "'='");
        password.value = try self.parseExpr();
        return .{ .password = password };
    }
    // SET ROLE and SET DEFAULT ROLE.
    if (self.atWord("role") and self.peek(1).kind != .eq) {
        _ = self.advance();
        return .{ .role = try parseSetRole(self) };
    }
    if (self.atKw(.default) and self.peekWordIs(1, "role")) {
        _ = self.advance();
        _ = self.advance();
        var default_role: Utility.Set.DefaultRole = .{
            .kind = undefined,
        };
        if (self.eatWord("none")) {
            default_role.kind = .none;
        } else if (self.eatKw(.all)) {
            default_role.kind = .all;
        } else {
            default_role.kind = .list;
            default_role.roles = try parseAccountList(self);
        }
        _ = try self.expectKw(.to, "TO");
        default_role.users = try parseAccountList(self);
        return .{ .default_role = default_role };
    }
    // SET [GLOBAL | SESSION] TRANSACTION modes.
    if (self.atWord("transaction") or
        ((self.atKw(.global) or self.atKw(.session)) and
            self.peekWordIs(1, "transaction")))
    {
        return .{ .transaction = try parseSetTransaction(self) };
    }
    // User variable: SET @x = expr or SET @x := expr.
    if (self.at(.at_param)) {
        const t = self.advance();
        if (!self.eat(.eq)) {
            _ = try self.expect(.colon_eq, "'='");
        }
        return .{ .user_variable = .{
            .name = try self.dupe(t.text[1..]),
            .value = try self.parseExpr(),
        } };
    }
    // System variable, with an optional scope word
    // or the @@ spelling.
    var variable: Utility.Set.Variable = .{
        .name = undefined,
        .value = undefined,
    };
    if (self.eatKw(.global)) {
        variable.scope = .global;
    } else if (self.eatKw(.session)) {
        variable.scope = .session;
    } else if (self.eatKw(.local)) {
        variable.scope = .local;
    } else if (self.eatWord("persist_only")) {
        variable.scope = .persist_only;
    } else if (self.eatWord("persist")) {
        variable.scope = .persist;
    }
    if (self.eat(.at_at)) {
        variable.at_at = true;
    }
    variable.name = try self.parseQualifiedNameLoose();
    if (!self.eat(.eq)) {
        _ = try self.expect(.colon_eq, "'='");
    }
    variable.value = try parseSetValue(self);
    return .{ .variable = variable };
}

fn parseSetValue(self: anytype) Error!Utility.Set.Value {
    if (self.eatKw(.default)) return .default;
    if (self.atWord("on") and
        (self.peek(1).kind == .comma or
            self.peek(1).kind == .semicolon or
            self.peek(1).kind == .eof))
    {
        _ = self.advance();
        return .on;
    }
    if (self.atWord("off") and
        (self.peek(1).kind == .comma or
            self.peek(1).kind == .semicolon or
            self.peek(1).kind == .eof))
    {
        _ = self.advance();
        return .off;
    }
    return .{ .expr = try self.parseExpr() };
}

fn parseSetRole(self: anytype) Error!Utility.Set.Role {
    if (self.eatWord("none")) return .{ .kind = .none };
    if (self.eatKw(.default)) return .{ .kind = .default };
    if (self.eatKw(.all)) {
        if (self.eatWord("except")) {
            return .{
                .kind = .all_except,
                .roles = try parseAccountList(self),
            };
        }
        return .{ .kind = .all };
    }
    return .{ .kind = .list, .roles = try parseAccountList(self) };
}

fn parseSetTransaction(self: anytype) Error!Utility.Set.Transaction {
    var transaction: Utility.Set.Transaction = .{};
    if (self.eatKw(.global)) {
        transaction.scope = .global;
    } else if (self.eatKw(.session)) {
        transaction.scope = .session;
    }
    _ = try expectWord(self, "transaction");
    while (true) {
        if (self.eatKw(.isolation)) {
            _ = try self.expectKw(.level, "LEVEL");
            transaction.isolation = try parseIsolationLevel(self);
        } else if (self.eatKw(.read)) {
            if (self.eatKw(.only)) {
                transaction.access = .read_only;
            } else {
                _ = try self.expectKw(.write, "WRITE");
                transaction.access = .read_write;
            }
        } else {
            return self.fail(.unexpected_token, "transaction mode");
        }
        if (!self.eat(.comma)) break;
    }
    return transaction;
}

fn parseIsolationLevel(self: anytype) Error!@FieldType(
    Utility.Set.Transaction,
    "isolation",
) {
    if (self.eatKw(.read)) {
        if (self.eatWord("uncommitted")) return .read_uncommitted;
        _ = try self.expectKw(.committed, "COMMITTED");
        return .read_committed;
    }
    if (self.eatWord("repeatable")) {
        _ = try self.expectKw(.read, "READ");
        return .repeatable_read;
    }
    if (self.eatWord("serializable")) return .serializable;
    return self.fail(.unexpected_token, "isolation level");
}

/// Parse START TRANSACTION (MySQL). The START
/// keyword is current on entry.
pub fn parseMysqlStartTransaction(self: anytype) Error!Statement {
    const start = try self.expectKw(.start, "START");
    _ = try expectWord(self, "transaction");
    var transaction: Utility.StartTransaction = .{};
    while (true) {
        if (self.eatKw(.with)) {
            _ = try expectWord(self, "consistent");
            _ = try expectWord(self, "snapshot");
            transaction.consistent_snapshot = true;
        } else if (self.eatKw(.read)) {
            if (self.eatKw(.only)) {
                transaction.access = .read_only;
            } else {
                _ = try self.expectKw(.write, "WRITE");
                transaction.access = .read_write;
            }
        } else break;
        if (!self.eat(.comma)) break;
    }
    return try box(self, start.span, .{
        .start_transaction = transaction,
    });
}

/// Parse LOCK TABLES and LOCK INSTANCE FOR BACKUP.
/// The LOCK keyword is current on entry.
pub fn parseMysqlLock(self: anytype) Error!Statement {
    const start = try self.expectKw(.lock, "LOCK");
    if (self.eatWord("instance")) {
        _ = try self.expectKw(.for_, "FOR");
        _ = try expectWord(self, "backup");
        return try box(self, start.span, .lock_instance);
    }
    _ = try self.expectKw(.tables, "TABLES");
    const tables = try self.parseCommaList(
        Utility.LockTables.Table,
        2,
        parseLockedTable,
    );
    return try box(self, start.span, .{
        .lock_tables = .{ .tables = tables },
    });
}

fn parseLockedTable(self: anytype) Error!Utility.LockTables.Table {
    var table: Utility.LockTables.Table = .{
        .name = try self.parseQualifiedNameLoose(),
        .mode = undefined,
    };
    if (self.eatKw(.as)) {
        table.alias = try self.parseNameLoose();
    }
    if (self.eatKw(.read)) {
        table.mode = if (self.eatKw(.local)) .read_local else .read;
    } else {
        _ = try self.expectKw(.write, "WRITE");
        table.mode = .write;
    }
    return table;
}

/// Parse UNLOCK TABLES and UNLOCK INSTANCE.
pub fn parseMysqlUnlock(self: anytype) Error!Statement {
    const start = try self.expectKw(.unlock, "UNLOCK");
    if (self.eatKw(.tables)) {
        return try box(self, start.span, .{
            .unlock = .{ .kind = .tables },
        });
    }
    _ = try expectWord(self, "instance");
    return try box(self, start.span, .{
        .unlock = .{ .kind = .instance },
    });
}

/// Parse TRUNCATE [TABLE] name (MySQL).
pub fn parseMysqlTruncate(self: anytype) Error!Statement {
    const start = try self.expectKw(.truncate, "TRUNCATE");
    _ = self.eatKw(.table);
    var tables: SmallVector(ast.TableExpr.TableRef, 2) = .{};
    try tables.append(self.arena, .{
        .name = try self.parseQualifiedNameLoose(),
        .alias = null,
    });
    const truncate = try self.create(ast.Truncate, .{
        .span = start.span,
        .tables = tables,
    });
    return .{ .span = start.span, .kind = .{ .truncate = truncate } };
}

/// Parse CALL procedure (arguments).
pub fn parseMysqlCall(self: anytype) Error!Statement {
    const start = try self.expectKw(.call, "CALL");
    var call: Utility.Call = .{
        .name = try self.parseQualifiedNameLoose(),
    };
    _ = try self.expect(.lparen, "'('");
    if (!self.at(.rparen)) {
        call.args = try self.parseCommaList(*Expr, 2, parseExprItem);
    }
    _ = try self.expect(.rparen, "')'");
    return try box(self, start.span, .{ .call = call });
}

fn parseExprItem(self: anytype) Error!*Expr {
    return try self.parseExpr();
}

/// Parse PREPARE name FROM source.
pub fn parseMysqlPrepare(self: anytype) Error!Statement {
    const start = try self.expectKw(.prepare, "PREPARE");
    const name = try self.parseNameLoose();
    _ = try self.expectKw(.from, "FROM");
    const source = try self.parseExpr();
    return try box(self, start.span, .{ .prepare = .{
        .name = name,
        .source = source,
    } });
}

/// Parse EXECUTE name [USING @var, ...].
pub fn parseMysqlExecute(self: anytype) Error!Statement {
    const start = try self.expectKw(.execute, "EXECUTE");
    var execute: Utility.Execute = .{
        .name = try self.parseNameLoose(),
    };
    if (self.eatKw(.using)) {
        execute.using = try self.parseCommaList(
            []const u8,
            2,
            parseUserVariableName,
        );
    }
    return try box(self, start.span, .{ .execute = execute });
}

fn parseUserVariableName(self: anytype) Error![]const u8 {
    const t = self.cur();
    if (t.kind != .at_param) {
        return self.fail(.unexpected_token, "user variable");
    }
    _ = self.advance();
    return try self.dupe(t.text[1..]);
}

/// Parse DEALLOCATE PREPARE name.
pub fn parseMysqlDeallocate(self: anytype) Error!Statement {
    const start = try self.expectKw(.deallocate, "DEALLOCATE");
    _ = try self.expectKw(.prepare, "PREPARE");
    const name = try self.parseNameLoose();
    return try box(self, start.span, .{ .deallocate = .{
        .name = name,
    } });
}

/// Parse DROP PREPARE name. The DROP keyword is
/// already consumed; PREPARE is current.
pub fn parseMysqlDropPrepare(self: anytype, start: Token) Error!Statement {
    _ = try self.expectKw(.prepare, "PREPARE");
    const name = try self.parseNameLoose();
    return try box(self, start.span, .{ .deallocate = .{
        .name = name,
        .drop_word = true,
    } });
}

/// Parse USE database.
pub fn parseMysqlUse(self: anytype) Error!Statement {
    const start = try self.expectKw(.use, "USE");
    const name = try self.parseNameLoose();
    return try box(self, start.span, .{ .use_database = name });
}

/// Parse CREATE DATABASE or CREATE SCHEMA. The
/// CREATE keyword is already consumed; DATABASE
/// or SCHEMA is current.
pub fn parseMysqlCreateDatabase(
    self: anytype,
    start: Token,
) Error!Statement {
    const schema_word = self.atWord("schema");
    _ = self.advance();
    const if_not_exists = try self.eatIfNotExists();
    const name = try self.parseNameLoose();
    const options = try parseDatabaseOptions(self);
    return try box(self, start.span, .{ .create_database = .{
        .schema_word = schema_word,
        .if_not_exists = if_not_exists,
        .name = name,
        .options = options,
    } });
}

/// Parse DROP DATABASE or DROP SCHEMA. The DROP
/// keyword is already consumed.
pub fn parseMysqlDropDatabase(
    self: anytype,
    start: Token,
) Error!Statement {
    const schema_word = self.atWord("schema");
    _ = self.advance();
    const if_exists = try self.eatIfExists();
    const name = try self.parseNameLoose();
    return try box(self, start.span, .{ .drop_database = .{
        .schema_word = schema_word,
        .if_exists = if_exists,
        .name = name,
    } });
}

/// Parse ALTER DATABASE or ALTER SCHEMA. The ALTER
/// keyword is current on entry.
pub fn parseMysqlAlterDatabase(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    const schema_word = self.atWord("schema");
    _ = self.advance();
    var alter: Utility.AlterDatabase = .{
        .schema_word = schema_word,
    };
    if (self.atNameStart()) {
        alter.name = try self.parseNameLoose();
    }
    alter.options = try parseDatabaseOptions(self);
    if (alter.options.len == 0) {
        return self.fail(.unexpected_token, "database option");
    }
    return try box(self, start.span, .{ .alter_database = alter });
}

fn parseDatabaseOptions(self: anytype) Error![]ast.MysqlOption {
    var list: SmallVector(ast.MysqlOption, 4) = .{};
    while (true) {
        const start = self.cur();
        const default_word = self.eatKw(.default);
        var option: ast.MysqlOption = .{
            .span = start.span,
            .name = undefined,
        };
        if (self.eatKw(.character)) {
            _ = try self.expectKw(.set, "SET");
            option.name = try self.internName(
                start.span,
                if (default_word)
                    "DEFAULT CHARACTER SET"
                else
                    "CHARACTER SET",
            );
            _ = self.eat(.eq);
            option.value = .{ .name = try self.parseNameLoose() };
        } else if (self.eatWord("charset")) {
            option.name = try self.internName(
                start.span,
                if (default_word) "DEFAULT CHARSET" else "CHARSET",
            );
            _ = self.eat(.eq);
            option.value = .{ .name = try self.parseNameLoose() };
        } else if (self.eatKw(.collate)) {
            option.name = try self.internName(
                start.span,
                if (default_word) "DEFAULT COLLATE" else "COLLATE",
            );
            _ = self.eat(.eq);
            option.value = .{ .name = try self.parseNameLoose() };
        } else if (!default_word and self.eatWord("encryption")) {
            option.name = try self.internName(start.span, "ENCRYPTION");
            _ = self.eat(.eq);
            option.value = .{ .string = try parseMysqlString(self) };
        } else if (!default_word and self.eatKw(.read)) {
            _ = try self.expectKw(.only, "ONLY");
            option.name = try self.internName(start.span, "READ ONLY");
            _ = self.eat(.eq);
            const t = try self.expect(.number, "number");
            option.value = .{ .number = try self.dupe(t.text) };
        } else {
            if (default_word) {
                return self.fail(.unexpected_token, "database option");
            }
            break;
        }
        try list.append(self.arena, option);
    }
    return try self.finishList(ast.MysqlOption, 4, &list);
}

/// Parse FLUSH. The FLUSH keyword is current.
pub fn parseMysqlFlush(self: anytype) Error!Statement {
    const start = try self.expectKw(.flush, "FLUSH");
    var flush: Utility.Flush = .{ .targets = .{} };
    if (self.eatKw(.local) or self.eatWord("no_write_to_binlog")) {
        flush.local = true;
    }
    flush.targets = try self.parseCommaList(
        Utility.Flush.Target,
        2,
        parseFlushTarget,
    );
    return try box(self, start.span, .{ .flush = flush });
}

fn parseFlushTarget(self: anytype) Error!Utility.Flush.Target {
    if (self.eatKw(.binary)) {
        _ = try self.expectKw(.logs, "LOGS");
        return .{ .binary_logs = .{
            .channel = try parseOptChannel(self),
        } };
    }
    if (self.eatWord("relay")) {
        _ = try self.expectKw(.logs, "LOGS");
        return .{ .relay_logs = .{
            .channel = try parseOptChannel(self),
        } };
    }
    if (self.eatKw(.tables)) {
        var tables: Utility.Flush.Tables = .{};
        if (self.atNameStart()) {
            tables.names = try self.parseCommaList(
                QualifiedName,
                2,
                parseQualifiedNameItem,
            );
        }
        if (self.eatKw(.with)) {
            _ = try self.expectKw(.read, "READ");
            _ = try self.expectKw(.lock, "LOCK");
            tables.with_read_lock = true;
        } else if (self.eatKw(.for_)) {
            _ = try expectWord(self, "export");
            tables.for_export = true;
        }
        return .{ .tables = tables };
    }
    const simple: @FieldType(Utility.Flush.Target, "simple") =
        if (self.atWord("engine")) blk: {
            _ = self.advance();
            _ = try self.expectKw(.logs, "LOGS");
            break :blk .engine_logs;
        } else if (self.atWord("error")) blk: {
            _ = self.advance();
            _ = try self.expectKw(.logs, "LOGS");
            break :blk .error_logs;
        } else if (self.atWord("general")) blk: {
            _ = self.advance();
            _ = try self.expectKw(.log, "LOG");
            break :blk .general_log;
        } else if (self.atWord("slow")) blk: {
            _ = self.advance();
            _ = try self.expectKw(.log, "LOG");
            break :blk .slow_log;
        } else if (self.eatKw(.logs)) .logs else if (self.eatWord("optimizer_costs")) .optimizer_costs else if (self.eatWord("privileges")) .privileges else if (self.eatKw(.status)) .status else if (self.eatWord("user_resources")) .user_resources else if (self.eatWord("des_key_file")) .des_key_file else return self.fail(.unexpected_token, "FLUSH target");
    return .{ .simple = simple };
}

fn parseQualifiedNameItem(self: anytype) Error!QualifiedName {
    return try self.parseQualifiedNameLoose();
}

/// Parse RESET. The RESET keyword is current.
pub fn parseMysqlReset(self: anytype) Error!Statement {
    const start = try self.expectKw(.reset, "RESET");
    if (self.eatKw(.binary)) {
        _ = try self.expectKw(.logs, "LOGS");
        _ = try self.expectKw(.and_, "AND");
        _ = try expectWord(self, "gtids");
        var to: ?*Expr = null;
        if (self.eatKw(.to)) {
            to = try self.parseExpr();
        }
        return try box(self, start.span, .{ .reset = .{
            .kind = .{ .binary_logs_and_gtids = to },
        } });
    }
    if (self.eatWord("replica")) {
        var replica: Utility.Reset.Replica = .{};
        replica.all = self.eatKw(.all);
        replica.channel = try parseOptChannel(self);
        return try box(self, start.span, .{ .reset = .{
            .kind = .{ .replica = replica },
        } });
    }
    if (self.eatWord("persist")) {
        var name: ?Name = null;
        if (self.atNameStart()) {
            name = try self.parseNameLoose();
        }
        return try box(self, start.span, .{ .reset = .{
            .kind = .{ .persist = name },
        } });
    }
    return self.fail(.unexpected_token, "RESET form");
}

/// Parse KILL [CONNECTION | QUERY] id.
pub fn parseMysqlKill(self: anytype) Error!Statement {
    const start = try self.expectKw(.kill, "KILL");
    var kill: Utility.Kill = .{ .id = undefined };
    if (self.eatWord("connection")) {
        kill.kind = .connection;
    } else if (self.eatKw(.query)) {
        kill.kind = .query;
    }
    kill.id = try self.parseExpr();
    return try box(self, start.span, .{ .kill = kill });
}

/// Parse DO expression, ...
pub fn parseMysqlDo(self: anytype) Error!Statement {
    const start = try self.expectKw(.do, "DO");
    const exprs = try self.parseCommaList(*Expr, 2, parseExprItem);
    return try box(self, start.span, .{ .do_ = .{ .exprs = exprs } });
}

/// Parse HELP 'topic'.
pub fn parseMysqlHelp(self: anytype) Error!Statement {
    const start = try expectWord(self, "help");
    const topic = try parseMysqlString(self);
    return try box(self, start.span, .{ .help = topic });
}

/// Parse CHECKSUM TABLE.
pub fn parseMysqlChecksum(self: anytype) Error!Statement {
    const start = try expectWord(self, "checksum");
    _ = try self.expectKw(.table, "TABLE");
    var checksum: Utility.Checksum = .{
        .tables = try self.parseCommaList(
            QualifiedName,
            2,
            parseQualifiedNameItem,
        ),
    };
    if (self.eatWord("quick")) {
        checksum.mode = .quick;
    } else if (self.eatWord("extended")) {
        checksum.mode = .extended;
    }
    return try box(self, start.span, .{ .checksum = checksum });
}

/// Parse CHECK, ANALYZE, OPTIMIZE, or REPAIR
/// TABLE. The leading keyword is current.
pub fn parseMysqlTableMaintenance(self: anytype) Error!Statement {
    const start = self.cur();
    var maintenance: Utility.TableMaintenance = .{
        .kind = undefined,
        .tables = .{},
    };
    if (self.eatWord("check")) {
        maintenance.kind = .check;
    } else if (self.eatKw(.analyze)) {
        maintenance.kind = .analyze;
    } else if (self.eatWord("optimize")) {
        maintenance.kind = .optimize;
    } else if (self.eatWord("repair")) {
        maintenance.kind = .repair;
    } else {
        return self.fail(.unexpected_token, "table maintenance form");
    }
    if (self.eatKw(.local) or self.eatWord("no_write_to_binlog")) {
        maintenance.local = true;
    }
    _ = try self.expectKw(.table, "TABLE");
    maintenance.tables = try self.parseCommaList(
        QualifiedName,
        2,
        parseQualifiedNameItem,
    );
    while (true) {
        const option = try parseMaintenanceOption(self) orelse break;
        try maintenance.options.append(self.arena, option);
        _ = self.eat(.comma);
    }
    return try box(self, start.span, .{
        .table_maintenance = maintenance,
    });
}

fn parseMaintenanceOption(
    self: anytype,
) Error!?Utility.TableMaintenance.Option {
    if (self.eatKw(.for_)) {
        _ = try expectWord(self, "upgrade");
        return .{ .word = .for_upgrade };
    }
    if (self.eatWord("update")) {
        _ = try expectWord(self, "histogram");
        _ = try self.expectKw(.on, "ON");
        var histogram: Utility.TableMaintenance.Histogram = .{
            .columns = try self.parseCommaList(Name, 2, parseNameItem),
        };
        if (self.eatKw(.with)) {
            histogram.buckets = try self.parseExpr();
            _ = try expectWord(self, "buckets");
        }
        return .{ .update_histogram = histogram };
    }
    if (self.eatKw(.drop)) {
        _ = try expectWord(self, "histogram");
        _ = try self.expectKw(.on, "ON");
        return .{ .drop_histogram = .{
            .columns = try self.parseCommaList(Name, 2, parseNameItem),
        } };
    }
    const word: @FieldType(Utility.TableMaintenance.Option, "word") =
        if (self.eatWord("quick")) .quick else if (self.eatWord("fast")) .fast else if (self.eatWord("medium")) .medium else if (self.eatWord("extended")) .extended else if (self.eatWord("changed")) .changed else if (self.eatWord("use_frm")) .use_frm else return null;
    return .{ .word = word };
}

fn parseNameItem(self: anytype) Error!Name {
    return try self.parseNameLoose();
}

/// Parse HANDLER.
pub fn parseMysqlHandler(self: anytype) Error!Statement {
    const start = try expectWord(self, "handler");
    const table = try self.parseQualifiedNameLoose();
    if (self.eatKw(.open)) {
        var open: Utility.Handler.Open = .{ .table = table };
        if (self.eatKw(.as)) {
            open.alias = try self.parseNameLoose();
        }
        return try box(self, start.span, .{ .handler = .{
            .action = .{ .open = open },
        } });
    }
    if (self.eatWord("close")) {
        return try box(self, start.span, .{ .handler = .{
            .action = .{ .close = table },
        } });
    }
    _ = try self.expectKw(.read, "READ");
    var read: Utility.Handler.Read = .{ .table = table };
    const direction: ?@FieldType(Utility.Handler.Read, "direction") =
        if (self.atKw(.first)) .first else if (self.atWord("next")) .next else if (self.atWord("prev")) .prev else if (self.atKw(.last)) .last else null;
    if (direction) |dir| {
        _ = self.advance();
        read.direction = dir;
    } else {
        read.index = try self.parseNameLoose();
        const dir2: ?@FieldType(Utility.Handler.Read, "direction") =
            if (self.atKw(.first)) .first else if (self.atWord("next")) .next else if (self.atWord("prev")) .prev else if (self.atKw(.last)) .last else null;
        if (dir2) |dir| {
            _ = self.advance();
            read.direction = dir;
        } else {
            const op: @FieldType(Utility.Handler.Comparison, "op") =
                if (self.eat(.eq)) .eq else if (self.eat(.le)) .le else if (self.eat(.ge)) .ge else if (self.eat(.lt)) .lt else if (self.eat(.gt)) .gt else return self.fail(.unexpected_token, "comparison operator");
            _ = try self.expect(.lparen, "'('");
            const values = try self.parseCommaList(
                *Expr,
                2,
                parseExprItem,
            );
            _ = try self.expect(.rparen, "')'");
            read.comparison = .{ .op = op, .values = values };
        }
    }
    if (self.eatKw(.where)) {
        read.where = try self.parseExpr();
    }
    read.limit = try parseOptLimitClause(self);
    return try box(self, start.span, .{ .handler = .{
        .action = .{ .read = read },
    } });
}

/// Parse XA transaction control.
pub fn parseMysqlXa(self: anytype) Error!Statement {
    const start = try expectWord(self, "xa");
    var xa: Utility.Xa = .{ .action = undefined };
    if (self.eatKw(.start)) {
        xa.action = .start;
    } else if (self.eatKw(.begin)) {
        xa.action = .begin;
    } else if (self.eatKw(.end)) {
        xa.action = .end;
    } else if (self.eatKw(.prepare)) {
        xa.action = .prepare;
    } else if (self.eatKw(.commit)) {
        xa.action = .commit;
    } else if (self.eatKw(.rollback)) {
        xa.action = .rollback;
    } else if (self.eatWord("recover")) {
        xa.action = .recover;
        if (self.eatWord("convert")) {
            _ = try expectWord(self, "xid");
            xa.convert_xid = true;
        }
        return try box(self, start.span, .{ .xa = xa });
    } else {
        return self.fail(.unexpected_token, "XA action");
    }
    var xid: Utility.Xa.Xid = .{ .gtrid = try self.parseExpr() };
    if (self.eat(.comma)) {
        xid.bqual = try self.parseExpr();
        if (self.eat(.comma)) {
            xid.format_id = try self.parseExpr();
        }
    }
    xa.xid = xid;
    if (self.eatWord("join")) {
        xa.join_or_resume = .join;
    } else if (self.eatWord("resume")) {
        xa.join_or_resume = .@"resume";
    }
    if (self.eatWord("suspend")) {
        xa.suspended = true;
        if (self.eatKw(.for_)) {
            _ = try expectWord(self, "migrate");
            xa.for_migrate = true;
        }
    }
    if (self.eatWord("one")) {
        _ = try expectWord(self, "phase");
        xa.one_phase = true;
    }
    return try box(self, start.span, .{ .xa = xa });
}

/// Parse RENAME TABLE.
pub fn parseMysqlRenameTable(self: anytype) Error!Statement {
    const start = try self.expectKw(.rename, "RENAME");
    _ = try self.expectKw(.table, "TABLE");
    const pairs = try self.parseCommaList(
        Utility.RenameTable.Pair,
        2,
        parseRenamePair,
    );
    return try box(self, start.span, .{ .rename_table = .{
        .pairs = pairs,
    } });
}

fn parseRenamePair(self: anytype) Error!Utility.RenameTable.Pair {
    const from = try self.parseQualifiedNameLoose();
    _ = try self.expectKw(.to, "TO");
    const to = try self.parseQualifiedNameLoose();
    return .{ .from = from, .to = to };
}

/// Parse BINLOG 'base64'.
pub fn parseMysqlBinlog(self: anytype) Error!Statement {
    const start = try expectWord(self, "binlog");
    const value = try parseMysqlString(self);
    return try box(self, start.span, .{ .binlog = value });
}

fn parseReplicationOption(
    self: anytype,
) Error!Utility.ReplicationOption {
    const name = try self.parseNameLoose();
    _ = try self.expect(.eq, "'='");
    if (self.eat(.lparen)) {
        const names = try self.parseCommaList(Name, 2, parseNameItem);
        _ = try self.expect(.rparen, "')'");
        return .{ .name = name, .value = .{ .names = names } };
    }
    return .{
        .name = name,
        .value = .{ .expr = try self.parseExpr() },
    };
}

/// Parse CHANGE REPLICATION SOURCE or FILTER.
pub fn parseMysqlChangeReplication(self: anytype) Error!Statement {
    const start = try expectWord(self, "change");
    _ = try expectWord(self, "replication");
    var change: Utility.ChangeReplication = .{
        .kind = undefined,
        .options = .{},
    };
    if (self.eatWord("source")) {
        change.kind = .source;
        _ = try self.expectKw(.to, "TO");
    } else {
        _ = try expectWord(self, "filter");
        change.kind = .filter;
    }
    change.options = try self.parseCommaList(
        Utility.ReplicationOption,
        2,
        parseReplicationOption,
    );
    change.channel = try parseOptChannel(self);
    return try box(self, start.span, .{
        .change_replication = change,
    });
}

/// Parse START or STOP REPLICA or
/// GROUP_REPLICATION. The START or STOP keyword
/// is current; the caller has established that a
/// replica form follows.
pub fn parseMysqlReplicaControl(self: anytype) Error!Statement {
    const start = self.advance();
    var control: Utility.ReplicaControl = .{
        .action = if (std.ascii.eqlIgnoreCase(start.text, "start"))
            .start
        else
            .stop,
        .kind = undefined,
    };
    if (self.eatWord("group_replication")) {
        control.kind = .group_replication;
        return try box(self, start.span, .{
            .replica_control = control,
        });
    }
    _ = try expectWord(self, "replica");
    control.kind = .replica;
    // Thread types: IO_THREAD, SQL_THREAD.
    while (self.atWord("io_thread") or self.atWord("sql_thread")) {
        const tok = self.advance();
        try control.threads.append(
            self.arena,
            try self.internName(tok.span, tok.text),
        );
        if (!self.eat(.comma)) break;
    }
    if (self.eatWord("until")) {
        control.until = try parseReplicaUntil(self);
    }
    // Connection options: USER, PASSWORD,
    // DEFAULT_AUTH, PLUGIN_DIR name = value pairs.
    while (self.atWord("user") or self.atWord("password") or
        self.atWord("default_auth") or self.atWord("plugin_dir"))
    {
        try control.options.append(
            self.arena,
            try parseReplicationOption(self),
        );
        _ = self.eat(.comma);
    }
    control.channel = try parseOptChannel(self);
    return try box(self, start.span, .{
        .replica_control = control,
    });
}

fn parseReplicaUntil(
    self: anytype,
) Error!Utility.ReplicaControl.Until {
    if (self.eatWord("sql_before_gtids")) {
        _ = try self.expect(.eq, "'='");
        return .{ .sql_before_gtids = try parseMysqlString(self) };
    }
    if (self.eatWord("sql_after_gtids")) {
        _ = try self.expect(.eq, "'='");
        return .{ .sql_after_gtids = try parseMysqlString(self) };
    }
    if (self.eatWord("sql_after_mts_gaps")) {
        return .sql_after_mts_gaps;
    }
    if (self.eatWord("master_log_file")) {
        _ = try self.expect(.eq, "'='");
        const file = try parseMysqlString(self);
        _ = self.eat(.comma);
        _ = try expectWord(self, "master_log_pos");
        _ = try self.expect(.eq, "'='");
        return .{ .master_log = .{
            .file = file,
            .pos = try self.parseExpr(),
        } };
    }
    if (self.eatWord("relay_log_file")) {
        _ = try self.expect(.eq, "'='");
        const file = try parseMysqlString(self);
        _ = self.eat(.comma);
        _ = try expectWord(self, "relay_log_pos");
        _ = try self.expect(.eq, "'='");
        return .{ .relay_log = .{
            .file = file,
            .pos = try self.parseExpr(),
        } };
    }
    return self.fail(.unexpected_token, "UNTIL condition");
}

/// Parse INSTALL PLUGIN or COMPONENT.
pub fn parseMysqlInstall(self: anytype) Error!Statement {
    const start = try expectWord(self, "install");
    if (self.eatWord("plugin")) {
        const name = try self.parseNameLoose();
        _ = try expectWord(self, "soname");
        const soname = try parseMysqlString(self);
        return try box(self, start.span, .{ .install = .{
            .kind = .{ .plugin = .{ .name = name, .soname = soname } },
        } });
    }
    _ = try expectWord(self, "component");
    var component: Utility.Install.Component = .{
        .urns = try self.parseCommaList(
            []const u8,
            2,
            parseStringItem,
        ),
    };
    if (self.eatKw(.set)) {
        component.set_options = try self.parseCommaListAlloc(
            ast.MysqlOption,
            parseInstallSetOption,
        );
    }
    return try box(self, start.span, .{ .install = .{
        .kind = .{ .component = component },
    } });
}

fn parseStringItem(self: anytype) Error![]const u8 {
    return try parseMysqlString(self);
}

fn parseInstallSetOption(self: anytype) Error!ast.MysqlOption {
    const name = try self.parseNameLoose();
    _ = try self.expect(.eq, "'='");
    return .{
        .span = name.span,
        .name = name,
        .value = .{ .expr = try self.parseExpr() },
    };
}

/// Parse UNINSTALL PLUGIN or COMPONENT.
pub fn parseMysqlUninstall(self: anytype) Error!Statement {
    const start = try expectWord(self, "uninstall");
    if (self.eatWord("plugin")) {
        const name = try self.parseNameLoose();
        return try box(self, start.span, .{ .uninstall = .{
            .kind = .{ .plugin = name },
        } });
    }
    _ = try expectWord(self, "component");
    const urns = try self.parseCommaList(
        []const u8,
        2,
        parseStringItem,
    );
    return try box(self, start.span, .{ .uninstall = .{
        .kind = .{ .component = urns },
    } });
}

/// Parse CLONE LOCAL or CLONE INSTANCE.
pub fn parseMysqlClone(self: anytype) Error!Statement {
    const start = try expectWord(self, "clone");
    if (self.eatKw(.local)) {
        _ = try expectWord(self, "data");
        _ = try expectWord(self, "directory");
        _ = try self.expect(.eq, "'='");
        const directory = try parseMysqlString(self);
        return try box(self, start.span, .{ .clone = .{
            .kind = .{ .local = directory },
        } });
    }
    _ = try expectWord(self, "instance");
    _ = try self.expectKw(.from, "FROM");
    var instance: Utility.Clone.Instance = .{
        .user = try self.parseNameLoose(),
        .host = undefined,
        .port = undefined,
        .password = undefined,
        .directory = undefined,
    };
    if (self.at(.at_param)) {
        const t = self.advance();
        instance.host = try self.internName(t.span, t.text[1..]);
    } else if (self.eat(.at_sign)) {
        instance.host = try self.parseNameLoose();
    } else {
        return self.fail(.unexpected_token, "'@'");
    }
    if (self.at(.colon_param)) {
        // host:3306 lexes the port as one colon
        // parameter token.
        const t = self.advance();
        instance.port = try self.makeExpr(t.span, .{
            .literal = .{ .number = try self.dupe(t.text[1..]) },
        });
    } else {
        _ = try self.expect(.colon, "':'");
        instance.port = try self.parseExpr();
    }
    _ = try expectWord(self, "identified");
    _ = try self.expectKw(.by, "BY");
    instance.password = try parseMysqlString(self);
    _ = try expectWord(self, "data");
    _ = try expectWord(self, "directory");
    _ = try self.expect(.eq, "'='");
    instance.directory = try parseMysqlString(self);
    if (self.eatWord("require")) {
        if (self.eatWord("no")) {
            _ = try expectWord(self, "ssl");
            instance.require_ssl = false;
        } else {
            _ = try expectWord(self, "ssl");
            instance.require_ssl = true;
        }
    }
    return try box(self, start.span, .{ .clone = .{
        .kind = .{ .instance = instance },
    } });
}

/// Parse SHUTDOWN.
pub fn parseMysqlShutdown(self: anytype) Error!Statement {
    const start = try expectWord(self, "shutdown");
    return try box(self, start.span, .shutdown);
}

/// Parse RESTART.
pub fn parseMysqlRestart(self: anytype) Error!Statement {
    const start = try expectWord(self, "restart");
    return try box(self, start.span, .restart);
}

fn parseCacheTable(self: anytype) Error!Utility.CacheIndex.Table {
    var table: Utility.CacheIndex.Table = .{
        .name = try self.parseQualifiedNameLoose(),
    };
    if (self.eatKw(.index) or self.eatKw(.key)) {
        _ = try self.expect(.lparen, "'('");
        if (self.at(.rparen)) {
            table.indexes = .{};
        } else {
            table.indexes = try self.parseCommaList(
                Name,
                2,
                parseNameItem,
            );
        }
        _ = try self.expect(.rparen, "')'");
    }
    return table;
}

/// Parse CACHE INDEX.
pub fn parseMysqlCacheIndex(self: anytype) Error!Statement {
    const start = try expectWord(self, "cache");
    _ = try self.expectKw(.index, "INDEX");
    const tables = try self.parseCommaList(
        Utility.CacheIndex.Table,
        2,
        parseCacheTable,
    );
    _ = try self.expectKw(.in_, "IN");
    const cache = try self.parseNameLoose();
    return try box(self, start.span, .{ .cache_index = .{
        .tables = tables,
        .cache = cache,
    } });
}

fn parseLoadTable(self: anytype) Error!Utility.LoadIndex.Table {
    const cache_table = try parseCacheTable(self);
    var table: Utility.LoadIndex.Table = .{
        .name = cache_table.name,
        .indexes = cache_table.indexes,
    };
    if (self.eatKw(.ignore)) {
        _ = try expectWord(self, "leaves");
        table.ignore_leaves = true;
    }
    return table;
}

/// Parse LOAD INDEX INTO CACHE.
pub fn parseMysqlLoadIndex(self: anytype) Error!Statement {
    const start = try self.expectKw(.load, "LOAD");
    _ = try self.expectKw(.index, "INDEX");
    _ = try self.expectKw(.into, "INTO");
    _ = try expectWord(self, "cache");
    const tables = try self.parseCommaList(
        Utility.LoadIndex.Table,
        2,
        parseLoadTable,
    );
    return try box(self, start.span, .{ .load_index = .{
        .tables = tables,
    } });
}

/// Parse EXPLAIN FOR CONNECTION id. The EXPLAIN
/// keyword is already consumed.
pub fn parseMysqlExplainForConnection(
    self: anytype,
    start: Token,
) Error!Statement {
    _ = try self.expectKw(.for_, "FOR");
    _ = try expectWord(self, "connection");
    const id = try self.parseExpr();
    return try box(self, start.span, .{
        .explain_for_connection = id,
    });
}

/// Canonical MySQL privilege names, static and
/// dynamic. The set only guides where a multiword
/// privilege name ends; unknown words still parse,
/// as on the oracle.
const privilege_names = [_][]const u8{
    "ALL",                          "ALL PRIVILEGES",
    "ALTER",                        "ALTER ROUTINE",
    "APPLICATION_PASSWORD_ADMIN",   "AUDIT_ABORT_EXEMPT",
    "AUDIT_ADMIN",                  "AUTHENTICATION_POLICY_ADMIN",
    "BACKUP_ADMIN",                 "BINLOG_ADMIN",
    "BINLOG_ENCRYPTION_ADMIN",      "CLONE_ADMIN",
    "CONNECTION_ADMIN",             "CREATE",
    "CREATE ROLE",                  "CREATE ROUTINE",
    "CREATE TABLESPACE",            "CREATE TEMPORARY TABLES",
    "CREATE USER",                  "CREATE VIEW",
    "DELETE",                       "DROP",
    "DROP ROLE",                    "ENCRYPTION_KEY_ADMIN",
    "EVENT",                        "EXECUTE",
    "FILE",                         "FIREWALL_ADMIN",
    "FIREWALL_EXEMPT",              "FIREWALL_USER",
    "FLUSH_OPTIMIZER_COSTS",        "FLUSH_STATUS",
    "FLUSH_TABLES",                 "FLUSH_USER_RESOURCES",
    "GRANT OPTION",                 "GROUP_REPLICATION_ADMIN",
    "GROUP_REPLICATION_STREAM",     "INDEX",
    "INNODB_REDO_LOG_ARCHIVE",      "INNODB_REDO_LOG_ENABLE",
    "INSERT",                       "LOCK TABLES",
    "PASSWORDLESS_USER_ADMIN",      "PERSIST_RO_VARIABLES_ADMIN",
    "PROCESS",                      "PROXY",
    "REFERENCES",                   "RELOAD",
    "REPLICATION_APPLIER",          "REPLICATION CLIENT",
    "REPLICATION SLAVE",            "REPLICATION_SLAVE_ADMIN",
    "RESOURCE_GROUP_ADMIN",         "RESOURCE_GROUP_USER",
    "ROLE_ADMIN",                   "SELECT",
    "SENSITIVE_VARIABLES_OBSERVER", "SERVICE_CONNECTION_ADMIN",
    "SESSION_VARIABLES_ADMIN",      "SET_ANY_DEFINER",
    "SET_USER_ID",                  "SHOW DATABASES",
    "SHOW VIEW",                    "SHOW_ROUTINE",
    "SHUTDOWN",                     "SUPER",
    "SYSTEM_VARIABLES_ADMIN",       "TABLE_ENCRYPTION_ADMIN",
    "TELEMETRY_LOG_ADMIN",          "TRIGGER",
    "UPDATE",                       "USAGE",
    "XA_RECOVER_ADMIN",
};

fn isPrivilegeName(name: []const u8) bool {
    for (privilege_names) |candidate| {
        if (std.ascii.eqlIgnoreCase(candidate, name)) {
            return true;
        }
    }
    return false;
}

/// True when the grant head is a role list: a TO or
/// FROM word arrives before any ON word at paren
/// depth zero.
fn grantHeadIsRoles(self: anytype) bool {
    // REVOKE ALL PRIVILEGES, GRANT OPTION FROM ...
    // is the one privilege form without ON.
    if (self.atWord("all")) return false;
    var depth: usize = 0;
    var i: usize = 0;
    while (i < 512) : (i += 1) {
        const t = self.peek(i);
        switch (t.kind) {
            .eof, .semicolon => return false,
            .lparen => depth += 1,
            .rparen => depth -|= 1,
            else => {},
        }
        if (depth != 0) continue;
        if (self.peekWordIs(i, "on")) return false;
        if (self.peekWordIs(i, "to")) return true;
        if (self.peekWordIs(i, "from")) return true;
    }
    return false;
}

fn parsePrivilege(self: anytype) Error!Utility.Privilege {
    var words: SmallVector([]const u8, 3) = .{};
    while (true) {
        const t = self.cur();
        if (t.kind != .word) break;
        if (self.atWord("on") or self.atWord("to") or
            self.atWord("from"))
        {
            break;
        }
        try words.append(self.arena, t.text);
        _ = self.advance();
        if (words.len >= 3) break;
        // Stop as soon as the joined words name a
        // privilege and the next word cannot extend
        // it into a longer privilege name.
        var joined_len: usize = 0;
        for (words.constItems()) |w| joined_len += w.len + 1;
        const joined = try self.arena.alloc(u8, joined_len);
        var pos: usize = 0;
        for (words.constItems(), 0..) |w, idx| {
            if (idx > 0) {
                joined[pos] = ' ';
                pos += 1;
            }
            @memcpy(joined[pos .. pos + w.len], w);
            pos += w.len;
        }
        const name = joined[0..pos];
        if (isPrivilegeName(name)) {
            const next = self.cur();
            if (next.kind == .word) {
                var extended = false;
                for (privilege_names) |candidate| {
                    if (candidate.len > name.len and
                        std.ascii.eqlIgnoreCase(
                            candidate[0..name.len],
                            name,
                        ) and candidate[name.len] == ' ')
                    {
                        extended = true;
                    }
                }
                if (!extended) break;
            } else break;
        }
    }
    if (words.len == 0) {
        return self.fail(.unexpected_token, "privilege");
    }
    var joined_len: usize = 0;
    for (words.constItems()) |w| joined_len += w.len + 1;
    const joined = try self.arena.alloc(u8, joined_len);
    var pos: usize = 0;
    for (words.constItems(), 0..) |w, idx| {
        if (idx > 0) {
            joined[pos] = ' ';
            pos += 1;
        }
        for (w) |c| {
            joined[pos] = std.ascii.toUpper(c);
            pos += 1;
        }
    }
    const name = joined[0..pos];
    // Unknown privilege words are a semantic error
    // on the oracle, not a syntax error, so any word
    // sequence is accepted here.
    var privilege: Utility.Privilege = .{ .name = name };
    if (self.eat(.lparen)) {
        while (true) {
            try privilege.columns.append(
                self.arena,
                try parseNameItem(self),
            );
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
    }
    return privilege;
}

fn parsePrivilegeList(
    self: anytype,
) Error!SmallVector(Utility.Privilege, 2) {
    var list: SmallVector(Utility.Privilege, 2) = .{};
    while (true) {
        try list.append(self.arena, try parsePrivilege(self));
        if (!self.eat(.comma)) break;
    }
    return list;
}

fn parseGrantObject(self: anytype) Error!Utility.GrantObject {
    if (self.eatWord("table")) {
        return .{ .table = try self.parseQualifiedNameLoose() };
    }
    if (self.eatWord("procedure")) {
        return .{
            .procedure = try self.parseQualifiedNameLoose(),
        };
    }
    if (self.eatWord("function")) {
        return .{
            .function = try self.parseQualifiedNameLoose(),
        };
    }
    if (self.eat(.star)) {
        if (self.eat(.dot)) {
            _ = try self.expect(.star, "'*'");
        }
        return .star;
    }
    const name = try self.parseNameLoose();
    if (self.eat(.dot)) {
        if (self.eat(.star)) return .{ .db_star = name };
        const second = try self.parseNameLoose();
        var qn: QualifiedName = .{
            .span = name.span.join(second.span),
            .parts = .{},
        };
        try qn.parts.append(self.arena, name);
        try qn.parts.append(self.arena, second);
        return .{ .name = qn };
    }
    var qn: QualifiedName = .{
        .span = name.span,
        .parts = .{},
    };
    try qn.parts.append(self.arena, name);
    return .{ .name = qn };
}

pub fn parseMysqlGrant(self: anytype) Error!Statement {
    const start = try expectWord(self, "grant");
    var grant: Utility.Grant = .{};
    if (grantHeadIsRoles(self)) {
        grant.roles = try parseAccountList(self);
        _ = try expectWord(self, "to");
        grant.accounts = try parseAccountList(self);
        if (self.eatWord("with")) {
            _ = try expectWord(self, "admin");
            _ = try expectWord(self, "option");
            grant.admin_option = true;
        }
        return try box(self, start.span, .{ .grant = grant });
    }
    const proxy = self.atWord("proxy") and
        self.peekWordIs(1, "on");
    grant.privileges = try parsePrivilegeList(self);
    _ = try expectWord(self, "on");
    if (proxy) {
        grant.object = .{
            .proxy = try parseMysqlAccount(self),
        };
    } else {
        grant.object = try parseGrantObject(self);
    }
    _ = try expectWord(self, "to");
    grant.accounts = try parseAccountList(self);
    if (self.eatWord("with")) {
        _ = try expectWord(self, "grant");
        _ = try expectWord(self, "option");
        grant.grant_option = true;
    }
    if (self.eatWord("as")) {
        grant.as_account = try parseMysqlAccount(self);
        if (self.eatWord("with")) {
            _ = try expectWord(self, "role");
            grant.with_role = try parseSetRole(self);
        }
    }
    return try box(self, start.span, .{ .grant = grant });
}

pub fn parseMysqlRevoke(self: anytype) Error!Statement {
    const start = try expectWord(self, "revoke");
    var revoke: Utility.Revoke = .{};
    if (grantHeadIsRoles(self)) {
        revoke.roles = try parseAccountList(self);
        _ = try expectWord(self, "from");
        revoke.accounts = try parseAccountList(self);
        return try box(self, start.span, .{ .revoke = revoke });
    }
    const proxy = self.atWord("proxy") and
        self.peekWordIs(1, "on");
    revoke.privileges = try parsePrivilegeList(self);
    if (!self.eatWord("on")) {
        _ = try expectWord(self, "from");
        revoke.accounts = try parseAccountList(self);
        return try box(self, start.span, .{ .revoke = revoke });
    }
    if (proxy) {
        revoke.object = .{
            .proxy = try parseMysqlAccount(self),
        };
    } else {
        revoke.object = try parseGrantObject(self);
    }
    _ = try expectWord(self, "from");
    revoke.accounts = try parseAccountList(self);
    return try box(self, start.span, .{ .revoke = revoke });
}

fn parseAuthFactor(
    self: anytype,
    allow_retain: bool,
) Error!Utility.AuthFactor {
    var factor: Utility.AuthFactor = .{};
    _ = try expectWord(self, "identified");
    if (self.eatWord("with")) {
        factor.plugin = try self.parseNameLoose();
        if (self.eatWord("by")) {
            factor.password = try parseMysqlString(self);
        } else if (self.eatWord("as")) {
            factor.hash = try parseMysqlString(self);
        }
    } else {
        _ = try expectWord(self, "by");
        if (self.eatWord("random")) {
            _ = try expectWord(self, "password");
            factor.random_password = true;
        } else {
            factor.password = try parseMysqlString(self);
        }
    }
    if (self.eatWord("replace")) {
        factor.replace = try parseMysqlString(self);
    }
    if (allow_retain and self.eatWord("retain")) {
        _ = try expectWord(self, "current");
        _ = try expectWord(self, "password");
        factor.retain_current = true;
    }
    return factor;
}

fn parseAccountSpec(
    self: anytype,
    allow_retain: bool,
) Error!Utility.AccountSpec {
    var spec: Utility.AccountSpec = .{
        .account = try parseMysqlAccount(self),
    };
    while (self.atWord("identified")) {
        try spec.auth.append(
            self.arena,
            try parseAuthFactor(self, allow_retain),
        );
        if (!self.eatWord("and")) break;
        if (!self.atWord("identified")) {
            return self.fail(
                .unexpected_token,
                "IDENTIFIED after AND",
            );
        }
    }
    return spec;
}

fn parseAccountSpecList(
    self: anytype,
    allow_retain: bool,
) Error!SmallVector(Utility.AccountSpec, 2) {
    var list: SmallVector(Utility.AccountSpec, 2) = .{};
    while (true) {
        try list.append(
            self.arena,
            try parseAccountSpec(self, allow_retain),
        );
        if (!self.eat(.comma)) break;
    }
    return list;
}

fn parseAccountOptions(
    self: anytype,
) Error!Utility.AccountOptions {
    var options: Utility.AccountOptions = .{};
    while (true) {
        if (self.eatWord("require")) {
            if (self.eatWord("none")) {
                options.require = .none;
            } else if (self.eatWord("ssl")) {
                options.require = .ssl;
            } else if (self.eatWord("x509")) {
                options.require = .x509;
            } else {
                var list: SmallVector(
                    Utility.AccountOptions.RequireOption,
                    2,
                ) = .{};
                while (true) {
                    const kind: @FieldType(
                        Utility.AccountOptions.RequireOption,
                        "kind",
                    ) = if (self.eatWord("subject"))
                        .subject
                    else if (self.eatWord("issuer"))
                        .issuer
                    else if (self.eatWord("cipher"))
                        .cipher
                    else
                        return self.fail(
                            .unexpected_token,
                            "REQUIRE option",
                        );
                    try list.append(self.arena, .{
                        .kind = kind,
                        .value = try parseMysqlString(self),
                    });
                    if (!self.eatWord("and")) break;
                }
                options.require = .{ .options = list };
            }
        } else if (self.eatWord("with")) {
            while (true) {
                const names = [_][]const u8{
                    "max_queries_per_hour",
                    "max_updates_per_hour",
                    "max_connections_per_hour",
                    "max_user_connections",
                };
                var matched: ?[]const u8 = null;
                for (names) |name| {
                    if (self.eatWord(name)) matched = name;
                }
                const name = matched orelse return self.fail(
                    .unexpected_token,
                    "resource limit",
                );
                try options.resource_limits.append(
                    self.arena,
                    .{
                        .name = name,
                        .value = try self.parseExpr(),
                    },
                );
                var more = false;
                for (names) |candidate| {
                    if (self.atWord(candidate)) more = true;
                }
                if (!more) break;
            }
        } else if (self.atWord("password") and
            self.peekWordIs(1, "expire"))
        {
            _ = self.advance();
            _ = self.advance();
            if (self.eatKw(.default)) {
                options.password_expire = .default;
            } else if (self.eatWord("never")) {
                options.password_expire = .never;
            } else if (self.eatWord("interval")) {
                const days = try self.parseExpr();
                _ = try expectWord(self, "day");
                options.password_expire = .{
                    .interval_days = days,
                };
            } else {
                options.password_expire = .plain;
            }
        } else if (self.atWord("password") and
            self.peekWordIs(1, "history"))
        {
            _ = self.advance();
            _ = self.advance();
            options.password_history = try self.parseExpr();
        } else if (self.atWord("password") and
            self.peekWordIs(1, "reuse"))
        {
            _ = self.advance();
            _ = self.advance();
            _ = try expectWord(self, "interval");
            options.password_reuse_interval =
                try self.parseExpr();
            _ = self.eatWord("day");
        } else if (self.atWord("password") and
            self.peekWordIs(1, "require"))
        {
            _ = self.advance();
            _ = self.advance();
            _ = try expectWord(self, "current");
            if (self.eatKw(.default)) {
                options.password_require_current = .default;
            } else if (self.eatWord("optional")) {
                options.password_require_current = .optional;
            } else {
                options.password_require_current = .plain;
            }
        } else if (self.eatWord("failed_login_attempts")) {
            options.failed_login_attempts =
                try self.parseExpr();
        } else if (self.eatWord("password_lock_time")) {
            if (self.eatWord("unbounded")) {
                options.password_lock_time = .unbounded;
            } else {
                options.password_lock_time = .{
                    .days = try self.parseExpr(),
                };
            }
        } else if (self.eatWord("account")) {
            if (self.eatWord("lock")) {
                options.account_lock = true;
            } else {
                _ = try expectWord(self, "unlock");
                options.account_lock = false;
            }
        } else if (self.eatWord("comment")) {
            if (options.attribute != null) {
                return self.fail(
                    .unexpected_token,
                    "end of account options",
                );
            }
            options.comment = try parseMysqlString(self);
        } else if (self.eatWord("attribute")) {
            if (options.comment != null) {
                return self.fail(
                    .unexpected_token,
                    "end of account options",
                );
            }
            options.attribute = try parseMysqlString(self);
        } else if (self.atKw(.default) and
            self.peekWordIs(1, "role"))
        {
            _ = self.advance();
            _ = self.advance();
            options.default_role = try parseSetRole(self);
            break;
        } else break;
    }
    return options;
}

pub fn parseMysqlCreateUser(
    self: anytype,
    start: Token,
) Error!Statement {
    _ = try expectWord(self, "user");
    var create: Utility.CreateUser = .{};
    if (self.eatWord("if")) {
        _ = try expectWord(self, "not");
        _ = try expectWord(self, "exists");
        create.if_not_exists = true;
    }
    create.accounts = try parseAccountSpecList(self, false);
    create.options = try parseAccountOptions(self);
    return try box(self, start.span, .{ .create_user = create });
}

pub fn parseMysqlCreateRole(
    self: anytype,
    start: Token,
) Error!Statement {
    _ = try expectWord(self, "role");
    var create: Utility.CreateRole = .{};
    if (self.eatWord("if")) {
        _ = try expectWord(self, "not");
        _ = try expectWord(self, "exists");
        create.if_not_exists = true;
    }
    create.accounts = try parseAccountList(self);
    return try box(self, start.span, .{ .create_role = create });
}

pub fn parseMysqlDropUser(
    self: anytype,
    start: Token,
) Error!Statement {
    _ = try expectWord(self, "user");
    var drop: Utility.DropAccount = .{};
    if (self.eatWord("if")) {
        _ = try expectWord(self, "exists");
        drop.if_exists = true;
    }
    drop.accounts = try parseAccountList(self);
    return try box(self, start.span, .{ .drop_user = drop });
}

pub fn parseMysqlDropRole(
    self: anytype,
    start: Token,
) Error!Statement {
    _ = try expectWord(self, "role");
    var drop: Utility.DropAccount = .{};
    if (self.eatWord("if")) {
        _ = try expectWord(self, "exists");
        drop.if_exists = true;
    }
    drop.accounts = try parseAccountList(self);
    return try box(self, start.span, .{ .drop_role = drop });
}

pub fn parseMysqlAlterUser(self: anytype) Error!Statement {
    const start = try expectWord(self, "alter");
    _ = try expectWord(self, "user");
    var alter: Utility.AlterUser = .{};
    if (self.eatWord("if")) {
        _ = try expectWord(self, "exists");
        alter.if_exists = true;
    }
    if ((self.atWord("user") or
        self.atWord("current_user")) and
        self.peek(1).kind == .lparen)
    {
        _ = self.advance();
        _ = self.advance();
        _ = try self.expect(.rparen, "')'");
        alter.current = true;
        var spec: Utility.AccountSpec = .{
            .account = .{ .span = start.span },
        };
        while (self.atWord("identified")) {
            try spec.auth.append(
                self.arena,
                try parseAuthFactor(self, true),
            );
            if (!self.eatWord("and")) break;
        }
        try alter.accounts.append(self.arena, spec);
    } else {
        alter.accounts = try parseAccountSpecList(self, true);
    }
    if (self.eatWord("discard")) {
        _ = try expectWord(self, "old");
        _ = try expectWord(self, "password");
        alter.discard_old_password = true;
        return try box(self, start.span, .{ .alter_user = alter });
    }
    alter.options = try parseAccountOptions(self);
    return try box(self, start.span, .{ .alter_user = alter });
}

pub fn parseMysqlRenameUser(self: anytype) Error!Statement {
    const start = try expectWord(self, "rename");
    _ = try expectWord(self, "user");
    var rename: Utility.RenameUser = .{};
    while (true) {
        const from = try parseMysqlAccount(self);
        _ = try expectWord(self, "to");
        const to = try parseMysqlAccount(self);
        try rename.pairs.append(self.arena, .{
            .from = from,
            .to = to,
        });
        if (!self.eat(.comma)) break;
    }
    return try box(self, start.span, .{ .rename_user = rename });
}

pub const MysqlViewHeader = struct {
    algorithm: ?Name = null,
    definer: ?ast.MysqlAccount = null,
    sql_security: ?ast.MysqlSqlSecurity = null,
};

/// Parse [ALGORITHM = name] [DEFINER = account]
/// [SQL SECURITY DEFINER|INVOKER] before VIEW.
pub fn parseMysqlViewHeader(
    self: anytype,
) Error!MysqlViewHeader {
    var header: MysqlViewHeader = .{};
    if (self.eatWord("algorithm")) {
        _ = self.eat(.eq);
        header.algorithm = try self.parseNameLoose();
    }
    if (self.eatWord("definer")) {
        _ = self.eat(.eq);
        header.definer = try parseMysqlAccount(self);
    }
    if (self.eatWord("sql")) {
        _ = try expectWord(self, "security");
        if (self.eatWord("definer")) {
            header.sql_security = .definer;
        } else {
            _ = try expectWord(self, "invoker");
            header.sql_security = .invoker;
        }
    }
    return header;
}

pub fn parseMysqlCheckOption(
    self: anytype,
) Error!?ast.MysqlCheckOption {
    if (!self.atWord("with")) return null;
    const is_check = self.peekWordIs(1, "check") or
        ((self.peekWordIs(1, "local") or
            self.peekWordIs(1, "cascaded")) and
            self.peekWordIs(2, "check"));
    if (!is_check) return null;
    _ = self.advance();
    const kind: ast.MysqlCheckOption =
        if (self.eatWord("local"))
            .local
        else if (self.eatWord("cascaded"))
            .cascaded
        else
            .plain;
    _ = try expectWord(self, "check");
    _ = try expectWord(self, "option");
    return kind;
}

pub fn parseMysqlCreateView(
    self: anytype,
    start: Token,
    or_replace: bool,
) Error!Statement {
    const header = try parseMysqlViewHeader(self);
    _ = try self.expectKw(.view, "VIEW");
    var cv: ast.CreateView = .{
        .span = start.span,
        .temp = false,
        .or_replace = or_replace,
        .if_not_exists = false,
        .name = try self.parseQualifiedNameLoose(),
        .query = undefined,
        .algorithm = header.algorithm,
        .definer = header.definer,
        .sql_security = header.sql_security,
    };
    if (self.eat(.lparen)) {
        cv.columns = try self.parseNameListOrString(4);
        _ = try self.expect(.rparen, "')'");
    }
    _ = try self.expectKw(.as, "AS");
    cv.query = try self.parseQuery();
    cv.check_option = try parseMysqlCheckOption(self);
    return .{ .span = start.span, .kind = .{ .create_view = cv } };
}

pub fn parseMysqlAlterView(self: anytype) Error!Statement {
    const start = try expectWord(self, "alter");
    const header = try parseMysqlViewHeader(self);
    _ = try self.expectKw(.view, "VIEW");
    var view: Utility.AlterView = .{
        .algorithm = header.algorithm,
        .definer = header.definer,
        .sql_security = header.sql_security,
        .name = try self.parseQualifiedNameLoose(),
        .query = undefined,
    };
    if (self.eat(.lparen)) {
        view.columns = try self.parseNameListOrString(4);
        _ = try self.expect(.rparen, "')'");
    }
    _ = try self.expectKw(.as, "AS");
    view.query = try self.parseQuery();
    view.check_option = try parseMysqlCheckOption(self);
    return try box(self, start.span, .{ .alter_view = view });
}
