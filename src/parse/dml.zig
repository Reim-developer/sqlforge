//! Data manipulation parsing: INSERT, UPDATE, and DELETE.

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

pub fn parseConflictAlgo(self: anytype) Error!?ast.ConflictAlgo {
    // OR conflict algorithms are a SQLite form.
    if (!@TypeOf(self.*).dialect_desc.sqlite_fragments) return null;
    if (self.eatKw(.rollback)) return .rollback;
    if (self.eatKw(.abort)) return .abort;
    if (self.eatKw(.fail)) return .fail;
    if (self.eatKw(.ignore)) return .ignore;
    if (self.eatKw(.replace)) return .replace;
    return null;
}

/// Parse a RETURNING clause: the optional
/// PostgreSQL WITH (OLD AS name, NEW AS name)
/// alias clause, then the select items. The
/// alias entries parse in written order,
/// duplicates included; the checker decides
/// the duplicate verdicts, as PostgreSQL
/// decides them after parsing.
pub fn parseReturning(self: anytype) Error!ast.Returning {
    if (@TypeOf(self.*).dialect_desc.mysql_fragments and self.atKw(.returning))
        return self.fail(.unexpected_token, "RETURNING");
    if (!self.eatKw(.returning)) return .{};
    var returning: ast.Returning = .{};
    if (@TypeOf(self.*).dialect_desc.pg_fragments and
        self.eatKw(.with))
    {
        _ = try self.expect(.lparen, "'('");
        while (true) {
            const start = self.cur();
            const old = if (self.eatWord("old"))
                true
            else if (self.eatWord("new"))
                false
            else
                return self.fail(.unexpected_token, "OLD or NEW");
            _ = try self.expectKw(.as, "AS");
            const name = try self.parseName();
            try returning.aliases.append(self.arena, .{
                .span = start.span.join(name.span),
                .old = old,
                .name = name,
            });
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
    }
    returning.items = try self.parseSelectList();
    return returning;
}

pub fn parseInsert(self: anytype, with: ?ast.With, replace: bool) Error!Statement {
    const start = self.advance(); // INSERT or REPLACE
    const mysql = @TypeOf(self.*).dialect_desc.mysql_fragments;
    var ignore = false;
    var priority: @FieldType(ast.Insert, "priority") = .none;
    if (mysql) {
        if (self.eatKw(.low_priority)) priority = .low else if (self.eatKw(.high_priority)) priority = .high else if (self.eatKw(.delayed)) priority = .delayed;
        ignore = self.eatKw(.ignore);
        if (replace and ignore)
            return self.fail(.unexpected_token, "IGNORE after REPLACE");
    }
    var or_conflict: ?ast.ConflictAlgo = null;
    if (!replace and self.eatKw(.or_)) {
        or_conflict = try self.parseConflictAlgo() orelse
            return self.fail(.unexpected_token, "conflict algorithm");
    }
    if (@TypeOf(self.*).dialect_desc.pg_fragments or (replace and !mysql)) {
        _ = try self.expectKw(.into, "INTO");
    } else {
        _ = self.eatKw(.into);
    }
    const table = try self.parseQualifiedNameOrString();
    var alias: ?Name = null;
    if (self.eatKw(.as)) alias = try self.parseNameOrString();
    var columns: SmallVector(ast.InsertTarget, 4) = .{};
    // PostgreSQL allows a parenthesized query as the
    // source with no column list: INSERT INTO t
    // (SELECT ...). SQLite rejects that form, so the
    // column list reading stays there.
    const paren_query_source = @TypeOf(self.*).dialect_desc.pg_fragments and
        (self.startsParenthesizedQuery() or
            (self.at(.lparen) and self.peekKw(1) == .table));
    if (!paren_query_source and self.eat(.lparen)) {
        columns = try parseInsertTargets(self);
        _ = try self.expect(.rparen, "')'");
    }
    var overriding_system: ?bool = null;
    if (@TypeOf(self.*).dialect_desc.pg_fragments) {
        overriding_system = try self.parseOverriding();
    }
    var source: ast.Insert.Source = undefined;
    if (self.curKw()) |source_kw| switch (source_kw) {
        .default => {
            _ = self.advance();
            _ = try self.expectKw(.values, "VALUES");
            source = .default_values;
        },
        .values => {
            // A VALUES source may continue as a compound
            // query (VALUES ... UNION ...); reparse as a
            // query when a set operation or a query clause
            // follows the rows.
            const save = self.saveState();
            const rows = try self.parseValuesRows();
            if (self.atKw(.union_) or self.atKw(.intersect) or
                self.atKw(.except) or self.atKw(.order) or self.atKw(.limit))
            {
                self.restoreState(save);
                source = .{ .query = try self.parseQuery() };
            } else {
                source = .{ .values = rows };
            }
        },
        .set => {
            if (!mysql) {
                source = .{ .query = try self.parseQuery() };
            } else {
                _ = self.advance(); // SET
                source = .{ .set = try self.create(ast.Insert.SetSource, .{ .assignments = try self.parseAssignments() }) };
            }
        },
        else => {
            source = .{ .query = try self.parseQuery() };
        },
    } else {
        source = .{ .query = try self.parseQuery() };
    }
    var values_alias: ?Name = null;
    var on_duplicate: ?*ast.Insert.OnDuplicate = null;
    if (mysql) {
        if (self.eatKw(.as)) values_alias = try self.parseNameLoose();
        if (self.atKw(.on) and self.peekKw(1) == .duplicate) {
            _ = self.advance(); // ON
            _ = try self.expectKw(.duplicate, "DUPLICATE");
            _ = try self.expectKw(.key, "KEY");
            _ = try self.expectKw(.update, "UPDATE");
            on_duplicate = try self.create(ast.Insert.OnDuplicate, .{ .assignments = try self.parseAssignments() });
        }
    }
    var on_conflicts: SmallVector(ast.Insert.OnConflict, 1) = .{};
    while (self.atOnConflict()) {
        // SQLite has no ON CONFLICT clause after DEFAULT
        // VALUES. REPLACE takes the clause like INSERT.
        if (source == .default_values) {
            return self.fail(.unexpected_token, "ON CONFLICT");
        }
        // After a SELECT source with a FROM clause and no
        // WHERE, GROUP BY, HAVING, WINDOW, ORDER BY, or
        // LIMIT, SQLite reads ON as a join constraint and
        // rejects the upsert clause; a WHERE clause (or a
        // later clause) removes the ambiguity.
        if (@TypeOf(self.*).dialect_desc.sqlite_fragments and
            source == .query)
        {
            const q = source.query;
            if (rightmostCore(q.body)) |core| {
                if (core.from.len > 0 and core.where == null and
                    core.group_by.len == 0 and core.having == null and
                    core.windows.len == 0 and q.order_by.len == 0 and
                    q.limit == null and
                    !endsWithConstrainedJoin(&core.from.constItems()[core.from.len - 1]))
                {
                    return self.fail(.unexpected_token, "ON CONFLICT after a SELECT source without WHERE");
                }
            }
        }
        try on_conflicts.append(self.arena, try self.parseOnConflict());
    }
    const returning = try self.parseReturning();
    return .{
        .span = start.span,
        .kind = .{ .insert = try self.create(ast.Insert, .{
            .span = start.span,
            .with = with,
            .replace = replace,
            .or_conflict = or_conflict,
            .table = table,
            .alias = alias,
            .columns = columns,
            .overriding_system = overriding_system,
            .source = source,
            .on_conflicts = on_conflicts,
            .returning = returning,
            .ignore = ignore,
            .priority = priority,
            .values_alias = values_alias,
            .on_duplicate = on_duplicate,
        }) },
    };
}

pub fn parseOnConflict(self: anytype) Error!ast.Insert.OnConflict {
    _ = self.advance(); // ON
    _ = try self.expectKw(.conflict, "CONFLICT");
    var target: ?ast.Insert.Target = null;
    if (self.eat(.lparen)) {
        var t: ast.Insert.Target = .{};
        t.columns = try self.parseCommaList(ast.IndexedColumn, 2, @TypeOf(self.*).parseIndexedColumn);
        _ = try self.expect(.rparen, "')'");
        if (self.eatKw(.where)) t.where = try self.parseExpr();
        target = t;
    } else if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.on)) {
        // ON CONFLICT ON CONSTRAINT is a PostgreSQL form.
        _ = try self.expectKw(.constraint, "CONSTRAINT");
        target = .{ .constraint_name = try self.parseName() };
    }
    _ = try self.expectKw(.do, "DO");
    if (self.eatKw(.nothing)) {
        return .{ .target = target, .action = .nothing };
    }
    _ = try self.expectKw(.update, "UPDATE");
    _ = try self.expectKw(.set, "SET");
    const assignments = try self.parseAssignments();
    var where: ?*Expr = null;
    if (self.eatKw(.where)) where = try self.parseExpr();
    return .{
        .target = target,
        .action = .{ .update = .{ .assignments = assignments, .where = where } },
    };
}

