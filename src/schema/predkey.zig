//! Structural comparison keys for expressions.
//!
//! SQLite matches an UPSERT inference predicate
//! against a partial index predicate with
//! `sqlite3ExprCompare`, a structural comparison of
//! the two expression trees: operators must match
//! (`=` and `==` are one operator, `<>` and `!=`
//! are one), columns compare by resolved identity,
//! integer literals compare by value when both fit
//! in 32 bits and by token text otherwise, float
//! and type-name tokens compare verbatim, function
//! and collation names compare case-insensitively,
//! and no implication reasoning is performed (a
//! stronger predicate such as `a > 1` does not
//! match an index predicate `a > 0`).
//!
//! This module encodes an expression into a
//! canonical key string with exactly those
//! equivalence classes, so two expressions match
//! under SQLite's comparison precisely when their
//! keys are byte-equal. Expressions the encoder
//! cannot map onto SQLite's operator semantics
//! (constructs outside the SQLite dialect) yield
//! null: callers defer those comparisons to
//! unchecked instead of guessing a verdict.

const std = @import("std");
const ast = @import("ast");
const mem = @import("mem");
const model = @import("model.zig");

const SmallVector = mem.SmallVector;
const Expr = ast.Expr;
const Table = model.Table;

pub const EncodeError = error{ OutOfMemory, NotImplemented };

const Enc = struct {
    alloc: std.mem.Allocator,
    out: SmallVector(u8, 64) = .{},
    unknown: bool = false,
};

fn raw(enc: *Enc, text: []const u8) EncodeError!void {
    for (text) |c| try enc.out.append(enc.alloc, c);
}

fn field(enc: *Enc, text: []const u8) EncodeError!void {
    var buf: [24]u8 = undefined;
    const head = std.fmt.bufPrint(&buf, "{d}:", .{text.len}) catch unreachable;
    try raw(enc, head);
    try raw(enc, text);
}

fn lowerField(enc: *Enc, text: []const u8) EncodeError!void {
    var buf: [24]u8 = undefined;
    const head = std.fmt.bufPrint(&buf, "{d}:", .{text.len}) catch unreachable;
    try raw(enc, head);
    for (text) |c| try enc.out.append(enc.alloc, std.ascii.toLower(c));
}

/// The canonical column segment for a resolved
/// column: `C` plus length-prefixed table and
/// column match keys. The rowid identity (an
/// INTEGER PRIMARY KEY column, `rowid`, `_rowid_`,
/// and `oid` all share SQLite column -1) encodes
/// as `ROWID`.
pub fn columnSegment(alloc: std.mem.Allocator, table_key: []const u8, col_key: []const u8) EncodeError![]const u8 {
    var out: SmallVector(u8, 32) = .{};
    try out.append(alloc, 'C');
    var buf: [24]u8 = undefined;
    try rawSlice(&out, alloc, std.fmt.bufPrint(&buf, "{d}:", .{table_key.len}) catch unreachable);
    try rawSlice(&out, alloc, table_key);
    try rawSlice(&out, alloc, std.fmt.bufPrint(&buf, "{d}:", .{col_key.len}) catch unreachable);
    try rawSlice(&out, alloc, col_key);
    return mem.finishSlice(alloc, u8, out.constItems());
}

fn rawSlice(out: *SmallVector(u8, 32), alloc: std.mem.Allocator, text: []const u8) EncodeError!void {
    for (text) |c| try out.append(alloc, c);
}

fn isRowidAlias(key: []const u8) bool {
    return std.mem.eql(u8, key, "rowid") or std.mem.eql(u8, key, "_rowid_") or std.mem.eql(u8, key, "oid");
}

fn isIntegerPk(table: *const Table, col: *const model.Column) bool {
    return col.primary_key and col.class == .integer and table.hasIntegerPrimaryKey();
}

