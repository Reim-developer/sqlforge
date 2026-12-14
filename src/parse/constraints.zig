//! Column and table constraint parsing: indexed
//! columns, foreign keys, column definitions, and
//! table constraints.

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

/// True when an operator-class name starts here: a
/// loose name that is not a sort-order keyword.
pub fn atOpclassStart(self: anytype) bool {
    if (!self.atLooseNameStart()) return false;
    return switch (self.curKw() orelse return true) {
        .asc, .desc, .nulls, .with => false,
        else => true,
    };
}

pub fn parseIndexedColumn(self: anytype) Error!ast.IndexedColumn {
    const parenthesized = self.at(.lparen);
    const e = try self.parseExpr();
    var col: ast.IndexedColumn = .{ .span = e.span, .kind = undefined };
    var inner = e;
    if (e.kind == .collate) {
        col.collate = e.kind.collate.name;
        inner = e.kind.collate.expr;
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        inner.kind == .function_call)
    {
        const call = inner.kind.function_call;
        if (call.name.parts.len == 1 and call.args.len == 1 and
            call.args.constItems()[0] == .expr and
            call.args.constItems()[0].expr.kind == .literal and
            call.args.constItems()[0].expr.kind.literal == .number)
        {
            col.kind = .{ .column = call.name.parts.constItems()[0] };
            col.prefix_len = std.fmt.parseInt(i64, call.args.constItems()[0].expr.kind.literal.number, 10) catch
                return self.fail(.unexpected_token, "index prefix length");
        } else {
            col.kind = .{ .expr = e };
            col.collate = null;
        }
    } else if (inner.kind == .column and inner.kind.column.parts.len == 1) {
        col.kind = .{ .column = inner.kind.column.parts.constItems()[0] };
    } else {
        col.kind = .{ .expr = e };
        col.collate = null;
    }
    // Optional operator class name (PostgreSQL),
    // after a column name or a parenthesized
    // expression, or a function call only.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and
        (col.kind == .column or parenthesized or inner.kind == .function_call) and
        self.atOpclassStart())
    {
        col.opclass = try self.parseQualifiedNameLoose();
        // Operator class parameters follow the
        // operator class name.
        if (self.eat(.lparen)) {
            col.opclass_params_present = true;
            col.opclass_params = try self.parseCommaList(
                ast.StorageParam,
                2,
                @TypeOf(self.*).parseStorageParam,
            );
            _ = try self.expect(.rparen, "')'");
        }
    }
    // SQLite accepts AUTOINCREMENT after a column of a
    // table PRIMARY KEY list; it carries no meaning
    // there and is not represented.
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments) _ = self.eatKw(.autoincrement);
    try self.parseOrderNulls(&col.order, &col.nulls);
    return col;
}

pub fn parseIndexedColumnList(self: anytype) Error!SmallVector(ast.IndexedColumn, 2) {
    return try self.parseCommaList(ast.IndexedColumn, 2, @TypeOf(self.*).parseIndexedColumn);
}

pub fn parseFkAction(self: anytype) Error!ast.ForeignKey.Action {
    if (self.eatKw(.cascade)) return .{ .kind = .cascade };
    if (self.eatKw(.restrict)) return .{ .kind = .restrict };
    if (self.eatKw(.set)) {
        var action: ast.ForeignKey.Action = .{ .kind = undefined };
        if (self.eatKw(.null)) {
            action.kind = .set_null;
        } else if (self.eatKw(.default)) {
            action.kind = .set_default;
        } else {
            return self.fail(.unexpected_token, "NULL or DEFAULT");
        }
        // SET NULL (columns) and SET DEFAULT
        // (columns) are PostgreSQL forms. The
        // grammar admits the list on ON UPDATE
        // too; PostgreSQL rejects that semantically
        // and the checker reports the verdict.
        if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eat(.lparen)) {
            action.columns = try self.parseNameList(2);
            _ = try self.expect(.rparen, "')'");
        }
        return action;
    }
    if (self.eatKw(.no)) {
        _ = try self.expectKw(.action, "ACTION");
        return .{ .kind = .no_action };
    }
    return self.fail(.unexpected_token, "foreign key action");
}

/// Parse the optional NO INHERIT attribute after
/// a CHECK constraint (PostgreSQL).
pub fn parseNoInheritOpt(self: anytype) bool {
    if (!@TypeOf(self.*).dialect_desc.pg_fragments) return false;
    if (self.atKw(.no) and self.peekWordIs(1, "inherit")) {
        _ = self.advance();
        _ = self.advance();
        return true;
    }
    return false;
}

/// Parse an optional ENFORCED or NOT ENFORCED
/// constraint attribute (PostgreSQL).
pub fn parseEnforcedOpt(self: anytype) ?bool {
    if (!@TypeOf(self.*).dialect_desc.pg_fragments and
        !@TypeOf(self.*).dialect_desc.mysql_fragments) return null;
    if (self.eatWord("enforced")) return true;
    if (self.atKw(.not) and self.peekWordIs(1, "enforced")) {
        _ = self.advance();
        _ = self.advance();
        return false;
    }
    return null;
}

/// Parse the index-option tail of a column
/// PRIMARY KEY or UNIQUE constraint:
/// [WITH (...)] [USING INDEX TABLESPACE name].
/// INCLUDE is not part of the column form.
pub fn parseColumnIndexTail(
    self: anytype,
    storage_params: *SmallVector(ast.StorageParam, 4),
    storage_present: *bool,
    tablespace: *?Name,
) Error!void {
    if (!@TypeOf(self.*).dialect_desc.pg_fragments) return;
    var no_include: SmallVector(Name, 2) = .{};
    if (self.atKw(.include)) return;
    try self.parseConstraintIndexTail(
        &no_include,
        storage_params,
        storage_present,
        tablespace,
    );
}

pub fn parseForeignKeyRest(self: anytype, start_span: Span) Error!ast.ForeignKey {
    const table = try self.parseQualifiedNameOrString();
    var fk: ast.ForeignKey = .{ .span = start_span, .table = table };
    if (self.eat(.lparen)) {
        fk.columns = try self.parseNameListOrString(4);
        _ = try self.expect(.rparen, "')'");
    }
    while (true) {
        if (self.eatKw(.on)) {
            switch (self.curKw() orelse return self.fail(.unexpected_token, "DELETE or UPDATE")) {
                .delete => {
                    _ = self.advance();
                    fk.on_delete = try self.parseFkAction();
                },
                .update => {
                    _ = self.advance();
                    fk.on_update = try self.parseFkAction();
                },
                else => return self.fail(.unexpected_token, "DELETE or UPDATE"),
            }
            continue;
        }
        if (self.eatKw(.match)) {
            switch (self.curKw() orelse return self.fail(.unexpected_token, "FULL, PARTIAL, or SIMPLE")) {
                .full => {
                    _ = self.advance();
                    fk.match = .full;
                },
                .partial => {
                    _ = self.advance();
                    fk.match = .partial;
                },
                .simple => {
                    _ = self.advance();
                    fk.match = .simple;
                },
                else => return self.fail(.unexpected_token, "FULL, PARTIAL, or SIMPLE"),
            }
            continue;
        }
        if (self.eatKw(.deferrable)) {
            var initially_deferred = false;
            if (self.eatKw(.initially)) {
                if (self.eatKw(.deferred)) {
                    initially_deferred = true;
                } else {
                    _ = try self.expectKw(.immediate, "IMMEDIATE");
                }
            }
            fk.deferrable = .{ .initially_deferred = initially_deferred };
            continue;
        }
        // NOT starts NOT DEFERRABLE only; any other NOT
        // belongs to the next column constraint (such as
        // NOT NULL after a REFERENCES clause).
        if (self.atKw(.not) and self.peekKw(1) == .deferrable) {
            _ = self.advance(); // NOT
            _ = try self.expectKw(.deferrable, "DEFERRABLE");
            if (self.eatKw(.initially)) {
                if (!self.eatKw(.deferred)) _ = try self.expectKw(.immediate, "IMMEDIATE");
            }
            fk.deferrable = null;
            continue;
        }
        break;
    }
    return fk;
}

