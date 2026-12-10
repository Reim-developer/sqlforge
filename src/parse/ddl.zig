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
    // Optional operator class name (PostgreSQL).
    if (self.atOpclassStart()) {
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
    const table = try self.parseQualifiedName();
    var fk: ast.ForeignKey = .{ .span = start_span, .table = table };
    if (self.eat(.lparen)) {
        fk.columns = try self.parseNameList(4);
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
        if (self.eatKw(.not)) {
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
            if (self.eatKw(.autoincrement)) pk.autoincrement = true;
            c.kind = .{ .primary_key = pk };
        },
        .not => {
            _ = self.advance();
            _ = try self.expectKw(.null, "NULL");
            var nn: ast.ColumnConstraint.NotNull = .{};
            if (self.eatKw(.on)) {
                _ = try self.expectKw(.conflict, "CONFLICT");
                nn.conflict = try self.parseConflictAlgo() orelse
                    return self.fail(.unexpected_token, "conflict algorithm");
            }
            c.kind = .{ .not_null = nn };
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
            c.kind = .{ .collate = try self.parseNameLoose() };
        },
        .generated => {
            _ = self.advance();
            c.kind = .{ .generated = try self.parseGenerated() };
        },
        else => return self.fail(.unexpected_token, "column constraint"),
    }
    return c;
}

pub fn parseDefaultExpr(self: anytype) Error!*Expr {
    // SQLite: signed number, literal, keyword constant, or a
    // parenthesized expression. PostgreSQL: a b_expr. Parse a
    // full expression; constraint keywords stop it naturally
    // because they are not operators.
    return try self.parseExprBp(0);
}

