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

/// Parse one LIKE source_table element with its
/// INCLUDING / EXCLUDING options.
pub fn parseLikeSource(self: anytype) Error!ast.CreateTable.LikeSource {
    const start = try self.expectKw(.like, "LIKE");
    var source: ast.CreateTable.LikeSource = .{
        .span = start.span,
        .name = try self.parsePgQualifiedName(),
    };
    while (self.atWord("including") or self.atWord("excluding")) {
        const including = self.atWord("including");
        _ = self.advance();
        const what_tok = self.cur();
        var lower_buf: [16]u8 = undefined;
        if (what_tok.text.len > lower_buf.len)
            return self.fail(.unexpected_token, "LIKE option");
        const what = std.meta.stringToEnum(
            @FieldType(ast.CreateTable.LikeSource.Option, "what"),
            std.ascii.lowerString(&lower_buf, what_tok.text),
        ) orelse return self.fail(.unexpected_token, "LIKE option");
        _ = self.advance();
        try source.options.append(self.arena, .{
            .including = including,
            .what = what,
        });
    }
    source.span = start.span.join(self.tokens[self.pos - 1].span);
    return source;
}

pub fn parseCreateTable(self: anytype, temp: bool, unlogged: bool) Error!Statement {
    const start = try self.expectKw(.table, "TABLE");
    var ct: ast.CreateTable = .{
        .span = start.span,
        .temp = temp,
        .if_not_exists = false,
        .name = undefined,
        .unlogged = unlogged,
    };
    ct.if_not_exists = try self.eatIfNotExists();
    ct.name = try self.parseQualifiedNameOrString();
    const pg = @TypeOf(self.*).dialect_desc.pg_fragments;
    const mysql = @TypeOf(self.*).dialect_desc.mysql_fragments;
    if (mysql and self.eatKw(.like)) {
        ct.mysql_like = try self.parseQualifiedNameOrString();
        return .{ .span = start.span, .kind = .{ .create_table = try self.create(ast.CreateTable, ct) } };
    }
    // CREATE TABLE name PARTITION OF parent ... is a
    // PostgreSQL form.
    if (pg and self.atKw(.partition) and self.peekKw(1) == .of) {
        ct.partition_of = try self.create(ast.PartitionOf, try self.parsePartitionOf());
        try self.parsePgTableTail(&ct, true, false);
        return .{ .span = start.span, .kind = .{ .create_table = try self.create(ast.CreateTable, ct) } };
    }
    // CREATE TABLE name OF type ... is the
    // PostgreSQL typed-table form.
    if (pg and self.atKw(.of)) {
        ct.of_type = try self.create(ast.OfType, try self.parseOfType());
        try self.parsePgTableTail(&ct, true, false);
        return .{ .span = start.span, .kind = .{ .create_table = try self.create(ast.CreateTable, ct) } };
    }
    if (self.at(.lparen)) {
        // Column list, or column names for AS SELECT.
        const save = self.saveState();
        // A column-name list before AS SELECT is a
        // PostgreSQL form; SQLite rejects it.
        if (pg and try self.tryParseAsColumns(&ct)) {
            return .{ .span = start.span, .kind = .{ .create_table = try self.create(ast.CreateTable, ct) } };
        }
        self.restoreState(save);
        _ = self.advance(); // (
        // PostgreSQL accepts an empty column list.
        if (!(pg and self.at(.rparen))) {
            while (true) {
                if (pg and self.atKw(.like)) {
                    try ct.like_sources.append(self.arena, try self.parseLikeSource());
                } else if (self.atTableConstraintStart()) {
                    try ct.constraints.append(self.arena, try self.parseTableConstraint());
                    // Further table constraints may follow
                    // without a comma (a trailing CONSTRAINT
                    // name, or a second constraint).
                    while (self.atTableConstraintStart()) {
                        try ct.constraints.append(self.arena, try self.parseTableConstraint());
                    }
                } else {
                    try ct.columns.append(self.arena, try self.parseColumnDef());
                }
                if (!self.eat(.comma)) break;
            }
        }
        _ = try self.expect(.rparen, "')'");
        if (pg) {
            try self.parsePgTableTail(&ct, true, true);
        } else if (mysql) {
            ct.mysql_options = try self.parseMysqlTableOptions();
            ct.mysql_partition_options = try self.parseMysqlPartitionOptions();
            if (self.eatKw(.as)) {
                ct.as_query = try self.parseQuery();
            } else if (self.atKw(.select) or self.atKw(.with)) {
                ct.as_query = try self.parseQuery();
            }
        } else {
            try self.parseTableOptions(&ct);
        }
        return .{ .span = start.span, .kind = .{ .create_table = try self.create(ast.CreateTable, ct) } };
    }
    if (pg) {
        // No column list: the CREATE TABLE AS form.
        // USING, WITH, WITHOUT OIDS, ON COMMIT, and
        // TABLESPACE may precede AS; INHERITS and
        // PARTITION BY belong to the parenthesized
        // element form, and a tail with no AS query
        // is a syntax error in PostgreSQL.
        try self.parsePgTableTail(&ct, false, false);
        if (self.eatKw(.as)) {
            try self.parseCreateTableAsSource(&ct);
            return .{ .span = start.span, .kind = .{ .create_table = try self.create(ast.CreateTable, ct) } };
        }
        return self.fail(.unexpected_token, "'(' or AS");
    }
    if (mysql) {
        ct.mysql_options = try self.parseMysqlTableOptions();
        ct.mysql_partition_options = try self.parseMysqlPartitionOptions();
    }
    if (self.eatKw(.as)) {
        ct.as_query = try self.parseQuery();
        return .{ .span = start.span, .kind = .{ .create_table = try self.create(ast.CreateTable, ct) } };
    }
    if (mysql and (self.atKw(.select) or self.atKw(.with))) {
        ct.as_query = try self.parseQuery();
        return .{ .span = start.span, .kind = .{ .create_table = try self.create(ast.CreateTable, ct) } };
    }
    return self.fail(.unexpected_token, "'(' or AS");
}

/// Parse the source of CREATE TABLE AS after the AS
/// keyword: an EXECUTE prepared statement or a
/// query, then the optional WITH [NO] DATA tail.
pub fn parseCreateTableAsSource(self: anytype, ct: *ast.CreateTable) Error!void {
    if (self.atKw(.execute)) {
        const stmt = try self.parseExecute();
        ct.as_execute = stmt.kind.execute_stmt;
    } else {
        ct.as_query = try self.parseQuery();
    }
    ct.with_data = try self.parseWithDataOpt();
}

/// Parse the optional WITH [NO] DATA tail. A WITH
/// that does not start the tail is left for the
/// caller to reject as trailing input.
pub fn parseWithDataOpt(self: anytype) Error!?bool {
    if (!self.atKw(.with)) return null;
    if (self.peekWordIs(1, "data")) {
        _ = self.advance();
        _ = self.advance();
        return true;
    }
    if (self.peekWordIs(1, "no") and self.peekWordIs(2, "data")) {
        _ = self.advance();
        _ = self.advance();
        _ = self.advance();
        return false;
    }
    return null;
}

/// Parse the PostgreSQL CREATE TABLE tail in grammar
/// order: [INHERITS (...)] [PARTITION BY ...]
/// [USING method] [WITH (...) | WITHOUT OIDS]
/// [ON COMMIT ...] [TABLESPACE name]. Each clause
/// is optional; a clause out of order is left for
/// the caller to reject as trailing input, matching
/// the PostgreSQL syntax error. INHERITS is admitted
/// only after the parenthesized element list.
pub fn parsePgTableTail(self: anytype, ct: *ast.CreateTable, allow_partition_by: bool, allow_inherits: bool) Error!void {
    if (allow_inherits and self.eatWord("inherits")) {
        _ = try self.expect(.lparen, "'('");
        ct.inherits = try self.parseCommaList(QualifiedName, 2, @TypeOf(self.*).parseQualifiedName);
        _ = try self.expect(.rparen, "')'");
    }
    if (allow_partition_by and self.atKw(.partition) and self.peekKw(1) == .by) {
        ct.partition_by = try self.create(ast.PartitionSpec, try self.parsePartitionSpec());
    }
    if (self.eatKw(.using)) {
        ct.access_method = try self.parseName();
    }
    if (self.atKw(.with) and self.peek(1).kind == .lparen) {
        _ = self.advance();
        _ = self.advance();
        ct.storage_present = true;
        ct.storage_params = try self.parseCommaList(ast.StorageParam, 4, @TypeOf(self.*).parseStorageParam);
        _ = try self.expect(.rparen, "')'");
    } else if (self.atKw(.without) and self.peekWordIs(1, "oids")) {
        _ = self.advance();
        _ = self.advance();
        ct.without_oids = true;
    }
    if (self.eatKw(.on)) {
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
    }
    if (self.eatWord("tablespace")) {
        ct.tablespace = try self.parseName();
    }
}

pub fn parseStorageParam(self: anytype) Error!ast.StorageParam {
    const name = try self.parseQualifiedNameLoose();
    var param: ast.StorageParam = .{ .span = name.span, .name = name };
    if (self.eat(.eq)) {
        // A bare keyword value (check_option =
        // local) is a name, not an expression.
        const saved = self.saveState();
        if (self.parseExpr()) |expr| {
            param.value = expr;
        } else |_| {
            self.restoreState(saved);
            const value_name = try self.parseNameLoose();
            var qn: ast.QualifiedName = .{
                .span = value_name.span,
                .parts = .{},
            };
            try qn.parts.append(self.arena, value_name);
            param.value = try self.makeExpr(value_name.span, .{ .column = qn });
        }
    }
    return param;
}