/// Parse the optional INITIALLY DEFERRED / INITIALLY
/// IMMEDIATE tail of a DEFERRABLE constraint. Returns
/// true for DEFERRED, false for IMMEDIATE, null when
/// absent.
pub fn parseDeferrableInitially(self: anytype) Error!?bool {
    if (!self.eatKw(.initially)) return null;
    if (self.eatKw(.deferred)) return true;
    _ = try self.expectKw(.immediate, "IMMEDIATE");
    return false;
}

/// Parse NULLS [NOT] DISTINCT when present
/// (PostgreSQL UNIQUE). Returns null when absent.
pub fn parseNullsDistinct(self: anytype) Error!?bool {
    if (!self.atKw(.nulls)) return null;
    _ = self.advance();
    const not_distinct = self.eatKw(.not);
    _ = try self.expectKw(.distinct, "DISTINCT");
    return not_distinct;
}

/// Parse the index-option tail of a UNIQUE,
/// PRIMARY KEY, or EXCLUDE constraint:
/// [INCLUDE (...)] [WITH (...)]
/// [USING INDEX TABLESPACE name]. The fields are
/// written through the caller's pointers.
pub fn parseConstraintIndexTail(
    self: anytype,
    include: *SmallVector(Name, 2),
    storage_params: *SmallVector(ast.StorageParam, 4),
    storage_present: *bool,
    tablespace: *?Name,
) Error!void {
    if (self.eatKw(.include)) {
        _ = try self.expect(.lparen, "'('");
        include.* = try self.parseNameList(2);
        _ = try self.expect(.rparen, "')'");
    }
    if (self.atKw(.with) and self.peek(1).kind == .lparen) {
        _ = self.advance();
        _ = self.advance();
        storage_present.* = true;
        storage_params.* = try self.parseCommaList(
            ast.StorageParam,
            4,
            @TypeOf(self.*).parseStorageParam,
        );
        _ = try self.expect(.rparen, "')'");
    }
    if (self.atKw(.using) and self.peekKw(1) == .index and
        self.peekWordIs(2, "tablespace"))
    {
        _ = self.advance();
        _ = self.advance();
        _ = self.advance();
        tablespace.* = try self.parseName();
    }
}

/// Parse constraint attributes (PostgreSQL):
/// DEFERRABLE, NOT DEFERRABLE, INITIALLY DEFERRED
/// or IMMEDIATE, NOT VALID, and NO INHERIT, in any
/// order. A repeated attribute is left for the
/// caller to reject, matching the PostgreSQL
/// syntax error on a conflicting attribute.
pub fn parseConstraintAttributes(self: anytype, c: *ast.TableConstraint) Error!void {
    while (true) {
        if (self.atKw(.deferrable) and c.deferrable == null) {
            _ = self.advance();
            c.deferrable = .{ .initially = try self.parseDeferrableInitially() };
            continue;
        }
        if (self.atKw(.not) and self.peekKw(1) == .deferrable and
            c.deferrable == null)
        {
            _ = self.advance();
            _ = self.advance();
            c.deferrable = .{
                .not_deferrable = true,
                .initially = try self.parseDeferrableInitially(),
            };
            continue;
        }
        if (self.atKw(.initially) and c.deferrable == null) {
            c.deferrable = .{ .initially = try self.parseDeferrableInitially() };
            continue;
        }
        if (self.atKw(.not) and self.peekWordIs(1, "valid") and !c.not_valid) {
            _ = self.advance();
            _ = self.advance();
            c.not_valid = true;
            continue;
        }
        if (self.atKw(.no) and self.peekWordIs(1, "inherit") and !c.no_inherit) {
            _ = self.advance();
            _ = self.advance();
            c.no_inherit = true;
            continue;
        }
        if (c.enforced == null) {
            if (self.parseEnforcedOpt()) |enforced| {
                c.enforced = enforced;
                continue;
            }
        }
        break;
    }
}