/// Encode a column reference by resolved identity
/// against `table`. `alias_key` is the binding key
/// the reference may use as qualifier (the table
/// key itself for index predicates).
fn encodeColumn(self: anytype, enc: *Enc, qn: ast.QualifiedName, table: *const Table, alias_key: []const u8) EncodeError!void {
    const parts = qn.parts.constItems();
    const last_key = try self.nameKey(parts[parts.len - 1]);
    var qualified_ok = true;
    if (parts.len == 2) {
        const qk = try self.nameKey(parts[0]);
        qualified_ok = std.mem.eql(u8, qk, alias_key) or std.mem.eql(u8, qk, table.key);
    } else if (parts.len >= 3) {
        const sk = try self.nameKey(parts[parts.len - 3]);
        const qk = try self.nameKey(parts[parts.len - 2]);
        const schema_ok = (std.mem.eql(u8, sk, "main") and !table.temp) or
            (std.mem.eql(u8, sk, "temp") and table.temp);
        qualified_ok = schema_ok and (std.mem.eql(u8, qk, alias_key) or std.mem.eql(u8, qk, table.key));
    }
    if (qualified_ok) {
        if (table.column(last_key)) |col| {
            if (isIntegerPk(table, col)) {
                try raw(enc, "ROWID");
            } else {
                try raw(enc, "C");
                try field(enc, table.key);
                try field(enc, col.key);
            }
            return;
        }
        if (isRowidAlias(last_key) and !table.without_rowid and !table.is_view) {
            try raw(enc, "ROWID");
            return;
        }
        // SQLite's double-quoted string fallback: an
        // unqualified double-quoted name matching no
        // column is a string literal.
        const last = parts[parts.len - 1];
        if (parts.len == 1 and !self.dialect.strict_types and
            last.span.start < self.source.len and self.source[last.span.start] == '"')
        {
            try raw(enc, "S");
            try field(enc, self.nameText(last));
            return;
        }
    }
    try raw(enc, "U");
    for (parts) |part| try field(enc, try self.nameKey(part));
}

/// Parse an integer literal token the way SQLite's
/// EP_IntValue flag does: a value is recorded only
/// when the literal fits in a signed 32-bit int.
fn int32Value(text: []const u8) ?i64 {
    var value: u64 = 0;
    if (text.len > 2 and text[0] == '0' and (text[1] == 'x' or text[1] == 'X')) {
        for (text[2..]) |c| {
            if (c == '_') continue;
            const digit = std.fmt.charToDigit(c, 16) catch return null;
            value = value * 16 + digit;
            if (value > 2147483647) return null;
        }
        return @intCast(value);
    }
    for (text) |c| {
        if (c == '_') continue;
        if (!std.ascii.isDigit(c)) return null;
        value = value * 10 + (c - '0');
        if (value > 2147483647) return null;
    }
    return @intCast(value);
}

fn isFloatToken(text: []const u8) bool {
    if (text.len > 2 and text[0] == '0' and (text[1] == 'x' or text[1] == 'X')) return false;
    return std.mem.indexOfAny(u8, text, ".eE") != null;
}

fn encodeLiteral(self: anytype, enc: *Enc, expr: *const Expr) EncodeError!void {
    switch (expr.kind.literal) {
        .null => try raw(enc, "N"),
        .true_, .false_ => {
            // TK_TRUEFALSE tokens compare verbatim:
            // TRUE and true differ.
            try raw(enc, "T");
            try field(enc, expr.span.slice(self.source));
        },
        .number => |text| {
            if (isFloatToken(text)) {
                try raw(enc, "F");
                try field(enc, text);
            } else if (int32Value(text)) |value| {
                var buf: [32]u8 = undefined;
                try raw(enc, std.fmt.bufPrint(&buf, "I{d}", .{value}) catch unreachable);
            } else {
                try raw(enc, "R");
                try field(enc, text);
            }
        },
        .string => |text| {
            try raw(enc, "S");
            try field(enc, text);
        },
        .blob, .bit_string => {
            // Blob tokens compare verbatim, prefix
            // and hex case included.
            try raw(enc, "B");
            try field(enc, expr.span.slice(self.source));
        },
        .current_date, .current_time, .current_timestamp, .current_user, .session_user => {
            try raw(enc, "K");
            try field(enc, expr.span.slice(self.source));
        },
    }
}