/// Parse PARTITION BY strategy (key, ...). The
/// strategy name is carried as written for an
/// unrecognized name, which PostgreSQL rejects
/// semantically rather than in the grammar.
pub fn parsePartitionSpec(self: anytype) Error!ast.PartitionSpec {
    const start = try self.expectKw(.partition, "PARTITION");
    _ = try self.expectKw(.by, "BY");
    var spec: ast.PartitionSpec = .{
        .span = start.span,
        .strategy = undefined,
        .keys = .{},
    };
    if (self.eatKw(.range)) {
        spec.strategy = .range;
    } else if (self.eatWord("list")) {
        spec.strategy = .list;
    } else if (self.eatWord("hash")) {
        spec.strategy = .hash;
    } else {
        spec.strategy = .{ .other = try self.parseName() };
    }
    _ = try self.expect(.lparen, "'('");
    spec.keys = try self.parseCommaList(ast.IndexedColumn, 2, @TypeOf(self.*).parsePartitionKey);
    _ = try self.expect(.rparen, "')'");
    return spec;
}

/// Parse one partition key: a column name or a
/// parenthesized expression, with an optional
/// COLLATE clause and operator class. Sort order
/// is not part of the grammar and is not consumed.
pub fn parsePartitionKey(self: anytype) Error!ast.IndexedColumn {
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
    if ((col.kind == .column or parenthesized or inner.kind == .function_call) and
        self.atPartitionOpclassStart())
    {
        col.opclass = try self.parseQualifiedNameLoose();
    }
    return col;
}

/// True when an operator class name starts here in
/// a partition key: a loose name that is not a
/// clause keyword of the CREATE TABLE tail.
pub fn atPartitionOpclassStart(self: anytype) bool {
    if (!self.atLooseNameStart()) return false;
    switch (self.curKw() orelse return true) {
        .asc, .desc, .nulls, .using, .with, .without, .on, .partition => return false,
        else => {},
    }
    if (self.atWord("tablespace") or self.atWord("inherits")) return false;
    return true;
}

/// Parse PARTITION OF parent [(elements)] bound.
/// The PARTITION OF keywords are current on entry.
pub fn parsePartitionOf(self: anytype) Error!ast.PartitionOf {
    const start = try self.expectKw(.partition, "PARTITION");
    _ = try self.expectKw(.of, "OF");
    var po: ast.PartitionOf = .{
        .span = start.span,
        .parent = try self.parseQualifiedName(),
        .bound = undefined,
    };
    if (self.eat(.lparen)) {
        po.elements_present = true;
        var columns: SmallVector(ast.PartitionColumn, 4) = .{};
        var constraints: SmallVector(ast.TableConstraint, 2) = .{};
        if (!self.at(.rparen)) {
            while (true) {
                if (self.atTableConstraintStart()) {
                    try constraints.append(self.arena, try self.parseTableConstraint());
                } else {
                    try columns.append(self.arena, try self.parsePartitionColumn());
                }
                if (!self.eat(.comma)) break;
            }
        }
        _ = try self.expect(.rparen, "')'");
        po.columns = columns;
        po.constraints = constraints;
    }
    po.bound = try self.parsePartitionBound();
    return po;
}

/// Parse one PARTITION OF column element: a column
/// name, the optional WITH OPTIONS marker, and
/// column constraints (no type name).
pub fn parsePartitionColumn(self: anytype) Error!ast.PartitionColumn {
    const name = try self.parseName();
    var col: ast.PartitionColumn = .{ .span = name.span, .name = name };
    if (self.atKw(.with) and self.peekWordIs(1, "options")) {
        _ = self.advance();
        _ = self.advance();
        col.with_options = true;
    }
    var constraints: SmallVector(ast.ColumnConstraint, 2) = .{};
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
            .primary, .not, .null, .unique, .check, .default, .references, .collate, .generated, .as, .deferrable => {
                const c = try self.parseColumnConstraint(cname);
                try constraints.append(self.arena, c);
                self.prev_generated_implicit = c.kind == .generated and
                    !self.last_generated_explicit;
            },
            else => {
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
    col.constraints = constraints;
    return col;
}

/// Parse a partition bound: DEFAULT, or FOR VALUES
/// with an IN, FROM/TO, or WITH specification.
pub fn parsePartitionBound(self: anytype) Error!ast.PartitionBound {
    if (self.eatKw(.default)) return .default;
    _ = try self.expectKw(.for_, "FOR");
    _ = try self.expectKw(.values, "VALUES");
    if (self.eatKw(.in_)) {
        _ = try self.expect(.lparen, "'('");
        const values = try self.parseCommaList(*Expr, 4, @TypeOf(self.*).parseExpr);
        _ = try self.expect(.rparen, "')'");
        return .{ .in_ = values };
    }
    if (self.eatKw(.from)) {
        _ = try self.expect(.lparen, "'('");
        const from = try self.parseCommaList(ast.PartitionBoundItem, 2, @TypeOf(self.*).parsePartitionBoundItem);
        _ = try self.expect(.rparen, "')'");
        _ = try self.expectKw(.to, "TO");
        _ = try self.expect(.lparen, "'('");
        const to = try self.parseCommaList(ast.PartitionBoundItem, 2, @TypeOf(self.*).parsePartitionBoundItem);
        _ = try self.expect(.rparen, "')'");
        return .{ .range = .{ .from = from, .to = to } };
    }
    if (self.eatKw(.with)) {
        _ = try self.expect(.lparen, "'('");
        var modulus: ?i64 = null;
        var remainder: ?i64 = null;
        while (true) {
            if (self.eatWord("modulus")) {
                modulus = try self.parseSignedInt();
            } else if (self.eatWord("remainder")) {
                remainder = try self.parseSignedInt();
            } else {
                return self.fail(.unexpected_token, "MODULUS or REMAINDER");
            }
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
        // PostgreSQL rejects a hash bound missing
        // either value with a syntax-class error
        // (42601), so the grammar rejects it too.
        if (modulus == null or remainder == null) {
            return self.fail(.unexpected_token, "MODULUS and REMAINDER");
        }
        return .{ .hash = .{ .modulus = modulus.?, .remainder = remainder.? } };
    }
    return self.fail(.unexpected_token, "IN, FROM, or WITH");
}

pub fn parsePartitionBoundItem(self: anytype) Error!ast.PartitionBoundItem {
    if (self.eatWord("minvalue")) return .minvalue;
    if (self.eatWord("maxvalue")) return .maxvalue;
    // A parenthesized MINVALUE or MAXVALUE is the
    // bound form in PostgreSQL, not a column
    // reference: FROM ((MINVALUE)) bounds below
    // every value.
    if (self.at(.lparen)) {
        var opens: usize = 0;
        while (self.peek(opens).kind == .lparen) opens += 1;
        const word = self.peek(opens);
        const is_min = word.kind == .word and
            std.ascii.eqlIgnoreCase(word.text, "minvalue");
        const is_max = word.kind == .word and
            std.ascii.eqlIgnoreCase(word.text, "maxvalue");
        if (is_min or is_max) {
            var closes: usize = 0;
            while (self.peek(opens + 1 + closes).kind == .rparen) closes += 1;
            const after = self.peek(opens + 1 + closes);
            if (closes == opens and
                (after.kind == .comma or after.kind == .rparen))
            {
                for (0..opens + 1 + closes) |_| _ = self.advance();
                return if (is_min) .minvalue else .maxvalue;
            }
        }
    }
    return .{ .expr = try self.parseExpr() };
}

/// Parse OF type_name [(elements)] of a typed
/// table. The OF keyword is current on entry.
/// Elements are column elements and table
/// constraints, as in PARTITION OF.
pub fn parseOfType(self: anytype) Error!ast.OfType {
    const start = try self.expectKw(.of, "OF");
    var of_type: ast.OfType = .{
        .span = start.span,
        .type_name = try self.parseQualifiedName(),
    };
    if (self.eat(.lparen)) {
        of_type.elements_present = true;
        if (!self.at(.rparen)) {
            while (true) {
                if (self.atTableConstraintStart()) {
                    try of_type.constraints.append(
                        self.arena,
                        try self.parseTableConstraint(),
                    );
                } else {
                    try of_type.columns.append(
                        self.arena,
                        try self.parsePartitionColumn(),
                    );
                }
                if (!self.eat(.comma)) break;
            }
        }
        _ = try self.expect(.rparen, "')'");
    }
    return of_type;
}

pub fn tryParseAsColumns(self: anytype, ct: *ast.CreateTable) Error!bool {
    // Speculative: '(' name [, name...] ')' AS query.
    const save = self.saveState();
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
    if (ok and self.eat(.rparen)) {
        // USING, WITH, WITHOUT OIDS, ON COMMIT, and
        // TABLESPACE may stand between the column
        // name list and AS. Without AS the list is a
        // column definition list, so restore and let
        // the caller parse it as one.
        const tail_save = self.saveState();
        const tail_ok = blk: {
            self.parsePgTableTail(ct, false, false) catch |err| {
                if (err == error.OutOfMemory) return err;
                break :blk false;
            };
            break :blk true;
        };
        if (tail_ok and self.eatKw(.as)) {
            ct.as_columns = names;
            try self.parseCreateTableAsSource(ct);
            return true;
        }
        _ = tail_save;
    }
    self.restoreState(save);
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
    // CONCURRENTLY is a PostgreSQL form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and
        self.eatWord("concurrently"))
    {
        ci.concurrently = true;
    }
    ci.if_not_exists = try self.eatIfNotExists();
    const mysql = @TypeOf(self.*).dialect_desc.mysql_fragments;
    if (!self.atKw(.on) and !(mysql and self.atKw(.using))) {
        ci.name = try self.parseQualifiedNameOrString();
    } else if (!@TypeOf(self.*).dialect_desc.pg_fragments and !mysql) {
        // SQLite requires an index name.
        return self.fail(.expected_identifier, "index name");
    }
    if (mysql and self.eatKw(.using)) {
        ci.method = try self.parseNameLoose();
    }
    _ = try self.expectKw(.on, "ON");
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.only)) {
        ci.only = true;
    }
    ci.table = try self.parseQualifiedNameOrString();
    if ((@TypeOf(self.*).dialect_desc.pg_fragments or mysql) and self.eatKw(.using)) {
        ci.method = try self.parseNameLoose();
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
    if (@TypeOf(self.*).dialect_desc.pg_fragments) {
        ci.nulls_not_distinct = try self.parseNullsDistinct();
        if (self.atKw(.with) and self.peek(1).kind == .lparen) {
            _ = self.advance();
            _ = self.advance();
            ci.storage_present = true;
            ci.storage_params = try self.parseCommaList(
                ast.StorageParam,
                4,
                @TypeOf(self.*).parseStorageParam,
            );
            _ = try self.expect(.rparen, "')'");
        }
        if (self.eatWord("tablespace")) {
            ci.tablespace = try self.parseName();
        }
    }
    if (mysql) {
        var opts: SmallVector(ast.MysqlOption, 4) = .{};
        const index_opts = try self.parseMysqlIndexOptions(&ci.method);
        for (index_opts) |opt| try opts.append(self.arena, opt);
        // ALGORITHM and LOCK options follow the
        // index options in any order.
        while (self.atWord("algorithm") or self.atWord("lock")) {
            const opt_start = self.advance();
            var upper: [16]u8 = undefined;
            var option: ast.MysqlOption = .{
                .span = opt_start.span,
                .name = try self.internName(opt_start.span, std.ascii.upperString(&upper, opt_start.text)),
            };
            _ = self.eat(.eq);
            option.value = .{ .name = try self.parseNameLoose() };
            try opts.append(self.arena, option);
            const more = try self.parseMysqlIndexOptions(&ci.method);
            for (more) |opt| try opts.append(self.arena, opt);
        }
        ci.mysql_options = try self.finishList(ast.MysqlOption, 4, &opts);
    }
    if (self.eatKw(.where)) {
        ci.where = try self.parseExpr();
    }
    return .{ .span = start.span, .kind = .{ .create_index = ci } };
}