pub fn parseColumnConstraint(self: anytype, name: ?Name) Error!ast.ColumnConstraint {
    const start = self.cur();
    var c: ast.ColumnConstraint = .{ .span = start.span, .name = name, .kind = undefined };
    switch (self.curKw() orelse return self.fail(.unexpected_token, "column constraint")) {
        .primary => {
            _ = self.advance();
            _ = try self.expectKw(.key, "KEY");
            var pk: ast.ColumnConstraint.PrimaryKey = .{};
            if (self.curKw()) |order_kw| switch (order_kw) {
                .asc => {
                    _ = self.advance();
                    pk.order = .asc;
                },
                .desc => {
                    _ = self.advance();
                    pk.order = .desc;
                },
                else => {},
            };
            if (self.eatKw(.on)) {
                _ = try self.expectKw(.conflict, "CONFLICT");
                pk.conflict = try self.parseConflictAlgo() orelse
                    return self.fail(.unexpected_token, "conflict algorithm");
            }
            if (@TypeOf(self.*).dialect_desc.sqlite_fragments and self.eatKw(.autoincrement)) pk.autoincrement = true;
            try self.parseColumnIndexTail(
                &pk.storage_params,
                &pk.storage_present,
                &pk.tablespace,
            );
            c.kind = .{ .primary_key = pk };
        },
        .not => {
            if (self.peekKw(1) == .deferrable) {
                _ = self.advance(); // NOT
                _ = self.advance(); // DEFERRABLE
                const initially = try self.parseDeferrableInitially();
                if (@TypeOf(self.*).dialect_desc.pg_fragments and initially == true)
                    return self.fail(.unexpected_token, "INITIALLY DEFERRED must be DEFERRABLE");
                c.kind = .{ .deferrable = .{
                    .not_deferrable = true,
                    .initially = initially,
                } };
            } else {
                _ = self.advance();
                _ = try self.expectKw(.null, "NULL");
                var nn: ast.ColumnConstraint.NotNull = .{};
                nn.no_inherit = self.parseNoInheritOpt();
                if (self.eatKw(.on)) {
                    _ = try self.expectKw(.conflict, "CONFLICT");
                    nn.conflict = try self.parseConflictAlgo() orelse
                        return self.fail(.unexpected_token, "conflict algorithm");
                }
                c.kind = .{ .not_null = nn };
            }
        },
        .deferrable => {
            _ = self.advance();
            c.kind = .{ .deferrable = .{
                .initially = try self.parseDeferrableInitially(),
            } };
        },
        .initially => {
            // INITIALLY DEFERRED or IMMEDIATE alone
            // implies DEFERRABLE (PostgreSQL).
            c.kind = .{ .deferrable = .{
                .initially = try self.parseDeferrableInitially(),
            } };
        },
        .null => {
            _ = self.advance();
            c.kind = .null_;
        },
        .unique => {
            _ = self.advance();
            if (@TypeOf(self.*).dialect_desc.mysql_fragments and
                (self.eatKw(.key) or self.eatKw(.index)))
            {
                var idx_name: ?Name = null;
                if (self.atNameStart()) idx_name = try self.parseName();
                c.kind = .{ .unique_key = idx_name };
                return c;
            }
            var uq: ast.ColumnConstraint.Unique = .{};
            if (@TypeOf(self.*).dialect_desc.pg_fragments) {
                uq.nulls_not_distinct = try self.parseNullsDistinct();
            }
            if (self.eatKw(.on)) {
                _ = try self.expectKw(.conflict, "CONFLICT");
                uq.conflict = try self.parseConflictAlgo() orelse
                    return self.fail(.unexpected_token, "conflict algorithm");
            }
            try self.parseColumnIndexTail(
                &uq.storage_params,
                &uq.storage_present,
                &uq.tablespace,
            );
            c.kind = .{ .unique = uq };
        },
        .check => {
            _ = self.advance();
            _ = try self.expect(.lparen, "'('");
            const e = try self.parseExpr();
            _ = try self.expect(.rparen, "')'");
            var check: ast.ColumnConstraint.Check = .{
                .expr = e,
                .no_inherit = self.parseNoInheritOpt(),
            };
            check.enforced = self.parseEnforcedOpt();
            c.kind = .{ .check = check };
        },
        .default => {
            _ = self.advance();
            c.kind = .{ .default = try self.parseDefaultExpr() };
        },
        .references => {
            _ = self.advance();
            c.kind = .{ .references = try self.parseForeignKeyRest(start.span) };
        },
        .collate => {
            _ = self.advance();
            c.kind = .{ .collate = try self.parseCollateName() };
        },
        .generated => {
            // GENERATED ALWAYS AS is a column constraint;
            // the bare GENERATED AS form must precede other
            // constraints (handled in parseColumnDef).
            if (self.peekKw(1) != .always and self.peekKw(1) != .by) {
                return self.fail(.unexpected_token, "GENERATED ALWAYS AS");
            }
            // SQLite rejects a GENERATED ALWAYS form
            // directly after a generated form that carried
            // no STORED or VIRTUAL keyword.
            if (self.prev_generated_implicit) {
                return self.fail(.unexpected_token, "GENERATED ALWAYS AS");
            }
            _ = self.advance();
            c.kind = .{ .generated = try self.parseGenerated() };
        },
        .as => {
            // SQLite short form without GENERATED:
            // AS (expr) [STORED|VIRTUAL].
            c.kind = .{ .generated = try self.parseGenerated() };
        },
        .auto_increment => {
            if (!@TypeOf(self.*).dialect_desc.mysql_fragments)
                return self.fail(.unexpected_token, "column constraint");
            _ = self.advance();
            c.kind = .auto_increment;
        },
        .comment => {
            if (!@TypeOf(self.*).dialect_desc.mysql_fragments)
                return self.fail(.unexpected_token, "column constraint");
            _ = self.advance();
            const t = try self.expect(.string, "comment string");
            c.kind = .{ .comment = try self.decodeStringConcat(t) };
        },
        .character => {
            if (!@TypeOf(self.*).dialect_desc.mysql_fragments)
                return self.fail(.unexpected_token, "column constraint");
            _ = self.advance();
            _ = try self.expectKw(.set, "SET");
            c.kind = .{ .character_set = try self.parseNameLoose() };
        },
        .on => {
            if (!@TypeOf(self.*).dialect_desc.mysql_fragments)
                return self.fail(.unexpected_token, "column constraint");
            _ = self.advance();
            _ = try self.expectKw(.update, "UPDATE");
            c.kind = .{ .on_update = try self.parseExprBp(90) };
        },
        .visible, .invisible => {
            if (!@TypeOf(self.*).dialect_desc.mysql_fragments)
                return self.fail(.unexpected_token, "column constraint");
            const visible = self.atKw(.visible);
            _ = self.advance();
            c.kind = .{ .visibility = visible };
        },
        .srid => {
            if (!@TypeOf(self.*).dialect_desc.mysql_fragments)
                return self.fail(.unexpected_token, "column constraint");
            _ = self.advance();
            c.kind = .{ .srid = try self.parseSignedInt() };
        },
        .key, .index => {
            if (!@TypeOf(self.*).dialect_desc.mysql_fragments)
                return self.fail(.unexpected_token, "column constraint");
            _ = self.advance();
            var idx_name: ?Name = null;
            if (self.atNameStart()) idx_name = try self.parseName();
            c.kind = .{ .key = idx_name };
        },
        else => return self.fail(.unexpected_token, "column constraint"),
    }
    return c;
}

pub fn parseDefaultExpr(self: anytype) Error!*Expr {
    // SQLite column defaults are a signed literal, a
    // literal, a keyword constant (TRUE, FALSE, NULL,
    // CURRENT_DATE, CURRENT_TIME, CURRENT_TIMESTAMP), or
    // a parenthesized expression. Bare parameters, column
    // references, function calls, and operators are syntax
    // errors in SQLite, so they are rejected here; a
    // general expression must be parenthesized.
    const t = self.cur();
    switch (t.kind) {
        .lparen => {
            const open = self.advance();
            // PostgreSQL parses a subquery default
            // and rejects it semantically; the
            // checker reports the verdict.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and
                (self.atKw(.select) or self.atKw(.with) or
                    self.atKw(.values) or self.atKw(.table)))
            {
                const q = try self.parseQuery();
                const close = try self.expect(.rparen, "')'");
                return try self.makeExpr(
                    open.span.join(close.span),
                    .{ .subquery = q },
                );
            }
            const e = try self.parseExpr();
            _ = try self.expect(.rparen, "')'");
            return e;
        },
        .plus, .minus => {
            const sign = self.advance();
            const signed_ok = switch (self.cur().kind) {
                .number, .string, .blob, .e_string, .u_string, .dollar_string, .bit_string => true,
                .word => self.atKw(.null) or self.atKw(.current_date) or
                    self.atKw(.current_time) or self.atKw(.current_timestamp) or
                    self.atKw(.current_user) or self.atKw(.session_user),
                else => false,
            };
            if (!signed_ok) return self.fail(.expected_expression, "signed literal");
            const num = try self.parsePrimary();
            const op: ast.UnaryOp = if (sign.kind == .minus) .neg else .pos;
            return try self.makeExpr(sign.span.join(num.span), .{ .unary = .{ .op = op, .expr = num } });
        },
        .number, .string, .blob, .e_string, .u_string, .dollar_string, .bit_string => {
            return try self.parsePrimary();
        },
        .quoted_ident => {
            // SQLite reads a double-quoted default as a
            // string literal.
            if (!@TypeOf(self.*).dialect_desc.sqlite_fragments)
                return self.fail(.expected_expression, "literal or parenthesized expression");
            _ = self.advance();
            return try self.makeExpr(t.span, .{ .literal = .{ .string = try self.unescapeQuoted(t, '"') } });
        },
        .word => {
            // PostgreSQL also permits a function call, a
            // typed literal, and CURRENT_USER or
            // SESSION_USER as a bare default.
            if (self.peek(1).kind == .lparen or self.peek(1).kind == .string) {
                return try self.parseExprBp(90);
            }
            const kw = self.curKw() orelse {
                // A bare word default is a string literal
                // of the word text in SQLite.
                const tok = self.advance();
                return try self.makeExpr(tok.span, .{ .literal = .{ .string = try self.dupe(tok.text) } });
            };
            switch (kw) {
                .true_, .false_, .null, .current_date, .current_time, .current_timestamp, .current_user, .session_user => {
                    return try self.parsePrimary();
                },
                else => {
                    if (@TypeOf(self.*).isHardReserved(kw) or @import("types.zig").isJoinKeyword(self, kw)) {
                        return self.fail(.expected_expression, "literal or parenthesized expression");
                    }
                    const tok = self.advance();
                    return try self.makeExpr(tok.span, .{ .literal = .{ .string = try self.dupe(tok.text) } });
                },
            }
        },
        else => return self.fail(.expected_expression, "literal or parenthesized expression"),
    }
}