pub fn parseAssignments(self: anytype) Error!SmallVector(ast.Assignment, 4) {
    return try self.parseCommaList(ast.Assignment, 4, @TypeOf(self.*).parseAssignment);
}

pub fn parseAssignment(self: anytype) Error!ast.Assignment {
    var columns: SmallVector(ast.InsertTarget, 4) = .{};
    var span: Span = self.cur().span;
    if (self.eat(.lparen)) {
        columns = try parseInsertTargets(self);
        const close = try self.expect(.rparen, "')'");
        span = span.join(close.span);
    } else {
        const target = try parseInsertTarget(self);
        span = target.span;
        try columns.append(self.arena, target);
    }
    _ = try self.expect(.eq, "'='");
    var value: ast.Assignment.Value = undefined;
    if (self.atKw(.default)) {
        _ = self.advance();
        value = .default;
    } else if (self.startsAssignmentQuery()) {
        _ = self.advance(); // (
        const q = try self.parseQuery();
        _ = try self.expect(.rparen, "')'");
        value = .{ .query = q };
    } else {
        const saved = self.allow_default;
        self.allow_default = true;
        const expr = try self.parseExpr();
        self.allow_default = saved;
        // A parenthesized DEFAULT is the same assignment
        // as the bare form; normalize so the printed
        // form re-parses to the same AST.
        value = if (expr.kind == .default) .default else .{ .expr = expr };
    }
    return .{
        .span = span,
        .columns = columns,
        .value = value,
    };
}