pub fn parseCreateView(self: anytype, temp: bool, or_replace: bool, recursive: bool) Error!Statement {
    const start = try self.expectKw(.view, "VIEW");
    var cv: ast.CreateView = .{
        .span = start.span,
        .temp = temp,
        .or_replace = or_replace,
        .if_not_exists = false,
        .name = undefined,
        .query = undefined,
    };
    cv.recursive = recursive;
    cv.if_not_exists = try self.eatIfNotExists();
    cv.name = try self.parseQualifiedNameOrString();
    if (self.eat(.lparen)) {
        cv.columns = try self.parseNameListOrString(4);
        _ = try self.expect(.rparen, "')'");
    } else if (recursive) {
        // A recursive view requires the column
        // name list in PostgreSQL.
        return self.fail(.unexpected_token, "column name list");
    }
    // WITH (security_barrier, security_invoker,
    // check_option) storage options before AS are
    // a PostgreSQL form, recursive views
    // included.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and
        self.atKw(.with) and self.peek(1).kind == .lparen)
    {
        _ = self.advance();
        _ = self.advance();
        cv.storage_present = true;
        cv.storage_params = try self.parseCommaList(
            ast.StorageParam,
            2,
            @TypeOf(self.*).parseStorageParam,
        );
        _ = try self.expect(.rparen, "')'");
    }
    _ = try self.expectKw(.as, "AS");
    cv.query = try self.parseQuery();
    // WITH [LOCAL | CASCADED] CHECK OPTION is a
    // PostgreSQL form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and
        self.atKw(.with) and
        (self.peekWordIs(1, "check") or
            ((self.peekWordIs(1, "local") or
                self.peekWordIs(1, "cascaded")) and
                self.peekWordIs(2, "check"))))
    {
        _ = self.advance(); // WITH
        cv.check_option = if (self.eatWord("local"))
            .local
        else if (self.eatWord("cascaded"))
            .cascaded
        else
            .plain;
        if (!self.eatWord("check"))
            return self.fail(.unexpected_token, "CHECK");
        if (!self.eatWord("option"))
            return self.fail(.unexpected_token, "OPTION");
    }
    return .{ .span = start.span, .kind = .{ .create_view = cv } };
}

