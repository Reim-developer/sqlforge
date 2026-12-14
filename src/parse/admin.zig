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

/// True when the token at `off` is the `=` or TO of
/// a generic SET parameter assignment. A clause
/// starter word followed by one is a parameter name
/// (SET LOCAL role = x), not the clause, as in
/// PostgreSQL.
fn atSetAssign(self: anytype, off: usize) bool {
    return self.peek(off).kind == .eq or self.peekKw(off) == .to;
}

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
    if (self.atWord("session") and self.peekWordIs(1, "authorization") and
        !atSetAssign(self, 2))
    {
        _ = self.advance();
        _ = self.advance();
        if (self.eatKw(.default)) {
            stmt.kind = .{ .session_authorization = null };
        } else {
            stmt.kind = .{ .session_authorization = try parseRoleNameOrString(self) };
        }
        return boxSet(self, start.span, stmt);
    }
    var scope_written = false;
    if (self.atWord("session") and !atSetAssign(self, 1)) {
        _ = self.advance();
        stmt.scope = .session;
        scope_written = true;
    } else if (self.atKw(.local) and !atSetAssign(self, 1)) {
        _ = self.advance();
        stmt.scope = .local;
        scope_written = true;
    }
    if (self.atWord("session") and self.peekWordIs(1, "characteristics")) {
        _ = self.advance();
        _ = self.advance();
        _ = try self.expectKw(.as, "AS");
        _ = try self.expectKw(.transaction, "TRANSACTION");
        stmt.kind = .{ .session_characteristics = try self.parseTransactionModes() };
        return boxSet(self, start.span, stmt);
    }
    if (self.atWord("role") and !atSetAssign(self, 1)) {
        _ = self.advance();
        if (self.eatWord("none")) {
            stmt.kind = .{ .role = null };
        } else {
            stmt.kind = .{ .role = try parseRoleNameOrString(self) };
        }
        return boxSet(self, start.span, stmt);
    }
    if (self.atWord("session") and self.peekWordIs(1, "authorization") and
        !atSetAssign(self, 2))
    {
        _ = self.advance();
        _ = self.advance();
        if (self.eatKw(.default)) {
            stmt.kind = .{ .session_authorization = null };
        } else {
            stmt.kind = .{ .session_authorization = try parseRoleNameOrString(self) };
        }
        return boxSet(self, start.span, stmt);
    }
    if (self.atWord("constraints") and !atSetAssign(self, 1)) {
        // SET CONSTRAINTS takes no SESSION or LOCAL
        // scope in PostgreSQL.
        if (scope_written) {
            return self.fail(.unexpected_token, "CONSTRAINTS without scope");
        }
        _ = self.advance();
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
    // The legacy spellings take a string literal
    // directly; SET schema TO ... is the ordinary
    // parameter form and rejects in the checker
    // as an unrecognized parameter, as in
    // PostgreSQL.
    if (self.atWord("schema") and self.peek(1).kind == .string) {
        _ = self.advance();
        stmt.kind = .{ .schema = try self.decodeAnyString(self.advance()) };
        return boxSet(self, start.span, stmt);
    }
    if (self.atWord("schema") and
        !(self.peekKw(1) == .to or self.peek(1).kind == .eq))
    {
        return self.fail(.unexpected_token, "SCHEMA string literal");
    }
    if (self.atWord("names") and
        (self.peek(1).kind == .string or self.peekKw(1) == .default))
    {
        _ = self.advance();
        if (self.eatKw(.default)) {
            stmt.kind = .{ .names = null };
        } else {
            stmt.kind = .{ .names = try self.decodeAnyString(self.advance()) };
        }
        return boxSet(self, start.span, stmt);
    }
    if (self.atWord("names") and
        !(self.peekKw(1) == .to or self.peek(1).kind == .eq))
    {
        return self.fail(.unexpected_token, "NAMES string literal or DEFAULT");
    }
    stmt.kind = .{ .parameter = try self.parseSetClauseRest(start.span) };
    return boxSet(self, start.span, stmt);
}