fn encodeFunction(self: anytype, enc: *Enc, call: *const ast.FunctionCall, table: *const Table, alias_key: []const u8) EncodeError!void {
    try raw(enc, "FN");
    for (call.name.parts.constItems(), 0..) |part, i| {
        if (i > 0) try raw(enc, ".");
        try lowerField(enc, self.nameText(part));
    }
    if (call.distinct) try raw(enc, "D");
    if (call.star) try raw(enc, "*");
    try raw(enc, "(");
    for (call.args.constItems()) |arg| {
        switch (arg) {
            .expr => |e| try encodeExpr(self, enc, e, table, alias_key),
            .named => {
                enc.unknown = true;
                return;
            },
        }
        try raw(enc, ";");
    }
    try raw(enc, ")");
    if (call.filter) |f| {
        try raw(enc, "FILTER(");
        try encodeExpr(self, enc, f, table, alias_key);
        try raw(enc, ")");
    }
    for (call.order_by.constItems()) |item| {
        try raw(enc, "ORD");
        if (item.order) |o| try raw(enc, @tagName(o));
        if (item.nulls) |n| try raw(enc, @tagName(n));
        try encodeExpr(self, enc, item.expr, table, alias_key);
        try raw(enc, ";");
    }
    if (call.within_group) |group| {
        try raw(enc, "WG(");
        for (group.constItems()) |item| {
            try encodeExpr(self, enc, item.expr, table, alias_key);
            try raw(enc, ";");
        }
        try raw(enc, ")");
    }
    if (call.over) |window| {
        try raw(enc, "OVER(");
        if (window.name) |name| try lowerField(enc, self.nameText(name));
        for (window.partition_by.constItems()) |e| {
            try encodeExpr(self, enc, e, table, alias_key);
            try raw(enc, ";");
        }
        for (window.order_by.constItems()) |item| {
            try encodeExpr(self, enc, item.expr, table, alias_key);
            try raw(enc, ";");
        }
        if (window.frame) |frame| {
            try raw(enc, @tagName(frame.unit));
            try encodeBound(self, enc, frame.start, table, alias_key);
            if (frame.end) |end| try encodeBound(self, enc, end, table, alias_key);
            if (frame.exclude) |ex| try raw(enc, @tagName(ex));
        }
        try raw(enc, ")");
    }
}

fn encodeBound(self: anytype, enc: *Enc, bound: ast.Window.Bound, table: *const Table, alias_key: []const u8) EncodeError!void {
    switch (bound) {
        .unbounded_preceding => try raw(enc, "UP"),
        .unbounded_following => try raw(enc, "UF"),
        .current_row => try raw(enc, "CR"),
        .preceding => |e| {
            try raw(enc, "PR");
            try encodeExpr(self, enc, e, table, alias_key);
        },
        .following => |e| {
            try raw(enc, "FO");
            try encodeExpr(self, enc, e, table, alias_key);
        },
    }
}

fn encodeBetween(self: anytype, enc: *Enc, b: Expr.Between, negated: bool, table: *const Table, alias_key: []const u8) EncodeError!void {
    if (negated) try raw(enc, "NOT(");
    try raw(enc, "BETWEEN(");
    try encodeExpr(self, enc, b.expr, table, alias_key);
    try raw(enc, ";");
    try encodeExpr(self, enc, b.low, table, alias_key);
    try raw(enc, ";");
    try encodeExpr(self, enc, b.high, table, alias_key);
    try raw(enc, ")");
    if (negated) try raw(enc, ")");
}

fn encodeIn(self: anytype, enc: *Enc, in_: Expr.In, negated: bool, table: *const Table, alias_key: []const u8) EncodeError!void {
    if (negated) try raw(enc, "NOT(");
    try raw(enc, "IN(");
    try encodeExpr(self, enc, in_.expr, table, alias_key);
    try raw(enc, ";");
    switch (in_.source) {
        .list => |list| {
            for (list.constItems()) |e| {
                try encodeExpr(self, enc, e, table, alias_key);
                try raw(enc, ";");
            }
        },
        .query => |q| {
            var buf: [32]u8 = undefined;
            try raw(enc, std.fmt.bufPrint(&buf, "SUBQ{d}", .{q.span.start}) catch unreachable);
        },
        .table => |qn| {
            try raw(enc, "TAB");
            for (qn.parts.constItems()) |part| try field(enc, try self.nameKey(part));
        },
        .table_function => |call| try encodeFunction(self, enc, &call, table, alias_key),
    }
    try raw(enc, ")");
    if (negated) try raw(enc, ")");
}