pub fn parseGenerated(self: anytype) Error!ast.ColumnConstraint.Generated {
    if (self.curKw()) |gen_kw| switch (gen_kw) {
        .always => {
            _ = self.advance();
            if (self.eatKw(.as)) {
                if (self.eatKw(.identity)) {
                    return .{ .identity_always = try self.parseSequenceOptions() };
                }
                _ = try self.expect(.lparen, "'('");
                const e = try self.parseExpr();
                _ = try self.expect(.rparen, "')'");
                if (self.eatKw(.stored)) return .{ .stored = e };
                if (self.eatKw(.virtual)) return .{ .virtual = e };
                return .{ .virtual = e };
            }
            return self.fail(.unexpected_token, "AS");
        },
        .by => {
            _ = self.advance();
            _ = try self.expectKw(.default, "DEFAULT");
            _ = try self.expectKw(.as, "AS");
            _ = try self.expectKw(.identity, "IDENTITY");
            return .{ .identity_by_default = try self.parseSequenceOptions() };
        },
        else => {},
    };
    // SQLite short form: AS (expr) [STORED|VIRTUAL].
    _ = try self.expectKw(.as, "AS");
    _ = try self.expect(.lparen, "'('");
    const e = try self.parseExpr();
    _ = try self.expect(.rparen, "')'");
    if (self.eatKw(.stored)) return .{ .stored = e };
    _ = self.eatKw(.virtual);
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
    const name = try self.parseName();
    var def: ast.ColumnDef = .{ .span = name.span, .name = name, .type_name = null };
    const ty = try self.parseTypeName(false);
    if (ty.names.len > 0) def.type_name = ty;
    var constraints: SmallVector(ast.ColumnConstraint, 2) = .{};
    while (true) {
        var cname: ?Name = null;
        if (self.eatKw(.constraint)) {
            cname = try self.parseNameLoose();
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
            => try constraints.append(self.arena, try self.parseColumnConstraint(cname)),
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
        c.name = try self.parseNameLoose();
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
            c.kind = .{ .check = e };
        },
        .foreign => {
            _ = self.advance();
            _ = try self.expectKw(.key, "KEY");
            _ = try self.expect(.lparen, "'('");
            const cols = try self.parseNameList(2);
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
    ct.name = try self.parseQualifiedName();
    if (self.at(.lparen)) {
        // Column list, or column names for AS SELECT.
        const save = self.pos;
        if (try self.tryParseAsColumns(&ct)) {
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
        const name = self.parseNameLoose() catch |err| {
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
    options: while (true) {
        if (self.eatWord("tablespace")) {
            ct.tablespace = try self.parseNameLoose();
            _ = self.eat(.comma);
            continue;
        }
        switch (self.curKw() orelse break :options) {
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
            else => break :options,
        }
        _ = self.eat(.comma);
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
        ci.name = try self.parseQualifiedName();
    }
    _ = try self.expectKw(.on, "ON");
    ci.table = try self.parseQualifiedName();
    if (self.eatKw(.using)) {
        ci.method = try self.parseNameLoose();
    }
    _ = try self.expect(.lparen, "'('");
    ci.columns = try self.parseIndexedColumnList();
    _ = try self.expect(.rparen, "')'");
    if (self.eatKw(.include)) {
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
    cv.name = try self.parseQualifiedName();
    if (self.eat(.lparen)) {
        cv.columns = try self.parseNameList(4);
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
    ct.name = try self.parseQualifiedName();
    switch (self.curKw() orelse return self.fail(.unexpected_token, "BEFORE, AFTER, or INSTEAD OF")) {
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
        else => return self.fail(.unexpected_token, "BEFORE, AFTER, or INSTEAD OF"),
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
                if (self.eatKw(.of)) cols = try self.parseNameList(2);
                try events.append(self.arena, .{ .update = cols });
            },
            else => return self.fail(.unexpected_token, "INSERT, UPDATE, or DELETE"),
        }
        if (!self.eatKw(.or_)) break;
    }
    ct.events = events;
    _ = try self.expectKw(.on, "ON");
    ct.table = try self.parseQualifiedName();
    if (self.eatKw(.for_)) {
        _ = try self.expectKw(.each, "EACH");
        switch (self.curKw() orelse return self.fail(.unexpected_token, "ROW or STATEMENT")) {
            .row => {
                _ = self.advance();
                ct.for_each = .row;
            },
            .statement => {
                _ = self.advance();
                ct.for_each = .statement;
            },
            else => return self.fail(.unexpected_token, "ROW or STATEMENT"),
        }
    }
    if (self.eatKw(.when)) {
        ct.when = try self.parseExpr();
    }
    if (self.eatKw(.execute)) {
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
        _ = try self.expectKw(.begin, "BEGIN");
        var stmts: SmallVector(Statement, 4) = .{};
        while (!self.atKw(.end)) {
            while (self.eat(.semicolon)) {}
            if (self.atKw(.end)) break;
            if (self.atEof()) return self.fail(.unexpected_eof, "END");
            try stmts.append(self.arena, try self.parseStatement());
            if (!self.at(.semicolon) and !self.atKw(.end)) {
                return self.fail(.unexpected_token, "';' or END");
            }
        }
        _ = try self.expectKw(.end, "END");
        ct.body = .{ .statements = try self.finishList(Statement, 4, &stmts) };
    }
    return .{ .span = start.span, .kind = .{ .create_trigger = ct } };
}

pub fn parseCreate(self: anytype) Error!Statement {
    _ = try self.expectKw(.create, "CREATE");
    _ = self.eatKw(.global) or self.eatKw(.local);
    var temp = false;
    if (self.eatKw(.temp) or self.eatKw(.temporary)) temp = true;
    if (self.atKw(.table)) return try self.parseCreateTable(temp);
    if (self.atKw(.view)) return try self.parseCreateView(temp);
    if (self.atKw(.trigger)) return try self.parseCreateTrigger(temp);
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
    const names = try self.parseCommaList(QualifiedName, 2, @TypeOf(self.*).parseQualifiedName);
    var on_table: ?QualifiedName = null;
    if (kind == .trigger and self.eatKw(.on)) {
        on_table = try self.parseQualifiedName();
    }
    var behavior: @FieldType(ast.Drop, "behavior") = null;
    self.parseOptBehavior(&behavior);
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
    if (self.eatKw(.if_)) {
        _ = try self.expectKw(.exists, "EXISTS");
        if_exists = true;
    }
    const name = try self.parseQualifiedName();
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
        if (self.atTableConstraintStart()) {
            return .{ .add_constraint = try self.parseTableConstraint() };
        }
        _ = self.eatKw(.column);
        var if_not_exists = false;
        if (self.eatKw(.if_)) {
            _ = try self.expectKw(.not, "NOT");
            _ = try self.expectKw(.exists, "EXISTS");
            if_not_exists = true;
        }
        const col = try self.parseColumnDef();
        return .{ .add_column = .{ .if_not_exists = if_not_exists, .column = col } };
    }
    if (self.eatKw(.drop)) {
        if (self.eatKw(.constraint)) {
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
        if (self.eatKw(.if_)) {
            _ = try self.expectKw(.exists, "EXISTS");
            if_exists = true;
        }
        const cname = try self.parseName();
        var behavior: @FieldType(ast.AlterTable.DropColumn, "behavior") = null;
        self.parseOptBehavior(&behavior);
        return .{ .drop_column = .{ .if_exists = if_exists, .name = cname, .behavior = behavior } };
    }
    if (self.eatKw(.rename)) {
        if (self.eatKw(.to)) {
            return .{ .rename_to = try self.parseName() };
        }
        _ = self.eatKw(.column);
        const from = try self.parseName();
        _ = try self.expectKw(.to, "TO");
        const to = try self.parseName();
        return .{ .rename_column = .{ .from = from, .to = to } };
    }
    if (self.eatKw(.alter)) {
        _ = self.eatKw(.column);
        const cname = try self.parseName();
        if (self.eatKw(.set)) {
            if (self.eatKw(.data)) {
                _ = try self.expectKw(.type, "TYPE");
                const ty = try self.parseTypeName(true);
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
            const ty = try self.parseTypeName(true);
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

pub fn parseTypeName(self: anytype, required: bool) Error!ast.TypeName {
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
                if (!isTypeWord(kw)) break;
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
    while (true) {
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
