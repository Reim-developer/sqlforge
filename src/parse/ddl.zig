//! Data definition parsing: CREATE, DROP, and ALTER.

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
        .asc, .desc, .nulls => false,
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
    }
    try self.parseOrderNulls(&col.order, &col.nulls);
    return col;
}

pub fn parseIndexedColumnList(self: anytype) Error!SmallVector(ast.IndexedColumn, 2) {
    return try self.parseCommaList(ast.IndexedColumn, 2, @TypeOf(self.*).parseIndexedColumn);
}

pub fn parseFkAction(self: anytype) Error!ast.ForeignKey.Action {
    if (self.eatKw(.cascade)) return .cascade;
    if (self.eatKw(.restrict)) return .restrict;
    if (self.eatKw(.set)) {
        if (self.eatKw(.null)) return .set_null;
        if (self.eatKw(.default)) return .set_default;
        return self.fail(.unexpected_token, "NULL or DEFAULT");
    }
    if (self.eatKw(.no)) {
        _ = try self.expectKw(.action, "ACTION");
        return .no_action;
    }
    return self.fail(.unexpected_token, "foreign key action");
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
            c.kind = .{ .primary_key = pk };
        },
        .not => {
            if (self.peekKw(1) == .deferrable) {
                _ = self.advance(); // NOT
                _ = self.advance(); // DEFERRABLE
                c.kind = .{ .deferrable = .{
                    .not_deferrable = true,
                    .initially = try self.parseDeferrableInitially(),
                } };
            } else {
                _ = self.advance();
                _ = try self.expectKw(.null, "NULL");
                var nn: ast.ColumnConstraint.NotNull = .{};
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
        .null => {
            _ = self.advance();
            c.kind = .null_;
        },
        .unique => {
            _ = self.advance();
            var uq: ast.ColumnConstraint.Unique = .{};
            if (self.eatKw(.on)) {
                _ = try self.expectKw(.conflict, "CONFLICT");
                uq.conflict = try self.parseConflictAlgo() orelse
                    return self.fail(.unexpected_token, "conflict algorithm");
            }
            c.kind = .{ .unique = uq };
        },
        .check => {
            _ = self.advance();
            _ = try self.expect(.lparen, "'('");
            const e = try self.parseExpr();
            _ = try self.expect(.rparen, "')'");
            c.kind = .{ .check = e };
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
            _ = self.advance();
            const e = try self.parseExpr();
            _ = try self.expect(.rparen, "')'");
            return e;
        },
        .plus, .minus => {
            const sign = self.advance();
            const signed_ok = switch (self.cur().kind) {
                .number, .string, .blob, .e_string, .dollar_string, .bit_string => true,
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
        .number, .string, .blob, .e_string, .dollar_string, .bit_string => {
            return try self.parsePrimary();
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
                    if (@TypeOf(self.*).isHardReserved(kw) or isJoinKeyword(kw)) {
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
            if (self.eatKw(.identity)) {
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
    if (self.eatKw(.by)) {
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

pub fn parseSequenceOptions(self: anytype) Error!?[]const u8 {
    if (!self.at(.lparen)) return null;
    const open = self.advance();
    var depth: usize = 1;
    var i = self.pos;
    while (i < self.tokens.len) : (i += 1) {
        switch (self.tokens[i].kind) {
            .lparen => depth += 1,
            .rparen => {
                depth -= 1;
                if (depth == 0) break;
            },
            .eof => return self.fail(.unexpected_eof, "')'"),
            else => {},
        }
    }
    const close = self.tokens[i];
    const raw = try self.dupe(self.source[open.span.end()..close.span.start]);
    self.pos = i + 1;
    return raw;
}

pub fn parseColumnDef(self: anytype) Error!ast.ColumnDef {
    const name = try self.parseNameOrString();
    var def: ast.ColumnDef = .{ .span = name.span, .name = name, .type_name = null };
    const ty = try self.parseTypeName(false, .column_def);
    if (ty.names.len > 0) def.type_name = ty;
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
        const kw = self.curKw() orelse break;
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
            => {
                const c = try self.parseColumnConstraint(cname);
                try constraints.append(self.arena, c);
                self.prev_generated_implicit = c.kind == .generated and
                    !self.last_generated_explicit;
            },
            else => {
                if (cname != null) return self.fail(.unexpected_token, "column constraint");
                break;
            },
        }
    }
    def.constraints = constraints;
    return def;
}

pub fn atTableConstraintStart(self: anytype) bool {
    const kw = self.curKw() orelse return false;
    return switch (kw) {
        .primary => self.peekKw(1) == .key,
        .foreign => self.peekKw(1) == .key,
        .unique => self.peek(1).kind == .lparen,
        .check => self.peek(1).kind == .lparen,
        .constraint => {
            // CONSTRAINT name <constraint keyword>
            const k2 = self.peekKw(2) orelse return false;
            return switch (k2) {
                .primary, .unique, .check, .foreign, .not => true,
                else => false,
            };
        },
        else => false,
    };
}

pub fn parseTableConstraint(self: anytype) Error!ast.TableConstraint {
    const start = self.cur();
    var c: ast.TableConstraint = .{ .span = start.span, .kind = undefined };
    if (self.eatKw(.constraint)) {
        c.name = try self.parseNameOrString();
    }
    switch (self.curKw() orelse return self.fail(.unexpected_token, "table constraint")) {
        .primary => {
            _ = self.advance();
            _ = try self.expectKw(.key, "KEY");
            _ = try self.expect(.lparen, "'('");
            const cols = try self.parseIndexedColumnList();
            _ = try self.expect(.rparen, "')'");
            var key: ast.TableConstraint.Key = .{ .columns = cols };
            if (self.eatKw(.on)) {
                _ = try self.expectKw(.conflict, "CONFLICT");
                key.conflict = try self.parseConflictAlgo() orelse
                    return self.fail(.unexpected_token, "conflict algorithm");
            }
            c.kind = .{ .primary_key = key };
        },
        .unique => {
            _ = self.advance();
            _ = try self.expect(.lparen, "'('");
            const cols = try self.parseIndexedColumnList();
            _ = try self.expect(.rparen, "')'");
            var key: ast.TableConstraint.Key = .{ .columns = cols };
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
        else => return self.fail(.unexpected_token, "table constraint"),
    }
    return c;
}

pub fn parseCreateTable(self: anytype, temp: bool) Error!Statement {
    const start = try self.expectKw(.table, "TABLE");
    var ct: ast.CreateTable = .{
        .span = start.span,
        .temp = temp,
        .if_not_exists = false,
        .name = undefined,
    };
    if (self.eatKw(.if_)) {
        _ = try self.expectKw(.not, "NOT");
        _ = try self.expectKw(.exists, "EXISTS");
        ct.if_not_exists = true;
    }
    ct.name = try self.parseQualifiedNameOrString();
    if (self.at(.lparen)) {
        // Column list, or column names for AS SELECT.
        const save = self.pos;
        // A column-name list before AS SELECT is a
        // PostgreSQL form.
        if (@TypeOf(self.*).dialect_desc.pg_fragments and try self.tryParseAsColumns(&ct)) {
            return .{ .span = start.span, .kind = .{ .create_table = ct } };
        }
        self.pos = save;
        _ = self.advance(); // (
        var columns: SmallVector(ast.ColumnDef, 8) = .{};
        var constraints: SmallVector(ast.TableConstraint, 2) = .{};
        while (true) {
            if (self.atTableConstraintStart()) {
                try constraints.append(self.arena, try self.parseTableConstraint());
            } else {
                try columns.append(self.arena, try self.parseColumnDef());
            }
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
        ct.columns = columns;
        ct.constraints = constraints;
        try self.parseTableOptions(&ct);
        return .{ .span = start.span, .kind = .{ .create_table = ct } };
    }
    if (self.eatKw(.as)) {
        ct.as_query = try self.parseQuery();
        return .{ .span = start.span, .kind = .{ .create_table = ct } };
    }
    return self.fail(.unexpected_token, "'(' or AS");
}

pub fn tryParseAsColumns(self: anytype, ct: *ast.CreateTable) Error!bool {
    // Speculative: '(' name [, name...] ')' AS query.
    const save = self.pos;
    const save_diag = self.diag;
    _ = self.advance(); // (
    var names: SmallVector(Name, 4) = .{};
    var ok = true;
    while (true) {
        // If-return shape: comptime-safe (see expr.zig).
        const name = self.parseName() catch |err| {
            if (err == error.OutOfMemory) return err;
            ok = false;
            break;
        };
        names.append(self.arena, name) catch |err| return err;
        if (!self.eat(.comma)) break;
    }
    if (ok and self.eat(.rparen) and self.atKw(.as)) {
        _ = self.advance();
        ct.as_columns = names;
        ct.as_query = try self.parseQuery();
        return true;
    }
    self.pos = save;
    self.diag = save_diag;
    return false;
}

pub fn parseTableOptions(self: anytype, ct: *ast.CreateTable) Error!void {
    var state: enum { first, after_option, after_comma } = .first;
    while (true) {
        const desc = @TypeOf(self.*).dialect_desc;
        const at_option = (desc.sqlite_fragments and (self.atKw(.without) or self.atKw(.strict))) or
            (desc.pg_fragments and (self.atKw(.on) or self.atWord("tablespace")));
        switch (state) {
            .first => if (!at_option) break,
            .after_option => {
                if (self.eat(.comma)) {
                    state = .after_comma;
                    continue;
                }
                break;
            },
            .after_comma => if (!at_option) {
                return self.fail(.unexpected_token, "table option");
            },
        }
        state = .after_option;
        if (self.eatWord("tablespace")) {
            ct.tablespace = try self.parseName();
            continue;
        }
        switch (self.curKw() orelse return self.fail(.unexpected_token, "table option")) {
            .without => {
                _ = self.advance();
                _ = try self.expectKw(.rowid, "ROWID");
                ct.without_rowid = true;
            },
            .strict => {
                _ = self.advance();
                ct.strict = true;
            },
            .on => {
                _ = self.advance();
                _ = try self.expectKw(.commit, "COMMIT");
                switch (self.curKw() orelse return self.fail(.unexpected_token, "PRESERVE ROWS, DELETE ROWS, or DROP")) {
                    .preserve => {
                        _ = self.advance();
                        _ = try self.expectKw(.rows, "ROWS");
                        ct.on_commit = .preserve_rows;
                    },
                    .delete => {
                        _ = self.advance();
                        _ = try self.expectKw(.rows, "ROWS");
                        ct.on_commit = .delete_rows;
                    },
                    .drop => {
                        _ = self.advance();
                        ct.on_commit = .drop;
                    },
                    else => return self.fail(.unexpected_token, "PRESERVE ROWS, DELETE ROWS, or DROP"),
                }
            },
            else => return self.fail(.unexpected_token, "table option"),
        }
    }
}

pub fn parseCreateIndex(self: anytype, unique: bool) Error!Statement {
    const start = try self.expectKw(.index, "INDEX");
    var ci: ast.CreateIndex = .{
        .span = start.span,
        .unique = unique,
        .if_not_exists = false,
        .name = null,
        .table = undefined,
        .columns = .{},
    };
    if (self.eatKw(.if_)) {
        _ = try self.expectKw(.not, "NOT");
        _ = try self.expectKw(.exists, "EXISTS");
        ci.if_not_exists = true;
    }
    if (!self.atKw(.on)) {
        ci.name = try self.parseQualifiedNameOrString();
    }
    _ = try self.expectKw(.on, "ON");
    ci.table = try self.parseQualifiedNameOrString();
    // Index access methods are a PostgreSQL form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.using)) {
        ci.method = try self.parseName();
    }
    _ = try self.expect(.lparen, "'('");
    ci.columns = try self.parseIndexedColumnList();
    _ = try self.expect(.rparen, "')'");
    // INCLUDE columns are a PostgreSQL form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.include)) {
        _ = try self.expect(.lparen, "'('");
        ci.include = try self.parseNameList(2);
        _ = try self.expect(.rparen, "')'");
    }
    if (self.eatKw(.where)) {
        ci.where = try self.parseExpr();
    }
    return .{ .span = start.span, .kind = .{ .create_index = ci } };
}

pub fn parseCreateView(self: anytype, temp: bool) Error!Statement {
    const start = try self.expectKw(.view, "VIEW");
    var cv: ast.CreateView = .{
        .span = start.span,
        .temp = temp,
        .if_not_exists = false,
        .name = undefined,
        .query = undefined,
    };
    if (self.eatKw(.if_)) {
        _ = try self.expectKw(.not, "NOT");
        _ = try self.expectKw(.exists, "EXISTS");
        cv.if_not_exists = true;
    }
    cv.name = try self.parseQualifiedNameOrString();
    if (self.eat(.lparen)) {
        cv.columns = try self.parseNameListOrString(4);
        _ = try self.expect(.rparen, "')'");
    }
    _ = try self.expectKw(.as, "AS");
    cv.query = try self.parseQuery();
    return .{ .span = start.span, .kind = .{ .create_view = cv } };
}

pub fn parseCreateTrigger(self: anytype, temp: bool) Error!Statement {
    const start = try self.expectKw(.trigger, "TRIGGER");
    var ct: ast.CreateTrigger = .{
        .span = start.span,
        .temp = temp,
        .if_not_exists = false,
        .name = undefined,
        .timing = undefined,
        .events = .{},
        .table = undefined,
        .body = undefined,
    };
    if (self.eatKw(.if_)) {
        _ = try self.expectKw(.not, "NOT");
        _ = try self.expectKw(.exists, "EXISTS");
        ct.if_not_exists = true;
    }
    ct.name = try self.parseQualifiedNameOrString();
    // SQLite makes the timing optional: an event keyword
    // directly after the name means BEFORE.
    switch (self.curKw() orelse return self.fail(.unexpected_token, "BEFORE, AFTER, INSTEAD OF, or trigger event")) {
        .before => {
            _ = self.advance();
            ct.timing = .before;
        },
        .after => {
            _ = self.advance();
            ct.timing = .after;
        },
        .instead => {
            _ = self.advance();
            _ = try self.expectKw(.of, "OF");
            ct.timing = .instead_of;
        },
        .insert, .update, .delete => {
            ct.timing = .before;
        },
        else => return self.fail(.unexpected_token, "BEFORE, AFTER, INSTEAD OF, or trigger event"),
    }
    var events: SmallVector(ast.CreateTrigger.Event, 2) = .{};
    while (true) {
        switch (self.curKw() orelse return self.fail(.unexpected_token, "INSERT, UPDATE, or DELETE")) {
            .insert => {
                _ = self.advance();
                try events.append(self.arena, .insert);
            },
            .delete => {
                _ = self.advance();
                try events.append(self.arena, .delete);
            },
            .update => {
                _ = self.advance();
                var cols: SmallVector(Name, 2) = .{};
                if (self.eatKw(.of)) cols = try self.parseNameListOrString(2);
                try events.append(self.arena, .{ .update = cols });
            },
            else => return self.fail(.unexpected_token, "INSERT, UPDATE, or DELETE"),
        }
        if (!self.eatKw(.or_)) break;
    }
    ct.events = events;
    _ = try self.expectKw(.on, "ON");
    ct.table = try self.parseQualifiedNameOrString();
    if (self.eatKw(.for_)) {
        _ = try self.expectKw(.each, "EACH");
        switch (self.curKw() orelse return self.fail(.unexpected_token, "ROW or STATEMENT")) {
            .row => {
                _ = self.advance();
                ct.for_each = .row;
            },
            .statement => {
                // FOR EACH STATEMENT is a PostgreSQL form.
                if (!@TypeOf(self.*).dialect_desc.pg_fragments)
                    return self.fail(.unexpected_token, "ROW");
                _ = self.advance();
                ct.for_each = .statement;
            },
            else => return self.fail(.unexpected_token, "ROW or STATEMENT"),
        }
    }
    if (self.eatKw(.when)) {
        ct.when = try self.parseExpr();
    }
    // EXECUTE FUNCTION bodies are a PostgreSQL form;
    // statement bodies are a SQLite form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.execute)) {
        var procedure = false;
        switch (self.curKw() orelse return self.fail(.unexpected_token, "FUNCTION or PROCEDURE")) {
            .function => {
                _ = self.advance();
                procedure = false;
            },
            .procedure => {
                _ = self.advance();
                procedure = true;
            },
            else => return self.fail(.unexpected_token, "FUNCTION or PROCEDURE"),
        }
        const fname = try self.parseQualifiedName();
        _ = try self.expect(.lparen, "'('");
        const res = try self.parseParenCommaList(*Expr, 2, @TypeOf(self.*).parseExpr, .rparen, "')'");
        const args = res.items;
        ct.body = .{ .execute = .{
            .procedure = procedure,
            .name = fname,
            .args = args,
        } };
    } else {
        if (!@TypeOf(self.*).dialect_desc.sqlite_fragments)
            return self.fail(.unexpected_token, "EXECUTE");
        _ = try self.expectKw(.begin, "BEGIN");
        const saved_trigger = self.in_trigger_body;
        self.in_trigger_body = true;
        defer self.in_trigger_body = saved_trigger;
        var stmts: SmallVector(Statement, 4) = .{};
        while (!self.atKw(.end)) {
            if (self.atEof()) return self.fail(.unexpected_eof, "END");
            try stmts.append(self.arena, try self.parseStatement());
            _ = try self.expect(.semicolon, "';'");
        }
        if (stmts.len == 0) {
            return self.fail(.unexpected_token, "trigger body statement");
        }
        _ = try self.expectKw(.end, "END");
        ct.body = .{ .statements = try self.finishList(Statement, 4, &stmts) };
    }
    return .{ .span = start.span, .kind = .{ .create_trigger = ct } };
}

pub fn parseCreateVirtualTable(self: anytype) Error!Statement {
    const start = try self.expectKw(.virtual, "VIRTUAL");
    _ = try self.expectKw(.table, "TABLE");
    var vt: ast.CreateVirtualTable = .{
        .span = start.span,
        .if_not_exists = false,
        .name = undefined,
        .module = undefined,
    };
    if (self.eatKw(.if_)) {
        _ = try self.expectKw(.not, "NOT");
        _ = try self.expectKw(.exists, "EXISTS");
        vt.if_not_exists = true;
    }
    vt.name = try self.parseQualifiedNameOrString();
    _ = try self.expectKw(.using, "USING");
    vt.module = try self.parseNameOrString();
    if (self.eat(.lparen)) {
        vt.args_present = true;
        vt.args = try self.parseVirtualTableArgs();
    }
    return .{ .span = start.span, .kind = .{ .create_virtual_table = vt } };
}

/// Scan the parenthesized module argument list of a CREATE
/// VIRTUAL TABLE. SQLite passes the arguments to the module
/// as strings, so the content is an arbitrary balanced
/// token sequence: top-level commas split arguments, and
/// each argument is stored as the raw source slice from its
/// first token to its last token (empty when the segment
/// holds no token). The opening parenthesis is already
/// consumed; the closing one is consumed here.
pub fn parseVirtualTableArgs(self: anytype) Error!SmallVector(ast.CreateVirtualTable.Arg, 4) {
    var args: SmallVector(ast.CreateVirtualTable.Arg, 4) = .{};
    var depth: usize = 0;
    var first: ?Token = null;
    var last: ?Token = null;
    while (true) {
        const t = self.cur();
        switch (t.kind) {
            .eof => return self.fail(.unexpected_token, "')'"),
            .rparen => {
                if (depth == 0) {
                    _ = self.advance();
                    try appendVirtualTableArg(self, &args, first, last, t.span);
                    return args;
                }
                depth -= 1;
                if (first == null) first = t;
                last = t;
                _ = self.advance();
            },
            .lparen => {
                depth += 1;
                if (first == null) first = t;
                last = t;
                _ = self.advance();
            },
            .comma => {
                if (depth == 0) {
                    _ = self.advance();
                    try appendVirtualTableArg(self, &args, first, last, t.span);
                    first = null;
                    last = null;
                } else {
                    if (first == null) first = t;
                    last = t;
                    _ = self.advance();
                }
            },
            else => {
                if (first == null) first = t;
                last = t;
                _ = self.advance();
            },
        }
    }
}

fn appendVirtualTableArg(
    self: anytype,
    args: *SmallVector(ast.CreateVirtualTable.Arg, 4),
    first: ?Token,
    last: ?Token,
    empty_span: Span,
) Error!void {
    if (first) |f| {
        const l = last.?;
        try args.append(self.arena, .{
            .span = f.span.join(l.span),
            .text = self.source[f.span.start..l.span.end()],
        });
    } else {
        try args.append(self.arena, .{ .span = empty_span, .text = "" });
    }
}

pub fn parseCreate(self: anytype) Error!Statement {
    _ = try self.expectKw(.create, "CREATE");
    const scoped = self.eatKw(.global) or self.eatKw(.local);
    var temp = false;
    if (self.eatKw(.temp) or self.eatKw(.temporary)) temp = true;
    if (self.atKw(.table)) return try self.parseCreateTable(temp);
    if (self.atKw(.view)) return try self.parseCreateView(temp);
    if (self.atKw(.trigger)) return try self.parseCreateTrigger(temp);
    // CREATE VIRTUAL TABLE is a SQLite form.
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments and self.atKw(.virtual)) {
        // SQLite rejects CREATE TEMP VIRTUAL TABLE; a
        // temporary virtual table is created through the
        // temp schema qualifier instead.
        if (temp or scoped) return self.fail(.unexpected_token, "TABLE, INDEX, VIEW, or TRIGGER");
        return try self.parseCreateVirtualTable();
    }
    const unique = self.eatKw(.unique);
    if (self.atKw(.index)) return try self.parseCreateIndex(unique);
    return self.fail(.unexpected_token, "TABLE, INDEX, VIEW, or TRIGGER");
}

pub fn parseDrop(self: anytype) Error!Statement {
    const start = try self.expectKw(.drop, "DROP");
    var kind: @FieldType(ast.Drop, "kind") = undefined;
    switch (self.curKw() orelse return self.fail(.unexpected_token, "TABLE, INDEX, VIEW, or TRIGGER")) {
        .table => {
            _ = self.advance();
            kind = .table;
        },
        .index => {
            _ = self.advance();
            kind = .index;
        },
        .view => {
            _ = self.advance();
            kind = .view;
        },
        .trigger => {
            _ = self.advance();
            kind = .trigger;
        },
        else => return self.fail(.unexpected_token, "TABLE, INDEX, VIEW, or TRIGGER"),
    }
    var if_exists = false;
    if (self.eatKw(.if_)) {
        _ = try self.expectKw(.exists, "EXISTS");
        if_exists = true;
    }
    const names = try self.parseCommaList(QualifiedName, 2, @TypeOf(self.*).parseQualifiedNameOrString);
    var on_table: ?QualifiedName = null;
    // DROP TRIGGER ... ON table is a PostgreSQL form.
    if (kind == .trigger and @TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.on)) {
        on_table = try self.parseQualifiedNameOrString();
    }
    var behavior: @FieldType(ast.Drop, "behavior") = null;
    // CASCADE / RESTRICT behaviors are PostgreSQL forms.
    if (@TypeOf(self.*).dialect_desc.pg_fragments) self.parseOptBehavior(&behavior);
    return .{
        .span = start.span,
        .kind = .{ .drop = .{
            .span = start.span,
            .kind = kind,
            .if_exists = if_exists,
            .names = names,
            .on_table = on_table,
            .behavior = behavior,
        } },
    };
}

pub fn parseAlterTable(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = try self.expectKw(.table, "TABLE");
    var if_exists = false;
    // ALTER TABLE IF EXISTS is a PostgreSQL form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.if_)) {
        _ = try self.expectKw(.exists, "EXISTS");
        if_exists = true;
    }
    const name = try self.parseQualifiedNameOrString();
    const actions = try self.parseCommaList(ast.AlterTable.Action, 1, @TypeOf(self.*).parseAlterAction);
    return .{
        .span = start.span,
        .kind = .{ .alter_table = .{
            .span = start.span,
            .if_exists = if_exists,
            .name = name,
            .actions = actions,
        } },
    };
}

pub fn parseAlterAction(self: anytype) Error!ast.AlterTable.Action {
    if (self.eatKw(.add)) {
        // ADD table-constraint is a PostgreSQL form.
        if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atTableConstraintStart()) {
            return .{ .add_constraint = try self.parseTableConstraint() };
        }
        _ = self.eatKw(.column);
        var if_not_exists = false;
        if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.if_)) {
            _ = try self.expectKw(.not, "NOT");
            _ = try self.expectKw(.exists, "EXISTS");
            if_not_exists = true;
        }
        const col = try self.parseColumnDef();
        return .{ .add_column = .{ .if_not_exists = if_not_exists, .column = col } };
    }
    if (self.eatKw(.drop)) {
        // DROP CONSTRAINT is a PostgreSQL form.
        if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.constraint)) {
            var if_exists = false;
            if (self.eatKw(.if_)) {
                _ = try self.expectKw(.exists, "EXISTS");
                if_exists = true;
            }
            const cname = try self.parseName();
            var behavior: @FieldType(ast.AlterTable.DropConstraint, "behavior") = null;
            self.parseOptBehavior(&behavior);
            return .{ .drop_constraint = .{ .if_exists = if_exists, .name = cname, .behavior = behavior } };
        }
        _ = self.eatKw(.column);
        var if_exists = false;
        if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.if_)) {
            _ = try self.expectKw(.exists, "EXISTS");
            if_exists = true;
        }
        const cname = try self.parseNameOrString();
        var behavior: @FieldType(ast.AlterTable.DropColumn, "behavior") = null;
        if (@TypeOf(self.*).dialect_desc.pg_fragments) self.parseOptBehavior(&behavior);
        return .{ .drop_column = .{ .if_exists = if_exists, .name = cname, .behavior = behavior } };
    }
    if (self.eatKw(.rename)) {
        if (self.eatKw(.to)) {
            return .{ .rename_to = try self.parseNameOrString() };
        }
        _ = self.eatKw(.column);
        const from = try self.parseNameOrString();
        _ = try self.expectKw(.to, "TO");
        const to = try self.parseNameOrString();
        return .{ .rename_column = .{ .from = from, .to = to } };
    }
    // ALTER COLUMN actions are PostgreSQL forms.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.alter)) {
        _ = self.eatKw(.column);
        const cname = try self.parseName();
        if (self.eatKw(.set)) {
            if (self.eatKw(.data)) {
                _ = try self.expectKw(.type, "TYPE");
                const ty = try self.parseTypeName(true, .cast_operator);
                var using: ?*Expr = null;
                if (self.eatKw(.using)) using = try self.parseExpr();
                return .{ .alter_column = .{ .name = cname, .action = .{ .set_type = .{ .type_name = ty, .using = using } } } };
            }
            if (self.eatKw(.default)) {
                return .{ .alter_column = .{ .name = cname, .action = .{ .set_default = try self.parseExpr() } } };
            }
            if (self.eatKw(.not)) {
                _ = try self.expectKw(.null, "NULL");
                return .{ .alter_column = .{ .name = cname, .action = .set_not_null } };
            }
            return self.fail(.unexpected_token, "DATA TYPE, DEFAULT, or NOT NULL");
        }
        if (self.eatKw(.drop)) {
            if (self.eatKw(.default)) {
                return .{ .alter_column = .{ .name = cname, .action = .drop_default } };
            }
            if (self.eatKw(.not)) {
                _ = try self.expectKw(.null, "NULL");
                return .{ .alter_column = .{ .name = cname, .action = .drop_not_null } };
            }
            return self.fail(.unexpected_token, "DEFAULT or NOT NULL");
        }
        if (self.eatKw(.type)) {
            const ty = try self.parseTypeName(true, .cast_operator);
            var using: ?*Expr = null;
            if (self.eatKw(.using)) using = try self.parseExpr();
            return .{ .alter_column = .{ .name = cname, .action = .{ .set_type = .{ .type_name = ty, .using = using } } } };
        }
        return self.fail(.unexpected_token, "SET, DROP, or TYPE");
    }
    return self.fail(.unexpected_token, "ADD, DROP, RENAME, or ALTER");
}