pub fn parseGenerated(self: anytype) Error!ast.ColumnConstraint.Generated {
    self.last_generated_explicit = false;
    if (self.eatKw(.always)) {
        if (self.eatKw(.as)) {
            // IDENTITY columns are a PostgreSQL form.
            if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.identity)) {
                self.last_generated_explicit = true;
                return .{ .identity_always = try self.parseSequenceOptions() };
            }
            _ = try self.expect(.lparen, "'('");
            const e = try self.parseExpr();
            _ = try self.expect(.rparen, "')'");
            if (self.eatKw(.stored)) {
                self.last_generated_explicit = true;
                return .{ .stored = e };
            }
            if (self.eatKw(.virtual)) {
                self.last_generated_explicit = true;
                return .{ .virtual = e };
            }
            return .{ .virtual = e };
        }
        return self.fail(.unexpected_token, "AS");
    }
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.by)) {
        _ = try self.expectKw(.default, "DEFAULT");
        _ = try self.expectKw(.as, "AS");
        _ = try self.expectKw(.identity, "IDENTITY");
        self.last_generated_explicit = true;
        return .{ .identity_by_default = try self.parseSequenceOptions() };
    }
    // SQLite short form: AS (expr) [STORED|VIRTUAL].
    _ = try self.expectKw(.as, "AS");
    _ = try self.expect(.lparen, "'('");
    const e = try self.parseExpr();
    _ = try self.expect(.rparen, "')'");
    if (self.eatKw(.stored)) {
        self.last_generated_explicit = true;
        return .{ .stored = e };
    }
    if (self.eatKw(.virtual)) self.last_generated_explicit = true;
    return .{ .virtual = e };
}

/// Parse a signed integer literal for a sequence or
/// partition option value.
pub fn parseSignedInt(self: anytype) Error!i64 {
    var sign: i64 = 1;
    if (self.eat(.minus)) {
        sign = -1;
    } else {
        _ = self.eat(.plus);
    }
    const t = self.cur();
    if (t.kind != .number) return self.fail(.expected_expression, "integer literal");
    _ = self.advance();
    var buf: [32]u8 = undefined;
    var len: usize = 0;
    for (t.text) |ch| {
        if (ch == '_') continue;
        if (len >= buf.len) return self.failAt(t.span, .unexpected_token, "integer literal");
        buf[len] = ch;
        len += 1;
    }
    const value = std.fmt.parseInt(i64, buf[0..len], 0) catch
        return self.failAt(t.span, .unexpected_token, "integer literal");
    return sign * value;
}

/// True when a sequence option starts here. The
/// option words are outside the keyword table, so
/// they match by word text.
pub fn atSequenceOption(self: anytype) bool {
    const words = [_][]const u8{
        "increment", "minvalue", "maxvalue", "start",
        "cache",     "cycle",    "restart",  "owned",
        "sequence",
    };
    for (words) |word| {
        if (self.atWord(word)) return true;
    }
    return self.atKw(.no);
}

/// Parse one sequence option into `opts`. PostgreSQL
/// rejects a repeated option with a syntax-class
/// error (42601 conflicting or redundant options),
/// so a repeat fails here. Returns false when no
/// option starts at the current token.
pub fn parseSequenceOption(self: anytype, opts: *ast.SequenceOptions) Error!bool {
    if (self.eatWord("increment")) {
        if (opts.increment != null) return self.fail(.unexpected_token, "sequence option");
        _ = self.eatKw(.by);
        opts.increment = try self.parseSignedInt();
        return true;
    }
    if (self.eatWord("minvalue")) {
        if (opts.min_value != null) return self.fail(.unexpected_token, "sequence option");
        opts.min_value = try self.parseSignedInt();
        return true;
    }
    if (self.eatWord("maxvalue")) {
        if (opts.max_value != null) return self.fail(.unexpected_token, "sequence option");
        opts.max_value = try self.parseSignedInt();
        return true;
    }
    if (self.eatWord("start")) {
        if (opts.start != null) return self.fail(.unexpected_token, "sequence option");
        _ = self.eatKw(.with);
        opts.start = try self.parseSignedInt();
        return true;
    }
    if (self.eatWord("cache")) {
        if (opts.cache != null) return self.fail(.unexpected_token, "sequence option");
        opts.cache = try self.parseSignedInt();
        return true;
    }
    if (self.eatWord("cycle")) {
        if (opts.cycle != null) return self.fail(.unexpected_token, "sequence option");
        opts.cycle = true;
        return true;
    }
    if (self.eatWord("restart")) {
        if (opts.restart != null) return self.fail(.unexpected_token, "sequence option");
        if (self.eatKw(.with)) {
            opts.restart = try self.parseSignedInt();
        } else if (self.at(.number) or self.at(.minus) or self.at(.plus)) {
            opts.restart = try self.parseSignedInt();
        } else {
            opts.restart = @as(?i64, null);
        }
        return true;
    }
    if (self.eatWord("owned")) {
        if (opts.owned_by != null) return self.fail(.unexpected_token, "sequence option");
        _ = try self.expectKw(.by, "BY");
        if (self.eatWord("none")) {
            opts.owned_by = .none;
        } else {
            opts.owned_by = .{ .column = try self.parseQualifiedName() };
        }
        return true;
    }
    if (self.eatWord("sequence")) {
        if (opts.sequence_name != null) return self.fail(.unexpected_token, "sequence option");
        _ = self.eatWord("name");
        opts.sequence_name = try self.parseQualifiedName();
        return true;
    }
    if (self.atKw(.no)) {
        // NO MINVALUE, NO MAXVALUE, or NO CYCLE.
        const save = self.saveState();
        _ = self.advance();
        if (self.eatWord("minvalue")) {
            if (opts.min_value != null) return self.fail(.unexpected_token, "sequence option");
            opts.min_value = @as(?i64, null);
            return true;
        }
        if (self.eatWord("maxvalue")) {
            if (opts.max_value != null) return self.fail(.unexpected_token, "sequence option");
            opts.max_value = @as(?i64, null);
            return true;
        }
        if (self.eatWord("cycle")) {
            if (opts.cycle != null) return self.fail(.unexpected_token, "sequence option");
            opts.cycle = false;
            return true;
        }
        self.restoreState(save);
        return false;
    }
    return false;
}

