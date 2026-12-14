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
const dialect_mod = @import("dialect.zig");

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
        const schema_ok = (std.mem.eql(u8, sk, self.dialect.main_schema) and !table.temp) or
            (std.mem.eql(u8, sk, self.dialect.temp_schema) and table.temp);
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
        if (self.dialect.rowid_columns and isRowidAlias(last_key) and !table.without_rowid and !table.is_view) {
            try raw(enc, "ROWID");
            return;
        }
        // SQLite's double-quoted string fallback: an
        // unqualified double-quoted name matching no
        // column is a string literal.
        const last = parts[parts.len - 1];
        if (parts.len == 1 and self.dialect.double_quoted_string_fallback and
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
        .current_date, .current_time, .current_timestamp, .current_user, .session_user, .user, .current_schema => {
            try raw(enc, "K");
            try field(enc, expr.span.slice(self.source));
        },
    }
}

/// One unit of encoder work. The encoder runs on an
/// explicit action stack instead of recursing per
/// expression level: expression spines reach the
/// parser's 1000-deep bound, and recursive encoding
/// overflowed a 1 MiB stack on deep predicates.
/// Compound forms push their continuation actions
/// (in reverse) and then their children, so the
/// emitted byte order is exactly the recursive
/// formulation's.
const Action = union(enum) {
    expr: *const Expr,
    raw: []const u8,
    /// A length-prefixed field.
    field: []const u8,
    /// A length-prefixed lowercased field.
    lower_field: []const u8,
    /// A BETWEEN with its effective negation.
    between: struct { b: Expr.Between, negated: bool },
    /// An IN with its effective negation.
    in_: struct { in: Expr.In, negated: bool },
    /// A LIKE-family form with effective negation.
    like: struct { like: Expr.Like, negated: bool },
    /// A function call.
    function: *const ast.FunctionCall,
    /// A window frame bound.
    bound: ast.Window.Bound,
};

const Encoder = struct {
    enc: *Enc,
    table: *const Table,
    alias_key: []const u8,
    stack: SmallVector(Action, 16) = .{},

    fn push(self: *Encoder, action: Action) EncodeError!void {
        try self.stack.append(self.enc.alloc, action);
    }

    fn pushRaw(self: *Encoder, text: []const u8) EncodeError!void {
        try self.push(.{ .raw = text });
    }

    fn pushExpr(self: *Encoder, e: *const Expr) EncodeError!void {
        try self.push(.{ .expr = e });
    }
};

fn encodeFunctionActions(self: anytype, e: *Encoder, call: *const ast.FunctionCall) EncodeError!void {
    // Pushed in reverse emission order.
    if (call.over) |window| {
        try e.pushRaw(")");
        if (window.frame) |frame| {
            if (frame.exclude) |ex| try e.pushRaw(@tagName(ex));
            if (frame.end) |end| try e.push(.{ .bound = end });
            try e.push(.{ .bound = frame.start });
            try e.pushRaw(@tagName(frame.unit));
        }
        var oi = window.order_by.len;
        while (oi > 0) {
            oi -= 1;
            try e.pushRaw(";");
            try e.pushExpr(window.order_by.constItems()[oi].expr);
        }
        var pi = window.partition_by.len;
        while (pi > 0) {
            pi -= 1;
            try e.pushRaw(";");
            try e.pushExpr(window.partition_by.constItems()[pi]);
        }
        if (window.name) |name| try e.push(.{ .lower_field = self.nameText(name) });
        try e.pushRaw("OVER(");
    }
    if (call.within_group) |group| {
        try e.pushRaw(")");
        var gi = group.len;
        while (gi > 0) {
            gi -= 1;
            try e.pushRaw(";");
            try e.pushExpr(group.constItems()[gi].expr);
        }
        try e.pushRaw("WG(");
    }
    var oi = call.order_by.len;
    while (oi > 0) {
        oi -= 1;
        const item = call.order_by.constItems()[oi];
        try e.pushRaw(";");
        try e.pushExpr(item.expr);
        if (item.nulls) |n| try e.pushRaw(@tagName(n));
        if (item.order) |o| try e.pushRaw(@tagName(o));
        try e.pushRaw("ORD");
    }
    if (call.filter) |f| {
        try e.pushRaw(")");
        try e.pushExpr(f);
        try e.pushRaw("FILTER(");
    }
    try e.pushRaw(")");
    var ai = call.args.len;
    while (ai > 0) {
        ai -= 1;
        switch (call.args.constItems()[ai]) {
            .expr => |arg| {
                try e.pushRaw(";");
                try e.pushExpr(arg);
            },
            .named, .variadic => {
                e.enc.unknown = true;
                return;
            },
        }
    }
    try e.pushRaw("(");
    if (call.star) try e.pushRaw("*");
    if (call.distinct) try e.pushRaw("D");
    var ni = call.name.parts.len;
    while (ni > 0) {
        ni -= 1;
        try e.push(.{ .lower_field = self.nameText(call.name.parts.constItems()[ni]) });
        if (ni > 0) try e.pushRaw(".");
    }
    try e.pushRaw("FN");
}