pub fn parseCreateTrigger(self: anytype, temp: bool, or_replace: bool) Error!Statement {
    const start = try self.expectKw(.trigger, "TRIGGER");
    var ct: ast.CreateTrigger = .{
        .span = start.span,
        .temp = temp,
        .or_replace = or_replace,
        .if_not_exists = false,
        .name = undefined,
        .timing = undefined,
        .events = .{},
        .table = undefined,
        .body = undefined,
    };
    ct.if_not_exists = try self.eatIfNotExists();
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
            // The omitted timing is a SQLite form.
            if (!@TypeOf(self.*).dialect_desc.sqlite_fragments)
                return self.fail(.unexpected_token, "BEFORE, AFTER, or INSTEAD OF");
            ct.timing = .before;
        },
        else => return self.fail(.unexpected_token, "BEFORE, AFTER, INSTEAD OF, or trigger event"),
    }
    var events: SmallVector(ast.CreateTrigger.Event, 2) = .{};
    while (true) {
        const event: ast.CreateTrigger.Event = blk: {
            if (self.eatKw(.insert)) break :blk .insert;
            if (self.eatKw(.delete)) break :blk .delete;
            if (@TypeOf(self.*).dialect_desc.pg_fragments and
                self.eatWord("truncate")) break :blk .truncate;
            if (self.eatKw(.update)) {
                var cols: SmallVector(Name, 2) = .{};
                if (self.eatKw(.of)) cols = try self.parseNameListOrString(2);
                break :blk .{ .update = cols };
            }
            return self.fail(.unexpected_token, "INSERT, UPDATE, DELETE, or TRUNCATE");
        };
        // PostgreSQL rejects a repeated event with
        // a syntax-class error.
        for (events.constItems()) |earlier| {
            if (std.meta.activeTag(earlier) == std.meta.activeTag(event)) {
                return self.fail(.unexpected_token, "trigger event");
            }
        }
        try events.append(self.arena, event);
        // The OR event list is a PostgreSQL form;
        // SQLite admits one event.
        if (!@TypeOf(self.*).dialect_desc.pg_fragments) break;
        if (!self.eatKw(.or_)) break;
    }
    ct.events = events;
    _ = try self.expectKw(.on, "ON");
    ct.table = try self.parseQualifiedNameOrString();
    // REFERENCING transition tables are a
    // PostgreSQL form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and
        self.eatWord("referencing"))
    {
        while (true) {
            const ref_start = self.cur();
            const old = if (self.eatWord("old"))
                true
            else if (self.eatWord("new"))
                false
            else
                return self.fail(.unexpected_token, "OLD or NEW");
            const row = if (self.eatKw(.table))
                false
            else if (self.eatKw(.row))
                true
            else
                return self.fail(.unexpected_token, "TABLE or ROW");
            _ = try self.expectKw(.as, "AS");
            const ref_name = try self.parseName();
            try ct.referencing.append(self.arena, .{
                .span = ref_start.span,
                .old = old,
                .row = row,
                .name = ref_name,
            });
            if (!(self.atWord("old") or self.atWord("new"))) break;
        }
    }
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
        const fname = try self.parseFuncName();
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
        // Zero inline capacity: a Statement is
        // several KiB, so an inline buffer here
        // would dominate the parser frame.
        var stmts: SmallVector(Statement, 0) = .{};
        while (!self.atKw(.end)) {
            if (self.atEof()) return self.fail(.unexpected_eof, "END");
            try stmts.append(self.arena, try self.parseStatement());
            _ = try self.expect(.semicolon, "';'");
        }
        if (stmts.len == 0) {
            return self.fail(.unexpected_token, "trigger body statement");
        }
        _ = try self.expectKw(.end, "END");
        ct.body = .{ .statements = try self.finishList(Statement, 0, &stmts) };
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
    vt.if_not_exists = try self.eatIfNotExists();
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
            .eof => return self.fail(.unexpected_eof, "')'"),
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
    const create_start = try self.expectKw(.create, "CREATE");
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        (self.atWord("database") or self.atWord("schema")))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlCreateDatabase, .{ self, create_start });
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        self.atWord("user"))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlCreateUser, .{ self, create_start });
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        self.atWord("role"))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlCreateRole, .{ self, create_start });
    }
    const pg = @TypeOf(self.*).dialect_desc.pg_fragments;
    // CREATE OR REPLACE is a PostgreSQL form.
    var or_replace = false;
    if ((pg or @TypeOf(self.*).dialect_desc.mysql_fragments) and self.eatKw(.or_)) {
        _ = try self.expectKw(.replace, "REPLACE");
        or_replace = true;
    }
    // GLOBAL and LOCAL scope a temporary object in
    // PostgreSQL; SQLite admits neither word here.
    const scoped = pg and (self.eatKw(.global) or self.eatKw(.local));
    var temp = false;
    if (self.eatKw(.temp) or self.eatKw(.temporary)) temp = true;
    if (scoped and !temp) {
        return self.fail(.unexpected_token, "TEMPORARY");
    }
    // UNLOGGED is a PostgreSQL form, and excludes
    // TEMPORARY: a temporary table or sequence is
    // never unlogged.
    var unlogged = false;
    if (pg and !temp and self.eatWord("unlogged")) unlogged = true;
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and !temp and
        (self.atKw(.procedure) or self.atKw(.function) or
            self.atKw(.trigger) or self.atWord("event") or
            self.atWord("aggregate") or self.atWord("definer")))
    {
        return try @call(.never_inline, parseMysqlCreateObject, .{ self, create_start, or_replace });
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and !temp and
        (self.atWord("algorithm") or self.atWord("sql") or
            self.atKw(.view)))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlCreateView, .{ self, create_start, or_replace });
    }
    if (or_replace) {
        if (pg and self.atKw(.recursive) and self.peekKw(1) == .view and !unlogged) {
            _ = self.advance(); // RECURSIVE
            return try self.parseCreateView(temp, true, true);
        }
        if (self.atKw(.view) and !unlogged) return try self.parseCreateView(temp, true, false);
        if (self.atKw(.trigger) and !unlogged and !temp) return try self.parseCreateTrigger(temp, true);
        if (temp or unlogged or scoped) {
            return self.fail(.unexpected_token, "FUNCTION, PROCEDURE, VIEW, or TRIGGER");
        }
        if (self.atWord("rule")) return try @call(.never_inline, @TypeOf(self.*).parseCreateRule, .{ self, true });
        if (self.atWord("aggregate")) return try @call(.never_inline, @TypeOf(self.*).parseCreateAggregate, .{ self, true });
        if (self.atWord("trusted") or self.atWord("procedural") or self.atWord("language")) return try @call(.never_inline, @TypeOf(self.*).parseCreateLanguage, .{ self, true });
        if (self.atKw(.function)) return try @call(.never_inline, @TypeOf(self.*).parseCreateFunction, .{ self, true, false });
        if (self.atKw(.procedure)) return try @call(.never_inline, @TypeOf(self.*).parseCreateFunction, .{ self, true, true });
        if (self.atWord("transform")) return try @call(.never_inline, @TypeOf(self.*).parseCreateTransform, .{ self, true });
        return self.fail(.unexpected_token, "FUNCTION, PROCEDURE, VIEW, or TRIGGER");
    }
    if (self.atKw(.table)) return try self.parseCreateTable(temp, unlogged);
    if (pg and self.atKw(.recursive) and self.peekKw(1) == .view and !unlogged) {
        _ = self.advance(); // RECURSIVE
        return try self.parseCreateView(temp, false, true);
    }
    // A view admits TEMPORARY but not UNLOGGED. A
    // trigger admits TEMPORARY in SQLite only.
    if (self.atKw(.view) and !unlogged) return try self.parseCreateView(temp, false, false);
    if (self.atKw(.trigger) and !unlogged and !(pg and temp)) return try self.parseCreateTrigger(temp, false);
    // The remaining CREATE object kinds are
    // PostgreSQL forms. A sequence admits TEMP and
    // UNLOGGED; the rest admit neither. The object
    // parsers are never inlined into this dispatch:
    // their locals would grow the CREATE frame,
    // whose size the small-stack regression bounds.
    if (pg) {
        if (self.atWord("sequence")) return try @call(.never_inline, @TypeOf(self.*).parseCreateSequence, .{ self, temp, unlogged });
        if (unlogged and self.atWord("materialized")) return try @call(.never_inline, @TypeOf(self.*).parseCreateMaterializedView, .{ self, true });
        if (!temp and !unlogged and !scoped) {
            if (self.atKw(.function)) return try @call(.never_inline, @TypeOf(self.*).parseCreateFunction, .{ self, false, false });
            if (self.atKw(.procedure)) return try @call(.never_inline, @TypeOf(self.*).parseCreateFunction, .{ self, false, true });
            if (self.atKw(.type)) return try @call(.never_inline, @TypeOf(self.*).parseCreateType, .{self});
            if (self.atWord("domain")) return try @call(.never_inline, @TypeOf(self.*).parseCreateDomain, .{self});
            if (self.atWord("schema")) return try @call(.never_inline, @TypeOf(self.*).parseCreateSchema, .{self});
            if (self.atWord("extension")) return try @call(.never_inline, @TypeOf(self.*).parseCreateExtension, .{self});
            if (self.atWord("operator") and (self.peekWordIs(1, "class") or self.peekWordIs(1, "family"))) return try @call(.never_inline, @TypeOf(self.*).parseCreateOperatorClassOrFamily, .{self});
            if (self.atWord("operator")) return try @call(.never_inline, @TypeOf(self.*).parseCreateOperator, .{self});
            if (self.atWord("rule")) return try @call(.never_inline, @TypeOf(self.*).parseCreateRule, .{ self, false });
            if (self.atWord("policy")) return try @call(.never_inline, @TypeOf(self.*).parseCreatePolicy, .{self});
            if (self.atWord("role")) return try @call(.never_inline, @TypeOf(self.*).parseCreateRole, .{ self, .role });
            if (self.atWord("user") and self.peekWordIs(1, "mapping")) return try @call(.never_inline, @TypeOf(self.*).parseCreateUserMapping, .{self});
            if (self.atWord("user")) return try @call(.never_inline, @TypeOf(self.*).parseCreateRole, .{ self, .user });
            if (self.atWord("group")) return try @call(.never_inline, @TypeOf(self.*).parseCreateRole, .{ self, .group });
            if (self.atWord("materialized")) return try @call(.never_inline, @TypeOf(self.*).parseCreateMaterializedView, .{ self, false });
            if (self.atWord("cast")) return try @call(.never_inline, @TypeOf(self.*).parseCreateCast, .{self});
            if (self.atWord("aggregate")) return try @call(.never_inline, @TypeOf(self.*).parseCreateAggregate, .{ self, false });
            if (self.atWord("publication")) return try @call(.never_inline, @TypeOf(self.*).parseCreatePublication, .{self});
            if (self.atWord("subscription")) return try @call(.never_inline, @TypeOf(self.*).parseCreateSubscription, .{self});
            if (self.atWord("foreign") and self.peekKw(1) == .table) return try @call(.never_inline, @TypeOf(self.*).parseCreateForeignTable, .{self});
            if (self.atWord("foreign")) return try @call(.never_inline, @TypeOf(self.*).parseCreateForeignDataWrapper, .{self});
            if (self.atWord("server")) return try @call(.never_inline, @TypeOf(self.*).parseCreateServer, .{self});
            if (self.atWord("access")) return try @call(.never_inline, @TypeOf(self.*).parseCreateAccessMethod, .{self});
            if (self.atWord("trusted") or self.atWord("procedural") or self.atWord("language")) return try @call(.never_inline, @TypeOf(self.*).parseCreateLanguage, .{ self, false });
            if (self.atWord("tablespace")) return try @call(.never_inline, @TypeOf(self.*).parseCreateTablespace, .{self});
            if (self.atKw(.collation)) return try @call(.never_inline, @TypeOf(self.*).parseCreateCollation, .{self});
            if (self.atWord("conversion") or (self.atKw(.default) and self.peekWordIs(1, "conversion"))) return try @call(.never_inline, @TypeOf(self.*).parseCreateConversion, .{self});
            if (self.atWord("database")) return try @call(.never_inline, @TypeOf(self.*).parseCreateDatabase, .{self});
            if (self.atWord("event") and self.peekKw(1) == .trigger) return try @call(.never_inline, @TypeOf(self.*).parseCreateEventTrigger, .{self});
            if (self.atWord("statistics")) return try @call(.never_inline, @TypeOf(self.*).parseCreateStatistics, .{self});
            if (self.atWord("text")) return try @call(.never_inline, @TypeOf(self.*).parseCreateTextSearch, .{self});
            if (self.atWord("transform")) return try @call(.never_inline, @TypeOf(self.*).parseCreateTransform, .{ self, false });
        }
    }
    // CREATE VIRTUAL TABLE is a SQLite form.
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments and self.atKw(.virtual)) {
        // SQLite rejects CREATE TEMP VIRTUAL TABLE; a
        // temporary virtual table is created through the
        // temp schema qualifier instead.
        if (temp or scoped) return self.fail(.unexpected_token, "TABLE, INDEX, VIEW, or TRIGGER");
        return try self.parseCreateVirtualTable();
    }
    // An index admits no CREATE prefix in either
    // dialect.
    if ((temp or unlogged or scoped) and
        (self.atKw(.unique) or self.atKw(.index)))
    {
        return self.fail(.unexpected_token, "TABLE, VIEW, or TRIGGER");
    }
    const unique = self.eatKw(.unique);
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        (self.atKw(.fulltext) or self.atKw(.spatial)))
    {
        const kind: @FieldType(ast.CreateIndex, "kind") = if (self.atKw(.fulltext)) .fulltext else .spatial;
        _ = self.advance();
        var stmt = try self.parseCreateIndex(unique);
        stmt.kind.create_index.kind = kind;
        return stmt;
    }
    if (self.atKw(.index)) return try self.parseCreateIndex(unique);
    return self.fail(.unexpected_token, "TABLE, INDEX, VIEW, or TRIGGER");
}

