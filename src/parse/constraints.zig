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
    if (inner.kind == .column and inner.kind.column.parts.len == 1) {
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
    if (!@TypeOf(self.*).dialect_desc.pg_fragments) return null;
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
            self.peekKw(1) == .nulls or self.peekKw(1) == .using,
        .check => self.peek(1).kind == .lparen,
        .not => @TypeOf(self.*).dialect_desc.pg_fragments and
            self.peekKw(1) == .null,
        .exclude => @TypeOf(self.*).dialect_desc.pg_fragments and
            (self.peekKw(1) == .using or self.peek(1).kind == .lparen),
        // CONSTRAINT is reserved and cannot start a
        // column definition; a bare CONSTRAINT name
        // with no body is a valid empty constraint.
        .constraint => true,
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