fn encodeExprActions(self: anytype, e: *Encoder, expr: *const Expr) EncodeError!void {
    const enc = e.enc;
    switch (expr.kind) {
        .literal => try encodeLiteral(self, enc, expr),
        .column => |qn| try encodeColumn(self, enc, qn, e.table, e.alias_key),
        .parameter => {
            try raw(enc, "P");
            try field(enc, expr.span.slice(self.source));
        },
        .unary => |u| {
            switch (u.op) {
                .neg => {
                    try e.pushRaw(")");
                    try e.pushExpr(u.expr);
                    try e.pushRaw("U-(");
                },
                .pos => {
                    try e.pushRaw(")");
                    try e.pushExpr(u.expr);
                    try e.pushRaw("U+(");
                },
                .bit_not => {
                    try e.pushRaw(")");
                    try e.pushExpr(u.expr);
                    try e.pushRaw("U~(");
                },
                .not_, .logical_not => {
                    // SQLite represents NOT IN, NOT
                    // LIKE, and NOT BETWEEN as a NOT
                    // node over the positive form, so
                    // `x NOT IN (...)` and
                    // `NOT (x IN (...))` are one tree.
                    switch (u.expr.kind) {
                        .in_ => |in_| try e.push(.{ .in_ = .{ .in = in_, .negated = !in_.negated } }),
                        .like => |like| try e.push(.{ .like = .{ .like = like, .negated = !like.negated } }),
                        .between => |b| try e.push(.{ .between = .{ .b = b, .negated = !b.negated } }),
                        else => {
                            try e.pushRaw(")");
                            try e.pushExpr(u.expr);
                            try e.pushRaw("NOT(");
                        },
                    }
                },
                .abs, .sqrt, .cbrt, .qualified, .custom, .binary_cast => {
                    enc.unknown = true;
                },
            }
        },
        .binary => |b| {
            try e.pushRaw(")");
            try e.pushExpr(b.right);
            try e.pushRaw(";");
            try e.pushExpr(b.left);
            try e.pushRaw("(");
            switch (b.op) {
                .custom => |text| try e.push(.{ .field = text }),
                else => try e.pushRaw(@tagName(std.meta.activeTag(b.op))),
            }
            try e.pushRaw("B");
        },
        .is_null => |n| {
            try e.pushRaw(")");
            try e.pushExpr(n.expr);
            try e.pushRaw(if (n.negated) "NOTNULL(" else "ISNULL(");
        },
        .is_truth => |t| {
            if (t.value == .unknown) {
                enc.unknown = true;
                return;
            }
            try e.pushRaw(")");
            try e.push(.{ .field = truthWord(self.source, expr.span.end()) });
            try e.pushRaw(";T");
            try e.pushExpr(t.expr);
            try e.pushRaw(if (t.negated) "ISNOT(" else "IS(");
        },
        .is_distinct_from => |d| {
            // IS DISTINCT FROM is IS NOT and IS NOT
            // DISTINCT FROM is IS in SQLite's tree.
            try e.pushRaw(")");
            try e.pushExpr(d.right);
            try e.pushRaw(";");
            try e.pushExpr(d.left);
            try e.pushRaw(if (d.negated) "IS(" else "ISNOT(");
        },
        .between => |b| try e.push(.{ .between = .{ .b = b, .negated = b.negated } }),
        .in_ => |in_| try e.push(.{ .in_ = .{ .in = in_, .negated = in_.negated } }),
        .like => |like| try e.push(.{ .like = .{ .like = like, .negated = like.negated } }),
        .case_ => |c| {
            try e.pushRaw(")");
            if (c.else_) |else_| try e.pushExpr(else_);
            var wi = c.whens.len;
            while (wi > 0) {
                wi -= 1;
                const when = c.whens.constItems()[wi];
                try e.pushRaw(";");
                try e.pushExpr(when.result);
                try e.pushRaw(":");
                try e.pushExpr(when.condition);
            }
            try e.pushRaw(";");
            if (c.operand) |operand| try e.pushExpr(operand);
            try e.pushRaw("CASE(");
        },
        .cast => |c| {
            // The CAST type token compares verbatim:
            // INTEGER and Integer differ, as do
            // VARCHAR(10) and VARCHAR (10).
            try e.pushRaw(")");
            try e.pushExpr(c.expr);
            try e.pushRaw(";");
            try e.push(.{ .field = c.type_name.span.slice(self.source) });
            try e.pushRaw("CAST(");
        },
        .function_call => |call| try encodeFunctionActions(self, e, call),
        .collate => |c| {
            try e.pushRaw(")");
            try e.pushExpr(c.expr);
            try e.pushRaw(";");
            try e.push(.{ .lower_field = self.nameText(c.name.name) });
            try e.pushRaw("COLL(");
        },
        .subquery, .exists => {
            // sqlite3ExprCompare never equates a
            // subquery expression (EP_xIsSelect
            // returns "different"), and index
            // predicates and expressions prohibit
            // subqueries, so no index-side key can
            // contain this token: a subquery-bearing
            // key is a definite non-match, encoded
            // with a constant token - never a
            // span-derived one, which two different
            // subqueries could collide on or one
            // subquery could match itself through at
            // different positions, and never unknown,
            // which would defer a verdict SQLite
            // decides.
            try raw(enc, "\x01SUBQ");
        },
        .row => |list| {
            try e.pushRaw(")");
            var ri = list.len;
            while (ri > 0) {
                ri -= 1;
                try e.pushRaw(";");
                try e.pushExpr(list.constItems()[ri]);
            }
            try e.pushRaw("ROW(");
        },
        .default => try raw(enc, "DEF"),
        .extract, .substring, .trim, .position, .overlay, .array, .subscript, .field, .typed_literal, .quantified, .at_time_zone, .overlaps, .row_star, .expand, .json, .xml, .is_json, .interval, .variable, .convert_using, .match_against, .json_value => {
            // Constructs outside SQLite's expression
            // semantics: no verdict is guessed.
            enc.unknown = true;
        },
    }
}