pub fn parseDrop(self: anytype) Error!Statement {
    const start = try self.expectKw(.drop, "DROP");
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        (self.atWord("database") or self.atWord("schema")))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlDropDatabase, .{ self, start });
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        self.atKw(.prepare))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlDropPrepare, .{ self, start });
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        self.atWord("user"))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlDropUser, .{ self, start });
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        self.atWord("role"))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlDropRole, .{ self, start });
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        (self.atKw(.procedure) or self.atKw(.function) or
            self.atWord("event")))
    {
        return try @call(.never_inline, parseMysqlDropRoutine, .{ self, start });
    }
    // The remaining DROP object kinds are
    // PostgreSQL forms, never inlined into this
    // dispatch for the same frame-size reason as
    // the CREATE object parsers.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atWord("owned")) {
        return try @call(.never_inline, @TypeOf(self.*).parseDropOwned, .{ self, start });
    }
    if (@TypeOf(self.*).dialect_desc.pg_fragments and
        (self.atKw(.function) or self.atKw(.procedure) or self.atKw(.type) or
            self.atWord("domain") or self.atWord("schema") or
            self.atWord("sequence") or self.atWord("extension") or
            self.atWord("cast") or self.atWord("aggregate") or
            self.atWord("operator") or self.atWord("materialized") or
            self.atWord("rule") or self.atWord("policy") or
            self.atWord("role") or self.atWord("user") or
            self.atWord("group") or self.atWord("publication") or
            self.atWord("subscription") or self.atWord("foreign") or
            self.atWord("server") or self.atWord("access") or
            self.atWord("language") or self.atWord("tablespace") or
            self.atKw(.collation) or self.atWord("conversion") or
            self.atWord("database") or self.atWord("statistics") or
            self.atWord("routine") or self.atWord("text") or
            self.atWord("transform") or
            (self.atWord("event") and self.peekKw(1) == .trigger)))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseDropObject, .{ self, start });
    }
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
    // DROP INDEX CONCURRENTLY is a PostgreSQL form.
    var concurrently = false;
    if (kind == .index and @TypeOf(self.*).dialect_desc.pg_fragments and
        self.eatWord("concurrently"))
    {
        concurrently = true;
    }
    const if_exists = try self.eatIfExists();
    const names = try self.parseCommaList(QualifiedName, 2, @TypeOf(self.*).parseQualifiedNameOrString);
    var on_table: ?QualifiedName = null;
    // DROP TRIGGER ... ON table is a PostgreSQL form.
    if (kind == .trigger and @TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.on)) {
        on_table = try self.parseQualifiedNameOrString();
    }
    var behavior: @FieldType(ast.Drop, "behavior") = null;
    if (@TypeOf(self.*).dialect_desc.pg_fragments or
        @TypeOf(self.*).dialect_desc.mysql_fragments) self.parseOptBehavior(&behavior);
    if (kind == .index and @TypeOf(self.*).dialect_desc.mysql_fragments and
        self.eatKw(.on))
    {
        on_table = try self.parseQualifiedNameOrString();
    }
    return .{
        .span = start.span,
        .kind = .{ .drop = .{
            .span = start.span,
            .kind = kind,
            .if_exists = if_exists,
            .concurrently = concurrently,
            .names = names,
            .on_table = on_table,
            .behavior = behavior,
        } },
    };
}

/// Parse a role name: an ordinary name, or one of
/// the reserved role words CURRENT_ROLE,
/// CURRENT_USER, SESSION_USER, and USER.
pub fn parseRoleName(self: anytype) Error!Name {
    const words = [_][]const u8{
        "current_role", "current_user", "session_user", "user",
    };
    for (words) |word| {
        if (self.atWord(word)) {
            const tok = self.advance();
            return try self.internName(tok.span, tok.text);
        }
    }
    return try self.parseName();
}

/// Parse an ALTER statement. ALTER TABLE is the
/// shared form; the remaining object kinds are
/// PostgreSQL forms, never inlined into this
/// dispatch for frame-size reasons.
pub fn parseAlter(self: anytype) Error!Statement {
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        (self.peekWordIs(1, "database") or self.peekWordIs(1, "schema")))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlAlterDatabase, .{self});
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        self.peekWordIs(1, "user"))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlAlterUser, .{self});
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        self.peekWordIs(1, "procedure"))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlAlterRoutine, .{ self, .procedure });
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        self.peekWordIs(1, "function"))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlAlterRoutine, .{ self, .function });
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        (self.peekWordIs(1, "event") or
            (self.peekWordIs(1, "definer") and
                !self.peekWordIs(2, "view"))))
    {
        // ALTER DEFINER = account EVENT ...; the
        // account may contain @ and strings, so the
        // EVENT word is found by the event parser
        // after the account, and a definer-led
        // ALTER VIEW is excluded by the check on
        // the word after DEFINER only when the
        // account is a bare CURRENT_USER; string
        // accounts route here and the view parser
        // would reject EVENT, so scan for VIEW.
        if (self.peekWordIs(1, "definer")) {
            var i: usize = 2;
            var is_view = false;
            while (i < 12) : (i += 1) {
                if (self.peekWordIs(i, "view")) is_view = true;
                if (self.peekWordIs(i, "event")) break;
            }
            if (is_view) {
                return try @call(.never_inline, @TypeOf(self.*).parseMysqlAlterView, .{self});
            }
        }
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlAlterEvent, .{self});
    }
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and
        (self.peekWordIs(1, "algorithm") or
            self.peekWordIs(1, "definer") or
            self.peekWordIs(1, "sql") or
            self.peekWordIs(1, "view")))
    {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlAlterView, .{self});
    }
    if (@TypeOf(self.*).dialect_desc.pg_fragments) {
        if (self.peekKw(1) == .index) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterIndex, .{self});
        }
        if (self.peekWordIs(1, "sequence") or self.peekKw(1) == .type or
            self.peekWordIs(1, "domain") or self.peekKw(1) == .function or
            self.peekKw(1) == .procedure or self.peekWordIs(1, "routine"))
        {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterObject, .{self});
        }
        if (self.peekWordIs(1, "rule")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterRule, .{self});
        }
        if (self.peekWordIs(1, "policy")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterPolicy, .{self});
        }
        if (self.peekWordIs(1, "role")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterRole, .{ self, .role });
        }
        if (self.peekWordIs(1, "user") and self.peekWordIs(2, "mapping")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterUserMapping, .{self});
        }
        if (self.peekWordIs(1, "user")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterRole, .{ self, .user });
        }
        if (self.peekWordIs(1, "group")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterRole, .{ self, .group });
        }
        if (self.peekWordIs(1, "materialized")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterMaterializedView, .{self});
        }
        if (self.peekWordIs(1, "operator")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterOperator, .{self});
        }
        if (self.peekWordIs(1, "aggregate")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterAggregate, .{self});
        }
        if (self.peekWordIs(1, "publication")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterPublication, .{self});
        }
        if (self.peekWordIs(1, "subscription")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterSubscription, .{self});
        }
        if (self.peekWordIs(1, "foreign") and self.peekKw(2) == .table) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterForeignTable, .{self});
        }
        if (self.peekWordIs(1, "foreign")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterForeignDataWrapper, .{self});
        }
        if (self.peekWordIs(1, "server")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterServer, .{self});
        }
        if (self.peekWordIs(1, "language")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterLanguage, .{self});
        }
        if (self.peekWordIs(1, "tablespace")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterTablespace, .{self});
        }
        if (self.peekKw(1) == .collation) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterCollation, .{self});
        }
        if (self.peekWordIs(1, "conversion")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterConversion, .{self});
        }
        if (self.peekWordIs(1, "database")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterDatabase, .{self});
        }
        if (self.peekWordIs(1, "system")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterSystem, .{self});
        }
        if (self.peekWordIs(1, "event") and self.peekKw(2) == .trigger) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterEventTrigger, .{self});
        }
        if (self.peekWordIs(1, "statistics")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterStatistics, .{self});
        }
        if (self.peekWordIs(1, "extension")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterExtension, .{self});
        }
        if (self.peekWordIs(1, "schema")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterSchema, .{self});
        }
        if (self.peekWordIs(1, "text")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterTextSearch, .{self});
        }
        if (self.peekKw(1) == .trigger) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterTrigger, .{self});
        }
        if (self.peekKw(1) == .view) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterView, .{self});
        }
        if (self.peekWordIs(1, "large")) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterLargeObject, .{self});
        }
        if (self.peekKw(1) == .default) {
            return try @call(.never_inline, @TypeOf(self.*).parseAlterDefaultPrivileges, .{self});
        }
    }
    return try self.parseAlterTable();
}