fn encodeLike(self: anytype, enc: *Enc, like: Expr.Like, negated: bool, table: *const Table, alias_key: []const u8) EncodeError!void {
    if (negated) try raw(enc, "NOT(");
    try raw(enc, "LIKE");
    try raw(enc, @tagName(like.op));
    try raw(enc, "(");
    try encodeExpr(self, enc, like.expr, table, alias_key);
    try raw(enc, ";");
    try encodeExpr(self, enc, like.pattern, table, alias_key);
    if (like.escape) |esc| {
        try raw(enc, ";");
        try encodeExpr(self, enc, esc, table, alias_key);
    }
    try raw(enc, ")");
    if (negated) try raw(enc, ")");
}

/// The trailing alphabetic run of a span's text:
/// the TRUE/FALSE token of an IS [NOT] TRUE/FALSE
/// expression, verbatim (SQLite compares it
/// case-sensitively).
/// Recover the TRUE/FALSE token following an
/// IS [NOT] operand whose span ends at `from`.
fn truthWord(source: []const u8, from: usize) []const u8 {
    var i = from;
    while (true) {
        while (i < source.len and std.ascii.isWhitespace(source[i])) i += 1;
        if (i + 1 < source.len and source[i] == '-' and source[i + 1] == '-') {
            while (i < source.len and source[i] != '\n') i += 1;
            continue;
        }
        if (i + 1 < source.len and source[i] == '/' and source[i + 1] == '*') {
            i += 2;
            while (i + 1 < source.len and !(source[i] == '*' and source[i + 1] == '/')) i += 1;
            i = @min(i + 2, source.len);
            continue;
        }
        break;
    }
    const start = i;
    while (i < source.len and (std.ascii.isAlphanumeric(source[i]) or source[i] == '_')) i += 1;
    const word = source[start..i];
    if (std.ascii.eqlIgnoreCase(word, "is")) return truthWord(source, i);
    if (std.ascii.eqlIgnoreCase(word, "not")) return truthWord(source, i);
    return word;
}