/// The rightmost SELECT core of a query, following set
/// operations and parentheses.
fn rightmostCore(body: *const ast.QueryBody) ?ast.SelectCore {
    return switch (body.kind) {
        .select => |core| core,
        .set_op => |op| rightmostCore(op.right),
        .paren => |inner| rightmostCore(inner.body),
        .values => null,
    };
}

/// True when a table expression ends in a join with an
/// ON or USING constraint, which makes a following ON
/// CONFLICT unambiguous for SQLite.
fn endsWithConstrainedJoin(expr: *const ast.TableExpr) bool {
    return switch (expr.kind) {
        .join => |j| j.constraint != null,
        .paren => |p| endsWithConstrainedJoin(p.inner),
        else => false,
    };
}

pub fn peekQueryStart(self: anytype, off: usize) bool {
    const t = self.peek(off);
    return lexer.isKeyword(t, .select) or lexer.isKeyword(t, .with) or lexer.isKeyword(t, .values);
}

/// True when an ON CONFLICT clause starts here. The
/// two-keyword lookahead distinguishes it from a join
/// ON condition.
pub fn atOnConflict(self: anytype) bool {
    return self.atKw(.on) and self.peekKw(1) == .conflict;
}

/// True when a parenthesized query starts here, as in
/// an assignment value `= (SELECT ...)`.
pub fn startsParenthesizedQuery(self: anytype) bool {
    return self.at(.lparen) and self.peekQueryStart(1);
}