/// Parse the optional parenthesized sequence-option
/// list after IDENTITY. The list must hold at least
/// one option, as in PostgreSQL.
pub fn parseSequenceOptions(self: anytype) Error!?ast.SequenceOptions {
    if (!self.at(.lparen)) return null;
    const open = self.advance();
    var opts: ast.SequenceOptions = .{ .span = open.span };
    var count: usize = 0;
    while (try self.parseSequenceOption(&opts)) count += 1;
    if (count == 0) return self.fail(.unexpected_token, "sequence option");
    const close = try self.expect(.rparen, "')'");
    opts.span = open.span.join(close.span);
    return opts;
}

pub fn parseColumnDef(self: anytype) Error!ast.ColumnDef {
    const name = try self.parseNameOrString();
    var def: ast.ColumnDef = .{ .span = name.span, .name = name, .type_name = null };
    const ty = try self.parseTypeName(false, .column_def);
    if (ty.names.len > 0) def.type_name = ty;
    // Foreign-data OPTIONS follow the type,
    // before COLLATE and the column constraints
    // (PostgreSQL). The checker admits them on
    // foreign tables only.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and
        self.atWord("options"))
    {
        def.foreign_options_present = true;
        def.foreign_options = try self.parseForeignOptions(false);
    }
    var constraints: SmallVector(ast.ColumnConstraint, 2) = .{};
    // The GENERATED form precedes other column
    // constraints in SQLite; the AS short form is an
    // ordinary constraint.
    self.prev_generated_implicit = false;
    if (self.atGeneratedClause()) {
        _ = self.advance();
        try constraints.append(self.arena, .{
            .span = name.span,
            .name = null,
            .kind = .{ .generated = try self.parseGenerated() },
        });
        self.prev_generated_implicit = !self.last_generated_explicit;
    }
    while (true) {
        var cname: ?Name = null;
        if (self.eatKw(.constraint)) {
            cname = try self.parseNameOrString();
        }
        const kw = self.curKw() orelse {
            if (cname) |n| {
                try constraints.append(self.arena, .{
                    .span = n.span,
                    .name = n,
                    .kind = .empty,
                });
            }
            break;
        };
        switch (kw) {
            .primary,
            .not,
            .null,
            .unique,
            .check,
            .default,
            .references,
            .collate,
            .generated,
            .as,
            .deferrable,
            .initially,
            .auto_increment,
            .comment,
            .character,
            .on,
            .visible,
            .invisible,
            .srid,
            .key,
            .index,
            => {
                // In PostgreSQL a DEFERRABLE,
                // NOT DEFERRABLE, or INITIALLY clause
                // is an attribute of the preceding
                // PRIMARY KEY, UNIQUE, or REFERENCES
                // constraint; anywhere else, or with
                // its own CONSTRAINT name, it is a
                // misplaced clause (42601). SQLite
                // admits DEFERRABLE as a column
                // constraint in any position.
                if (@TypeOf(self.*).dialect_desc.pg_fragments and
                    (kw == .deferrable or kw == .initially or
                        (kw == .not and self.peekKw(1) == .deferrable)))
                {
                    const prev_ok = constraints.len > 0 and switch (constraints.constItems()[constraints.len - 1].kind) {
                        .primary_key, .unique, .references => true,
                        else => false,
                    };
                    if (!prev_ok or cname != null)
                        return self.fail(.unexpected_token, "misplaced DEFERRABLE clause");
                } else if (kw == .initially) {
                    break;
                }
                const c = try self.parseColumnConstraint(cname);
                try constraints.append(self.arena, c);
                self.prev_generated_implicit = c.kind == .generated and
                    !self.last_generated_explicit;
            },
            else => {
                // SQLite accepts a bare CONSTRAINT name
                // with no constraint body; a following
                // CONSTRAINT starts the next constraint.
                if (cname) |n| {
                    try constraints.append(self.arena, .{
                        .span = n.span,
                        .name = n,
                        .kind = .empty,
                    });
                }
                if (kw != .constraint) break;
            },
        }
    }
    def.constraints = constraints;
    // PostgreSQL rejects these identity combinations
    // with syntax-class errors (42601), in either
    // order: identity with DEFAULT (a serial type
    // carries an implicit default), more than one
    // identity specification, and identity with an
    // explicit NULL constraint (identity implies
    // NOT NULL).
    if (@TypeOf(self.*).dialect_desc.pg_fragments) {
        var has_default = false;
        var has_null = false;
        var identity_count: usize = 0;
        for (constraints.constItems()) |c| {
            switch (c.kind) {
                .default => has_default = true,
                .null_ => has_null = true,
                .generated => |g| switch (g) {
                    .identity_always, .identity_by_default => identity_count += 1,
                    .stored, .virtual => {},
                },
                else => {},
            }
        }
        var serial_type = false;
        if (def.type_name) |type_name| {
            if (type_name.names.len > 0) {
                const last = self.interner.str(type_name.names.constItems()[type_name.names.len - 1].id);
                serial_type = std.ascii.eqlIgnoreCase(last, "serial") or
                    std.ascii.eqlIgnoreCase(last, "smallserial") or
                    std.ascii.eqlIgnoreCase(last, "bigserial");
            }
        }
        if (identity_count > 1 or
            (identity_count == 1 and (has_default or has_null or serial_type)))
        {
            return self.failAt(name.span, .unexpected_token, "column constraint");
        }
    }
    return def;
}

pub fn atTableConstraintStart(self: anytype) bool {
    const kw = self.curKw() orelse return false;
    return switch (kw) {
        .primary => self.peekKw(1) == .key,
        .foreign => self.peekKw(1) == .key,
        .unique => self.peek(1).kind == .lparen or
            self.peekKw(1) == .nulls or self.peekKw(1) == .using or
            (@TypeOf(self.*).dialect_desc.mysql_fragments and
                (self.peekKw(1) == .key or self.peekKw(1) == .index or
                    self.peekNameStart(1))),
        .check => self.peek(1).kind == .lparen,
        .not => @TypeOf(self.*).dialect_desc.pg_fragments and
            self.peekKw(1) == .null,
        .exclude => @TypeOf(self.*).dialect_desc.pg_fragments and
            (self.peekKw(1) == .using or self.peek(1).kind == .lparen),
        // CONSTRAINT is reserved and cannot start a
        // column definition; a bare CONSTRAINT name
        // with no body is a valid empty constraint.
        .constraint => true,
        .key, .index, .fulltext, .spatial => @TypeOf(self.*).dialect_desc.mysql_fragments,
        else => false,
    };
}