/// Parse ALTER INDEX (PostgreSQL).
pub fn parseAlterIndex(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = try self.expectKw(.index, "INDEX");
    const ai = try self.create(ast.AlterIndex, .{
        .span = start.span,
        .action = undefined,
    });
    if (self.eatKw(.all)) {
        _ = try self.expectKw(.in_, "IN");
        if (!self.eatWord("tablespace"))
            return self.fail(.unexpected_token, "TABLESPACE");
        ai.all_in_tablespace = try self.parseName();
        if (self.eatWord("owned")) {
            _ = try self.expectKw(.by, "BY");
            ai.owned_by = try self.parseCommaList(
                Name,
                2,
                @TypeOf(self.*).parseRoleName,
            );
        }
        _ = try self.expectKw(.set, "SET");
        if (!self.eatWord("tablespace"))
            return self.fail(.unexpected_token, "TABLESPACE");
        ai.action = .{ .set_tablespace = try self.parseName() };
        ai.nowait = self.eatWord("nowait");
        return .{ .span = start.span, .kind = .{ .alter_index = ai } };
    }
    ai.if_exists = try self.eatIfExists();
    ai.name = try self.parseQualifiedName();
    if (self.eatKw(.rename)) {
        _ = try self.expectKw(.to, "TO");
        ai.action = .{ .rename_to = try self.parseName() };
    } else if (self.eatKw(.set)) {
        if (self.eatWord("tablespace")) {
            ai.action = .{ .set_tablespace = try self.parseName() };
        } else if (self.eat(.lparen)) {
            const params = try self.parseCommaList(
                ast.StorageParam,
                4,
                @TypeOf(self.*).parseStorageParam,
            );
            _ = try self.expect(.rparen, "')'");
            ai.action = .{ .set_storage_params = params };
        } else {
            return self.fail(.unexpected_token, "TABLESPACE or '('");
        }
    } else if (self.eatWord("reset")) {
        _ = try self.expect(.lparen, "'('");
        const names = try self.parseCommaList(
            QualifiedName,
            4,
            @TypeOf(self.*).parseQualifiedNameLoose,
        );
        _ = try self.expect(.rparen, "')'");
        ai.action = .{ .reset_storage_params = names };
    } else if (self.eatWord("attach")) {
        _ = try self.expectKw(.partition, "PARTITION");
        ai.action = .{ .attach_partition = try self.parseQualifiedName() };
    } else if (self.eatWord("owner")) {
        _ = try self.expectKw(.to, "TO");
        ai.action = .{ .owner_to = try self.parseRoleName() };
    } else if (self.atWord("depends") or
        (self.atKw(.no) and self.peekWordIs(1, "depends")))
    {
        const negated = self.eatKw(.no);
        _ = self.eatWord("depends");
        _ = try self.expectKw(.on, "ON");
        if (!self.eatWord("extension"))
            return self.fail(.unexpected_token, "EXTENSION");
        ai.action = .{ .depends_on_extension = .{
            .name = try self.parseName(),
            .negated = negated,
        } };
    } else if (self.eatKw(.alter)) {
        _ = self.eatKw(.column);
        var alter_col: ast.AlterIndex.AlterColumn = .{
            .column = undefined,
            .action = undefined,
        };
        if (self.at(.number)) {
            alter_col.column = .{ .number = try self.parseSignedInt() };
        } else {
            alter_col.column = .{ .name = try self.parseName() };
        }
        if (self.eatKw(.set)) {
            if (self.eatWord("statistics")) {
                alter_col.action = .{
                    .set_statistics = try self.parseSignedInt(),
                };
            } else if (self.eat(.lparen)) {
                const params = try self.parseCommaList(
                    ast.StorageParam,
                    4,
                    @TypeOf(self.*).parseStorageParam,
                );
                _ = try self.expect(.rparen, "')'");
                alter_col.action = .{ .set_options = params };
            } else {
                return self.fail(.unexpected_token, "STATISTICS or '('");
            }
        } else if (self.eatWord("reset")) {
            _ = try self.expect(.lparen, "'('");
            const names = try self.parseCommaList(
                QualifiedName,
                4,
                @TypeOf(self.*).parseQualifiedNameLoose,
            );
            _ = try self.expect(.rparen, "')'");
            alter_col.action = .{ .reset_options = names };
        } else {
            return self.fail(.unexpected_token, "SET or RESET");
        }
        ai.action = .{ .alter_column = alter_col };
    } else {
        return self.fail(.unexpected_token, "ALTER INDEX action");
    }
    return .{ .span = start.span, .kind = .{ .alter_index = ai } };
}

pub fn parseAlterTable(self: anytype) Error!Statement {
    return parseAlterTableForm(self, false);
}

/// Parse ALTER FOREIGN TABLE.
pub fn parseAlterForeignTable(self: anytype) Error!Statement {
    return parseAlterTableForm(self, true);
}

fn parseAlterTableForm(self: anytype, foreign: bool) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    if (foreign) _ = self.advance(); // FOREIGN
    _ = try self.expectKw(.table, "TABLE");
    var if_exists = false;
    // ALTER TABLE IF EXISTS is a PostgreSQL form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments) {
        if_exists = try self.eatIfExists();
    }
    // ALTER TABLE ONLY name is a PostgreSQL form.
    var only = false;
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.only)) only = true;
    // ALTER TABLE ALL IN TABLESPACE ... SET
    // TABLESPACE ... [NOWAIT] is a PostgreSQL form.
    if (!foreign and @TypeOf(self.*).dialect_desc.pg_fragments and self.atKw(.all)) {
        _ = self.advance();
        _ = try self.expectKw(.in_, "IN");
        if (!self.eatWord("tablespace"))
            return self.fail(.unexpected_token, "TABLESPACE");
        const from_ts = try self.parseName();
        var owned_by: SmallVector(Name, 2) = .{};
        if (self.eatWord("owned")) {
            _ = try self.expectKw(.by, "BY");
            owned_by = try self.parseCommaList(
                Name,
                2,
                @TypeOf(self.*).parseRoleName,
            );
        }
        _ = try self.expectKw(.set, "SET");
        if (!self.eatWord("tablespace"))
            return self.fail(.unexpected_token, "TABLESPACE");
        const to_ts = try self.parseName();
        const nowait = self.eatWord("nowait");
        var all_actions: SmallVector(ast.AlterTable.Action, 1) = .{};
        try all_actions.append(self.arena, .{ .set_tablespace = to_ts });
        return .{
            .span = start.span,
            .kind = .{ .alter_table = .{
                .span = start.span,
                .if_exists = if_exists,
                .only = only,
                .all_in_tablespace = from_ts,
                .owned_by = owned_by,
                .nowait = nowait,
                .name = .{ .span = start.span, .parts = .{} },
                .actions = all_actions,
            } },
        };
    }
    var name: QualifiedName = undefined;
    if (only and self.eat(.lparen)) {
        // ALTER TABLE ONLY (name) is the
        // parenthesized spelling of ONLY name.
        name = try self.parseQualifiedNameOrString();
        _ = try self.expect(.rparen, "')'");
    } else {
        name = try self.parseQualifiedNameOrString();
    }
    // The inheritance star follows the name and
    // cannot combine with ONLY.
    var star = false;
    if (@TypeOf(self.*).dialect_desc.pg_fragments and !only)
        star = self.eat(.star);
    // ATTACH PARTITION and DETACH PARTITION cannot
    // combine with other actions in PostgreSQL.
    var actions: SmallVector(ast.AlterTable.Action, 1) = .{};
    if (!foreign and @TypeOf(self.*).dialect_desc.pg_fragments and
        (self.atWord("attach") or self.atWord("detach")))
    {
        try actions.append(self.arena, try self.parseAttachDetach());
    } else {
        actions = try self.parseCommaList(ast.AlterTable.Action, 1, @TypeOf(self.*).parseAlterAction);
    }
    const payload: ast.AlterTable = .{
        .span = start.span,
        .if_exists = if_exists,
        .only = only,
        .star = star,
        .name = name,
        .actions = actions,
    };
    if (foreign) {
        return .{
            .span = start.span,
            .kind = .{
                .alter_foreign_table = payload,
            },
        };
    }
    return .{
        .span = start.span,
        .kind = .{ .alter_table = payload },
    };
}

/// Parse ATTACH PARTITION name bound or DETACH
/// PARTITION name [CONCURRENTLY | FINALIZE].
pub fn parseAttachDetach(self: anytype) Error!ast.AlterTable.Action {
    if (self.eatWord("attach")) {
        _ = try self.expectKw(.partition, "PARTITION");
        const name = try self.parseQualifiedName();
        const bound = try self.parsePartitionBound();
        return .{ .attach_partition = .{ .name = name, .bound = bound } };
    }
    _ = self.eatWord("detach");
    _ = try self.expectKw(.partition, "PARTITION");
    const name = try self.parseQualifiedName();
    var mode: @FieldType(ast.AlterTable.DetachPartition, "mode") = .plain;
    if (self.eatWord("concurrently")) {
        mode = .concurrently;
    } else if (self.eatWord("finalize")) {
        mode = .finalize;
    }
    return .{ .detach_partition = .{ .name = name, .mode = mode } };
}

/// Parse ENABLE, DISABLE, FORCE, and NO FORCE
/// actions: ROW LEVEL SECURITY, TRIGGER, and RULE.
pub fn parseAlterEnable(self: anytype) Error!ast.AlterTable.Action {
    if (self.eatWord("force")) {
        _ = try self.expectKw(.row, "ROW");
        if (!self.eatWord("level") or !self.eatWord("security"))
            return self.fail(.unexpected_token, "LEVEL SECURITY");
        return .{ .row_level_security = .force };
    }
    if (self.atKw(.no)) {
        _ = self.advance();
        _ = self.eatWord("force");
        _ = try self.expectKw(.row, "ROW");
        if (!self.eatWord("level") or !self.eatWord("security"))
            return self.fail(.unexpected_token, "LEVEL SECURITY");
        return .{ .row_level_security = .no_force };
    }
    const enable = self.eatWord("enable");
    if (!enable) _ = self.eatWord("disable");
    var mode: ast.AlterTable.EnableMode =
        if (enable) .enable else .disable;
    if (enable and self.eatWord("replica")) {
        mode = .enable_replica;
    } else if (enable and self.eatKw(.always)) {
        mode = .enable_always;
    }
    if (self.eatKw(.row)) {
        if (mode != .enable and mode != .disable)
            return self.fail(.unexpected_token, "TRIGGER or RULE");
        if (!self.eatWord("level") or !self.eatWord("security"))
            return self.fail(.unexpected_token, "LEVEL SECURITY");
        return .{ .row_level_security = if (enable) .enable else .disable };
    }
    if (self.eatKw(.trigger)) {
        var state: ast.AlterTable.TriggerState = .{
            .mode = mode,
            .target = undefined,
        };
        if (self.eatKw(.all)) {
            state.target = .all;
        } else if (self.atKw(.user) and
            !(self.peek(1).kind == .comma or self.peek(1).kind == .semicolon or
                self.peek(1).kind == .eof))
        {
            // A trigger named user followed by more
            // input is a name; the bare USER target
            // ends the action.
            state.target = .{ .name = try self.parseName() };
        } else if (self.eatKw(.user)) {
            state.target = .user;
        } else {
            state.target = .{ .name = try self.parseName() };
        }
        return .{ .trigger_state = state };
    }
    if (self.eatWord("rule")) {
        return .{ .rule_state = .{
            .mode = mode,
            .name = try self.parseName(),
        } };
    }
    return self.fail(.unexpected_token, "ROW LEVEL SECURITY, TRIGGER, or RULE");
}