/// True when an assignment value is the query form
/// `= (SELECT ...)`: a parenthesized query with no
/// operator tail. With a tail (`= (SELECT 1) OR b`)
/// the value is a subquery expression, and a doubly
/// parenthesized query is an expression too; a bare
/// SELECT is never an assignment value.
pub fn startsAssignmentQuery(self: anytype) bool {
    if (!self.startsParenthesizedQuery()) return false;
    // Scan to the close paren matching the current one.
    var depth: usize = 0;
    var i: usize = 0;
    while (true) {
        const kind = self.peek(i).kind;
        if (kind == .eof) return false;
        if (kind == .lparen) depth += 1;
        if (kind == .rparen) {
            depth -= 1;
            if (depth == 0) break;
        }
        i += 1;
    }
    const next = self.peek(i + 1);
    switch (next.kind) {
        .dot,
        .lbracket,
        .star,
        .plus,
        .minus,
        .slash,
        .percent,
        .caret,
        .amp,
        .pipe,
        .concat,
        .eq,
        .ne,
        .lt,
        .gt,
        .le,
        .ge,
        .shift_left,
        .shift_right,
        .colon_colon,
        .fat_arrow,
        .arrow,
        .arrow_text,
        .hash_arrow,
        .hash_arrow_text,
        .at_gt,
        .lt_at,
        .at_at,
        .tilde_star,
        .bang_tilde,
        .bang_tilde_star,
        .caret_at,
        .question,
        .question_pipe,
        .question_amp,
        .custom_op,
        => return false,
        else => {},
    }
    if (lexer.isKeyword(next, .or_) or
        lexer.isKeyword(next, .and_) or
        lexer.isKeyword(next, .is) or
        lexer.isKeyword(next, .isnull) or
        lexer.isKeyword(next, .notnull) or
        lexer.isKeyword(next, .not) or
        lexer.isKeyword(next, .collate) or
        lexer.isKeyword(next, .between) or
        lexer.isKeyword(next, .in_) or
        lexer.isKeyword(next, .like) or
        lexer.isKeyword(next, .ilike) or
        lexer.isKeyword(next, .glob) or
        lexer.isKeyword(next, .regexp) or
        lexer.isKeyword(next, .match) or
        lexer.isKeyword(next, .similar) or
        lexer.isKeyword(next, .operator) or
        lexer.isKeyword(next, .at))
    {
        return false;
    }
    return true;
}

/// Parse the optional INDEXED BY / NOT INDEXED suffix
/// of a table reference.
pub fn parseIndexedSuffix(self: anytype, ref: *ast.TableExpr.TableRef) Error!void {
    if (@TypeOf(self.*).dialect_desc.mysql_fragments) {
        var hints: SmallVector(ast.MysqlOption, 2) = .{};
        while (self.atKw(.use) or self.atKw(.ignore) or self.atKw(.force)) {
            const start = self.advance();
            var upper: [16]u8 = undefined;
            const verb = std.ascii.upperString(&upper, start.text);
            var written = try std.fmt.allocPrint(self.arena, "{s} INDEX", .{verb});
            if (!(self.eatKw(.index) or self.eatKw(.key)))
                return self.fail(.unexpected_token, "INDEX");
            if (self.eatKw(.for_)) {
                if (self.eatKw(.join)) {
                    written = try std.fmt.allocPrint(self.arena, "{s} INDEX FOR JOIN", .{verb});
                } else if (self.eatKw(.order)) {
                    _ = try self.expectKw(.by, "BY");
                    written = try std.fmt.allocPrint(self.arena, "{s} INDEX FOR ORDER BY", .{verb});
                } else if (self.eatKw(.group)) {
                    _ = try self.expectKw(.by, "BY");
                    written = try std.fmt.allocPrint(self.arena, "{s} INDEX FOR GROUP BY", .{verb});
                } else return self.fail(.unexpected_token, "JOIN, ORDER BY, or GROUP BY");
            }
            _ = try self.expect(.lparen, "'('");
            var option: ast.MysqlOption = .{
                .span = start.span,
                .name = try self.internName(start.span, written),
                .no_equals = true,
                .paren_value = true,
            };
            if (!self.at(.rparen)) {
                const first = try self.parseNameLoose();
                var parts: SmallVector(Name, 2) = .{};
                try parts.append(self.arena, first);
                const first_expr = try self.makeExpr(first.span, .{ .column = .{ .span = first.span, .parts = parts } });
                var value_expr = first_expr;
                if (self.at(.comma)) {
                    var items: SmallVector(*Expr, 4) = .{};
                    try items.append(self.arena, first_expr);
                    while (self.eat(.comma)) {
                        const idx = try self.parseNameLoose();
                        var idx_parts: SmallVector(Name, 2) = .{};
                        try idx_parts.append(self.arena, idx);
                        try items.append(self.arena, try self.makeExpr(idx.span, .{ .column = .{ .span = idx.span, .parts = idx_parts } }));
                    }
                    value_expr = try self.makeExpr(first.span, .{ .row = items });
                }
                option.value = .{ .expr = value_expr };
            }
            _ = try self.expect(.rparen, "')'");
            try hints.append(self.arena, option);
        }
        ref.mysql_hints = try self.finishList(ast.MysqlOption, 2, &hints);
        return;
    }
    // INDEXED BY is a SQLite form.
    if (!@TypeOf(self.*).dialect_desc.sqlite_fragments) return;
    switch (self.curKw() orelse return) {
        .indexed => {
            _ = self.advance();
            _ = try self.expectKw(.by, "BY");
            ref.indexed_by = try self.parseNameOrString();
        },
        .not => {
            _ = self.advance();
            _ = try self.expectKw(.indexed, "INDEXED");
            ref.not_indexed = true;
        },
        else => {},
    }
}