pub fn parseTableConstraint(self: anytype) Error!ast.TableConstraint {
    const start = self.cur();
    var c: ast.TableConstraint = .{ .span = start.span, .kind = undefined };
    if (self.eatKw(.constraint)) {
        c.name = try self.parseNameOrString();
        if (self.at(.comma) or self.at(.rparen)) {
            c.kind = .empty;
            return c;
        }
    }
    const pg = @TypeOf(self.*).dialect_desc.pg_fragments;
    const mysql = @TypeOf(self.*).dialect_desc.mysql_fragments;
    if (mysql and (self.atKw(.key) or self.atKw(.index) or
        self.atKw(.fulltext) or self.atKw(.spatial) or
        (self.atKw(.unique) and (self.peekKw(1) == .key or
            self.peekKw(1) == .index or self.peekNameStart(1)))))
    {
        const def = try self.parseMysqlIndexDef();
        c.kind = .{ .index = try self.create(ast.IndexDef, def) };
        return c;
    }
    switch (self.curKw() orelse return self.fail(.unexpected_token, "table constraint")) {
        .primary => {
            _ = self.advance();
            _ = try self.expectKw(.key, "KEY");
            var key: ast.TableConstraint.Key = .{};
            if (pg and self.atKw(.using) and self.peekKw(1) == .index and
                !self.peekWordIs(2, "tablespace"))
            {
                _ = self.advance();
                _ = self.advance();
                key.using_index = try self.parseQualifiedName();
            } else {
                _ = try self.expect(.lparen, "'('");
                key.columns = try self.parseIndexedColumnList();
                _ = try self.expect(.rparen, "')'");
                if (pg) try self.parseConstraintIndexTail(
                    &key.include,
                    &key.storage_params,
                    &key.storage_present,
                    &key.tablespace,
                );
            }
            if (self.eatKw(.on)) {
                _ = try self.expectKw(.conflict, "CONFLICT");
                key.conflict = try self.parseConflictAlgo() orelse
                    return self.fail(.unexpected_token, "conflict algorithm");
            }
            c.kind = .{ .primary_key = key };
        },
        .unique => {
            _ = self.advance();
            var key: ast.TableConstraint.Key = .{};
            if (pg) key.nulls_not_distinct = try self.parseNullsDistinct();
            if (pg and self.atKw(.using) and self.peekKw(1) == .index and
                !self.peekWordIs(2, "tablespace"))
            {
                _ = self.advance();
                _ = self.advance();
                key.using_index = try self.parseQualifiedName();
            } else {
                _ = try self.expect(.lparen, "'('");
                key.columns = try self.parseIndexedColumnList();
                _ = try self.expect(.rparen, "')'");
                if (pg) try self.parseConstraintIndexTail(
                    &key.include,
                    &key.storage_params,
                    &key.storage_present,
                    &key.tablespace,
                );
            }
            if (self.eatKw(.on)) {
                _ = try self.expectKw(.conflict, "CONFLICT");
                key.conflict = try self.parseConflictAlgo() orelse
                    return self.fail(.unexpected_token, "conflict algorithm");
            }
            c.kind = .{ .unique = key };
        },
        .check => {
            _ = self.advance();
            _ = try self.expect(.lparen, "'('");
            const e = try self.parseExpr();
            _ = try self.expect(.rparen, "')'");
            var check: ast.TableConstraint.Check = .{ .expr = e };
            if (self.eatKw(.on)) {
                _ = try self.expectKw(.conflict, "CONFLICT");
                check.conflict = try self.parseConflictAlgo() orelse
                    return self.fail(.unexpected_token, "conflict algorithm");
            }
            c.kind = .{ .check = check };
        },
        .foreign => {
            _ = self.advance();
            _ = try self.expectKw(.key, "KEY");
            _ = try self.expect(.lparen, "'('");
            const cols = try self.parseNameListOrString(2);
            _ = try self.expect(.rparen, "')'");
            _ = try self.expectKw(.references, "REFERENCES");
            const fk = try self.parseForeignKeyRest(start.span);
            c.kind = .{ .foreign_key = .{ .columns = cols, .fk = fk } };
        },
        .exclude => {
            if (!pg) return self.fail(.unexpected_token, "table constraint");
            _ = self.advance();
            var ex: ast.TableConstraint.Exclude = .{ .elements = .{} };
            if (self.eatKw(.using)) ex.method = try self.parseName();
            _ = try self.expect(.lparen, "'('");
            ex.elements = try self.parseCommaList(
                ast.TableConstraint.Exclude.Element,
                2,
                @TypeOf(self.*).parseExcludeElement,
            );
            _ = try self.expect(.rparen, "')'");
            try self.parseConstraintIndexTail(
                &ex.include,
                &ex.storage_params,
                &ex.storage_present,
                &ex.tablespace,
            );
            if (self.eatKw(.where)) {
                _ = try self.expect(.lparen, "'('");
                ex.where = try self.parseExpr();
                _ = try self.expect(.rparen, "')'");
            }
            c.kind = .{ .exclude = ex };
        },
        .not => {
            if (!pg) return self.fail(.unexpected_token, "table constraint");
            _ = self.advance();
            _ = try self.expectKw(.null, "NULL");
            c.kind = .{ .not_null = try self.parseNameOrString() };
        },
        else => return self.fail(.unexpected_token, "table constraint"),
    }
    if (pg) try self.parseConstraintAttributes(&c);
    return c;
}

/// Parse one EXCLUDE element: an indexed column
/// or expression WITH an operator.
pub fn parseExcludeElement(
    self: anytype,
) Error!ast.TableConstraint.Exclude.Element {
    const column = try self.parseIndexedColumn();
    _ = try self.expectKw(.with, "WITH");
    const op = try self.parseOperatorName();
    return .{ .column = column, .op = op };
}

/// One MySQL option vocabulary entry: the option
/// name as written words and the value shape.
const MysqlOptionSpec = struct {
    name: []const u8,
    value: enum { none, name, string, number, name_or_string, number_or_name, expr },
};

const mysql_table_option_specs = [_]MysqlOptionSpec{
    .{ .name = "AUTOEXTEND_SIZE", .value = .number },
    .{ .name = "AUTO_INCREMENT", .value = .number },
    .{ .name = "AVG_ROW_LENGTH", .value = .number },
    .{ .name = "CHARACTER SET", .value = .name },
    .{ .name = "CHARSET", .value = .name },
    .{ .name = "CHECKSUM", .value = .number },
    .{ .name = "COLLATE", .value = .name },
    .{ .name = "COMMENT", .value = .string },
    .{ .name = "COMPRESSION", .value = .string },
    .{ .name = "CONNECTION", .value = .string },
    .{ .name = "DATA DIRECTORY", .value = .string },
    .{ .name = "DEFAULT CHARACTER SET", .value = .name },
    .{ .name = "DEFAULT CHARSET", .value = .name },
    .{ .name = "DEFAULT COLLATE", .value = .name },
    .{ .name = "DELAY_KEY_WRITE", .value = .number },
    .{ .name = "ENCRYPTION", .value = .string },
    .{ .name = "ENGINE", .value = .name_or_string },
    .{ .name = "ENGINE_ATTRIBUTE", .value = .string },
    .{ .name = "SECONDARY_ENGINE_ATTRIBUTE", .value = .string },
    .{ .name = "INDEX DIRECTORY", .value = .string },
    .{ .name = "INSERT_METHOD", .value = .name },
    .{ .name = "KEY_BLOCK_SIZE", .value = .number },
    .{ .name = "MAX_ROWS", .value = .number },
    .{ .name = "MIN_ROWS", .value = .number },
    .{ .name = "PACK_KEYS", .value = .number_or_name },
    .{ .name = "PASSWORD", .value = .string },
    .{ .name = "ROW_FORMAT", .value = .name },
    .{ .name = "STATS_AUTO_RECALC", .value = .number_or_name },
    .{ .name = "STATS_PERSISTENT", .value = .number_or_name },
    .{ .name = "STATS_SAMPLE_PAGES", .value = .number },
    .{ .name = "TABLESPACE", .value = .name },
};