fn runEncoder(self: anytype, enc: *Enc, expr: *const Expr, table: *const Table, alias_key: []const u8) EncodeError!void {
    var e: Encoder = .{ .enc = enc, .table = table, .alias_key = alias_key };
    defer e.stack.deinit(enc.alloc);
    try e.pushExpr(expr);
    while (e.stack.len > 0) {
        if (enc.unknown) return;
        const action = e.stack.items()[e.stack.len - 1];
        e.stack.len -= 1;
        switch (action) {
            .expr => |x| try encodeExprActions(self, &e, x),
            .raw => |text| try raw(enc, text),
            .field => |text| try field(enc, text),
            .lower_field => |text| try lowerField(enc, text),
            .between => |bt| {
                if (bt.negated) try e.pushRaw(")");
                try e.pushRaw(")");
                try e.pushExpr(bt.b.high);
                try e.pushRaw(";");
                try e.pushExpr(bt.b.low);
                try e.pushRaw(";");
                try e.pushExpr(bt.b.expr);
                try e.pushRaw("BETWEEN(");
                if (bt.negated) try e.pushRaw("NOT(");
            },
            .in_ => |ia| {
                if (ia.negated) try e.pushRaw(")");
                try e.pushRaw(")");
                switch (ia.in.source) {
                    .list => |list| {
                        var li = list.len;
                        while (li > 0) {
                            li -= 1;
                            try e.pushRaw(";");
                            try e.pushExpr(list.constItems()[li]);
                        }
                    },
                    .query => {
                        // A subquery source never compares
                        // equal under sqlite3ExprCompare;
                        // constant token, as for scalar
                        // subqueries above.
                        try e.pushRaw("\x01SUBQ");
                    },
                    .table => |qn| {
                        var pi = qn.parts.len;
                        while (pi > 0) {
                            pi -= 1;
                            try e.push(.{ .field = try self.nameKey(qn.parts.constItems()[pi]) });
                        }
                        try e.pushRaw("TAB");
                    },
                    .table_function => |call| try e.push(.{ .function = call }),
                }
                try e.pushRaw(";");
                try e.pushExpr(ia.in.expr);
                try e.pushRaw("IN(");
                if (ia.negated) try e.pushRaw("NOT(");
            },
            .like => |la| {
                if (la.negated) try e.pushRaw(")");
                try e.pushRaw(")");
                if (la.like.escape) |esc| {
                    try e.pushExpr(esc);
                    try e.pushRaw(";");
                }
                try e.pushExpr(la.like.pattern);
                try e.pushRaw(";");
                try e.pushExpr(la.like.expr);
                try e.pushRaw("(");
                try e.pushRaw(@tagName(la.like.op));
                try e.pushRaw("LIKE");
                if (la.negated) try e.pushRaw("NOT(");
            },
            .function => |call| try encodeFunctionActions(self, &e, call),
            .bound => |bound| {
                switch (bound) {
                    .unbounded_preceding => try raw(enc, "UP"),
                    .unbounded_following => try raw(enc, "UF"),
                    .current_row => try raw(enc, "CR"),
                    .preceding => |x| {
                        try e.pushExpr(x);
                        try e.pushRaw("PR");
                    },
                    .following => |x| {
                        try e.pushExpr(x);
                        try e.pushRaw("FO");
                    },
                }
            },
        }
    }
}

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

/// Encode `expr` into its structural comparison
/// key against `table`, or null when the encoder
/// cannot map the expression onto SQLite's
/// comparison semantics.
pub fn encodePredicate(self: anytype, expr: *const Expr, table: *const Table, alias_key: []const u8) EncodeError!?[]const u8 {
    var enc: Enc = .{ .alloc = self.alloc };
    try runEncoder(self, &enc, expr, table, alias_key);
    if (enc.unknown) {
        enc.out.deinit(self.alloc);
        return null;
    }
    return try mem.finishSlice(self.alloc, u8, enc.out.constItems());
}