pub fn parseTableRef(self: anytype) Error!ast.TableExpr.TableRef {
    const only = @TypeOf(self.*).dialect_desc.pg_fragments and self.eatKw(.only);
    var only_paren = false;
    if (only and self.at(.lparen)) {
        _ = self.advance();
        only_paren = true;
    }
    const name = try self.parseQualifiedNameOrString();
    if (only_paren) _ = try self.expect(.rparen, "')'");
    const star = @TypeOf(self.*).dialect_desc.pg_fragments and !only_paren and self.eat(.star);
    const alias = try self.parseOptionalTableAlias();
    if (alias) |a| {
        if (a.columns.len > 0) {
            return self.fail(.unexpected_token, "alias column list");
        }
    }
    var ref: ast.TableExpr.TableRef = .{ .only = only, .only_paren = only_paren, .star = star, .name = name, .alias = alias };
    try self.parseIndexedSuffix(&ref);
    return ref;
}

fn leftmostTableRef(expr: *const ast.TableExpr) ?ast.TableExpr.TableRef {
    return switch (expr.kind) {
        .table => |ref| ref,
        .join => |j| leftmostTableRef(j.left),
        .paren => |paren| leftmostTableRef(paren.inner),
        else => null,
    };
}

pub fn parseUpdate(self: anytype, with: ?ast.With) Error!Statement {
    const start = try self.expectKw(.update, "UPDATE");
    const mysql = @TypeOf(self.*).dialect_desc.mysql_fragments;
    var low_priority = false;
    var ignore = false;
    if (mysql) {
        low_priority = self.eatKw(.low_priority);
        ignore = self.eatKw(.ignore);
    }
    var or_conflict: ?ast.ConflictAlgo = null;
    if (self.eatKw(.or_)) {
        or_conflict = try self.parseConflictAlgo() orelse
            return self.fail(.unexpected_token, "conflict algorithm");
    }
    var table: ast.TableExpr.TableRef = undefined;
    var extra_tables: SmallVector(ast.TableExpr, 2) = .{};
    var table_expr: ?*ast.TableExpr = null;
    if (mysql) {
        const list = try self.parseTableExprList();
        const first = list.constItems()[0];
        table = leftmostTableRef(&first) orelse return self.fail(.unexpected_token, "table name");
        if (first.kind != .table) {
            table_expr = try self.create(ast.TableExpr, first);
        }
        for (list.constItems()[1..]) |item| try extra_tables.append(self.arena, item);
    } else {
        table = try self.parseTableRef();
    }
    if (self.in_trigger_body and table.alias != null) {
        return self.fail(.unexpected_token, "table alias in a trigger body");
    }
    _ = try self.expectKw(.set, "SET");
    const assignments = try self.parseAssignments();
    var upd: ast.Update = .{
        .span = start.span,
        .with = with,
        .or_conflict = or_conflict,
        .table = table,
        .assignments = assignments,
        .ignore = ignore,
        .low_priority = low_priority,
        .extra_tables = extra_tables,
        .table_expr = table_expr,
    };
    if (self.eatKw(.from)) upd.from = try self.parseTableExprList();
    if (self.eatKw(.where)) {
        if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atWord("current") and
            self.peekKw(1) == .of)
        {
            _ = self.advance(); // CURRENT
            _ = try self.expectKw(.of, "OF");
            upd.current_of = try self.parseName();
        } else {
            upd.where = try self.parseExpr();
        }
    }
    if (self.in_trigger_body and self.atKw(.returning)) {
        return self.fail(.unexpected_token, "RETURNING in a trigger body");
    }
    upd.returning = try self.parseReturning();
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments or mysql) {
        if (self.atKw(.order)) upd.order_by = try self.parseOrderBy();
        upd.limit = try self.parseLimitClause();
    }
    return .{ .span = start.span, .kind = .{ .update = try self.create(ast.Update, upd) } };
}