pub fn parseAlterAction(self: anytype) Error!ast.AlterTable.Action {
    if (@TypeOf(self.*).dialect_desc.mysql_fragments) {
        if (try @call(.never_inline, @TypeOf(self.*).parseMysqlAlterAction, .{self})) |action| {
            return action;
        }
    }
    // The remaining ALTER TABLE actions are
    // PostgreSQL forms.
    if (@TypeOf(self.*).dialect_desc.pg_fragments) {
        if (self.eatWord("validate")) {
            _ = try self.expectKw(.constraint, "CONSTRAINT");
            return .{ .validate_constraint = try self.parseName() };
        }
        if (self.atWord("options")) {
            return .{
                .fdw_options = try self.parseForeignOptions(true),
            };
        }
        if (self.eatWord("owner")) {
            _ = try self.expectKw(.to, "TO");
            return .{ .owner_to = try self.parseRoleName() };
        }
        if (self.eatWord("cluster")) {
            _ = try self.expectKw(.on, "ON");
            return .{ .cluster_on = try self.parseName() };
        }
        if (self.eatWord("replica")) {
            _ = try self.expectKw(.identity, "IDENTITY");
            if (self.eatKw(.default)) return .{ .replica_identity = .default };
            if (self.eatWord("nothing")) return .{ .replica_identity = .nothing };
            if (self.eatKw(.full)) return .{ .replica_identity = .full };
            _ = try self.expectKw(.using, "USING");
            _ = try self.expectKw(.index, "INDEX");
            return .{ .replica_identity = .{
                .using_index = try self.parseName(),
            } };
        }
        if (self.eatWord("inherit")) {
            return .{ .inherit = try self.parseQualifiedName() };
        }
        if (self.atKw(.no) and self.peekWordIs(1, "inherit")) {
            _ = self.advance();
            _ = self.advance();
            return .{ .no_inherit = try self.parseQualifiedName() };
        }
        if (self.eatKw(.of)) {
            return .{ .of_type = try self.parseQualifiedName() };
        }
        if (self.atKw(.not) and self.peekKw(1) == .of) {
            _ = self.advance();
            _ = self.advance();
            return .not_of;
        }
        if (self.atWord("enable") or self.atWord("disable") or
            self.atWord("force") or
            (self.atKw(.no) and self.peekWordIs(1, "force")))
        {
            return try self.parseAlterEnable();
        }
        if (self.atKw(.set) and (self.peekWordIs(1, "schema") or
            self.peekWordIs(1, "tablespace") or
            self.peekWordIs(1, "logged") or
            self.peekWordIs(1, "unlogged") or
            self.peekWordIs(1, "access") or
            self.peekKw(1) == .without or
            self.peek(1).kind == .lparen))
        {
            _ = self.advance(); // SET
            if (self.eatWord("schema")) {
                return .{ .set_schema = try self.parseName() };
            }
            if (self.eatWord("tablespace")) {
                return .{ .set_tablespace = try self.parseName() };
            }
            if (self.eatWord("logged")) return .{ .set_logged = true };
            if (self.eatWord("unlogged")) return .{ .set_logged = false };
            if (self.eatWord("access")) {
                if (!self.eatWord("method"))
                    return self.fail(.unexpected_token, "METHOD");
                return .{ .set_access_method = try self.parseName() };
            }
            if (self.eatKw(.without)) {
                if (self.eatWord("cluster")) return .set_without_cluster;
                if (self.eatWord("oids")) return .set_without_oids;
                return self.fail(.unexpected_token, "CLUSTER or OIDS");
            }
            _ = try self.expect(.lparen, "'('");
            const params = try self.parseCommaList(
                ast.StorageParam,
                4,
                @TypeOf(self.*).parseStorageParam,
            );
            _ = try self.expect(.rparen, "')'");
            return .{ .set_storage_params = params };
        }
        if (self.eatWord("reset")) {
            _ = try self.expect(.lparen, "'('");
            const names = try self.parseCommaList(
                QualifiedName,
                4,
                @TypeOf(self.*).parseQualifiedNameLoose,
            );
            _ = try self.expect(.rparen, "')'");
            return .{ .reset_storage_params = names };
        }
    }
    if (self.eatKw(.add)) {
        // ADD table-constraint is a PostgreSQL form.
        if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atTableConstraintStart()) {
            return .{ .add_constraint = try self.parseTableConstraint() };
        }
        _ = self.eatKw(.column);
        var if_not_exists = false;
        if (@TypeOf(self.*).dialect_desc.pg_fragments) {
            if_not_exists = try self.eatIfNotExists();
        }
        const col = try self.parseColumnDef();
        return .{ .add_column = .{ .if_not_exists = if_not_exists, .column = col } };
    }
    if (self.eatKw(.drop)) {
        // DROP CONSTRAINT is a PostgreSQL form.
        if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.constraint)) {
            const if_exists = try self.eatIfExists();
            const cname = try self.parseName();
            var behavior: @FieldType(ast.AlterTable.DropConstraint, "behavior") = null;
            self.parseOptBehavior(&behavior);
            return .{ .drop_constraint = .{ .if_exists = if_exists, .name = cname, .behavior = behavior } };
        }
        _ = self.eatKw(.column);
        var if_exists = false;
        if (@TypeOf(self.*).dialect_desc.pg_fragments) {
            if_exists = try self.eatIfExists();
        }
        const cname = try self.parseNameOrString();
        var behavior: @FieldType(ast.AlterTable.DropColumn, "behavior") = null;
        if (@TypeOf(self.*).dialect_desc.pg_fragments) self.parseOptBehavior(&behavior);
        return .{ .drop_column = .{ .if_exists = if_exists, .name = cname, .behavior = behavior } };
    }
    if (self.eatKw(.rename)) {
        if (@TypeOf(self.*).dialect_desc.pg_fragments and
            self.eatKw(.constraint))
        {
            const from = try self.parseName();
            _ = try self.expectKw(.to, "TO");
            return .{ .rename_constraint = .{
                .from = from,
                .to = try self.parseName(),
            } };
        }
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
        if (self.eatKw(.constraint)) {
            return .{ .alter_constraint = try self.parseAlterConstraint() };
        }
        _ = self.eatKw(.column);
        const cname = try self.parseName();
        if (self.eatKw(.add)) {
            // ADD GENERATED {ALWAYS|BY DEFAULT} AS IDENTITY.
            _ = try self.expectKw(.generated, "GENERATED");
            var always = true;
            if (self.eatKw(.always)) {
                always = true;
            } else if (self.eatKw(.by)) {
                _ = try self.expectKw(.default, "DEFAULT");
                always = false;
            } else {
                return self.fail(.unexpected_token, "ALWAYS or BY DEFAULT");
            }
            _ = try self.expectKw(.as, "AS");
            _ = try self.expectKw(.identity, "IDENTITY");
            const options = try self.parseSequenceOptions();
            return .{ .alter_column = .{ .name = cname, .action = .{ .add_identity = .{ .always = always, .options = options } } } };
        }
        if (self.atKw(.drop) and self.peekKw(1) == .identity) {
            _ = self.advance();
            _ = self.advance();
            const if_exists = try self.eatIfExists();
            return .{ .alter_column = .{ .name = cname, .action = .{ .drop_identity = .{ .if_exists = if_exists } } } };
        }
        if (self.atKw(.set) and (self.peekKw(1) == .generated or self.peekWordIs(1, "increment") or
            self.peekWordIs(1, "minvalue") or self.peekWordIs(1, "maxvalue") or
            self.peekWordIs(1, "start") or self.peekWordIs(1, "cache") or
            self.peekWordIs(1, "cycle") or self.peekWordIs(1, "sequence") or
            self.peekKw(1) == .no))
        {
            // The identity SET clause: SET GENERATED,
            // SET sequence options, and RESTART in one
            // action, each part optional but at least
            // one present.
            var set_id: ast.AlterTable.SetIdentity = .{
                .options = .{ .span = self.cur().span },
            };
            while (true) {
                if (self.atWord("restart")) {
                    if (!try self.parseSequenceOption(&set_id.options))
                        return self.fail(.unexpected_token, "RESTART");
                    continue;
                }
                if (!self.eatKw(.set)) break;
                if (self.eatKw(.generated)) {
                    if (set_id.generated_always != null)
                        return self.fail(.unexpected_token, "SET GENERATED");
                    if (self.eatKw(.always)) {
                        set_id.generated_always = true;
                    } else if (self.eatKw(.by)) {
                        _ = try self.expectKw(.default, "DEFAULT");
                        set_id.generated_always = false;
                    } else {
                        return self.fail(.unexpected_token, "ALWAYS or BY DEFAULT");
                    }
                } else if (!try self.parseSequenceOption(&set_id.options)) {
                    return self.fail(.unexpected_token, "sequence option");
                }
            }
            return .{ .alter_column = .{ .name = cname, .action = .{ .set_identity = set_id } } };
        }
        if (self.atWord("restart")) {
            var set_id: ast.AlterTable.SetIdentity = .{
                .options = .{ .span = self.cur().span },
            };
            _ = try self.parseSequenceOption(&set_id.options);
            // SET clauses may follow RESTART.
            while (self.eatKw(.set)) {
                if (self.eatKw(.generated)) {
                    if (self.eatKw(.always)) {
                        set_id.generated_always = true;
                    } else if (self.eatKw(.by)) {
                        _ = try self.expectKw(.default, "DEFAULT");
                        set_id.generated_always = false;
                    } else {
                        return self.fail(.unexpected_token, "ALWAYS or BY DEFAULT");
                    }
                } else if (!try self.parseSequenceOption(&set_id.options)) {
                    return self.fail(.unexpected_token, "sequence option");
                }
            }
            return .{ .alter_column = .{ .name = cname, .action = .{ .set_identity = set_id } } };
        }
        if (self.eatKw(.set)) {
            if (self.eatWord("expression")) {
                _ = try self.expectKw(.as, "AS");
                _ = try self.expect(.lparen, "'('");
                const expr = try self.parseExpr();
                _ = try self.expect(.rparen, "')'");
                return .{ .alter_column = .{ .name = cname, .action = .{ .set_expression = expr } } };
            }
            if (self.eatKw(.data)) {
                _ = try self.expectKw(.type, "TYPE");
                const ty = try self.parseTypeName(true, .cast_operator);
                var collate: ?ast.CollationName = null;
                if (self.eatKw(.collate)) collate = try self.parseCollateName();
                var using: ?*Expr = null;
                if (self.eatKw(.using)) using = try self.parseExpr();
                return .{ .alter_column = .{ .name = cname, .action = .{ .set_type = .{ .type_name = ty, .collate = collate, .using = using } } } };
            }
            if (self.eatKw(.default)) {
                return .{ .alter_column = .{ .name = cname, .action = .{ .set_default = try self.parseExpr() } } };
            }
            if (self.eatKw(.not)) {
                _ = try self.expectKw(.null, "NULL");
                return .{ .alter_column = .{ .name = cname, .action = .set_not_null } };
            }
            if (self.eatWord("storage")) {
                return .{ .alter_column = .{ .name = cname, .action = .{
                    .set_storage = try self.parseName(),
                } } };
            }
            if (self.eatWord("statistics")) {
                return .{ .alter_column = .{ .name = cname, .action = .{
                    .set_statistics = try self.parseSignedInt(),
                } } };
            }
            if (self.eat(.lparen)) {
                const params = try self.parseCommaList(
                    ast.StorageParam,
                    4,
                    @TypeOf(self.*).parseStorageParam,
                );
                _ = try self.expect(.rparen, "')'");
                return .{ .alter_column = .{ .name = cname, .action = .{
                    .set_options = params,
                } } };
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
            if (self.eatWord("expression")) {
                const if_exists = try self.eatIfExists();
                return .{ .alter_column = .{ .name = cname, .action = .{
                    .drop_expression = .{ .if_exists = if_exists },
                } } };
            }
            return self.fail(.unexpected_token, "DEFAULT or NOT NULL");
        }
        if (self.eatWord("reset")) {
            _ = try self.expect(.lparen, "'('");
            const names = try self.parseCommaList(
                QualifiedName,
                4,
                @TypeOf(self.*).parseQualifiedNameLoose,
            );
            _ = try self.expect(.rparen, "')'");
            return .{ .alter_column = .{ .name = cname, .action = .{
                .reset_options = names,
            } } };
        }
        if (self.eatWord("options")) {
            _ = try self.expect(.lparen, "'('");
            var options: SmallVector(ast.AlterTable.FdwOption, 2) = .{};
            while (true) {
                var option: ast.AlterTable.FdwOption = .{
                    .op = undefined,
                    .name = undefined,
                };
                if (self.eatKw(.add)) {
                    option.op = .add;
                } else if (self.eatKw(.set)) {
                    option.op = .set;
                } else if (self.eatKw(.drop)) {
                    option.op = .drop;
                } else {
                    option.op = .none;
                }
                option.name = try self.parseName();
                if (option.op != .drop) {
                    if (!self.atStringLiteral())
                        return self.fail(.expected_expression, "option value string");
                    option.value = try self.decodeAnyString(self.advance());
                }
                try options.append(self.arena, option);
                if (!self.eat(.comma)) break;
            }
            _ = try self.expect(.rparen, "')'");
            return .{ .alter_column = .{ .name = cname, .action = .{
                .fdw_options = options,
            } } };
        }
        if (self.eatKw(.type)) {
            const ty = try self.parseTypeName(true, .cast_operator);
            var collate: ?ast.CollationName = null;
            if (self.eatKw(.collate)) collate = try self.parseCollateName();
            var using: ?*Expr = null;
            if (self.eatKw(.using)) using = try self.parseExpr();
            return .{ .alter_column = .{ .name = cname, .action = .{ .set_type = .{ .type_name = ty, .collate = collate, .using = using } } } };
        }
        return self.fail(.unexpected_token, "SET, DROP, or TYPE");
    }
    return self.fail(.unexpected_token, "ADD, DROP, RENAME, or ALTER");
}