/// A role name in SET ROLE and SET SESSION
/// AUTHORIZATION: a non-reserved name or a string
/// literal, which PostgreSQL also admits. The
/// string form keeps its span, so the checker
/// treats it as an exact (quoted) name.
fn parseRoleNameOrString(self: anytype) Error!Name {
    if (self.atStringLiteral()) {
        const tok = self.advance();
        return self.internName(tok.span, try self.decodeAnyString(tok));
    }
    return self.parseNonReservedName();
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
        // Only the interval literal form is admitted
        // here; a bare INTERVAL word or a general
        // expression is a syntax error in
        // PostgreSQL.
        if (expr.kind != .typed_literal or
            expr.kind.typed_literal.type_name.names.len == 0 or
            !std.ascii.eqlIgnoreCase(
                self.interner.str(expr.kind.typed_literal.type_name.names.constItems()[0].id),
                "interval",
            ))
        {
            return self.fail(.unexpected_token, "interval literal");
        }
        if (self.eatWord("hour")) {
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
        // ONLY name and ONLY (name) exclude the
        // inheritance star; name * includes it.
        const paren = only and self.eat(.lparen);
        const name = try self.parseQualifiedNameOrString();
        if (paren) _ = try self.expect(.rparen, "')'");
        const star = !only and self.eat(.star);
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
    // PREPARE TRANSACTION 'identifier' is the
    // two-phase-commit form; PREPARE transaction
    // AS ... prepares a statement named
    // transaction.
    if (self.atKw(.transaction) and self.peek(1).kind == .string) {
        _ = self.advance();
        const id = try self.parsePreparedTransactionId();
        return self.boxUtility(start.span, .{ .prepare_transaction = id });
    }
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

/// Parse GRANT (PostgreSQL). The GRANT keyword
/// is current on entry.
pub fn parseGrant(self: anytype) Error!Statement {
    const start = try self.expectKw(.grant, "GRANT");
    return parseGrantRest(self, start.span, false);
}

/// Parse REVOKE (PostgreSQL). The REVOKE
/// keyword is current on entry.
pub fn parseRevoke(self: anytype) Error!Statement {
    const start = try self.expectKw(.revoke, "REVOKE");
    return parseGrantRest(self, start.span, true);
}

fn parseGrantRest(self: anytype, span: Span, revoke: bool) Error!Statement {
    var stmt: ast.Grant = .{
        .span = span,
        .revoke = revoke,
        .kind = undefined,
        .grantees = .{},
    };
    if (revoke) {
        const option_kind: ?ast.Grant.OptionKind =
            if (self.eatKw(.grant))
                .grant
            else if (self.eatWord("admin"))
                .admin
            else if (self.eatWord("inherit"))
                .inherit
            else if (self.eatWord("set"))
                .set
            else
                null;
        if (option_kind) |kind| {
            if (!self.eatWord("option")) return self.fail(.unexpected_token, "OPTION");
            if (!self.eatWord("for")) return self.fail(.unexpected_token, "FOR");
            stmt.option_for = kind;
        }
    }
    // A privilege list followed by ON is a
    // privilege grant; anything else is a role
    // membership grant.
    const saved = self.saveState();
    if (parsePrivilegeList(self, &stmt)) |_| {
        if (self.eatKw(.on)) {
            stmt.kind.privileges.target = try parseGrantTarget(self);
        } else {
            self.restoreState(saved);
            stmt.kind = .{
                .roles = try self.parseCommaList(
                    Name,
                    2,
                    @TypeOf(self.*).parseNonReservedName,
                ),
            };
        }
    } else |_| {
        self.restoreState(saved);
        stmt.kind = .{
            .roles = try self.parseCommaList(
                Name,
                2,
                @TypeOf(self.*).parseNonReservedName,
            ),
        };
    }
    // GRANT OPTION FOR belongs to privileges;
    // ADMIN, INHERIT, and SET OPTION FOR belong
    // to role membership. PostgreSQL rejects the
    // crossed forms as syntax errors.
    if (stmt.option_for) |kind| {
        const crossed = switch (stmt.kind) {
            .privileges => kind != .grant,
            .roles => kind == .grant,
        };
        if (crossed) return self.fail(.unexpected_token, "option kind");
    }
    if (revoke) {
        _ = try self.expectKw(.from, "FROM");
    } else {
        _ = try self.expectKw(.to, "TO");
    }
    stmt.grantees = try parseGranteeList(self);
    if (!revoke and self.eatKw(.with)) {
        switch (stmt.kind) {
            .privileges => {
                if (!self.eatKw(.grant))
                    return self.fail(.unexpected_token, "GRANT OPTION");
                if (!self.eatWord("option")) return self.fail(.unexpected_token, "OPTION");
                stmt.with_option = true;
            },
            .roles => {
                // WITH ADMIN OPTION, INHERIT TRUE,
                // SET FALSE, ...: a comma list where
                // each item is complete.
                while (true) {
                    var option: ast.Grant.RoleOption = .{
                        .kind = if (self.eatWord("admin"))
                            .admin
                        else if (self.eatWord("inherit"))
                            .inherit
                        else if (self.eatWord("set"))
                            .set
                        else
                            return self.fail(.unexpected_token, "ADMIN, INHERIT, or SET option"),
                    };
                    if (self.eatWord("option")) {
                        option.value = null;
                    } else if (self.eatWord("true")) {
                        option.value = true;
                    } else if (self.eatWord("false")) {
                        option.value = false;
                    } else {
                        return self.fail(.unexpected_token, "OPTION, TRUE, or FALSE");
                    }
                    try stmt.role_options.append(self.arena, option);
                    if (!self.eat(.comma)) break;
                }
            },
        }
    }
    if (self.eatWord("granted")) {
        _ = try self.expectKw(.by, "BY");
        stmt.granted_by = try parseGrantee(self);
    }
    if (revoke) self.parseOptBehavior(&stmt.behavior);
    return .{
        .span = span,
        .kind = .{ .grant = try self.create(ast.Grant, stmt) },
    };
}

/// Parse ALL [PRIVILEGES] [(columns)] or a
/// privilege list into the statement kind. The
/// target is filled by the caller.
fn parsePrivilegeList(self: anytype, stmt: *ast.Grant) Error!void {
    var privileges: ast.Grant.Privileges = .{ .target = undefined };
    if (self.eatKw(.all)) {
        privileges.privileges_word = self.eatWord("privileges");
        var columns: SmallVector(Name, 2) = .{};
        if (self.eat(.lparen)) {
            columns = try self.parseCommaList(
                Name,
                2,
                @TypeOf(self.*).parseColId,
            );
            _ = try self.expect(.rparen, "')'");
        }
        privileges.all = columns;
        stmt.kind = .{ .privileges = privileges };
        return;
    }
    while (true) {
        // ALTER SYSTEM is a two-word privilege
        // (on parameters).
        var name: Name = undefined;
        if (self.atKw(.alter) and self.peekWordIs(1, "system")) {
            const tok = self.advance();
            _ = self.advance();
            name = .{
                .span = tok.span,
                .id = try self.interner.intern("alter system"),
            };
        } else {
            name = try self.parseNameLoose();
        }
        var privilege: ast.Grant.Privilege = .{ .name = name };
        if (self.eat(.lparen)) {
            privilege.columns = try self.parseCommaList(
                Name,
                2,
                @TypeOf(self.*).parseColId,
            );
            _ = try self.expect(.rparen, "')'");
        }
        try privileges.list.append(self.arena, privilege);
        if (!self.eat(.comma)) break;
    }
    stmt.kind = .{ .privileges = privileges };
}

/// Parse the object list after ON in a
/// privilege grant.
fn parseGrantTarget(self: anytype) Error!ast.Grant.Target {
    if (self.eatKw(.all)) {
        if (self.eatWord("tables")) {
            if (!self.eatWord("in")) return self.fail(.unexpected_token, "IN");
            if (!self.eatWord("schema")) return self.fail(.unexpected_token, "SCHEMA");
            return .{ .all_tables_in_schema = try parseNameList(self) };
        }
        if (self.eatWord("sequences")) {
            if (!self.eatWord("in")) return self.fail(.unexpected_token, "IN");
            if (!self.eatWord("schema")) return self.fail(.unexpected_token, "SCHEMA");
            return .{ .all_sequences_in_schema = try parseNameList(self) };
        }
        if (self.eatWord("functions")) {
            if (!self.eatWord("in")) return self.fail(.unexpected_token, "IN");
            if (!self.eatWord("schema")) return self.fail(.unexpected_token, "SCHEMA");
            return .{ .all_functions_in_schema = try parseNameList(self) };
        }
        if (self.eatWord("procedures")) {
            if (!self.eatWord("in")) return self.fail(.unexpected_token, "IN");
            if (!self.eatWord("schema")) return self.fail(.unexpected_token, "SCHEMA");
            return .{ .all_procedures_in_schema = try parseNameList(self) };
        }
        if (self.eatWord("routines")) {
            if (!self.eatWord("in")) return self.fail(.unexpected_token, "IN");
            if (!self.eatWord("schema")) return self.fail(.unexpected_token, "SCHEMA");
            return .{ .all_routines_in_schema = try parseNameList(self) };
        }
        return self.fail(.unexpected_token, "TABLES, SEQUENCES, FUNCTIONS, PROCEDURES, or ROUTINES");
    }
    if (self.eatKw(.table)) {
        return .{ .table = try parseQualifiedNameList(self) };
    }
    if (self.eatWord("sequence")) {
        return .{ .sequence = try parseQualifiedNameList(self) };
    }
    if (self.eatWord("database")) {
        return .{ .database = try parseNameList(self) };
    }
    if (self.eatWord("domain")) {
        return .{ .domain = try parseQualifiedNameList(self) };
    }
    if (self.eatWord("foreign")) {
        if (self.eatWord("data")) {
            if (!self.eatWord("wrapper")) return self.fail(.unexpected_token, "WRAPPER");
            return .{ .foreign_data_wrapper = try parseNameList(self) };
        }
        if (!self.eatWord("server")) {
            return self.fail(.unexpected_token, "DATA WRAPPER or SERVER");
        }
        return .{ .foreign_server = try parseNameList(self) };
    }
    if (self.eatWord("function")) {
        return .{ .function = try parseFunctionSignatureList(self) };
    }
    if (self.eatWord("procedure")) {
        return .{ .procedure = try parseFunctionSignatureList(self) };
    }
    if (self.eatWord("routine")) {
        return .{ .routine = try parseFunctionSignatureList(self) };
    }
    if (self.eatWord("language")) {
        return .{ .language = try parseNameList(self) };
    }
    if (self.eatWord("large")) {
        if (!self.eatWord("object")) {
            return self.fail(.unexpected_token, "OBJECT");
        }
        var oids: SmallVector([]const u8, 2) = .{};
        while (true) {
            if (!self.at(.number)) {
                return self.fail(.unexpected_token, "large object OID");
            }
            try oids.append(self.arena, self.advance().text);
            if (!self.eat(.comma)) break;
        }
        return .{ .large_object = oids };
    }
    if (self.eatWord("parameter")) {
        return .{ .parameter = try parseQualifiedNameList(self) };
    }
    if (self.eatWord("schema")) {
        return .{ .schema = try parseNameList(self) };
    }
    if (self.eatWord("tablespace")) {
        return .{ .tablespace = try parseNameList(self) };
    }
    if (self.eatWord("type")) {
        return .{ .type = try parseQualifiedNameList(self) };
    }
    return .{ .table = try parseQualifiedNameList(self) };
}

fn parseNameList(self: anytype) Error!SmallVector(Name, 2) {
    return self.parseCommaList(Name, 2, @TypeOf(self.*).parseNonReservedName);
}

fn parseQualifiedNameList(self: anytype) Error!SmallVector(QualifiedName, 2) {
    return self.parseCommaList(
        QualifiedName,
        2,
        @TypeOf(self.*).parsePgQualifiedName,
    );
}

fn parseFunctionSignatureList(
    self: anytype,
) Error!SmallVector(ast.Grant.FunctionSignature, 2) {
    var list: SmallVector(ast.Grant.FunctionSignature, 2) = .{};
    while (true) {
        var sig: ast.Grant.FunctionSignature = .{
            .name = try self.parsePgQualifiedName(),
        };
        if (self.eat(.lparen)) {
            var args: SmallVector(ast.TypeName, 2) = .{};
            if (!self.at(.rparen)) {
                args = try self.parseCommaList(
                    ast.TypeName,
                    2,
                    @TypeOf(self.*).parsePgTypeName,
                );
            }
            _ = try self.expect(.rparen, "')'");
            sig.args = args;
        }
        try list.append(self.arena, sig);
        if (!self.eat(.comma)) break;
    }
    return list;
}

fn parseGranteeList(self: anytype) Error!SmallVector(ast.Grant.Grantee, 2) {
    var list: SmallVector(ast.Grant.Grantee, 2) = .{};
    while (true) {
        try list.append(self.arena, try parseGrantee(self));
        if (!self.eat(.comma)) break;
    }
    return list;
}

/// Parse one grantee: [GROUP] role, PUBLIC, or
/// a current-role form.
pub fn parseGrantee(self: anytype) Error!ast.Grant.Grantee {
    const span = self.cur().span;
    const group = self.eatWord("group");
    if (!group) {
        if (self.eatWord("public")) {
            return .{ .span = span, .kind = .public };
        }
        if (self.eatKw(.current_role)) {
            return .{ .span = span, .kind = .current_role };
        }
        if (self.eatKw(.current_user)) {
            return .{ .span = span, .kind = .current_user };
        }
        if (self.eatKw(.session_user)) {
            return .{ .span = span, .kind = .session_user };
        }
    }
    return .{
        .span = span,
        .group = group,
        .kind = .{ .role = try self.parseNonReservedName() },
    };
}

/// Parse COMMENT ON (PostgreSQL). The COMMENT
/// keyword is current on entry.
pub fn parseComment(self: anytype) Error!Statement {
    const start = try self.expectKw(.comment, "COMMENT");
    _ = try self.expectKw(.on, "ON");
    const target = try parseCommentTarget(self);
    _ = try self.expectKw(.is, "IS");
    var text: ?[]const u8 = null;
    if (!self.eatKw(.null)) {
        if (!self.atStringLiteral()) {
            return self.fail(.expected_expression, "string literal or NULL");
        }
        text = try self.decodeAnyString(self.advance());
    }
    const stmt = try self.create(ast.Comment, .{
        .span = start.span,
        .target = target,
        .text = text,
    });
    return .{ .span = start.span, .kind = .{ .comment = stmt } };
}

fn parseNamedOnTable(self: anytype) Error!ast.Comment.NamedOnTable {
    const name = try self.parseColId();
    _ = try self.expectKw(.on, "ON");
    return .{
        .name = name,
        .table = try self.parsePgQualifiedName(),
    };
}

fn parseOperatorClassName(self: anytype) Error!ast.Comment.OperatorClassName {
    const name = try self.parsePgQualifiedName();
    _ = try self.expectKw(.using, "USING");
    return .{
        .name = name,
        .method = try self.parseColId(),
    };
}

/// Parse the object kind and name of COMMENT ON.
pub fn parseCommentTarget(self: anytype) Error!ast.Comment.Target {
    if (self.eatWord("access")) {
        if (!self.eatWord("method")) {
            return self.fail(.unexpected_token, "METHOD");
        }
        return .{ .access_method = try self.parseColId() };
    }
    if (self.eatWord("aggregate")) {
        return .{ .aggregate = try self.parseAggregateSignature() };
    }
    if (self.eatWord("cast")) {
        _ = try self.expect(.lparen, "'('");
        const source = try self.parsePgTypeName();
        _ = try self.expectKw(.as, "AS");
        const target = try self.parsePgTypeName();
        _ = try self.expect(.rparen, "')'");
        return .{ .cast = .{ .source = source, .target = target } };
    }
    if (self.eatWord("collation")) {
        return .{ .collation = try self.parsePgQualifiedName() };
    }
    if (self.eatWord("column")) {
        return .{ .column = try self.parsePgQualifiedName() };
    }
    if (self.eatKw(.constraint)) {
        const name = try self.parseColId();
        _ = try self.expectKw(.on, "ON");
        if (self.eatWord("domain")) {
            return .{ .constraint_on_domain = .{
                .name = name,
                .domain = try self.parsePgQualifiedName(),
            } };
        }
        return .{ .constraint_on_table = .{
            .name = name,
            .table = try self.parsePgQualifiedName(),
        } };
    }
    if (self.eatWord("conversion")) {
        return .{ .conversion = try self.parsePgQualifiedName() };
    }
    if (self.eatWord("database")) {
        return .{ .database = try self.parseColId() };
    }
    if (self.eatWord("domain")) {
        return .{ .domain = try self.parsePgQualifiedName() };
    }
    if (self.eatWord("event")) {
        _ = try self.expectKw(.trigger, "TRIGGER");
        return .{ .event_trigger = try self.parseColId() };
    }
    if (self.eatWord("extension")) {
        return .{ .extension = try self.parseColId() };
    }
    if (self.eatWord("foreign")) {
        if (self.eatWord("data")) {
            if (!self.eatWord("wrapper")) {
                return self.fail(.unexpected_token, "WRAPPER");
            }
            return .{ .foreign_data_wrapper = try self.parseColId() };
        }
        _ = try self.expectKw(.table, "TABLE");
        return .{ .foreign_table = try self.parsePgQualifiedName() };
    }
    if (self.eatKw(.function)) {
        return .{ .function = try self.parseFunctionSignature() };
    }
    if (self.eatKw(.index)) {
        return .{ .index = try self.parsePgQualifiedName() };
    }
    if (self.eatWord("language")) {
        return .{ .language = try self.parseColId() };
    }
    if (self.eatWord("large")) {
        if (!self.eatWord("object")) {
            return self.fail(.unexpected_token, "OBJECT");
        }
        if (!self.at(.number)) {
            return self.fail(.unexpected_token, "large object OID");
        }
        return .{ .large_object = self.advance().text };
    }
    if (self.eatWord("materialized")) {
        _ = try self.expectKw(.view, "VIEW");
        return .{ .materialized_view = try self.parsePgQualifiedName() };
    }
    if (self.eatWord("operator")) {
        if (self.eatWord("class")) {
            return .{ .operator_class = try parseOperatorClassName(self) };
        }
        if (self.eatWord("family")) {
            return .{ .operator_family = try parseOperatorClassName(self) };
        }
        return .{ .operator = try self.parseOperatorSignature() };
    }
    if (self.eatWord("policy")) {
        return .{ .policy_on_table = try parseNamedOnTable(self) };
    }
    if (self.eatKw(.procedure)) {
        return .{ .procedure = try self.parseFunctionSignature() };
    }
    if (self.eatWord("procedural")) {
        if (!self.eatWord("language")) {
            return self.fail(.unexpected_token, "LANGUAGE");
        }
        return .{ .language = try self.parseColId() };
    }
    if (self.eatWord("publication")) {
        return .{ .publication = try self.parseColId() };
    }
    if (self.eatWord("role")) {
        return .{ .role = try self.parseColId() };
    }
    if (self.eatWord("routine")) {
        return .{ .routine = try self.parseFunctionSignature() };
    }
    if (self.eatWord("rule")) {
        return .{ .rule_on_table = try parseNamedOnTable(self) };
    }
    if (self.eatWord("schema")) {
        return .{ .schema = try self.parseColId() };
    }
    if (self.eatWord("sequence")) {
        return .{ .sequence = try self.parsePgQualifiedName() };
    }
    if (self.eatWord("server")) {
        return .{ .server = try self.parseColId() };
    }
    if (self.eatWord("statistics")) {
        return .{ .statistics = try self.parsePgQualifiedName() };
    }
    if (self.eatWord("subscription")) {
        return .{ .subscription = try self.parseColId() };
    }
    if (self.eatKw(.table)) {
        return .{ .table = try self.parsePgQualifiedName() };
    }
    if (self.eatWord("tablespace")) {
        return .{ .tablespace = try self.parseColId() };
    }
    if (self.eatWord("text")) {
        if (!self.eatWord("search")) {
            return self.fail(.unexpected_token, "SEARCH");
        }
        if (self.eatWord("configuration")) {
            return .{ .text_search_configuration = try self.parsePgQualifiedName() };
        }
        if (self.eatWord("dictionary")) {
            return .{ .text_search_dictionary = try self.parsePgQualifiedName() };
        }
        if (self.eatWord("parser")) {
            return .{ .text_search_parser = try self.parsePgQualifiedName() };
        }
        if (self.eatWord("template")) {
            return .{ .text_search_template = try self.parsePgQualifiedName() };
        }
        return self.fail(.unexpected_token, "CONFIGURATION, DICTIONARY, PARSER, or TEMPLATE");
    }
    if (self.eatWord("transform")) {
        if (!self.eatWord("for")) return self.fail(.unexpected_token, "FOR");
        const type_name = try self.parsePgTypeName();
        if (!self.eatWord("language")) {
            return self.fail(.unexpected_token, "LANGUAGE");
        }
        return .{ .transform = .{
            .type_name = type_name,
            .language = try self.parseColId(),
        } };
    }
    if (self.eatKw(.trigger)) {
        return .{ .trigger_on_table = try parseNamedOnTable(self) };
    }
    if (self.eatWord("type")) {
        return .{ .type = try self.parsePgQualifiedName() };
    }
    if (self.eatKw(.view)) {
        return .{ .view = try self.parsePgQualifiedName() };
    }
    return self.fail(.unexpected_token, "object kind");
}
