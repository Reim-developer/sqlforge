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
    if (self.eatKw(.rollback)) return .rollback;
    if (self.eatKw(.abort)) return .abort;
    if (self.eatKw(.fail)) return .fail;
    if (self.eatKw(.ignore)) return .ignore;
    if (self.eatKw(.replace)) return .replace;
    return null;
}

pub fn parseReturning(self: anytype) Error!SmallVector(ast.SelectItem, 4) {
    if (!self.eatKw(.returning)) return .{};
    return try self.parseSelectList();
}

pub fn parseInsert(self: anytype, with: ?ast.With, replace: bool) Error!Statement {
    const start = self.advance(); // INSERT or REPLACE
    var or_conflict: ?ast.ConflictAlgo = null;
    if (!replace and self.eatKw(.or_)) {
        or_conflict = try self.parseConflictAlgo() orelse
            return self.fail(.unexpected_token, "conflict algorithm");
    }
    _ = self.eatKw(.into); // INTO is optional in PostgreSQL.
    const table = try self.parseQualifiedName();
    var alias: ?Name = null;
    if (self.eatKw(.as)) alias = try self.parseNameLoose();
    var columns: SmallVector(Name, 4) = .{};
    if (self.eat(.lparen)) {
        columns = try self.parseNameList(4);
        _ = try self.expect(.rparen, "')'");
    }
    var source: ast.Insert.Source = undefined;
    if (self.curKw()) |source_kw| switch (source_kw) {
        .default => {
            _ = self.advance();
            _ = try self.expectKw(.values, "VALUES");
            source = .default_values;
        },
        .values => {
            source = .{ .values = try self.parseValuesRows() };
        },
        else => {
            source = .{ .query = try self.parseQuery() };
        },
    } else {
        source = .{ .query = try self.parseQuery() };
    }
    var on_conflict: ?ast.Insert.OnConflict = null;
    if (self.atOnConflict()) {
        on_conflict = try self.parseOnConflict();
    }
    const returning = try self.parseReturning();
    return .{
        .span = start.span,
        .kind = .{ .insert = .{
            .span = start.span,
            .with = with,
            .replace = replace,
            .or_conflict = or_conflict,
            .table = table,
            .alias = alias,
            .columns = columns,
            .source = source,
            .on_conflict = on_conflict,
            .returning = returning,
        } },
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
    } else if (self.eatKw(.on)) {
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
    var columns: SmallVector(Name, 4) = .{};
    var span: Span = self.cur().span;
    if (self.eat(.lparen)) {
        columns = try self.parseNameList(4);
        const close = try self.expect(.rparen, "')'");
        span = span.join(close.span);
    } else {
        const name = try self.parseName();
        span = name.span;
        try columns.append(self.arena, name);
    }
    _ = try self.expect(.eq, "'='");
    var value: ast.Assignment.Value = undefined;
    if (self.atKw(.default)) {
        _ = self.advance();
        value = .default;
    } else if (self.startsParenthesizedQuery()) {
        _ = self.advance();
        const q = try self.parseQuery();
        _ = try self.expect(.rparen, "')'");
        value = .{ .query = q };
    } else {
        const saved = self.allow_default;
        self.allow_default = true;
        value = .{ .expr = try self.parseExpr() };
        self.allow_default = saved;
    }
    return .{
        .span = span,
        .columns = columns,
        .value = value,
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

/// Parse the optional INDEXED BY / NOT INDEXED suffix
/// of a table reference.
pub fn parseIndexedSuffix(self: anytype, ref: *ast.TableExpr.TableRef) Error!void {
    switch (self.curKw() orelse return) {
        .indexed => {
            _ = self.advance();
            _ = try self.expectKw(.by, "BY");
            ref.indexed_by = try self.parseName();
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
    const name = try self.parseQualifiedName();
    const alias = try self.parseOptionalTableAlias();
    var ref: ast.TableExpr.TableRef = .{ .name = name, .alias = alias };
    try self.parseIndexedSuffix(&ref);
    return ref;
}

pub fn parseUpdate(self: anytype, with: ?ast.With) Error!Statement {
    const start = try self.expectKw(.update, "UPDATE");
    var or_conflict: ?ast.ConflictAlgo = null;
    if (self.eatKw(.or_)) {
        or_conflict = try self.parseConflictAlgo() orelse
            return self.fail(.unexpected_token, "conflict algorithm");
    }
    const table = try self.parseTableRef();
    _ = try self.expectKw(.set, "SET");
    const assignments = try self.parseAssignments();
    var upd: ast.Update = .{
        .span = start.span,
        .with = with,
        .or_conflict = or_conflict,
        .table = table,
        .assignments = assignments,
    };
    if (self.eatKw(.from)) upd.from = try self.parseTableExprList();
    if (self.eatKw(.where)) upd.where = try self.parseExpr();
    upd.returning = try self.parseReturning();
    if (self.atKw(.order)) upd.order_by = try self.parseOrderBy();
    upd.limit = try self.parseLimitClause();
    return .{ .span = start.span, .kind = .{ .update = upd } };
}

pub fn parseDelete(self: anytype, with: ?ast.With) Error!Statement {
    const start = try self.expectKw(.delete, "DELETE");
    _ = try self.expectKw(.from, "FROM");
    const table = try self.parseTableRef();
    var del: ast.Delete = .{
        .span = start.span,
        .with = with,
        .table = table,
    };
    if (self.eatKw(.using)) del.using = try self.parseTableExprList();
    if (self.eatKw(.where)) del.where = try self.parseExpr();
    del.returning = try self.parseReturning();
    if (self.atKw(.order)) del.order_by = try self.parseOrderBy();
    del.limit = try self.parseLimitClause();
    return .{ .span = start.span, .kind = .{ .delete = del } };
}

// -- DDL ----------------------------------------------------------------