const mysql_index_option_specs = [_]MysqlOptionSpec{
    .{ .name = "KEY_BLOCK_SIZE", .value = .number },
    .{ .name = "WITH PARSER", .value = .name },
    .{ .name = "COMMENT", .value = .string },
    .{ .name = "VISIBLE", .value = .none },
    .{ .name = "INVISIBLE", .value = .none },
    .{ .name = "ENGINE_ATTRIBUTE", .value = .string },
    .{ .name = "SECONDARY_ENGINE_ATTRIBUTE", .value = .string },
};

const MysqlOptionMatch = struct { spec: MysqlOptionSpec, words: usize };

fn matchMysqlOptionSpec(
    self: anytype,
    specs: []const MysqlOptionSpec,
) ?MysqlOptionMatch {
    var best: ?MysqlOptionMatch = null;
    for (specs) |spec| {
        var words = std.mem.splitScalar(u8, spec.name, ' ');
        var i: usize = 0;
        var ok = true;
        while (words.next()) |word| : (i += 1) {
            if (!self.peekWordIs(i, word)) {
                ok = false;
                break;
            }
        }
        if (ok and (best == null or i > best.?.words)) {
            best = .{ .spec = spec, .words = i };
        }
    }
    return best;
}

fn parseMysqlOptionWithSpec(
    self: anytype,
    spec: MysqlOptionSpec,
    words: usize,
) Error!ast.MysqlOption {
    const start = self.cur();
    for (0..words) |_| _ = self.advance();
    var option: ast.MysqlOption = .{
        .span = start.span,
        .name = try self.internName(start.span, spec.name),
    };
    if (spec.value == .none) return option;
    _ = self.eat(.eq);
    switch (spec.value) {
        .none => unreachable,
        .name => option.value = .{ .name = try self.parseNameLoose() },
        .string => {
            const t = try self.expect(.string, "string");
            option.value = .{ .string = try self.decodeStringConcat(t) };
        },
        .number => {
            const neg = self.eat(.minus);
            const t = try self.expect(.number, "number");
            option.value = .{ .number = if (neg)
                try std.fmt.allocPrint(self.arena, "-{s}", .{t.text})
            else
                try self.dupe(t.text) };
        },
        .name_or_string => {
            if (self.at(.string)) {
                const t = self.advance();
                option.value = .{ .string = try self.decodeStringConcat(t) };
            } else {
                option.value = .{ .name = try self.parseNameLoose() };
            }
        },
        .number_or_name => {
            if (self.at(.number)) {
                const t = self.advance();
                option.value = .{ .number = try self.dupe(t.text) };
            } else {
                option.value = .{ .name = try self.parseNameLoose() };
            }
        },
        .expr => option.value = .{ .expr = try self.parseExpr() },
    }
    return option;
}

/// Parse a MySQL table option list. Options may be
/// space or comma separated. Stops at the first
/// token that starts no known option; the caller
/// decides whether trailing input is an error.
pub fn parseMysqlTableOptions(self: anytype) Error![]ast.MysqlOption {
    return parseMysqlTableOptionsImpl(self, true);
}

/// Table options without consuming the comma after
/// the last option, for ALTER TABLE actions where
/// the comma separates actions.
pub fn parseMysqlTableOptionsNoComma(self: anytype) Error![]ast.MysqlOption {
    return parseMysqlTableOptionsImpl(self, false);
}

fn parseMysqlTableOptionsImpl(
    self: anytype,
    eat_comma: bool,
) Error![]ast.MysqlOption {
    var list: SmallVector(ast.MysqlOption, 4) = .{};
    while (true) {
        const matched = matchMysqlOptionSpec(self, &mysql_table_option_specs) orelse break;
        try list.append(self.arena, try parseMysqlOptionWithSpec(self, matched.spec, matched.words));
        if (eat_comma) {
            _ = self.eat(.comma);
        } else if (self.at(.comma)) {
            // A comma followed by another table
            // option separates options; a comma
            // followed by an action separates
            // actions and stays for the caller.
            const saved = self.pos;
            _ = self.advance();
            if (matchMysqlOptionSpec(self, &mysql_table_option_specs) == null) {
                self.pos = saved;
                break;
            }
        }
    }
    return try self.finishList(ast.MysqlOption, 4, &list);
}

/// Parse MySQL index options after an index column
/// list, including a USING index-type option in
/// any position (returned through `index_type`).
pub fn parseMysqlIndexOptions(
    self: anytype,
    index_type: *?Name,
) Error![]ast.MysqlOption {
    var list: SmallVector(ast.MysqlOption, 4) = .{};
    while (true) {
        if (self.atKw(.using)) {
            _ = self.advance();
            index_type.* = try self.parseNameLoose();
            continue;
        }
        const matched = matchMysqlOptionSpec(self, &mysql_index_option_specs) orelse break;
        try list.append(self.arena, try parseMysqlOptionWithSpec(self, matched.spec, matched.words));
    }
    return try self.finishList(ast.MysqlOption, 4, &list);
}

/// Parse a MySQL index definition inside CREATE
/// TABLE: [UNIQUE|FULLTEXT|SPATIAL] [INDEX|KEY]
/// [name] [index_type] (columns) [options].
/// The caller has verified an index form starts
/// here.
pub fn parseMysqlIndexDef(self: anytype) Error!ast.IndexDef {
    const start = self.cur();
    var def: ast.IndexDef = .{
        .span = start.span,
        .kind = .index,
        .columns = .{},
    };
    if (self.eatKw(.unique)) {
        def.kind = .unique;
    } else if (self.eatKw(.fulltext)) {
        def.kind = .fulltext;
    } else if (self.eatKw(.spatial)) {
        def.kind = .spatial;
    }
    _ = self.eatKw(.index) or self.eatKw(.key);
    if (self.atNameStart()) def.name = try self.parseName();
    if (self.eatKw(.using)) def.index_type = try self.parseNameLoose();
    _ = try self.expect(.lparen, "'('");
    def.columns = try self.parseIndexedColumnList();
    _ = try self.expect(.rparen, "')'");
    def.options = try self.parseMysqlIndexOptions(&def.index_type);
    return def;
}