/// Parse ALTER CONSTRAINT name followed by
/// DEFERRABLE, NOT DEFERRABLE, INITIALLY
/// DEFERRED, or INITIALLY IMMEDIATE attributes.
/// A repeated identical attribute is accepted;
/// conflicting attributes reject, matching
/// PostgreSQL.
pub fn parseAlterConstraint(self: anytype) Error!ast.AlterTable.AlterConstraint {
    var result: ast.AlterTable.AlterConstraint = .{
        .name = try self.parseName(),
    };
    var seen = false;
    while (true) {
        if (self.eatWord("deferrable")) {
            if (result.deferrable == false)
                return self.fail(.unexpected_token, "conflicting constraint properties");
            result.deferrable = true;
        } else if (self.atKw(.not) and self.peekWordIs(1, "deferrable")) {
            _ = self.advance();
            _ = self.advance();
            if (result.deferrable == true)
                return self.fail(.unexpected_token, "conflicting constraint properties");
            result.deferrable = false;
        } else if (self.eatWord("initially")) {
            const initially: @FieldType(ast.AlterTable.AlterConstraint, "initially") =
                if (self.eatWord("deferred"))
                    .deferred
                else if (self.eatWord("immediate"))
                    .immediate
                else
                    return self.fail(.unexpected_token, "DEFERRED or IMMEDIATE");
            if (result.initially != null and result.initially != initially)
                return self.fail(.unexpected_token, "conflicting constraint properties");
            result.initially = initially;
        } else break;
        seen = true;
    }
    if (!seen)
        return self.fail(.unexpected_token, "DEFERRABLE or INITIALLY");
    if (result.deferrable == false and result.initially == .deferred)
        return self.fail(.unexpected_token, "INITIALLY DEFERRED must be DEFERRABLE");
    return result;
}

// -- transactions and misc statements -----------------------------------

/// Parse CREATE [DEFINER = account] PROCEDURE,
/// FUNCTION, TRIGGER, or EVENT, and CREATE
/// [AGGREGATE] FUNCTION ... SONAME (MySQL).
fn parseMysqlCreateObject(
    self: anytype,
    start: Token,
    or_replace: bool,
) Error!Statement {
    var definer: ?ast.MysqlAccount = null;
    if (self.eatWord("definer")) {
        _ = self.eat(.eq);
        definer = try self.parseMysqlAccount();
    }
    if (self.eatWord("aggregate")) {
        _ = try self.expectKw(.function, "FUNCTION");
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlCreateUdf, .{ self, start, true });
    }
    if (self.eatKw(.procedure)) {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlCreateRoutine, .{ self, start, definer, .procedure });
    }
    if (self.eatKw(.function)) {
        // A UDF definition has no parameter list:
        // CREATE FUNCTION name RETURNS type SONAME.
        if (self.peek(1).kind != .lparen) {
            return try @call(.never_inline, @TypeOf(self.*).parseMysqlCreateUdf, .{ self, start, false });
        }
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlCreateRoutine, .{ self, start, definer, .function });
    }
    if (self.eatKw(.trigger)) {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlCreateTrigger, .{ self, start, definer });
    }
    if (self.eatWord("event")) {
        return try @call(.never_inline, @TypeOf(self.*).parseMysqlCreateEvent, .{ self, start, definer });
    }
    if (self.atKw(.view) or self.atWord("algorithm") or
        self.atWord("sql"))
    {
        // DEFINER-led view: rewind is not available,
        // so parse the view with the definer here.
        const header = try @call(.never_inline, @TypeOf(self.*).parseMysqlViewHeader, .{self});
        _ = try self.expectKw(.view, "VIEW");
        var cv: ast.CreateView = .{
            .span = start.span,
            .temp = false,
            .or_replace = or_replace,
            .if_not_exists = false,
            .name = try self.parseQualifiedNameLoose(),
            .query = undefined,
            .algorithm = header.algorithm,
            .definer = definer,
            .sql_security = header.sql_security,
        };
        if (self.eat(.lparen)) {
            cv.columns = try self.parseNameListOrString(4);
            _ = try self.expect(.rparen, "')'");
        }
        _ = try self.expectKw(.as, "AS");
        cv.query = try self.parseQuery();
        cv.check_option = try self.parseMysqlCheckOption();
        return .{ .span = start.span, .kind = .{ .create_view = cv } };
    }
    return self.fail(.unexpected_token, "PROCEDURE, FUNCTION, TRIGGER, EVENT, or VIEW");
}

/// Parse DROP PROCEDURE, FUNCTION, or EVENT
/// [IF EXISTS] name (MySQL).
fn parseMysqlDropRoutine(
    self: anytype,
    start: Token,
) Error!Statement {
    var kind: @FieldType(ast.Drop, "kind") = undefined;
    if (self.eatKw(.procedure)) {
        kind = .procedure;
    } else if (self.eatKw(.function)) {
        kind = .function;
    } else {
        _ = self.eatWord("event");
        kind = .event;
    }
    const if_exists = try self.eatIfExists();
    const names = try self.parseCommaList(QualifiedName, 2, @TypeOf(self.*).parseQualifiedNameLoose);
    var drop: ast.Drop = .{
        .span = start.span,
        .kind = kind,
        .if_exists = if_exists,
    };
    if (kind == .event) {
        drop.names = names;
    } else {
        for (names.constItems()) |name| {
            try drop.signatures.append(self.arena, .{
                .name = name,
                .args = null,
            });
        }
    }
    return .{ .span = start.span, .kind = .{ .drop = drop } };
}