// -- transactions and misc statements -----------------------------------

/// Keywords that may appear inside a type name. Most type
/// words (INT, VARCHAR, DOUBLE, INTERVAL, ...) are ordinary
/// identifiers and continue a type name automatically; only
/// WITH and WITHOUT (TIMESTAMP WITH TIME ZONE) are keywords.
pub fn isTypeWord(kw: Keyword) bool {
    return switch (kw) {
        .with, .without => true,
        else => false,
    };
}

/// Parse a type name. When `required` is false an empty type
/// (zero words) is returned instead of an error.
pub fn parseTypeParam(self: anytype) Error!i64 {
    const neg = self.eat(.minus);
    _ = self.eat(.plus);
    const n = try self.expect(.number, "type parameter");
    var value = std.fmt.parseInt(i64, n.text, 10) catch
        return self.failAt(n.span, .invalid_number, "integer type parameter");
    if (neg) value = -value;
    return value;
}

/// How a type name's words are gated. In a column
/// definition the name stops at constraint starters; in
/// CAST and ALTER TYPE it follows SQLite's typename rule
/// (a sequence of fallback identifiers); in typed-literal
/// speculation only known type words continue the name, so
/// an expression keyword such as LIKE is never swallowed.
pub const TypeNameMode = enum { column_def, type_name, typed_literal, cast_operator };

