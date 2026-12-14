//! Table-expression parsing: FROM items, joins,
//! table functions, and table aliases.
//! table expressions, and ORDER BY.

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

pub fn parseTableExprList(self: anytype) Error!SmallVector(ast.TableExpr, 2) {
    return try self.runEntry(.{ .table_list = .{} }, "res_table_list");
}

/// The join operator ahead, if any: its kind, its
/// NATURAL flag, and the number of tokens it spans
/// (including JOIN). SQLite accepts up to three join
/// words before JOIN and validates the combination
/// semantically, so unknown words are collected and
/// ignored; PostgreSQL accepts only the standard
/// combinations.
pub fn scanJoinOp(self: anytype) ?struct { kind: ast.TableExpr.JoinKind, natural: bool, span: usize } {
    const desc = @TypeOf(self.*).dialect_desc;
    if (desc.mysql_fragments and self.peekKw(0) == .straight_join) {
        return .{ .kind = .straight, .natural = false, .span = 1 };
    }
    var natural = false;
    var left_flag = false;
    var right_flag = false;
    var cross_flag = false;
    const Word = enum { natural, left, right, full, cross, inner, outer, other };
    var words: [3]Word = undefined;
    var word_count: usize = 0;
    var i: usize = 0;
    while (i <= 3) : (i += 1) {
        const kw = self.peekKw(i);
        if (kw == .join) {
            // PostgreSQL accepts only the standard
            // combinations; SQLite validates the
            // combination semantically.
            if (!desc.sqlite_fragments) {
                const seq = words[0..word_count];
                const body: []const Word = if (seq.len > 0 and seq[0] == .natural) seq[1..] else seq;
                const valid = blk: {
                    if (body.len == 0) break :blk true;
                    if (body.len == 1) break :blk switch (body[0]) {
                        .left, .right, .full, .cross, .inner => true,
                        else => false,
                    };
                    if (body.len == 2) break :blk body[1] == .outer and switch (body[0]) {
                        .left, .right, .full => true,
                        else => false,
                    };
                    break :blk false;
                };
                if (!valid) return null;
            }
            const kind: ast.TableExpr.JoinKind = if (left_flag and right_flag)
                .full
            else if (left_flag)
                .left
            else if (right_flag)
                .right
            else if (cross_flag)
                .cross
            else
                .inner;
            return .{ .kind = kind, .natural = natural, .span = i + 1 };
        }
        if (i == 3) return null;
        switch (kw orelse {
            // A bare word counts as a join word only
            // in SQLite mode and only when a JOIN
            // follows within the word budget.
            if (!desc.sqlite_fragments) return null;
            if (self.peek(i).kind != .word) return null;
            words[word_count] = .other;
            word_count += 1;
            continue;
        }) {
            .natural => {
                natural = true;
                words[word_count] = .natural;
            },
            .left => {
                left_flag = true;
                words[word_count] = .left;
            },
            .right => {
                right_flag = true;
                words[word_count] = .right;
            },
            .full => {
                left_flag = true;
                right_flag = true;
                words[word_count] = .full;
            },
            .cross => {
                cross_flag = true;
                words[word_count] = .cross;
            },
            .inner => words[word_count] = .inner,
            .outer => words[word_count] = .outer,
            else => return null,
        }
        word_count += 1;
    }
    return null;
}

pub fn parseTableExpr(self: anytype) Error!ast.TableExpr {
    return try self.runEntry(.{ .table_expr = .{} }, "res_table");
}

pub fn parseTablePrimary(self: anytype) Error!ast.TableExpr {
    return try self.runEntry(.{ .table_primary = .{} }, "res_table");
}

pub fn parseOptionalTableAlias(self: anytype) Error!?ast.TableAlias {
    var name: Name = undefined;
    if (self.eatKw(.as)) {
        name = try self.parseNameOrString();
    } else if (self.at(.string)) {
        name = try self.parseNameOrString();
    } else {
        // A FORMAT JSON pair is a JSON clause,
        // never a bare table alias (it closes a
        // JSON_ARRAY query element).
        if (@TypeOf(self.*).dialect_desc.pg_fragments and
            self.atWord("format") and self.peekWordIs(1, "json")) return null;
        if (!self.atLooseNameStart()) return null;
        if (self.curKw()) |k| {
            if (@import("dialect").keywordIn(@TypeOf(self.*).dialect_desc.table_alias_stop, k)) return null;
            switch (k) {
                .window => {
                    if ((self.peekNameStart(1) or self.peek(1).kind == .string) and self.peekKw(2) == .as and
                        self.peek(3).kind == .lparen) return null;
                },
                else => {},
            }
        }
        name = try self.parseName();
    }
    var alias: ast.TableAlias = .{ .span = name.span, .name = name };
    // Alias column-name lists are a PostgreSQL form.
    if (@TypeOf(self.*).dialect_desc.pg_fragments and self.eat(.lparen)) {
        // Column aliases, optionally with types
        // for record-returning table functions:
        // AS t(a int, b text). A type is present
        // when a type name follows the column
        // name before the comma or close paren.
        var column_types: SmallVector(?ast.TypeName, 4) = .{};
        while (true) {
            const col = try self.parseName();
            try alias.columns.append(self.arena, col);
            var col_type: ?ast.TypeName = null;
            if (!self.at(.comma) and !self.at(.rparen)) {
                col_type = try self.parseTypeName(true, .pg_type);
            }
            try column_types.append(self.arena, col_type);
            if (!self.eat(.comma)) break;
        }
        alias.column_types = try mem.finishSlice(
            self.arena,
            ?ast.TypeName,
            column_types.constItems(),
        );
        const close = try self.expect(.rparen, "')'");
        alias.span = name.span.join(close.span);
    }
    return alias;
}

// -- DML ---------------------------------------------------------------