fn encodeExpr(self: anytype, enc: *Enc, expr: *const Expr, table: *const Table, alias_key: []const u8) EncodeError!void {
    if (enc.unknown) return;
    switch (expr.kind) {
        .literal => try encodeLiteral(self, enc, expr),
        .column => |qn| try encodeColumn(self, enc, qn, table, alias_key),
        .parameter => {
            try raw(enc, "P");
            try field(enc, expr.span.slice(self.source));
        },
        .unary => |u| {
            switch (u.op) {
                .neg => {
                    try raw(enc, "U-(");
                    try encodeExpr(self, enc, u.expr, table, alias_key);
                    try raw(enc, ")");
                },
                .pos => {
                    try raw(enc, "U+(");
                    try encodeExpr(self, enc, u.expr, table, alias_key);
                    try raw(enc, ")");
                },
                .bit_not => {
                    try raw(enc, "U~(");
                    try encodeExpr(self, enc, u.expr, table, alias_key);
                    try raw(enc, ")");
                },
                .not_ => {
                    // SQLite represents NOT IN, NOT
                    // LIKE, and NOT BETWEEN as a NOT
                    // node over the positive form, so
                    // `x NOT IN (...)` and
                    // `NOT (x IN (...))` are one tree.
                    switch (u.expr.kind) {
                        .in_ => |in_| try encodeIn(self, enc, in_, !in_.negated, table, alias_key),
                        .like => |like| try encodeLike(self, enc, like, !like.negated, table, alias_key),
                        .between => |b| try encodeBetween(self, enc, b, !b.negated, table, alias_key),
                        else => {
                            try raw(enc, "NOT(");
                            try encodeExpr(self, enc, u.expr, table, alias_key);
                            try raw(enc, ")");
                        },
                    }
                },
                .abs, .sqrt, .cbrt => {
                    enc.unknown = true;
                },
            }
        },
        .binary => |b| {
            try raw(enc, "B");
            switch (b.op) {
                .custom => |text| try field(enc, text),
                else => try raw(enc, @tagName(std.meta.activeTag(b.op))),
            }
            try raw(enc, "(");
            try encodeExpr(self, enc, b.left, table, alias_key);
            try raw(enc, ";");
            try encodeExpr(self, enc, b.right, table, alias_key);
            try raw(enc, ")");
        },
        .is_null => |n| {
            try raw(enc, if (n.negated) "NOTNULL(" else "ISNULL(");
            try encodeExpr(self, enc, n.expr, table, alias_key);
            try raw(enc, ")");
        },
        .is_truth => |t| {
            if (t.value == .unknown) {
                enc.unknown = true;
                return;
            }
            try raw(enc, if (t.negated) "ISNOT(" else "IS(");
            try encodeExpr(self, enc, t.expr, table, alias_key);
            try raw(enc, ";T");
            // The TRUE/FALSE token compares verbatim
            // (case-sensitive) in SQLite. The node
            // span covers only the operand, so recover
            // the token by scanning past IS [NOT].
            try field(enc, truthWord(self.source, expr.span.end()));
            try raw(enc, ")");
        },
        .is_distinct_from => |d| {
            // IS DISTINCT FROM is IS NOT and IS NOT
            // DISTINCT FROM is IS in SQLite's tree.
            try raw(enc, if (d.negated) "IS(" else "ISNOT(");
            try encodeExpr(self, enc, d.left, table, alias_key);
            try raw(enc, ";");
            try encodeExpr(self, enc, d.right, table, alias_key);
            try raw(enc, ")");
        },
        .between => |b| try encodeBetween(self, enc, b, b.negated, table, alias_key),
        .in_ => |in_| try encodeIn(self, enc, in_, in_.negated, table, alias_key),
        .like => |like| try encodeLike(self, enc, like, like.negated, table, alias_key),
        .case_ => |c| {
            try raw(enc, "CASE(");
            if (c.operand) |operand| try encodeExpr(self, enc, operand, table, alias_key);
            try raw(enc, ";");
            for (c.whens.constItems()) |when| {
                try encodeExpr(self, enc, when.condition, table, alias_key);
                try raw(enc, ":");
                try encodeExpr(self, enc, when.result, table, alias_key);
                try raw(enc, ";");
            }
            if (c.else_) |else_| try encodeExpr(self, enc, else_, table, alias_key);
            try raw(enc, ")");
        },
        .cast => |c| {
            // The CAST type token compares verbatim:
            // INTEGER and Integer differ, as do
            // VARCHAR(10) and VARCHAR (10).
            try raw(enc, "CAST(");
            try field(enc, c.type_name.span.slice(self.source));
            try raw(enc, ";");
            try encodeExpr(self, enc, c.expr, table, alias_key);
            try raw(enc, ")");
        },
        .function_call => |*call| try encodeFunction(self, enc, call, table, alias_key),
        .collate => |c| {
            try raw(enc, "COLL(");
            try lowerField(enc, self.nameText(c.name));
            try raw(enc, ";");
            try encodeExpr(self, enc, c.expr, table, alias_key);
            try raw(enc, ")");
        },
        .subquery, .exists => {
            // sqlite3ExprCompare never equates a
            // subquery expression (EP_xIsSelect
            // returns "different"), and partial
            // indexes prohibit subqueries anyway.
            var buf: [32]u8 = undefined;
            try raw(enc, std.fmt.bufPrint(&buf, "SUBQ{d}", .{expr.span.start}) catch unreachable);
        },
        .row => |list| {
            try raw(enc, "ROW(");
            for (list.constItems()) |e| {
                try encodeExpr(self, enc, e, table, alias_key);
                try raw(enc, ";");
            }
            try raw(enc, ")");
        },
        .default => try raw(enc, "DEF"),
        .extract, .substring, .trim, .position, .overlay, .array, .subscript, .field, .typed_literal, .quantified => {
            // Constructs outside SQLite's expression
            // semantics: no verdict is guessed.
            enc.unknown = true;
        },
    }
}

/// Encode `expr` into its structural comparison
/// key against `table`, or null when the encoder
/// cannot map the expression onto SQLite's
/// comparison semantics.
pub fn encodePredicate(self: anytype, expr: *const Expr, table: *const Table, alias_key: []const u8) EncodeError!?[]const u8 {
    var enc: Enc = .{ .alloc = self.alloc };
    try encodeExpr(self, &enc, expr, table, alias_key);
    if (enc.unknown) {
        enc.out.deinit(self.alloc);
        return null;
    }
    return try mem.finishSlice(self.alloc, u8, enc.out.constItems());
}