pub fn parseDelete(self: anytype, with: ?ast.With) Error!Statement {
    const start = try self.expectKw(.delete, "DELETE");
    const mysql = @TypeOf(self.*).dialect_desc.mysql_fragments;
    var low_priority = false;
    var quick = false;
    var ignore = false;
    var targets: SmallVector(QualifiedName, 2) = .{};
    if (mysql) {
        low_priority = self.eatKw(.low_priority);
        quick = self.eatKw(.quick);
        ignore = self.eatKw(.ignore);
        if (!self.atKw(.from)) {
            while (true) {
                try targets.append(self.arena, try self.parseQualifiedNameLoose());
                if (self.eatKw(.from)) break;
                _ = try self.expect(.comma, "','");
            }
        } else {
            _ = self.advance(); // FROM
        }
    } else {
        _ = try self.expectKw(.from, "FROM");
    }
    var table: ast.TableExpr.TableRef = undefined;
    var extra_tables: SmallVector(ast.TableExpr, 2) = .{};
    var table_expr: ?*ast.TableExpr = null;
    if (mysql) {
        const list = try self.parseTableExprList();
        const first = list.constItems()[0];
        table = leftmostTableRef(&first) orelse return self.fail(.unexpected_token, "table name");
        if (first.kind != .table) table_expr = try self.create(ast.TableExpr, first);
        for (list.constItems()[1..]) |item| try extra_tables.append(self.arena, item);
    } else {
        table = try self.parseTableRef();
    }
    if (self.in_trigger_body and table.alias != null) {
        return self.fail(.unexpected_token, "table alias in a trigger body");
    }
    var del: ast.Delete = .{
        .span = start.span,
        .with = with,
        .table = table,
        .ignore = ignore,
        .low_priority = low_priority,
        .quick = quick,
        .targets = targets,
        .extra_tables = extra_tables,
        .table_expr = table_expr,
    };
    // DELETE USING is a PostgreSQL form.
    if ((@TypeOf(self.*).dialect_desc.pg_fragments or mysql) and self.eatKw(.using)) del.using = try self.parseTableExprList();
    if (self.eatKw(.where)) {
        if (@TypeOf(self.*).dialect_desc.pg_fragments and self.atWord("current") and
            self.peekKw(1) == .of)
        {
            _ = self.advance(); // CURRENT
            _ = try self.expectKw(.of, "OF");
            del.current_of = try self.parseName();
        } else {
            del.where = try self.parseExpr();
        }
    }
    if (self.in_trigger_body and self.atKw(.returning)) {
        return self.fail(.unexpected_token, "RETURNING in a trigger body");
    }
    del.returning = try self.parseReturning();
    if (@TypeOf(self.*).dialect_desc.sqlite_fragments or mysql) {
        if (self.atKw(.order)) del.order_by = try self.parseOrderBy();
        del.limit = try self.parseLimitClause();
    }
    return .{ .span = start.span, .kind = .{ .delete = try self.create(ast.Delete, del) } };
}