/// Parse MySQL partition options after the table
/// options: PARTITION BY [LINEAR] method (...)
/// [PARTITIONS n] [SUBPARTITION BY ...] and
/// partition definitions. Definitions with
/// VALUES LESS THAN / IN lists and per-partition
/// options are captured as option entries whose
/// values are expressions, so nothing is dropped.
pub fn parseMysqlPartitionOptions(self: anytype) Error![]ast.MysqlOption {
    var list: SmallVector(ast.MysqlOption, 4) = .{};
    if (!self.atKw(.partition)) return try self.finishList(ast.MysqlOption, 4, &list);
    // PARTITION BY ...
    {
        const start = self.advance(); // PARTITION
        _ = try self.expectKw(.by, "BY");
        var name_buf: [64]u8 = undefined;
        var name_len: usize = 0;
        const prefix = "PARTITION BY";
        @memcpy(name_buf[0..prefix.len], prefix);
        name_len = prefix.len;
        if (self.eatKw(.linear)) {
            const word = " LINEAR";
            @memcpy(name_buf[name_len .. name_len + word.len], word);
            name_len += word.len;
        }
        const method = try self.parseNameLoose();
        const method_text = self.interner.str(method.id);
        var upper: [32]u8 = undefined;
        const method_upper = std.ascii.upperString(&upper, method_text);
        name_buf[name_len] = ' ';
        name_len += 1;
        @memcpy(name_buf[name_len .. name_len + method_upper.len], method_upper);
        name_len += method_upper.len;
        if (self.eatKw(.columns)) {
            const word = " COLUMNS";
            @memcpy(name_buf[name_len .. name_len + word.len], word);
            name_len += word.len;
        }
        _ = try self.expect(.lparen, "'('");
        const expr = try self.parseExpr();
        // Column lists arrive as a row expression
        // only through the comma form; parse the
        // remaining comma items as a row.
        var value_expr = expr;
        if (self.at(.comma)) {
            var items: SmallVector(*Expr, 4) = .{};
            try items.append(self.arena, expr);
            while (self.eat(.comma)) try items.append(self.arena, try self.parseExpr());
            value_expr = try self.makeExpr(expr.span, .{ .row = items });
        }
        _ = try self.expect(.rparen, "')'");
        try list.append(self.arena, .{
            .span = start.span,
            .name = try self.internName(start.span, name_buf[0..name_len]),
            .value = .{ .expr = value_expr },
            .no_equals = true,
            .paren_value = true,
        });
    }
    // PARTITIONS n / SUBPARTITIONS n and the
    // SUBPARTITION BY clause, in written order.
    while (true) {
        if (self.atWord("partitions") or self.atWord("subpartitions")) {
            const start = self.advance();
            const t = try self.expect(.number, "number");
            var upper: [16]u8 = undefined;
            try list.append(self.arena, .{
                .span = start.span,
                .name = try self.internName(start.span, std.ascii.upperString(&upper, start.text)),
                .value = .{ .number = try self.dupe(t.text) },
                .no_equals = true,
            });
            continue;
        }
        if (self.atWord("subpartition") and self.peekKw(1) == .by) {
            const start = self.advance();
            _ = self.advance(); // BY
            var name_buf: [64]u8 = undefined;
            const prefix = "SUBPARTITION BY";
            @memcpy(name_buf[0..prefix.len], prefix);
            var name_len: usize = prefix.len;
            if (self.eatKw(.linear)) {
                const word = " LINEAR";
                @memcpy(name_buf[name_len .. name_len + word.len], word);
                name_len += word.len;
            }
            const method = try self.parseNameLoose();
            var upper: [32]u8 = undefined;
            const method_upper = std.ascii.upperString(&upper, self.interner.str(method.id));
            name_buf[name_len] = ' ';
            name_len += 1;
            @memcpy(name_buf[name_len .. name_len + method_upper.len], method_upper);
            name_len += method_upper.len;
            _ = try self.expect(.lparen, "'('");
            const expr = try self.parseExpr();
            var value_expr = expr;
            if (self.at(.comma)) {
                var items: SmallVector(*Expr, 4) = .{};
                try items.append(self.arena, expr);
                while (self.eat(.comma)) try items.append(self.arena, try self.parseExpr());
                value_expr = try self.makeExpr(expr.span, .{ .row = items });
            }
            _ = try self.expect(.rparen, "')'");
            try list.append(self.arena, .{
                .span = start.span,
                .name = try self.internName(start.span, name_buf[0..name_len]),
                .value = .{ .expr = value_expr },
                .no_equals = true,
                .paren_value = true,
            });
            continue;
        }
        break;
    }
    // Partition definitions: (PARTITION name
    // VALUES ... [options], ...). Captured as one
    // option per definition with the bound
    // expression as its value; per-partition
    // options follow as their own entries.
    if (self.eat(.lparen)) {
        while (true) {
            const start = try self.expectKw(.partition, "PARTITION");
            const part_name = try self.parseNameLoose();
            const written = try std.fmt.allocPrint(self.arena, "PARTITION {s}", .{self.interner.str(part_name.id)});
            var option: ast.MysqlOption = .{
                .span = start.span,
                .name = try self.internName(start.span, written),
                .no_equals = true,
            };
            if (self.eatKw(.values)) {
                if (self.eatKw(.less)) {
                    _ = try self.expectKw(.than, "THAN");
                    const bound_name = try std.fmt.allocPrint(self.arena, "PARTITION {s} VALUES LESS THAN", .{self.interner.str(part_name.id)});
                    option.name = try self.internName(start.span, bound_name);
                    if (self.eatKw(.maxvalue)) {
                        option.value = .{ .name = try self.internName(start.span, "MAXVALUE") };
                    } else {
                        _ = try self.expect(.lparen, "'('");
                        const expr = try self.parseExpr();
                        var value_expr = expr;
                        if (self.at(.comma)) {
                            var items: SmallVector(*Expr, 4) = .{};
                            try items.append(self.arena, expr);
                            while (self.eat(.comma)) try items.append(self.arena, try self.parseExpr());
                            value_expr = try self.makeExpr(expr.span, .{ .row = items });
                        }
                        _ = try self.expect(.rparen, "')'");
                        option.value = .{ .expr = value_expr };
                        option.paren_value = true;
                    }
                } else if (self.eatKw(.in_)) {
                    const bound_name = try std.fmt.allocPrint(self.arena, "PARTITION {s} VALUES IN", .{self.interner.str(part_name.id)});
                    option.name = try self.internName(start.span, bound_name);
                    _ = try self.expect(.lparen, "'('");
                    const expr = try self.parseExpr();
                    var value_expr = expr;
                    if (self.at(.comma)) {
                        var items: SmallVector(*Expr, 4) = .{};
                        try items.append(self.arena, expr);
                        while (self.eat(.comma)) try items.append(self.arena, try self.parseExpr());
                        value_expr = try self.makeExpr(expr.span, .{ .row = items });
                    }
                    _ = try self.expect(.rparen, "')'");
                    option.value = .{ .expr = value_expr };
                    option.paren_value = true;
                } else {
                    return self.fail(.unexpected_token, "LESS THAN or IN");
                }
            }
            try list.append(self.arena, option);
            // Per-partition table options and
            // subpartition definitions.
            const part_options = try self.parseMysqlTableOptions();
            for (part_options) |opt| try list.append(self.arena, opt);
            if (self.eat(.lparen)) {
                while (true) {
                    if (!self.atWord("subpartition"))
                        return self.fail(.unexpected_token, "SUBPARTITION");
                    const sub_start = self.advance();
                    const sub_name = try self.parseNameLoose();
                    const sub_written = try std.fmt.allocPrint(self.arena, "SUBPARTITION {s}", .{self.interner.str(sub_name.id)});
                    try list.append(self.arena, .{
                        .span = sub_start.span,
                        .name = try self.internName(sub_start.span, sub_written),
                        .no_equals = true,
                    });
                    const sub_options = try self.parseMysqlTableOptions();
                    for (sub_options) |opt| try list.append(self.arena, opt);
                    if (!self.eat(.comma)) break;
                }
                _ = try self.expect(.rparen, "')'");
            }
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
    }
    return try self.finishList(ast.MysqlOption, 4, &list);
}