/// Keywords that start join syntax; SQLite's typename
/// rule rejects them as type words, as it does for
/// collation names.
/// True when the current GENERATED starts a generated
/// clause: GENERATED ALWAYS AS, GENERATED AS (, or
/// GENERATED BY DEFAULT AS IDENTITY. Otherwise
/// GENERATED is an ordinary type word.
pub fn atGeneratedClause(self: anytype) bool {
    if (!self.atKw(.generated)) return false;
    if (self.peekKw(1) == .always) return self.peekKw(2) == .as;
    if (self.peekKw(1) == .as) return self.peek(2).kind == .lparen;
    if (self.peekKw(1) == .by) {
        return self.peekKw(2) == .default and self.peekKw(3) == .as and
            self.peekKw(4) == .identity;
    }
    return false;
}

fn isJoinKeyword(kw: lexer.Keyword) bool {
    return switch (kw) {
        .cross, .full, .indexed, .inner, .left, .natural, .outer, .right => true,
        else => false,
    };
}

pub fn parseTypeName(self: anytype, required: bool, mode: TypeNameMode) Error!ast.TypeName {
    var names: SmallVector(Name, 2) = .{};
    var span: Span = self.cur().span;
    while (true) {
        const t = self.cur();
        if (t.kind == .word) {
            // A keyword continues a type name only when it is a
            // type word (DOUBLE PRECISION, TIMESTAMP WITH TIME
            // ZONE, INTERVAL, ...). Any other keyword ends the
            // type name, so expression keywords such as LIKE
            // are never swallowed by typed-literal speculation.
            if (self.curKw()) |kw| {
                const continues = switch (mode) {
                    .typed_literal => isTypeWord(kw),
                    .type_name => !@TypeOf(self.*).isHardReserved(kw) and !isJoinKeyword(kw),
                    .column_def => !@TypeOf(self.*).isHardReserved(kw) and !isJoinKeyword(kw) and
                        (kw != .generated or !self.atGeneratedClause()),
                    // After :: the type name follows
                    // PostgreSQL rules: plain type words
                    // plus WITH, WITHOUT, and interval TO.
                    // Other keywords end the name, so
                    // "x::INT WINDOW ..." keeps its clause.
                    .cast_operator => isTypeWord(kw) or kw == .to,
                };
                if (!continues) break;
            }
            if (names.len > 0 and self.atWord("array")) break;
            _ = self.advance();
            try names.append(self.arena, try self.internName(t.span, t.text));
            span = if (names.len == 1) t.span else span.join(t.span);
            if (self.at(.dot) and (self.peek(1).kind == .word or
                self.peek(1).kind == .quoted_ident or self.peek(1).kind == .backtick_ident))
            {
                _ = self.advance();
            }
            continue;
        }
        if (t.kind == .quoted_ident or t.kind == .backtick_ident) {
            try names.append(self.arena, try self.parseName());
            span = span.join(names.constItems()[names.len - 1].span);
            continue;
        }
        if (t.kind == .string and mode != .typed_literal) {
            // SQLite type names are nm sequences, and nm
            // includes string literals. A typed literal
            // keeps its string as the literal value.
            try names.append(self.arena, try self.parseNameOrString());
            span = span.join(names.constItems()[names.len - 1].span);
            continue;
        }
        break;
    }
    if (names.len == 0) {
        if (required) return self.fail(.expected_identifier, "type name");
        return .{ .span = self.cur().span, .names = .{} };
    }
    var params: SmallVector(i64, 2) = .{};
    if (self.eat(.lparen)) {
        params = try self.parseCommaList(i64, 2, @TypeOf(self.*).parseTypeParam);
        const close = try self.expect(.rparen, "')'");
        span = span.join(close.span);
    }
    var dims: SmallVector(?i64, 1) = .{};
    // Array dimensions are a PostgreSQL type form;
    // SQLite type names stop at the bracket.
    while (@TypeOf(self.*).dialect_desc.pg_fragments) {
        if (self.at(.lbracket)) {
            _ = self.advance();
            var dim: ?i64 = null;
            if (self.at(.number)) {
                const n = self.advance();
                dim = std.fmt.parseInt(i64, n.text, 10) catch
                    return self.failAt(n.span, .invalid_number, "");
            }
            const close = try self.expect(.rbracket, "']'");
            span = span.join(close.span);
            try dims.append(self.arena, dim);
            continue;
        }
        if (self.eatWord("array")) {
            var dim: ?i64 = null;
            if (self.eat(.lbracket)) {
                if (self.at(.number)) {
                    const n = self.advance();
                    dim = std.fmt.parseInt(i64, n.text, 10) catch
                        return self.failAt(n.span, .invalid_number, "");
                }
                _ = try self.expect(.rbracket, "']'");
            }
            try dims.append(self.arena, dim);
            continue;
        }
        break;
    }
    return .{
        .span = span,
        .names = names,
        .params = params,
        .array_dims = dims,
    };
}