// -- DDL ----------------------------------------------------------------

/// Parse an OVERRIDING {SYSTEM|USER} VALUE clause
/// (PostgreSQL INSERT and MERGE INSERT actions).
/// Returns true for SYSTEM, false for USER, and
/// null when no clause was written.
pub fn parseOverriding(self: anytype) Error!?bool {
    if (!self.eatWord("overriding")) return null;
    var system: bool = undefined;
    if (self.eatWord("system")) {
        system = true;
    } else if (self.eatWord("user")) {
        system = false;
    } else {
        return self.fail(.unexpected_token, "SYSTEM or USER");
    }
    if (!self.eatWord("value")) {
        return self.fail(.unexpected_token, "VALUE");
    }
    return system;
}

/// Parse MERGE (PostgreSQL). The MERGE keyword is
/// current on entry. UPDATE assignments reuse the
/// UPDATE clause parser and the INSERT action
/// reuses the INSERT column and OVERRIDING clause
/// parsers.
pub fn parseMerge(self: anytype, with: ?ast.With) Error!Statement {
    const start = try self.expectKw(.merge, "MERGE");
    _ = try self.expectKw(.into, "INTO");
    const target = try self.parseTableRef();
    if (target.alias) |alias| {
        if (alias.columns.len > 0) {
            return self.fail(.unexpected_token, "alias column list");
        }
    }
    _ = try self.expectKw(.using, "USING");
    const source = try self.parseTableExpr();
    _ = try self.expectKw(.on, "ON");
    const on = try self.parseExpr();
    var actions: SmallVector(ast.Merge.Action, 2) = .{};
    while (self.atKw(.when)) {
        const action = try self.parseMergeAction();
        // An unconditional WHEN clause makes a
        // later WHEN clause of the same match kind
        // unreachable, which PostgreSQL rejects.
        for (actions.constItems()) |previous| {
            if (previous.match == action.match and
                previous.condition == null)
            {
                return self.fail(.unexpected_token, "unreachable WHEN clause");
            }
        }
        try actions.append(self.arena, action);
    }
    if (actions.len == 0) {
        return self.fail(.unexpected_token, "WHEN");
    }
    const returning = try self.parseReturning();
    const merge = try self.create(ast.Merge, .{
        .span = start.span,
        .with = with,
        .target = target,
        .source = source,
        .on = on,
        .actions = actions,
        .returning = returning,
    });
    return .{ .span = start.span, .kind = .{ .merge = merge } };
}

