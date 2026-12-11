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
        // PostgreSQL form; SQLite rejects it.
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
                // Further table constraints may follow
                // without a comma (a trailing CONSTRAINT
                // name, or a second constraint).
                while (self.atTableConstraintStart()) {
                    try constraints.append(self.arena, try self.parseTableConstraint());
                }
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
        // SQLite table options are names; an unknown
        // option is a semantic error, not a syntax
        // error, so any name starts an option.
        const at_option = (desc.sqlite_fragments and self.atNameStart()) or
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
        if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatWord("tablespace")) {
            ct.tablespace = try self.parseName();
            continue;
        }
        switch (self.curKw() orelse {
            // An unknown bare table option: SQLite
            // reports it semantically.
            _ = try self.parseName();
            continue;
        }) {
            .without => {
                _ = self.advance();
                const opt_name = try self.parseName();
                if (std.ascii.eqlIgnoreCase(self.interner.str(opt_name.id), "rowid")) {
                    ct.without_rowid = true;
                }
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
            else => {
                // An unknown table option name.
                if (!desc.sqlite_fragments) return self.fail(.unexpected_token, "table option");
                _ = try self.parseName();
            },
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
    } else if (!@TypeOf(self.*).dialect_desc.pg_fragments) {
        // SQLite requires an index name.
        return self.fail(.unexpected_token, "index name");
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
    // SQLite accepts a trigger with no name.
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments and
        (self.atKw(.before) or self.atKw(.after) or self.atKw(.instead) or
            self.atKw(.insert) or self.atKw(.update) or self.atKw(.delete)))
    {
        ct.name = .{ .span = start.span, .parts = .{} };
    } else {
        ct.name = try self.parseQualifiedNameOrString();
    }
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