/// Parse one MERGE WHEN clause. The action forms
/// are restricted by match kind in the grammar:
/// matched clauses take UPDATE, DELETE, or DO
/// NOTHING; not-matched clauses take INSERT or
/// DO NOTHING; NOT MATCHED BY SOURCE also takes
/// UPDATE and DELETE.
pub fn parseMergeAction(self: anytype) Error!ast.Merge.Action {
    const start = try self.expectKw(.when, "WHEN");
    var match: ast.Merge.Match = undefined;
    if (self.eatWord("matched")) {
        match = .matched;
    } else if (self.eatKw(.not)) {
        if (!self.eatWord("matched")) {
            return self.fail(.unexpected_token, "MATCHED");
        }
        match = .not_matched;
        if (self.eatKw(.by)) {
            if (self.eatWord("source")) {
                match = .not_matched_by_source;
            } else if (self.eatWord("target")) {
                match = .not_matched_by_target;
            } else {
                return self.fail(.unexpected_token, "SOURCE or TARGET");
            }
        }
    } else {
        return self.fail(.unexpected_token, "MATCHED or NOT MATCHED");
    }
    var condition: ?*Expr = null;
    if (self.eatKw(.and_)) {
        condition = try self.parseExpr();
    }
    _ = try self.expectKw(.then, "THEN");
    const can_update_delete = match == .matched or
        match == .not_matched_by_source;
    const can_insert = match == .not_matched or
        match == .not_matched_by_target;
    var action: ast.Merge.Kind = undefined;
    if (self.eatKw(.do)) {
        _ = try self.expectKw(.nothing, "NOTHING");
        action = .do_nothing;
    } else if (can_update_delete and self.eatKw(.update)) {
        _ = try self.expectKw(.set, "SET");
        action = .{ .update = try self.parseAssignments() };
    } else if (can_update_delete and self.eatKw(.delete)) {
        action = .delete;
    } else if (can_insert and self.eatKw(.insert)) {
        var insert: ast.Merge.InsertAction = .{ .values = .{} };
        if (self.eat(.lparen)) {
            insert.columns = try parseInsertTargets(self);
            _ = try self.expect(.rparen, "')'");
        }
        insert.overriding_system = try self.parseOverriding();
        if (self.eatKw(.default)) {
            _ = try self.expectKw(.values, "VALUES");
            insert.default_values = true;
        } else {
            _ = try self.expectKw(.values, "VALUES");
            _ = try self.expect(.lparen, "'('");
            const saved = self.allow_default;
            self.allow_default = true;
            insert.values = try self.parseCommaList(*Expr, 4, @TypeOf(self.*).parseExpr);
            self.allow_default = saved;
            _ = try self.expect(.rparen, "')'");
        }
        action = .{ .insert = insert };
    } else {
        return self.fail(.unexpected_token, "merge action");
    }
    return .{
        .span = start.span,
        .match = match,
        .condition = condition,
        .action = action,
    };
}

/// Parse an INSERT target list: column names with
/// optional indirection paths in PostgreSQL
/// (field selections and subscripts or slices);
/// plain names in SQLite, where a string name is
/// also admitted.
pub fn parseInsertTargets(
    self: anytype,
) Error!SmallVector(ast.InsertTarget, 4) {
    var targets: SmallVector(ast.InsertTarget, 4) = .{};
    while (true) {
        try targets.append(self.arena, try parseInsertTarget(self));
        if (!self.eat(.comma)) break;
    }
    return targets;
}

/// Parse one target column: a name with an
/// optional indirection path in PostgreSQL
/// (field selections, subscripts or slices,
/// and a trailing star step the checker
/// rejects); a plain name in SQLite, where a
/// string name is also admitted.
pub fn parseInsertTarget(self: anytype) Error!ast.InsertTarget {
    const name = try self.parseNameOrString();
    var target: ast.InsertTarget = .{
        .span = name.span,
        .name = name,
    };
    if (@TypeOf(self.*).dialect_desc.pg_fragments or @TypeOf(self.*).dialect_desc.mysql_fragments) {
        var steps: SmallVector(ast.InsertTarget.Step, 2) = .{};
        while (true) {
            if (self.at(.dot) and self.peek(1).kind == .star) {
                _ = self.advance(); // dot
                const star = self.advance();
                target.span = target.span.join(star.span);
                try steps.append(self.arena, .star);
                break;
            } else if (self.eat(.dot)) {
                const field = try self.parseName();
                target.span = target.span.join(field.span);
                try steps.append(self.arena, .{ .field = field });
            } else if (self.at(.lbracket)) {
                const open = self.advance();
                var sub: ast.InsertTarget.Subscript = .{};
                if (!self.at(.colon)) {
                    sub.lower = try self.parseExpr();
                }
                if (self.eat(.colon)) {
                    sub.slice = true;
                    if (!self.at(.rbracket)) {
                        sub.upper = try self.parseExpr();
                    }
                }
                const close = try self.expect(.rbracket, "']'");
                target.span = target.span.join(open.span.join(close.span));
                try steps.append(self.arena, .{ .subscript = sub });
            } else break;
        }
        target.path = try self.finishList(ast.InsertTarget.Step, 2, &steps);
    }
    return target;
}
