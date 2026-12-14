//! PostgreSQL object definition parsing: CREATE
//! FUNCTION / PROCEDURE and the remaining object
//! kinds. Every form here is gated on the
//! PostgreSQL fragment flag at the dispatch site;
//! SQLite mode never reaches this module's entry
//! points.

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
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

/// Parse a PostgreSQL type name in a function,
/// domain, or signature position.
pub fn parsePgTypeName(self: anytype) Error!ast.TypeName {
    return try self.parseTypeName(true, .pg_type);
}

/// Parse a function argument or return type,
/// which may be an anchored reference:
/// [schema.]table.column%TYPE. The anchored
/// form is a syntax error in other type
/// positions, as in PostgreSQL.
pub fn parseFunctionTypeName(self: anytype) Error!ast.TypeName {
    const anchored = blk: {
        if (self.cur().kind != .word and self.cur().kind != .quoted_ident) break :blk false;
        var i: usize = 0;
        var parts: usize = 1;
        while (self.peek(i + 1).kind == .dot and
            (self.peek(i + 2).kind == .word or self.peek(i + 2).kind == .quoted_ident))
        {
            i += 2;
            parts += 1;
        }
        if (parts < 2 or parts > 3) break :blk false;
        if (self.peek(i + 1).kind != .percent) break :blk false;
        break :blk self.peekWordIs(i + 2, "type");
    };
    if (!anchored) return try self.parsePgTypeName();
    var names: SmallVector(Name, 2) = .{};
    const first = try self.parseName();
    try names.append(self.arena, first);
    while (self.eat(.dot)) {
        try names.append(self.arena, try self.parseName());
    }
    _ = try self.expect(.percent, "'%'");
    const type_tok = self.advance(); // TYPE
    return .{
        .span = first.span.join(type_tok.span),
        .names = names,
        .anchored = true,
    };
}

/// True when the current word starts a multiword
/// type form and so cannot be an argument name:
/// DOUBLE PRECISION, TIMESTAMP WITH TIME ZONE,
/// INTERVAL YEAR TO MONTH, BIT VARYING, and the
/// rest. PostgreSQL rejects `time int` as an
/// argument for the same reason.
fn atTypeStarterWord(self: anytype) bool {
    // DOUBLE starts a type only in DOUBLE
    // PRECISION; in `double int` it is the
    // parameter name. SETOF starts a set type.
    if (self.atWord("double")) return self.peekWordIs(1, "precision");
    const words = [_][]const u8{
        "time",      "timestamp", "interval", "bit",
        "character", "national",  "setof",
    };
    for (words) |word| {
        if (self.atWord(word)) return true;
    }
    return false;
}

/// Parse one function argument: an optional mode,
/// an optional name, a type, and an optional
/// default. The name/type split follows the
/// PostgreSQL grammar, where a bare multiword
/// sequence is a name and a type except for the
/// multiword type forms.
pub fn parseFunctionDefArg(self: anytype) Error!ast.FunctionArg {
    return parseFunctionDefArgImpl(self, true);
}

/// Parse one DROP-signature argument: the same
/// form without a default, which PostgreSQL
/// rejects in a signature.
pub fn parseSignatureArg(self: anytype) Error!ast.FunctionArg {
    return parseFunctionDefArgImpl(self, false);
}

fn parseFunctionDefArgImpl(self: anytype, allow_default: bool) Error!ast.FunctionArg {
    const start = self.cur().span;
    var arg: ast.FunctionArg = .{
        .span = start,
        .type_name = undefined,
    };
    var mode_written = false;
    if (self.eatKw(.in_)) {
        mode_written = true;
    } else if (self.eatWord("out")) {
        arg.mode = .out;
        mode_written = true;
    } else if (self.eatWord("inout")) {
        arg.mode = .inout;
        mode_written = true;
    } else if (self.eatWord("variadic")) {
        arg.mode = .variadic;
        mode_written = true;
    }
    // IN VARIADIC is not a mode combination.
    if (mode_written and arg.mode == .in and self.atWord("variadic")) {
        return self.fail(.unexpected_token, "argument name or type");
    }
    // Decide name versus type-only. A multiword-
    // type starter is a type, as is a first word
    // followed by a dot, type parameters, array
    // brackets, ARRAY, or the end of the argument.
    // A quoted first word followed by a type word
    // is a quoted parameter name ("left" int).
    const type_only = blk: {
        const t = self.cur();
        if (t.kind == .quoted_ident) {
            const next = self.peek(1);
            if (next.kind != .word and next.kind != .quoted_ident)
                break :blk true;
            if (self.peekKw(1) == .default or self.peekKw(1) == .order)
                break :blk true;
            break :blk false;
        }
        if (t.kind != .word) break :blk true;
        if (atTypeStarterWord(self)) break :blk true;
        const next = self.peek(1);
        switch (next.kind) {
            .dot, .lparen, .lbracket, .comma, .rparen, .eq => break :blk true,
            else => {},
        }
        if (self.peekKw(1) == .default) break :blk true;
        // ORDER BY separates direct from ordered
        // aggregate arguments.
        if (self.peekKw(1) == .order) break :blk true;
        if (self.peekWordIs(1, "array")) break :blk true;
        break :blk false;
    };
    if (!type_only) {
        // The parameter name is a type/function
        // name: ADD and LEFT parse, BETWEEN and
        // SELECT do not.
        arg.name = try self.parseNameClass(.type_func_name);
        // The name VARIADIC type form.
        if (self.eatWord("variadic")) {
            if (mode_written) {
                return self.fail(.unexpected_token, "argument type");
            }
            arg.mode = .variadic;
        }
    }
    if (self.atWord("setof")) {
        // A SETOF argument type, kept as the first
        // type word (f(setof int)).
        const setof_tok = self.advance();
        var ty = try self.parseFunctionTypeName();
        var names: SmallVector(Name, 2) = .{};
        try names.append(self.arena, try self.internName(setof_tok.span, setof_tok.text));
        try names.appendSlice(self.arena, ty.names.constItems());
        ty.names = names;
        if (ty.params_at) |at| ty.params_at = at + 1;
        ty.span = setof_tok.span.join(ty.span);
        arg.type_name = ty;
    } else {
        arg.type_name = try self.parseFunctionTypeName();
    }
    if (allow_default and (self.eatKw(.default) or self.eat(.eq))) {
        arg.default = try self.parseExpr();
    }
    arg.span = start.join(self.tokens[self.pos - 1].span);
    return arg;
}

/// Parse the RETURNS clause body after RETURNS.
fn parseFunctionReturns(self: anytype) Error!ast.FunctionReturns {
    if (self.eatWord("setof")) {
        return .{ .setof = try self.parseFunctionTypeName() };
    }
    if (self.atKw(.table)) {
        _ = self.advance();
        _ = try self.expect(.lparen, "'('");
        const columns = try self.parseCommaList(
            ast.FunctionReturns.TableColumn,
            4,
            @TypeOf(self.*).parseReturnsTableColumn,
        );
        _ = try self.expect(.rparen, "')'");
        return .{ .table = columns };
    }
    return .{ .type = try self.parseFunctionTypeName() };
}

/// Parse one RETURNS TABLE column: a name and a
/// type. The name is required.
pub fn parseReturnsTableColumn(self: anytype) Error!ast.FunctionReturns.TableColumn {
    const name = try self.parseNameClass(.type_func_name);
    return .{
        .span = name.span,
        .name = name,
        .type_name = try self.parseFunctionTypeName(),
    };
}

/// Decode a string token of any quoting form to
/// its value.
pub fn decodeAnyString(self: anytype, tok: Token) Error![]const u8 {
    return switch (tok.kind) {
        .string => try self.decodeStringConcat(tok),
        .e_string => try self.decodeEString(tok),
        .u_string => try self.decodeUString(tok),
        .dollar_string => try self.decodeDollarString(tok),
        else => unreachable,
    };
}

/// True when the current token is a string literal
/// of any quoting form.
pub fn atStringLiteral(self: anytype) bool {
    return switch (self.cur().kind) {
        .string, .e_string, .u_string, .dollar_string => true,
        else => false,
    };
}

/// Parse a signed numeric literal as written, for
/// COST and ROWS values.
pub fn parseSignedNumberText(self: anytype) Error![]const u8 {
    const start = self.cur();
    var sign: []const u8 = "";
    if (self.eat(.minus)) {
        sign = "-";
    } else if (self.eat(.plus)) {
        sign = "+";
    }
    const t = self.cur();
    if (t.kind != .number) {
        return self.fail(.expected_expression, "numeric literal");
    }
    _ = self.advance();
    _ = start;
    if (sign.len == 0) return try self.dupe(t.text);
    return try std.fmt.allocPrint(self.arena, "{s}{s}", .{ sign, t.text });
}

/// Parse one SET clause of a function definition.
/// The SET keyword is current on entry.
fn parseFunctionSetClause(self: anytype) Error!ast.FunctionOptions.SetClause {
    const start = try self.expectKw(.set, "SET");
    return try parseSetClauseRest(self, start.span);
}

/// Parse a SET clause body after the SET keyword
/// and any scope word: the parameter name and its
/// value form. Shared by function definitions and
/// the SET statement.
pub fn parseSetClauseRest(self: anytype, span: Span) Error!ast.FunctionOptions.SetClause {
    var clause: ast.FunctionOptions.SetClause = .{
        .span = span,
        .name = try self.parsePgQualifiedName(),
        .value = undefined,
    };
    if (self.eatKw(.from)) {
        if (!self.eatWord("current")) {
            return self.fail(.unexpected_token, "CURRENT");
        }
        clause.value = .from_current;
        return clause;
    }
    if (!self.eatKw(.to) and !self.eat(.eq)) {
        return self.fail(.unexpected_token, "TO or =");
    }
    if (self.eatKw(.default)) {
        clause.value = .default_;
        return clause;
    }
    var values: SmallVector(ast.FunctionOptions.SetClause.SetValue, 2) = .{};
    while (true) {
        try values.append(self.arena, try parseSetValue(self));
        if (!self.eat(.comma)) break;
    }
    clause.value = .{ .values = values };
    return clause;
}

/// Parse one SET value: a string, a signed number,
/// or a bare or quoted word.
pub fn parseSetValue(self: anytype) Error!ast.FunctionOptions.SetClause.SetValue {
    const t = self.cur();
    switch (t.kind) {
        .string, .e_string, .u_string, .dollar_string => {
            _ = self.advance();
            return .{ .string = try decodeAnyString(self, t) };
        },
        .number, .minus, .plus => {
            return .{ .number = try parseSignedNumberText(self) };
        },
        .word, .quoted_ident, .u_ident => {
            // Values include reserved words such as
            // ON and TRUE (SET enable_seqscan = on).
            const name = try self.parseNameLoose();
            return .{ .word = try self.dupe(self.interner.str(name.id)) };
        },
        else => return self.fail(.expected_expression, "SET value"),
    }
}

/// Reject a repeated function option, as
/// PostgreSQL does (42601 conflicting or
/// redundant options).
fn optionConflict(self: anytype) Error {
    return self.fail(.unexpected_token, "function option");
}

/// Parse CREATE FUNCTION or CREATE PROCEDURE. The
/// FUNCTION or PROCEDURE keyword is current on
/// entry.
pub fn parseCreateFunction(
    self: anytype,
    or_replace: bool,
    procedure: bool,
) Error!Statement {
    const start = self.advance(); // FUNCTION or PROCEDURE
    const cf = try self.create(ast.CreateFunction, .{
        .span = start.span,
        .or_replace = or_replace,
        .procedure = procedure,
        .name = try self.parseFuncName(),
    });
    _ = try self.expect(.lparen, "'('");
    if (!self.at(.rparen)) {
        cf.args = try self.parseCommaList(ast.FunctionArg, 4, @TypeOf(self.*).parseFunctionDefArg);
    }
    _ = try self.expect(.rparen, "')'");
    if (!procedure and self.eatWord("returns")) {
        cf.returns = try parseFunctionReturns(self);
    }
    try parseFunctionOptions(self, &cf.options, false);
    return .{ .span = start.span, .kind = .{ .create_function = cf } };
}

/// Parse the option clauses of CREATE FUNCTION or
/// PROCEDURE, in any order, until a token that
/// starts no option. ALTER FUNCTION and PROCEDURE
/// admit only the attribute options: LANGUAGE,
/// the body forms, WINDOW, and TRANSFORM are
/// CREATE-only and reject under ALTER.
fn parseFunctionOptions(self: anytype, opts: *ast.FunctionOptions, alter: bool) Error!void {
    while (true) {
        if (!alter and self.eatWord("language")) {
            if (opts.language != null) return optionConflict(self);
            if (atStringLiteral(self)) {
                const tok = self.advance();
                const text = try decodeAnyString(self, tok);
                opts.language = try self.internName(tok.span, text);
            } else {
                opts.language = try self.parseNonReservedName();
            }
            continue;
        }
        if (!alter and self.atKw(.as)) {
            if (opts.body != null) return optionConflict(self);
            _ = self.advance();
            var strings: SmallVector([]const u8, 2) = .{};
            if (!atStringLiteral(self)) {
                return self.fail(.expected_expression, "function body string");
            }
            try strings.append(self.arena, try decodeAnyString(self, self.advance()));
            if (self.eat(.comma)) {
                if (!atStringLiteral(self)) {
                    return self.fail(.expected_expression, "link symbol string");
                }
                try strings.append(self.arena, try decodeAnyString(self, self.advance()));
            }
            opts.body = .{ .strings = strings };
            continue;
        }
        if (!alter and self.atKw(.begin) and self.peekWordIs(1, "atomic")) {
            if (opts.body != null) return optionConflict(self);
            _ = self.advance();
            _ = self.advance();
            // Zero inline capacity: a Statement is
            // several KiB, so an inline buffer here
            // would dominate the parser frame.
            var stmts: SmallVector(Statement, 0) = .{};
            while (!self.atKw(.end)) {
                if (self.atEof()) return self.fail(.unexpected_eof, "END");
                try stmts.append(self.arena, try self.parseStatement());
                _ = try self.expect(.semicolon, "';'");
            }
            _ = try self.expectKw(.end, "END");
            opts.body = .{ .atomic = try self.finishList(Statement, 0, &stmts) };
            continue;
        }
        if (!alter and self.eatWord("return")) {
            if (opts.body != null) return optionConflict(self);
            opts.body = .{ .return_ = try self.parseExpr() };
            continue;
        }
        if (self.atWord("immutable") or self.atWord("stable") or
            self.atWord("volatile"))
        {
            if (opts.volatility != null) return optionConflict(self);
            if (self.eatWord("immutable")) {
                opts.volatility = .immutable;
            } else if (self.eatWord("stable")) {
                opts.volatility = .stable;
            } else {
                _ = self.eatWord("volatile");
                opts.volatility = .volatile_;
            }
            continue;
        }
        if (self.eatKw(.strict)) {
            if (opts.strictness != null) return optionConflict(self);
            opts.strictness = .strict;
            continue;
        }
        if (self.atWord("returns") and self.peekKw(1) == .null) {
            if (opts.strictness != null) return optionConflict(self);
            _ = self.advance();
            _ = self.advance();
            _ = try self.expectKw(.on, "ON");
            _ = try self.expectKw(.null, "NULL");
            if (!self.eatWord("input")) {
                return self.fail(.unexpected_token, "INPUT");
            }
            opts.strictness = .strict;
            continue;
        }
        if (self.eatWord("called")) {
            if (opts.strictness != null) return optionConflict(self);
            _ = try self.expectKw(.on, "ON");
            _ = try self.expectKw(.null, "NULL");
            if (!self.eatWord("input")) {
                return self.fail(.unexpected_token, "INPUT");
            }
            opts.strictness = .called_on_null_input;
            continue;
        }
        if (self.atWord("external") and self.peekWordIs(1, "security")) {
            if (opts.security != null) return optionConflict(self);
            _ = self.advance();
            _ = self.advance();
            opts.security_external = true;
            if (self.eatWord("definer")) {
                opts.security = .definer;
            } else if (self.eatWord("invoker")) {
                opts.security = .invoker;
            } else {
                return self.fail(.unexpected_token, "DEFINER or INVOKER");
            }
            continue;
        }
        if (self.eatWord("security")) {
            if (opts.security != null) return optionConflict(self);
            if (self.eatWord("definer")) {
                opts.security = .definer;
            } else if (self.eatWord("invoker")) {
                opts.security = .invoker;
            } else {
                return self.fail(.unexpected_token, "DEFINER or INVOKER");
            }
            continue;
        }
        if (self.atKw(.not) and self.peekWordIs(1, "leakproof")) {
            if (opts.leakproof != null) return optionConflict(self);
            _ = self.advance();
            _ = self.advance();
            opts.leakproof = false;
            continue;
        }
        if (self.eatWord("leakproof")) {
            if (opts.leakproof != null) return optionConflict(self);
            opts.leakproof = true;
            continue;
        }
        if (self.eatWord("parallel")) {
            if (opts.parallel != null) return optionConflict(self);
            if (self.eatWord("safe")) {
                opts.parallel = .safe;
            } else if (self.eatWord("restricted")) {
                opts.parallel = .restricted;
            } else if (self.eatWord("unsafe")) {
                opts.parallel = .unsafe_;
            } else {
                return self.fail(.unexpected_token, "SAFE, RESTRICTED, or UNSAFE");
            }
            continue;
        }
        if (self.eatWord("cost")) {
            if (opts.cost != null) return optionConflict(self);
            opts.cost = try parseSignedNumberText(self);
            continue;
        }
        if (self.eatKw(.rows)) {
            if (opts.rows != null) return optionConflict(self);
            opts.rows = try parseSignedNumberText(self);
            continue;
        }
        if (self.eatWord("support")) {
            if (opts.support != null) return optionConflict(self);
            opts.support = try self.parseAnyName();
            continue;
        }
        if (!alter and self.eatKw(.window)) {
            if (opts.window) return optionConflict(self);
            opts.window = true;
            continue;
        }
        if (!alter and self.eatWord("transform")) {
            if (opts.transform.len > 0) return optionConflict(self);
            while (true) {
                _ = try self.expectKw(.for_, "FOR");
                _ = try self.expectKw(.type, "TYPE");
                try opts.transform.append(self.arena, try self.parsePgTypeName());
                if (!self.eat(.comma)) break;
            }
            continue;
        }
        if (self.atKw(.set)) {
            try opts.set_clauses.append(self.arena, try parseFunctionSetClause(self));
            continue;
        }
        break;
    }
}

/// Parse CREATE TYPE. The TYPE keyword is current
/// on entry.
pub fn parseCreateType(self: anytype) Error!Statement {
    const start = try self.expectKw(.type, "TYPE");
    const ct = try self.create(ast.CreateType, .{
        .span = start.span,
        .name = try self.parseAnyName(),
        .kind = .shell,
    });
    if (!self.eatKw(.as)) {
        if (self.at(.lparen)) {
            // The base-type form: a generic option
            // list completing a shell type.
            _ = self.advance();
            const opts = try self.create(ast.CreateType.BaseOptions, .{
                .span = start.span,
            });
            while (true) {
                try parseBaseTypeOption(self, opts);
                if (!self.eat(.comma)) break;
            }
            _ = try self.expect(.rparen, "')'");
            ct.kind = .{ .base = opts };
        }
        return .{ .span = start.span, .kind = .{ .create_type = ct } };
    }
    if (self.eatWord("enum")) {
        _ = try self.expect(.lparen, "'('");
        var labels: SmallVector([]const u8, 4) = .{};
        if (!self.at(.rparen)) {
            while (true) {
                if (!atStringLiteral(self)) {
                    return self.fail(.expected_expression, "enum label string");
                }
                try labels.append(self.arena, try decodeAnyString(self, self.advance()));
                if (!self.eat(.comma)) break;
            }
        }
        _ = try self.expect(.rparen, "')'");
        ct.kind = .{ .enum_ = labels };
        return .{ .span = start.span, .kind = .{ .create_type = ct } };
    }
    if (self.atKw(.range)) {
        _ = self.advance();
        _ = try self.expect(.lparen, "'('");
        var opts: ast.CreateType.RangeOptions = .{ .span = start.span };
        while (true) {
            try parseRangeOption(self, &opts);
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
        ct.kind = .{ .range = opts };
        return .{ .span = start.span, .kind = .{ .create_type = ct } };
    }
    _ = try self.expect(.lparen, "'('");
    var attrs: SmallVector(ast.CreateType.CompositeAttr, 4) = .{};
    if (!self.at(.rparen)) {
        attrs = try self.parseCommaList(
            ast.CreateType.CompositeAttr,
            4,
            @TypeOf(self.*).parseCompositeAttr,
        );
    }
    _ = try self.expect(.rparen, "')'");
    ct.kind = .{ .composite = attrs };
    return .{ .span = start.span, .kind = .{ .create_type = ct } };
}

/// Parse one composite-type attribute: a name, a
/// type, and an optional COLLATE clause.
pub fn parseCompositeAttr(self: anytype) Error!ast.CreateType.CompositeAttr {
    const name = try self.parseColId();
    var attr: ast.CreateType.CompositeAttr = .{
        .span = name.span,
        .name = name,
        .type_name = try self.parsePgTypeName(),
    };
    if (self.eatKw(.collate)) {
        attr.collate = try self.parseCollateName();
    }
    return attr;
}

/// Parse one range-type option. An unknown or
/// repeated attribute rejects, as in PostgreSQL
/// (42601).
fn parseRangeOption(self: anytype, opts: *ast.CreateType.RangeOptions) Error!void {
    const attr = try self.parseNameLoose();
    const text = self.interner.str(attr.id);
    _ = try self.expect(.eq, "'='");
    if (std.ascii.eqlIgnoreCase(text, "subtype")) {
        if (opts.subtype != null) return optionConflict(self);
        opts.subtype = try self.parsePgTypeName();
    } else if (std.ascii.eqlIgnoreCase(text, "subtype_opclass")) {
        if (opts.subtype_opclass != null) return optionConflict(self);
        opts.subtype_opclass = try self.parseQualifiedNameLoose();
    } else if (std.ascii.eqlIgnoreCase(text, "collation")) {
        if (opts.collation != null) return optionConflict(self);
        opts.collation = try self.parseCollateName();
    } else if (std.ascii.eqlIgnoreCase(text, "canonical")) {
        if (opts.canonical != null) return optionConflict(self);
        opts.canonical = try self.parseQualifiedNameLoose();
    } else if (std.ascii.eqlIgnoreCase(text, "subtype_diff")) {
        if (opts.subtype_diff != null) return optionConflict(self);
        opts.subtype_diff = try self.parseQualifiedNameLoose();
    } else if (std.ascii.eqlIgnoreCase(text, "multirange_type_name")) {
        if (opts.multirange_type_name != null) return optionConflict(self);
        opts.multirange_type_name = try self.parseQualifiedNameLoose();
    } else {
        return self.failAt(attr.span, .unexpected_token, "range type attribute");
    }
}

/// One generic option value of a base-type
/// definition: a string, a signed number, or a
/// type-name form, as PostgreSQL's generic option
/// grammar admits. `text` is the string content,
/// the number as written, or the name text with
/// unquoted words folded to lower case.
const BaseOptionValue = struct {
    span: Span,
    kind: enum { string, number, name },
    text: []const u8,
    type_name: ?ast.TypeName = null,
};

/// The folded text of a type name: its words
/// joined by spaces, unquoted words lowercased.
fn baseNameText(self: anytype, ty: ast.TypeName) Error![]const u8 {
    var out: SmallVector(u8, 32) = .{};
    for (ty.names.constItems(), 0..) |name, i| {
        if (i > 0) try out.append(self.arena, ' ');
        const quoted = name.span.start < self.source.len and
            self.source[name.span.start] == '"';
        for (self.interner.str(name.id)) |c| {
            try out.append(self.arena, if (quoted) c else std.ascii.toLower(c));
        }
    }
    const items = out.constItems();
    return try self.dupe(items);
}

/// Parse one generic option value.
fn parseBaseOptionValue(self: anytype) Error!BaseOptionValue {
    const start = self.cur();
    if (atStringLiteral(self)) {
        const tok = self.advance();
        return .{
            .span = tok.span,
            .kind = .string,
            .text = try decodeAnyString(self, tok),
        };
    }
    // A signed number, including the .5 form.
    if (self.at(.number) or self.at(.minus) or self.at(.plus) or
        (self.at(.dot) and self.peek(1).kind == .number))
    {
        var sign: []const u8 = "";
        if (self.eat(.minus)) {
            sign = "-";
        } else if (self.eat(.plus)) {
            sign = "+";
        }
        var text: []const u8 = undefined;
        if (self.eat(.dot)) {
            const n = try self.expect(.number, "numeric literal");
            text = try std.fmt.allocPrint(self.arena, "{s}.{s}", .{ sign, n.text });
        } else {
            const n = try self.expect(.number, "numeric literal");
            text = if (sign.len == 0)
                try self.dupe(n.text)
            else
                try std.fmt.allocPrint(self.arena, "{s}{s}", .{ sign, n.text });
        }
        return .{ .span = start.span, .kind = .number, .text = text };
    }
    // A type-name form. A SETOF prefix is part of
    // the typename PostgreSQL parses and carries
    // no meaning for these options.
    if (self.atWord("setof") and
        (self.peek(1).kind == .word or self.peek(1).kind == .quoted_ident))
    {
        _ = self.advance();
    }
    // A name with a parenthesized type list, as in
    // INPUT = fn(cstring): PostgreSQL parses the
    // list and ignores it for a function option.
    if ((self.cur().kind == .word or self.cur().kind == .quoted_ident) and
        self.peek(1).kind == .lparen and
        (self.peek(2).kind == .word or self.peek(2).kind == .quoted_ident))
    {
        const qn = try self.parseQualifiedNameLoose();
        _ = try self.expect(.lparen, "'('");
        while (true) {
            const arg = try self.parsePgTypeName();
            if (arg.params.len > 0 or arg.array_dims.len > 0) {
                return self.failAt(arg.span, .unexpected_token, "type name");
            }
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
        const ty: ast.TypeName = .{ .span = qn.span, .names = qn.parts };
        return .{
            .span = qn.span,
            .kind = .name,
            .text = try baseNameText(self, ty),
            .type_name = ty,
        };
    }
    // A single word is a name even when it is a
    // keyword no typename admits (DEFAULT = true,
    // PREFERRED = on); a qualified, multiword,
    // parameterized, or array form is a typename.
    const next = self.peek(1);
    const single = next.kind == .comma or next.kind == .rparen;
    const ty = if (single) blk: {
        const name = try self.parseNameLoose();
        var names: SmallVector(Name, 2) = .{};
        try names.append(self.arena, name);
        break :blk ast.TypeName{ .span = name.span, .names = names };
    } else try self.parsePgTypeName();
    return .{
        .span = ty.span,
        .kind = .name,
        .text = try baseNameText(self, ty),
        .type_name = ty,
    };
}

/// The qualified name a function option value
/// carries: a name form directly, or a string
/// read as a dotted name list.
fn baseFunctionName(self: anytype, value: BaseOptionValue) Error!QualifiedName {
    switch (value.kind) {
        .number => return self.failAt(value.span, .unexpected_token, "function name"),
        .name => {
            const ty = value.type_name.?;
            return .{ .span = ty.span, .parts = ty.names };
        },
        .string => {
            var parts: SmallVector(Name, 2) = .{};
            var rest = value.text;
            while (true) {
                const dot = std.mem.indexOfScalar(u8, rest, '.');
                const part = if (dot) |d| rest[0..d] else rest;
                if (part.len == 0) {
                    return self.failAt(value.span, .unexpected_token, "function name");
                }
                const unquoted = if (part.len >= 2 and part[0] == '"' and
                    part[part.len - 1] == '"')
                    part[1 .. part.len - 1]
                else
                    part;
                try parts.append(self.arena, try self.internName(value.span, unquoted));
                if (dot == null) break;
                rest = rest[dot.? + 1 ..];
            }
            return .{ .span = value.span, .parts = parts };
        },
    }
}

/// The type name a LIKE or ELEMENT option value
/// carries.
fn baseTypeName(self: anytype, value: BaseOptionValue) Error!ast.TypeName {
    switch (value.kind) {
        .number => return self.failAt(value.span, .unexpected_token, "type name"),
        .name => return value.type_name.?,
        .string => {
            const qn = try baseFunctionName(self, value);
            return .{ .span = qn.span, .names = qn.parts };
        },
    }
}

/// The Boolean a generic option value carries, as
/// PostgreSQL reads it: true, false, on, or off
/// as a name or string, or the integer 0 or 1.
/// Any other value rejects (42601).
fn baseBoolean(self: anytype, value: BaseOptionValue) Error!bool {
    switch (value.kind) {
        .name, .string => {
            if (std.ascii.eqlIgnoreCase(value.text, "true") or
                std.ascii.eqlIgnoreCase(value.text, "on")) return true;
            if (std.ascii.eqlIgnoreCase(value.text, "false") or
                std.ascii.eqlIgnoreCase(value.text, "off")) return false;
        },
        .number => {
            if (parseBaseInteger(value.text)) |n| {
                if (n == 0) return false;
                if (n == 1) return true;
            }
        },
    }
    return self.failAt(value.span, .unexpected_token, "Boolean value");
}

/// An integer option value as written, or null
/// when the text is not an integer PostgreSQL
/// admits in a generic option.
fn parseBaseInteger(text: []const u8) ?i64 {
    var rest = text;
    var negative = false;
    if (rest.len > 0 and (rest[0] == '-' or rest[0] == '+')) {
        negative = rest[0] == '-';
        rest = rest[1..];
    }
    if (rest.len == 0) return null;
    var magnitude: i64 = 0;
    for (rest) |c| {
        if (c == '_') continue;
        if (!std.ascii.isDigit(c)) return null;
        magnitude = magnitude * 10 + (c - '0');
        if (magnitude > 2147483647) return null;
    }
    return if (negative) -magnitude else magnitude;
}

fn setBaseFunction(
    self: anytype,
    opts: *ast.CreateType.BaseOptions,
    comptime field: []const u8,
    value: BaseOptionValue,
) Error!void {
    if (@field(opts, field) != null) return optionConflict(self);
    @field(opts, field) = try baseFunctionName(self, value);
}

fn setBaseType(
    self: anytype,
    opts: *ast.CreateType.BaseOptions,
    comptime field: []const u8,
    value: BaseOptionValue,
) Error!void {
    if (@field(opts, field) != null) return optionConflict(self);
    @field(opts, field) = try baseTypeName(self, value);
}

fn setBaseText(
    self: anytype,
    opts: *ast.CreateType.BaseOptions,
    comptime field: []const u8,
    value: BaseOptionValue,
) Error!void {
    if (@field(opts, field) != null) return optionConflict(self);
    @field(opts, field) = value.text;
}

fn setBaseBoolean(
    self: anytype,
    opts: *ast.CreateType.BaseOptions,
    comptime field: []const u8,
    value: ?BaseOptionValue,
) Error!void {
    if (@field(opts, field) != null) return optionConflict(self);
    @field(opts, field) = if (value) |v| try baseBoolean(self, v) else true;
}

/// Parse one base-type option. A recognized option
/// occurs at most once (42601 on a repeat); an
/// unrecognized generic option is ignored, as
/// PostgreSQL ignores it. The Boolean options
/// admit a bare form, meaning true; every other
/// recognized option requires a value (42601).
fn parseBaseTypeOption(self: anytype, opts: *ast.CreateType.BaseOptions) Error!void {
    const attr = try self.parseNameLoose();
    const raw = self.interner.str(attr.id);
    const quoted = attr.span.start < self.source.len and
        self.source[attr.span.start] == '"';
    // An unquoted option name folds to lower case;
    // a quoted name matches only as written, so
    // "INPUT" is an unrecognized option.
    var folded_buf: [32]u8 = undefined;
    const text = if (quoted or raw.len > folded_buf.len)
        raw
    else
        std.ascii.lowerString(&folded_buf, raw);
    if (!self.eat(.eq)) {
        if (std.mem.eql(u8, text, "passedbyvalue")) {
            return setBaseBoolean(self, opts, "passed_by_value", null);
        }
        if (std.mem.eql(u8, text, "preferred")) {
            return setBaseBoolean(self, opts, "preferred", null);
        }
        if (std.mem.eql(u8, text, "collatable")) {
            return setBaseBoolean(self, opts, "collatable", null);
        }
        if (isBaseTypeOption(text)) {
            return self.failAt(attr.span, .unexpected_token, "option value");
        }
        try opts.generic_options.append(self.arena, .{
            .span = attr.span,
            .name = attr,
        });
        return;
    }
    const value = try parseBaseOptionValue(self);
    if (std.mem.eql(u8, text, "input")) {
        try setBaseFunction(self, opts, "input", value);
    } else if (std.mem.eql(u8, text, "output")) {
        try setBaseFunction(self, opts, "output", value);
    } else if (std.mem.eql(u8, text, "receive")) {
        try setBaseFunction(self, opts, "receive", value);
    } else if (std.mem.eql(u8, text, "send")) {
        try setBaseFunction(self, opts, "send", value);
    } else if (std.mem.eql(u8, text, "typmod_in")) {
        try setBaseFunction(self, opts, "typmod_in", value);
    } else if (std.mem.eql(u8, text, "typmod_out")) {
        try setBaseFunction(self, opts, "typmod_out", value);
    } else if (std.mem.eql(u8, text, "analyze")) {
        try setBaseFunction(self, opts, "analyze", value);
    } else if (std.mem.eql(u8, text, "subscript")) {
        try setBaseFunction(self, opts, "subscript", value);
    } else if (std.mem.eql(u8, text, "internallength")) {
        if (opts.internal_length != null) return optionConflict(self);
        if (value.kind == .name and std.mem.eql(u8, value.text, "variable")) {
            opts.internal_length = .variable;
        } else if (value.kind == .number) {
            const n = parseBaseInteger(value.text) orelse
                return self.failAt(value.span, .unexpected_token, "integer value");
            opts.internal_length = .{ .fixed = @intCast(n) };
        } else {
            return self.failAt(value.span, .unexpected_token, "integer value");
        }
    } else if (std.mem.eql(u8, text, "passedbyvalue")) {
        try setBaseBoolean(self, opts, "passed_by_value", value);
    } else if (std.mem.eql(u8, text, "alignment")) {
        try setBaseText(self, opts, "alignment", value);
    } else if (std.mem.eql(u8, text, "storage")) {
        try setBaseText(self, opts, "storage", value);
    } else if (std.mem.eql(u8, text, "like")) {
        try setBaseType(self, opts, "like", value);
    } else if (std.mem.eql(u8, text, "category")) {
        try setBaseText(self, opts, "category", value);
    } else if (std.mem.eql(u8, text, "preferred")) {
        try setBaseBoolean(self, opts, "preferred", value);
    } else if (std.mem.eql(u8, text, "default")) {
        try setBaseText(self, opts, "default_value", value);
    } else if (std.mem.eql(u8, text, "element")) {
        try setBaseType(self, opts, "element", value);
    } else if (std.mem.eql(u8, text, "delimiter")) {
        try setBaseText(self, opts, "delimiter", value);
    } else if (std.mem.eql(u8, text, "collatable")) {
        try setBaseBoolean(self, opts, "collatable", value);
    } else {
        // An unrecognized option is ignored by
        // PostgreSQL and kept for printing.
        try opts.generic_options.append(self.arena, .{
            .span = attr.span,
            .name = attr,
            .value = .{
                .kind = switch (value.kind) {
                    .string => .string,
                    .number => .number,
                    .name => .name,
                },
                .text = value.text,
            },
        });
    }
}

/// True when `text` names a recognized base-type
/// option.
fn isBaseTypeOption(text: []const u8) bool {
    const names = [_][]const u8{
        "input",          "output",     "receive", "send",
        "typmod_in",      "typmod_out", "analyze", "subscript",
        "internallength", "alignment",  "storage", "like",
        "category",       "default",    "element", "delimiter",
    };
    for (names) |name| {
        if (std.mem.eql(u8, text, name)) return true;
    }
    return false;
}

/// Parse CREATE DOMAIN. The DOMAIN word is current
/// on entry.
pub fn parseCreateDomain(self: anytype) Error!Statement {
    const start = self.advance(); // DOMAIN
    const cd = try self.create(ast.CreateDomain, .{
        .span = start.span,
        .name = try self.parseAnyName(),
        .base = undefined,
    });
    _ = self.eatKw(.as);
    cd.base = try self.parsePgTypeName();
    var constraints: SmallVector(ast.CreateDomain.DomainConstraint, 2) = .{};
    while (true) {
        var cname: ?Name = null;
        if (self.eatKw(.constraint)) {
            cname = try self.parseColId();
        }
        const span = self.cur().span;
        var kind: ast.CreateDomain.DomainConstraint.Kind = undefined;
        if (self.atKw(.not) and self.peekKw(1) == .null) {
            _ = self.advance();
            _ = self.advance();
            kind = .not_null;
        } else if (self.eatKw(.null)) {
            kind = .null_;
        } else if (self.eatKw(.check)) {
            _ = try self.expect(.lparen, "'('");
            const e = try self.parseExpr();
            _ = try self.expect(.rparen, "')'");
            kind = .{ .check = .{
                .expr = e,
                .no_inherit = self.parseNoInheritOpt(),
            } };
        } else if (self.eatKw(.default)) {
            // The domain default is a b_expr: it
            // binds tighter than AND and OR.
            kind = .{ .default = try self.parseExprBp(ast.bp.and_ + 1) };
        } else if (self.eatKw(.collate)) {
            kind = .{ .collate = try self.parseCollateName() };
        } else if (self.atKw(.deferrable) or
            (self.atKw(.not) and self.peekKw(1) == .deferrable))
        {
            var deferrable: ast.ColumnConstraint.Deferrable = .{};
            if (self.eatKw(.not)) deferrable.not_deferrable = true;
            _ = try self.expectKw(.deferrable, "DEFERRABLE");
            if (self.eatKw(.initially)) {
                if (self.eatKw(.deferred)) {
                    deferrable.initially = true;
                } else {
                    _ = try self.expectKw(.immediate, "IMMEDIATE");
                    deferrable.initially = false;
                }
            }
            kind = .{ .deferrable = deferrable };
        } else {
            if (cname != null) {
                // A bare CONSTRAINT name has no body
                // in a domain; PostgreSQL rejects it.
                return self.fail(.unexpected_token, "domain constraint");
            }
            break;
        }
        try constraints.append(self.arena, .{
            .span = span,
            .name = cname,
            .kind = kind,
        });
    }
    cd.constraints = constraints;
    return .{ .span = start.span, .kind = .{ .create_domain = cd } };
}

/// True when the token kind is an operator token.
pub fn isOperatorToken(kind: lexer.Kind) bool {
    return switch (kind) {
        .plus,
        .minus,
        .star,
        .slash,
        .percent,
        .caret,
        .tilde,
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
        .sqrt_op,
        .cbrt_op,
        .custom_op,
        => true,
        else => false,
    };
}

/// Parse an operator name, optionally
/// schema-qualified (pg_catalog.<).
pub fn parseOperatorName(self: anytype) Error!ast.OperatorName {
    const t = self.cur();
    if ((t.kind == .word or t.kind == .quoted_ident) and
        self.peek(1).kind == .dot and
        isOperatorToken(self.peek(2).kind))
    {
        const schema = try self.parseColId();
        _ = self.advance(); // dot
        const op = self.advance();
        return .{
            .span = schema.span.join(op.span),
            .schema = schema,
            .text = try self.dupe(op.text),
        };
    }
    if (!isOperatorToken(t.kind)) {
        return self.fail(.unexpected_token, "operator");
    }
    _ = self.advance();
    return .{ .span = t.span, .text = try self.dupe(t.text) };
}

/// Parse CREATE SCHEMA. The SCHEMA word is current
/// on entry.
pub fn parseCreateSchema(self: anytype) Error!Statement {
    const start = self.advance(); // SCHEMA
    const cs = try self.create(ast.CreateSchema, .{ .span = start.span });
    cs.if_not_exists = try self.eatIfNotExists();
    if (!self.atWord("authorization")) {
        cs.name = try self.parseColId();
    }
    if (self.eatWord("authorization")) {
        // A role specification: a non-reserved name
        // or CURRENT_USER, SESSION_USER, or
        // CURRENT_ROLE.
        cs.authorization = if (self.atKw(.current_user) or
            self.atKw(.session_user) or self.atKw(.current_role))
            try self.parseNameLoose()
        else
            try self.parseNonReservedName();
    }
    // Zero inline capacity: a Statement is several
    // KiB, so an inline buffer here would dominate
    // the parser frame.
    var elements: SmallVector(Statement, 0) = .{};
    while (self.atKw(.create) or self.atKw(.grant)) {
        if (self.atKw(.grant)) {
            // An embedded GRANT is the privilege
            // form only; a role membership grant is
            // a syntax error in PostgreSQL.
            const grant = try self.parseGrant();
            if (grant.kind.grant.kind == .roles) {
                return self.failAt(grant.span, .unexpected_token, "schema element");
            }
            try elements.append(self.arena, grant);
            continue;
        }
        if (!atSchemaElement(self)) {
            return self.fail(.unexpected_token, "schema element");
        }
        try elements.append(self.arena, try self.parseCreate());
    }
    cs.elements = try self.finishList(Statement, 0, &elements);
    return .{ .span = start.span, .kind = .{ .create_schema = cs } };
}

/// True when the CREATE statement at the cursor is
/// a form the PostgreSQL grammar admits as a
/// schema element: TABLE, VIEW, INDEX, SEQUENCE,
/// or TRIGGER, with their OR REPLACE, TEMP,
/// UNLOGGED, and UNIQUE prefixes.
fn atSchemaElement(self: anytype) bool {
    var i: usize = 1;
    if (self.peekKw(i) == .or_ and self.peekKw(i + 1) == .replace) i += 2;
    if (self.peekKw(i) == .global or self.peekKw(i) == .local) i += 1;
    if (self.peekKw(i) == .temp or self.peekKw(i) == .temporary) i += 1;
    if (self.peekWordIs(i, "unlogged")) i += 1;
    if (self.peekKw(i) == .unique) i += 1;
    if (self.peekWordIs(i, "sequence")) return true;
    return switch (self.peekKw(i) orelse return false) {
        .table, .view, .index, .trigger => true,
        else => false,
    };
}

/// Parse CREATE SEQUENCE. The SEQUENCE word is
/// current on entry.
pub fn parseCreateSequence(self: anytype, temp: bool, unlogged: bool) Error!Statement {
    const start = self.advance(); // SEQUENCE
    const cs = try self.create(ast.CreateSequence, .{
        .span = start.span,
        .temp = temp,
        .unlogged = unlogged,
        .name = undefined,
        .options = .{ .span = start.span },
    });
    cs.if_not_exists = try self.eatIfNotExists();
    cs.name = try self.parsePgQualifiedName();
    // AS type may appear before, between, or after
    // the sequence options; a second AS type is a
    // conflicting option, as in PostgreSQL.
    while (true) {
        if (self.eatKw(.as)) {
            if (cs.data_type != null) return optionConflict(self);
            cs.data_type = try self.parsePgTypeName();
            continue;
        }
        if (!try self.parseSequenceOption(&cs.options)) break;
        if (cs.options.sequence_name != null) {
            // SEQUENCE NAME is an identity option,
            // not a CREATE SEQUENCE option;
            // PostgreSQL rejects it (42601).
            return self.fail(.unexpected_token, "sequence option");
        }
    }
    return .{ .span = start.span, .kind = .{ .create_sequence = cs } };
}

/// Parse CREATE EXTENSION. The EXTENSION word is
/// current on entry.
pub fn parseCreateExtension(self: anytype) Error!Statement {
    const start = self.advance(); // EXTENSION
    const ce = try self.create(ast.CreateExtension, .{
        .span = start.span,
        .name = undefined,
    });
    ce.if_not_exists = try self.eatIfNotExists();
    ce.name = try self.parseColId();
    _ = self.eatKw(.with);
    while (true) {
        if (self.eatWord("schema")) {
            if (ce.schema != null) return optionConflict(self);
            ce.schema = try self.parseColId();
            continue;
        }
        if (self.eatWord("version")) {
            if (ce.version != null) return optionConflict(self);
            ce.version = try parseExtensionVersion(self);
            continue;
        }
        if (self.eatKw(.from)) {
            if (ce.from_version != null) return optionConflict(self);
            ce.from_version = try parseExtensionVersion(self);
            continue;
        }
        if (self.eatKw(.cascade)) {
            if (ce.cascade) return optionConflict(self);
            ce.cascade = true;
            continue;
        }
        break;
    }
    return .{ .span = start.span, .kind = .{ .create_extension = ce } };
}

/// Parse an extension version: a string or a name.
fn parseExtensionVersion(self: anytype) Error![]const u8 {
    if (atStringLiteral(self)) {
        return try decodeAnyString(self, self.advance());
    }
    const name = try self.parseNonReservedName();
    return try self.dupe(self.interner.str(name.id));
}

/// Parse CREATE OPERATOR CLASS or FAMILY. The
/// OPERATOR word is current on entry.
pub fn parseCreateOperatorClassOrFamily(self: anytype) Error!Statement {
    const start = self.advance(); // OPERATOR
    if (self.eatWord("family")) {
        const name = try self.parseAnyName();
        _ = try self.expectKw(.using, "USING");
        const method = try self.parseColId();
        return .{
            .span = start.span,
            .kind = .{ .create_operator_family = try self.create(
                ast.CreateOperatorFamily,
                .{ .span = start.span, .name = name, .method = method },
            ) },
        };
    }
    if (!self.eatWord("class")) {
        return self.fail(.unexpected_token, "CLASS or FAMILY");
    }
    const oc = try self.create(ast.CreateOperatorClass, .{
        .span = start.span,
        .name = try self.parseAnyName(),
        .type_name = undefined,
        .method = undefined,
    });
    oc.default = self.eatKw(.default);
    _ = try self.expectKw(.for_, "FOR");
    _ = try self.expectKw(.type, "TYPE");
    oc.type_name = try self.parsePgTypeName();
    _ = try self.expectKw(.using, "USING");
    oc.method = try self.parseColId();
    if (self.eatKw(.as)) {
        oc.elements = try self.parseCommaList(
            ast.CreateOperatorClass.Element,
            4,
            @TypeOf(self.*).parseOperatorClassElement,
        );
    }
    return .{ .span = start.span, .kind = .{ .create_operator_class = oc } };
}

/// Parse one operator-class element.
pub fn parseOperatorClassElement(self: anytype) Error!ast.CreateOperatorClass.Element {
    if (self.eatWord("operator")) {
        var element: ast.CreateOperatorClass.Operator = .{
            .strategy = try self.parseSignedInt(),
            .op = try self.parseOperatorName(),
        };
        if (self.eat(.lparen)) {
            element.args = try self.parseCommaList(ast.TypeName, 2, @TypeOf(self.*).parsePgTypeName);
            _ = try self.expect(.rparen, "')'");
        }
        if (self.eatKw(.for_)) {
            if (self.eatWord("search")) {
                element.purpose = .search;
            } else {
                _ = try self.expectKw(.order, "ORDER");
                _ = try self.expectKw(.by, "BY");
                element.purpose = .{ .order_by = try self.parseAnyName() };
            }
        }
        return .{ .operator = element };
    }
    if (self.eatKw(.function)) {
        var element: ast.CreateOperatorClass.Function = .{
            .number = try self.parseSignedInt(),
            .name = try self.parseFuncName(),
        };
        if (self.eat(.lparen)) {
            element.args_present = true;
            if (!self.at(.rparen)) {
                element.args = try self.parseCommaList(ast.TypeName, 2, @TypeOf(self.*).parsePgTypeName);
            }
            _ = try self.expect(.rparen, "')'");
        }
        return .{ .function = element };
    }
    if (self.eatWord("storage")) {
        return .{ .storage = try self.parsePgTypeName() };
    }
    return self.fail(.unexpected_token, "OPERATOR, FUNCTION, or STORAGE");
}

/// Parse one DROP FUNCTION / PROCEDURE signature:
/// a name and an optional argument list. Defaults
/// do not parse in a signature.
pub fn parseFunctionSignature(self: anytype) Error!ast.Drop.FunctionSignature {
    var sig: ast.Drop.FunctionSignature = .{
        .name = try self.parseFuncName(),
    };
    if (self.eat(.lparen)) {
        sig.args = .{};
        if (!self.at(.rparen)) {
            sig.args = try self.parseCommaList(
                ast.FunctionArg,
                2,
                @TypeOf(self.*).parseSignatureArg,
            );
        }
        _ = try self.expect(.rparen, "')'");
    }
    return sig;
}

/// Parse one DROP AGGREGATE signature: agg(*), or
/// direct arguments, an optional ORDER BY
/// separator, and ordered arguments.
pub fn parseAggregateSignature(self: anytype) Error!ast.Drop.AggregateSignature {
    const name = try self.parseFuncName();
    _ = try self.expect(.lparen, "'('");
    if (self.eat(.star)) {
        _ = try self.expect(.rparen, "')'");
        return .{ .name = name, .args = .star };
    }
    var list: ast.Drop.AggregateSignature.List = .{};
    if (!self.atKw(.order) and !self.at(.rparen)) {
        list.direct = try self.parseCommaList(
            ast.FunctionArg,
            2,
            @TypeOf(self.*).parseSignatureArg,
        );
    }
    if (self.eatKw(.order)) {
        _ = try self.expectKw(.by, "BY");
        list.order_by_present = true;
        list.ordered = try self.parseCommaList(
            ast.FunctionArg,
            2,
            @TypeOf(self.*).parseSignatureArg,
        );
    }
    _ = try self.expect(.rparen, "')'");
    return .{ .name = name, .args = .{ .list = list } };
}

/// Parse one DROP OPERATOR signature: an operator
/// and its operand types, NONE for the absent left
/// type of a prefix operator. A NONE right type is
/// a postfix operator, which PostgreSQL rejects
/// with a syntax-class error (42601).
pub fn parseOperatorSignature(self: anytype) Error!ast.Drop.OperatorSignature {
    const op = try self.parseOperatorName();
    _ = try self.expect(.lparen, "'('");
    var left: ?ast.TypeName = null;
    if (!self.eatWord("none")) {
        left = try self.parsePgTypeName();
    }
    _ = try self.expect(.comma, "','");
    if (self.atWord("none")) {
        return self.fail(.unexpected_token, "operand type");
    }
    const right = try self.parsePgTypeName();
    _ = try self.expect(.rparen, "')'");
    return .{ .op = op, .left = left, .right = right };
}

/// Parse an unqualified name as a one-part
/// qualified name (DROP SCHEMA and DROP EXTENSION
/// names are unqualified in PostgreSQL).
fn parseUnqualifiedName(self: anytype) Error!QualifiedName {
    const name = try self.parseColId();
    var parts: SmallVector(Name, 2) = .{};
    try parts.append(self.arena, name);
    return .{ .span = name.span, .parts = parts };
}

/// Parse a PostgreSQL DROP object form. The DROP
/// keyword is consumed; the object-kind word is
/// current on entry. The dispatch site gates this
/// on the PostgreSQL fragment flag.
pub fn parseDropObject(self: anytype, start: Token) Error!Statement {
    var drop: ast.Drop = .{
        .span = start.span,
        .kind = undefined,
        .if_exists = false,
    };
    if (self.eatKw(.function)) {
        drop.kind = .function;
    } else if (self.eatKw(.procedure)) {
        drop.kind = .procedure;
    } else if (self.eatKw(.type)) {
        drop.kind = .type;
    } else if (self.eatWord("domain")) {
        drop.kind = .domain;
    } else if (self.eatWord("schema")) {
        drop.kind = .schema;
    } else if (self.eatWord("sequence")) {
        drop.kind = .sequence;
    } else if (self.eatWord("extension")) {
        drop.kind = .extension;
    } else if (self.eatWord("cast")) {
        drop.kind = .cast;
    } else if (self.eatWord("aggregate")) {
        drop.kind = .aggregate;
    } else if (self.eatWord("operator")) {
        if (self.eatWord("class")) {
            drop.kind = .operator_class;
        } else if (self.eatWord("family")) {
            drop.kind = .operator_family;
        } else {
            drop.kind = .operator;
        }
    } else if (self.eatWord("materialized")) {
        _ = try self.expectKw(.view, "VIEW");
        drop.kind = .materialized_view;
    } else if (self.eatWord("rule")) {
        drop.kind = .rule;
    } else if (self.eatWord("policy")) {
        drop.kind = .policy;
    } else if (self.atWord("user") and self.peekWordIs(1, "mapping")) {
        return try self.parseDropUserMapping(start.span);
    } else if (self.atWord("foreign")) {
        _ = self.advance();
        if (self.eatKw(.table)) {
            drop.kind = .foreign_table;
        } else {
            if (!self.eatWord("data"))
                return self.fail(.unexpected_token, "DATA WRAPPER or TABLE");
            if (!self.eatWord("wrapper"))
                return self.fail(.unexpected_token, "WRAPPER");
            drop.kind = .foreign_data_wrapper;
        }
    } else if (self.eatWord("server")) {
        drop.kind = .server;
    } else if (self.eatWord("role")) {
        drop.kind = .role;
    } else if (self.eatWord("user")) {
        drop.kind = .user;
    } else if (self.eatWord("group")) {
        drop.kind = .group;
    } else if (self.eatWord("publication")) {
        drop.kind = .publication;
    } else if (self.eatWord("subscription")) {
        drop.kind = .subscription;
    } else if (self.eatWord("access")) {
        if (!self.eatWord("method"))
            return self.fail(.unexpected_token, "METHOD");
        drop.kind = .access_method;
    } else if (self.eatWord("language")) {
        drop.kind = .language;
    } else if (self.eatWord("tablespace")) {
        drop.kind = .tablespace;
    } else if (self.eatKw(.collation)) {
        drop.kind = .collation;
    } else if (self.eatWord("conversion")) {
        drop.kind = .conversion;
    } else if (self.eatWord("database")) {
        drop.kind = .database;
    } else if (self.eatWord("event")) {
        if (!self.eatKw(.trigger))
            return self.fail(.unexpected_token, "TRIGGER");
        drop.kind = .event_trigger;
    } else if (self.eatWord("statistics")) {
        drop.kind = .statistics;
    } else if (self.eatWord("routine")) {
        drop.kind = .routine;
    } else if (self.eatWord("text")) {
        if (!self.eatWord("search"))
            return self.fail(.unexpected_token, "SEARCH");
        if (self.eatWord("configuration")) {
            drop.kind = .text_search_configuration;
        } else if (self.eatWord("dictionary")) {
            drop.kind = .text_search_dictionary;
        } else if (self.eatWord("parser")) {
            drop.kind = .text_search_parser;
        } else if (self.eatWord("template")) {
            drop.kind = .text_search_template;
        } else {
            return self.fail(.unexpected_token, "CONFIGURATION, DICTIONARY, PARSER, or TEMPLATE");
        }
    } else if (self.eatWord("transform")) {
        drop.kind = .transform;
    } else {
        return self.fail(.unexpected_token, "object kind");
    }
    drop.if_exists = try self.eatIfExists();
    switch (drop.kind) {
        .function, .procedure, .routine => {
            drop.signatures = try self.parseCommaList(
                ast.Drop.FunctionSignature,
                1,
                @TypeOf(self.*).parseFunctionSignature,
            );
        },
        .aggregate => {
            drop.aggregates = try self.parseCommaList(
                ast.Drop.AggregateSignature,
                1,
                @TypeOf(self.*).parseAggregateSignature,
            );
        },
        .operator => {
            drop.operators = try self.parseCommaList(
                ast.Drop.OperatorSignature,
                1,
                @TypeOf(self.*).parseOperatorSignature,
            );
        },
        .cast => {
            _ = try self.expect(.lparen, "'('");
            const source = try self.parsePgTypeName();
            _ = try self.expectKw(.as, "AS");
            const target = try self.parsePgTypeName();
            _ = try self.expect(.rparen, "')'");
            drop.cast = .{ .source = source, .target = target };
        },
        .schema, .extension, .publication, .foreign_data_wrapper, .server, .access_method, .language, .event_trigger, .event => {
            drop.names = try self.parseCommaList(
                QualifiedName,
                2,
                parseUnqualifiedName,
            );
        },
        .subscription => {
            // DROP SUBSCRIPTION names one
            // subscription; a list is a syntax
            // error in PostgreSQL.
            const name = try parseUnqualifiedName(self);
            try drop.names.append(self.arena, name);
        },
        .database => {
            // DROP DATABASE names one database
            // and admits WITH (FORCE) only.
            const name = try parseUnqualifiedName(self);
            try drop.names.append(self.arena, name);
            if (self.eatKw(.with)) {
                _ = try self.expect(.lparen, "'('");
                if (!self.eatWord("force"))
                    return self.fail(.unexpected_token, "FORCE");
                drop.force = true;
                _ = try self.expect(.rparen, "')'");
            }
            return .{ .span = start.span, .kind = .{ .drop = drop } };
        },
        .tablespace => {
            // DROP TABLESPACE names one
            // tablespace and admits no CASCADE
            // or RESTRICT behavior.
            const name = try parseUnqualifiedName(self);
            try drop.names.append(self.arena, name);
            return .{ .span = start.span, .kind = .{ .drop = drop } };
        },
        .type, .domain => {
            drop.names = try self.parseCommaList(
                QualifiedName,
                2,
                @TypeOf(self.*).parseTypeQualifiedName,
            );
        },
        .sequence, .materialized_view, .foreign_table, .collation, .conversion, .statistics, .text_search_configuration, .text_search_dictionary, .text_search_parser, .text_search_template => {
            drop.names = try self.parseCommaList(
                QualifiedName,
                2,
                @TypeOf(self.*).parsePgQualifiedName,
            );
        },
        .rule, .policy => {
            drop.names = try self.parseCommaList(
                QualifiedName,
                2,
                parseUnqualifiedName,
            );
            _ = try self.expectKw(.on, "ON");
            drop.on_table = try self.parsePgQualifiedName();
        },
        .role, .user, .group => {
            drop.names = try self.parseCommaList(
                QualifiedName,
                2,
                parseUnqualifiedName,
            );
            // DROP ROLE admits no CASCADE or
            // RESTRICT behavior.
            return .{ .span = start.span, .kind = .{ .drop = drop } };
        },
        .operator_class, .operator_family => {
            drop.names = try self.parseCommaList(
                QualifiedName,
                2,
                @TypeOf(self.*).parseAnyName,
            );
            if (drop.kind == .operator_class or drop.kind == .operator_family) {
                _ = try self.expectKw(.using, "USING");
                drop.method = try self.parseColId();
            }
        },
        .transform => {
            _ = try self.expectKw(.for_, "FOR");
            const type_name = try self.parsePgTypeName();
            if (!self.eatWord("language"))
                return self.fail(.unexpected_token, "LANGUAGE");
            drop.transform = .{
                .type_name = type_name,
                .language = try self.parseColId(),
            };
        },
        .table, .index, .view, .trigger => unreachable,
    }
    self.parseOptBehavior(&drop.behavior);
    return .{ .span = start.span, .kind = .{ .drop = drop } };
}

/// Parse a string literal value (enum labels and
/// the like).
fn parseStringValue(self: anytype) Error![]const u8 {
    if (!atStringLiteral(self)) {
        return self.fail(.expected_expression, "string literal");
    }
    return try decodeAnyString(self, self.advance());
}

/// Parse the shared RENAME TO, OWNER TO, and SET
/// SCHEMA actions. Returns the action tag name
/// through the caller's union by value.
fn parseRenameOwnerSchema(
    self: anytype,
    comptime Action: type,
) Error!?Action {
    if (self.eatKw(.rename)) {
        _ = try self.expectKw(.to, "TO");
        return .{ .rename_to = try self.parseName() };
    }
    if (self.eatWord("owner")) {
        _ = try self.expectKw(.to, "TO");
        return .{ .owner_to = try self.parseRoleName() };
    }
    if (self.atKw(.set) and self.peekWordIs(1, "schema")) {
        _ = self.advance();
        _ = self.advance();
        return .{ .set_schema = try self.parseName() };
    }
    return null;
}

/// Parse ALTER SEQUENCE. The ALTER keyword is
/// current on entry; SEQUENCE follows.
fn parseAlterSequence(self: anytype, start: Token) Error!Statement {
    _ = self.advance(); // SEQUENCE
    const as = try self.create(ast.AlterSequence, .{
        .span = start.span,
        .name = undefined,
        .action = undefined,
    });
    as.if_exists = try self.eatIfExists();
    as.name = try self.parsePgQualifiedName();
    if (try parseRenameOwnerSchema(self, ast.AlterSequence.Action)) |action| {
        as.action = action;
        return .{ .span = start.span, .kind = .{ .alter_sequence = as } };
    }
    if (self.atKw(.set) and
        (self.peekWordIs(1, "logged") or self.peekWordIs(1, "unlogged")))
    {
        _ = self.advance();
        as.action = .{ .set_logged = self.eatWord("logged") };
        if (as.action.set_logged == false) _ = self.eatWord("unlogged");
        return .{ .span = start.span, .kind = .{ .alter_sequence = as } };
    }
    var options: ast.AlterSequence.Options = .{
        .options = .{ .span = self.cur().span },
    };
    // AS type may appear before, between, or after
    // the sequence options; a second AS type is a
    // conflicting option, as in PostgreSQL.
    var count: usize = 0;
    while (true) {
        if (self.eatKw(.as)) {
            if (options.data_type != null) return optionConflict(self);
            options.data_type = try self.parsePgTypeName();
            continue;
        }
        if (!try self.parseSequenceOption(&options.options)) break;
        if (options.options.sequence_name != null) {
            return self.fail(.unexpected_token, "sequence option");
        }
        count += 1;
    }
    if (count == 0 and options.data_type == null) {
        return self.fail(.unexpected_token, "ALTER SEQUENCE action");
    }
    as.action = .{ .options = options };
    return .{ .span = start.span, .kind = .{ .alter_sequence = as } };
}

/// Parse one ALTER TYPE attribute action.
fn parseAttributeAction(
    self: anytype,
) Error!ast.AlterType.AttributeAction {
    if (self.eatKw(.add)) {
        if (!self.eatWord("attribute"))
            return self.fail(.unexpected_token, "ATTRIBUTE");
        var add: ast.AlterType.AddAttribute = .{
            .name = undefined,
            .type_name = undefined,
        };
        add.if_not_exists = try self.eatIfNotExists();
        add.name = try self.parseColId();
        add.type_name = try self.parsePgTypeName();
        if (self.eatKw(.collate)) add.collate = try self.parseCollateName();
        self.parseOptBehavior(&add.behavior);
        return .{ .add = add };
    }
    if (self.eatKw(.alter)) {
        if (!self.eatWord("attribute"))
            return self.fail(.unexpected_token, "ATTRIBUTE");
        var alter: ast.AlterType.AlterAttribute = .{
            .name = try self.parseColId(),
            .type_name = undefined,
        };
        if (self.eatKw(.set)) _ = try self.expectKw(.data, "DATA");
        _ = try self.expectKw(.type, "TYPE");
        alter.type_name = try self.parsePgTypeName();
        if (self.eatKw(.collate)) alter.collate = try self.parseCollateName();
        self.parseOptBehavior(&alter.behavior);
        return .{ .alter = alter };
    }
    if (self.eatKw(.drop)) {
        if (!self.eatWord("attribute"))
            return self.fail(.unexpected_token, "ATTRIBUTE");
        var drop: ast.AlterType.DropAttribute = .{ .name = undefined };
        drop.if_exists = try self.eatIfExists();
        drop.name = try self.parseColId();
        self.parseOptBehavior(&drop.behavior);
        return .{ .drop = drop };
    }
    return self.fail(.unexpected_token, "ADD, ALTER, or DROP ATTRIBUTE");
}

/// Parse ALTER TYPE. The ALTER keyword is current
/// on entry; TYPE follows.
fn parseAlterType(self: anytype, start: Token) Error!Statement {
    _ = self.advance(); // TYPE
    const at = try self.create(ast.AlterType, .{
        .span = start.span,
        .name = try self.parseAnyName(),
        .action = undefined,
    });
    if (self.atKw(.add) and self.peekWordIs(1, "value")) {
        _ = self.advance(); // ADD
        _ = self.advance(); // VALUE
        var add: ast.AlterType.AddValue = .{ .value = undefined };
        add.if_not_exists = try self.eatIfNotExists();
        add.value = try parseStringValue(self);
        if (self.eatKw(.before)) {
            add.position = .{
                .before = true,
                .value = try parseStringValue(self),
            };
        } else if (self.eatKw(.after)) {
            add.position = .{
                .before = false,
                .value = try parseStringValue(self),
            };
        }
        at.action = .{ .add_value = add };
        return .{ .span = start.span, .kind = .{ .alter_type = at } };
    }
    if (self.atKw(.rename) and self.peekWordIs(1, "value")) {
        _ = self.advance();
        _ = self.advance();
        const from = try parseStringValue(self);
        _ = try self.expectKw(.to, "TO");
        at.action = .{ .rename_value = .{
            .from = from,
            .to = try parseStringValue(self),
        } };
        return .{ .span = start.span, .kind = .{ .alter_type = at } };
    }
    if (self.atKw(.rename) and self.peekWordIs(1, "attribute")) {
        _ = self.advance();
        _ = self.advance();
        const from = try self.parseColId();
        _ = try self.expectKw(.to, "TO");
        at.action = .{ .rename_attribute = .{
            .from = from,
            .to = try self.parseColId(),
        } };
        return .{ .span = start.span, .kind = .{ .alter_type = at } };
    }
    if (try parseRenameOwnerSchema(self, ast.AlterType.Action)) |action| {
        at.action = action;
        return .{ .span = start.span, .kind = .{ .alter_type = at } };
    }
    var actions: SmallVector(ast.AlterType.AttributeAction, 2) = .{};
    while (true) {
        try actions.append(self.arena, try parseAttributeAction(self));
        if (!self.eat(.comma)) break;
    }
    at.action = .{ .attribute_actions = actions };
    return .{ .span = start.span, .kind = .{ .alter_type = at } };
}

/// Parse ALTER DOMAIN. The ALTER keyword is
/// current on entry; DOMAIN follows.
fn parseAlterDomain(self: anytype, start: Token) Error!Statement {
    _ = self.advance(); // DOMAIN
    const ad = try self.create(ast.AlterDomain, .{
        .span = start.span,
        .name = try self.parseAnyName(),
        .action = undefined,
    });
    if (self.atKw(.rename) and self.peekKw(1) == .constraint) {
        _ = self.advance();
        _ = self.advance();
        const from = try self.parseColId();
        _ = try self.expectKw(.to, "TO");
        ad.action = .{ .rename_constraint = .{
            .from = from,
            .to = try self.parseColId(),
        } };
        return .{ .span = start.span, .kind = .{ .alter_domain = ad } };
    }
    if (try parseRenameOwnerSchema(self, ast.AlterDomain.Action)) |action| {
        ad.action = action;
        return .{ .span = start.span, .kind = .{ .alter_domain = ad } };
    }
    if (self.eatKw(.set)) {
        if (self.eatKw(.default)) {
            ad.action = .{
                .set_default = try self.parseExprBp(ast.bp.and_ + 1),
            };
        } else if (self.eatKw(.not)) {
            _ = try self.expectKw(.null, "NULL");
            ad.action = .set_not_null;
        } else {
            return self.fail(.unexpected_token, "DEFAULT or NOT NULL");
        }
        return .{ .span = start.span, .kind = .{ .alter_domain = ad } };
    }
    if (self.eatKw(.drop)) {
        if (self.eatKw(.default)) {
            ad.action = .drop_default;
        } else if (self.eatKw(.not)) {
            _ = try self.expectKw(.null, "NULL");
            ad.action = .drop_not_null;
        } else if (self.eatKw(.constraint)) {
            var drop: ast.AlterDomain.DropConstraint = .{
                .name = undefined,
            };
            drop.if_exists = try self.eatIfExists();
            drop.name = try self.parseColId();
            self.parseOptBehavior(&drop.behavior);
            ad.action = .{ .drop_constraint = drop };
        } else {
            return self.fail(.unexpected_token, "DEFAULT, NOT NULL, or CONSTRAINT");
        }
        return .{ .span = start.span, .kind = .{ .alter_domain = ad } };
    }
    if (self.eatWord("validate")) {
        _ = try self.expectKw(.constraint, "CONSTRAINT");
        ad.action = .{ .validate_constraint = try self.parseColId() };
        return .{ .span = start.span, .kind = .{ .alter_domain = ad } };
    }
    if (self.eatKw(.add)) {
        var add: ast.AlterDomain.AddConstraint = .{
            .constraint = undefined,
        };
        var cname: ?Name = null;
        if (self.eatKw(.constraint)) cname = try self.parseColId();
        const span = self.cur().span;
        if (self.eatKw(.check)) {
            _ = try self.expect(.lparen, "'('");
            const e = try self.parseExpr();
            _ = try self.expect(.rparen, "')'");
            add.constraint = .{
                .span = span,
                .name = cname,
                .kind = .{ .check = .{
                    .expr = e,
                    .no_inherit = self.parseNoInheritOpt(),
                } },
            };
        } else if (self.atKw(.not) and self.peekKw(1) == .null) {
            _ = self.advance();
            _ = self.advance();
            add.constraint = .{
                .span = span,
                .name = cname,
                .kind = .not_null,
            };
        } else if (self.eatKw(.null)) {
            add.constraint = .{
                .span = span,
                .name = cname,
                .kind = .null_,
            };
        } else {
            return self.fail(.unexpected_token, "domain constraint");
        }
        if (self.atKw(.not) and self.peekWordIs(1, "valid")) {
            _ = self.advance();
            _ = self.advance();
            add.not_valid = true;
        }
        ad.action = .{ .add_constraint = add };
        return .{ .span = start.span, .kind = .{ .alter_domain = ad } };
    }
    return self.fail(.unexpected_token, "ALTER DOMAIN action");
}

/// Parse ALTER FUNCTION or PROCEDURE. The ALTER
/// keyword is current on entry.
fn parseAlterFunction(
    self: anytype,
    start: Token,
    procedure: bool,
) Error!Statement {
    const routine = self.atWord("routine");
    _ = self.advance(); // FUNCTION, PROCEDURE, or ROUTINE
    const af = try self.create(ast.AlterFunction, .{
        .span = start.span,
        .procedure = procedure,
        .routine = routine,
        .signature = try parseFunctionSignature(self),
        .action = undefined,
    });
    if (try parseRenameOwnerSchema(self, ast.AlterFunction.Action)) |action| {
        af.action = action;
        return .{ .span = start.span, .kind = .{ .alter_function = af } };
    }
    if (self.atWord("depends") or
        (self.atKw(.no) and self.peekWordIs(1, "depends")))
    {
        const negated = self.eatKw(.no);
        _ = self.eatWord("depends");
        _ = try self.expectKw(.on, "ON");
        if (!self.eatWord("extension"))
            return self.fail(.unexpected_token, "EXTENSION");
        af.action = .{ .depends_on_extension = .{
            .name = try self.parseName(),
            .negated = negated,
        } };
        return .{ .span = start.span, .kind = .{ .alter_function = af } };
    }
    var options: ast.AlterFunction.Options = .{};
    var count: usize = 0;
    while (true) {
        if (self.eatWord("reset")) {
            if (self.eatKw(.all)) {
                try options.resets.append(self.arena, .all);
            } else {
                try options.resets.append(self.arena, .{
                    .parameter = try self.parseQualifiedNameLoose(),
                });
            }
            count += 1;
            continue;
        }
        const before = self.pos;
        try parseFunctionOptions(self, &options.options, true);
        if (self.pos == before) break;
        count += 1;
    }
    if (count == 0) {
        return self.fail(.unexpected_token, "ALTER FUNCTION action");
    }
    af.action = .{ .options = options };
    return .{ .span = start.span, .kind = .{ .alter_function = af } };
}

/// Parse an ALTER SEQUENCE, TYPE, DOMAIN,
/// FUNCTION, or PROCEDURE statement. The ALTER
/// keyword is current on entry.
pub fn parseAlterObject(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    if (self.atWord("sequence")) {
        return try @call(.never_inline, parseAlterSequence, .{ self, start });
    }
    if (self.atKw(.type)) {
        return try @call(.never_inline, parseAlterType, .{ self, start });
    }
    if (self.atWord("domain")) {
        return try @call(.never_inline, parseAlterDomain, .{ self, start });
    }
    if (self.atKw(.function)) {
        return try @call(.never_inline, parseAlterFunction, .{ self, start, false });
    }
    if (self.atKw(.procedure)) {
        return try @call(.never_inline, parseAlterFunction, .{ self, start, true });
    }
    if (self.atWord("routine")) {
        return try @call(.never_inline, parseAlterFunction, .{ self, start, false });
    }
    return self.fail(.unexpected_token, "ALTER object");
}

/// Parse CREATE RULE (PostgreSQL). The RULE word
/// is current on entry.
pub fn parseCreateRule(self: anytype, or_replace: bool) Error!Statement {
    const start = self.advance();
    var stmt: ast.CreateRule = .{
        .span = start.span,
        .or_replace = or_replace,
        .name = try self.parseColId(),
        .event = undefined,
        .table = undefined,
    };
    _ = try self.expectKw(.as, "AS");
    _ = try self.expectKw(.on, "ON");
    if (self.eatKw(.select)) {
        stmt.event = .select;
    } else if (self.eatKw(.insert)) {
        stmt.event = .insert;
    } else if (self.eatKw(.update)) {
        stmt.event = .update;
    } else if (self.eatKw(.delete)) {
        stmt.event = .delete;
    } else {
        return self.fail(.unexpected_token, "SELECT, INSERT, UPDATE, or DELETE");
    }
    _ = try self.expectKw(.to, "TO");
    stmt.table = try self.parsePgQualifiedName();
    if (self.eatKw(.where)) {
        stmt.where = try self.parseExpr();
    }
    if (!self.eatWord("do")) {
        return self.fail(.unexpected_token, "DO");
    }
    if (self.eatWord("instead")) {
        stmt.instead = true;
    } else {
        _ = self.eatWord("also");
    }
    if (self.eatWord("nothing")) {
        const boxed = try self.create(ast.CreateRule, stmt);
        return .{ .span = start.span, .kind = .{ .create_rule = boxed } };
    }
    if (self.eat(.lparen)) {
        while (true) {
            try stmt.actions.append(self.arena, try parseRuleAction(self));
            if (!self.eat(.semicolon)) break;
            if (self.at(.rparen)) break;
        }
        _ = try self.expect(.rparen, "')'");
    } else {
        try stmt.actions.append(self.arena, try parseRuleAction(self));
    }
    const boxed = try self.create(ast.CreateRule, stmt);
    return .{ .span = start.span, .kind = .{ .create_rule = boxed } };
}

/// Parse one rule action: a SELECT, INSERT,
/// UPDATE, DELETE, or NOTIFY command.
fn parseRuleAction(self: anytype) Error!ast.CreateRule.Action {
    if (self.eatWord("notify")) {
        var notify: ast.CreateRule.Notify = .{
            .channel = try self.parseColId(),
        };
        if (self.eat(.comma)) {
            if (!self.atStringLiteral()) {
                return self.fail(.expected_expression, "string literal");
            }
            notify.payload = try self.decodeAnyString(self.advance());
        }
        return .{ .notify = notify };
    }
    const inner = try self.parseStatement();
    switch (inner.kind) {
        .query, .insert, .update, .delete => {},
        else => return self.failAt(inner.span, .unexpected_token, "rule action"),
    }
    return .{ .statement = try self.create(Statement, inner) };
}

/// Parse ALTER RULE name ON table RENAME TO
/// new_name (PostgreSQL). The ALTER keyword is
/// current on entry; RULE follows.
pub fn parseAlterRule(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // RULE
    const name = try self.parseColId();
    _ = try self.expectKw(.on, "ON");
    const table = try self.parsePgQualifiedName();
    _ = try self.expectKw(.rename, "RENAME");
    _ = try self.expectKw(.to, "TO");
    const boxed = try self.create(ast.AlterRule, .{
        .span = start.span,
        .name = name,
        .table = table,
        .rename_to = try self.parseColId(),
    });
    return .{ .span = start.span, .kind = .{ .alter_rule = boxed } };
}

/// Parse CREATE POLICY (PostgreSQL). The POLICY
/// word is current on entry.
pub fn parseCreatePolicy(self: anytype) Error!Statement {
    const start = self.advance();
    var stmt: ast.CreatePolicy = .{
        .span = start.span,
        .name = try self.parseColId(),
        .table = undefined,
    };
    _ = try self.expectKw(.on, "ON");
    stmt.table = try self.parsePgQualifiedName();
    if (self.eatKw(.as)) {
        if (self.eatWord("permissive")) {
            stmt.permissive = true;
        } else if (self.eatWord("restrictive")) {
            stmt.permissive = false;
        } else {
            return self.fail(.unexpected_token, "PERMISSIVE or RESTRICTIVE");
        }
    }
    if (self.eatWord("for")) {
        if (self.eatKw(.all)) {
            stmt.command = .all;
        } else if (self.eatKw(.select)) {
            stmt.command = .select;
        } else if (self.eatKw(.insert)) {
            stmt.command = .insert;
        } else if (self.eatKw(.update)) {
            stmt.command = .update;
        } else if (self.eatKw(.delete)) {
            stmt.command = .delete;
        } else {
            return self.fail(.unexpected_token, "ALL, SELECT, INSERT, UPDATE, or DELETE");
        }
    }
    if (self.eatKw(.to)) {
        stmt.roles = try parseGranteeListShared(self);
    }
    if (self.eatKw(.using)) {
        _ = try self.expect(.lparen, "'('");
        stmt.using = try self.parseExpr();
        _ = try self.expect(.rparen, "')'");
    }
    if (self.eatKw(.with)) {
        if (!self.eatWord("check")) {
            return self.fail(.unexpected_token, "CHECK");
        }
        _ = try self.expect(.lparen, "'('");
        stmt.with_check = try self.parseExpr();
        _ = try self.expect(.rparen, "')'");
    }
    const boxed = try self.create(ast.CreatePolicy, stmt);
    return .{ .span = start.span, .kind = .{ .create_policy = boxed } };
}

fn parseGranteeListShared(self: anytype) Error!SmallVector(ast.Grant.Grantee, 2) {
    var list: SmallVector(ast.Grant.Grantee, 2) = .{};
    while (true) {
        try list.append(self.arena, try self.parseGrantee());
        if (!self.eat(.comma)) break;
    }
    return list;
}

/// Parse ALTER POLICY (PostgreSQL). The ALTER
/// keyword is current on entry; POLICY follows.
pub fn parseAlterPolicy(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // POLICY
    var stmt: ast.AlterPolicy = .{
        .span = start.span,
        .name = try self.parseColId(),
        .table = undefined,
        .action = undefined,
    };
    _ = try self.expectKw(.on, "ON");
    stmt.table = try self.parsePgQualifiedName();
    if (self.eatKw(.rename)) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .rename_to = try self.parseColId() };
    } else {
        var alter: ast.AlterPolicy.Alter = .{};
        if (self.eatKw(.to)) {
            alter.roles = try parseGranteeListShared(self);
        }
        if (self.eatKw(.using)) {
            _ = try self.expect(.lparen, "'('");
            alter.using = try self.parseExpr();
            _ = try self.expect(.rparen, "')'");
        }
        if (self.eatKw(.with)) {
            if (!self.eatWord("check")) {
                return self.fail(.unexpected_token, "CHECK");
            }
            _ = try self.expect(.lparen, "'('");
            alter.with_check = try self.parseExpr();
            _ = try self.expect(.rparen, "')'");
        }
        stmt.action = .{ .alter = alter };
    }
    const boxed = try self.create(ast.AlterPolicy, stmt);
    return .{ .span = start.span, .kind = .{ .alter_policy = boxed } };
}

/// Parse the role option list of CREATE ROLE and
/// ALTER ROLE forms. Options end at the first
/// word that is not an option.
pub fn parseRoleOptions(self: anytype) Error!ast.RoleOptions {
    var options: ast.RoleOptions = .{};
    while (true) {
        if (self.eatWord("superuser")) {
            options.superuser = true;
        } else if (self.eatWord("nosuperuser")) {
            options.superuser = false;
        } else if (self.eatWord("createdb")) {
            options.createdb = true;
        } else if (self.eatWord("nocreatedb")) {
            options.createdb = false;
        } else if (self.eatWord("createrole")) {
            options.createrole = true;
        } else if (self.eatWord("nocreaterole")) {
            options.createrole = false;
        } else if (self.eatWord("inherit")) {
            options.inherit = true;
        } else if (self.eatWord("noinherit")) {
            options.inherit = false;
        } else if (self.eatWord("login")) {
            options.login = true;
        } else if (self.eatWord("nologin")) {
            options.login = false;
        } else if (self.eatWord("replication")) {
            options.replication = true;
        } else if (self.eatWord("noreplication")) {
            options.replication = false;
        } else if (self.eatWord("bypassrls")) {
            options.bypassrls = true;
        } else if (self.eatWord("nobypassrls")) {
            options.bypassrls = false;
        } else if (self.atWord("connection")) {
            _ = self.advance();
            if (!self.eatWord("limit")) {
                return self.fail(.unexpected_token, "LIMIT");
            }
            options.connection_limit = try self.parseSignedInt();
        } else if (self.atWord("password")) {
            _ = self.advance();
            if (self.eatKw(.null)) {
                options.password = .null;
            } else if (self.atStringLiteral()) {
                options.password = .{
                    .value = try self.decodeAnyString(self.advance()),
                };
            } else {
                return self.fail(.expected_expression, "string literal or NULL");
            }
        } else if (self.atWord("valid")) {
            _ = self.advance();
            if (!self.eatWord("until")) {
                return self.fail(.unexpected_token, "UNTIL");
            }
            if (!self.atStringLiteral()) {
                return self.fail(.expected_expression, "string literal");
            }
            options.valid_until = try self.decodeAnyString(self.advance());
        } else if (self.atWord("in")) {
            _ = self.advance();
            if (!self.eatWord("role")) {
                return self.fail(.unexpected_token, "ROLE");
            }
            options.in_role = try self.parseCommaList(
                Name,
                2,
                @TypeOf(self.*).parseNonReservedName,
            );
        } else if (self.atWord("role")) {
            _ = self.advance();
            options.role_members = try self.parseCommaList(
                Name,
                2,
                @TypeOf(self.*).parseNonReservedName,
            );
        } else if (self.atWord("admin")) {
            _ = self.advance();
            options.admin = try self.parseCommaList(
                Name,
                2,
                @TypeOf(self.*).parseNonReservedName,
            );
        } else if (self.atWord("user")) {
            // CREATE GROUP ... USER name [, ...]
            _ = self.advance();
            options.role_members = try self.parseCommaList(
                Name,
                2,
                @TypeOf(self.*).parseNonReservedName,
            );
        } else if (self.atWord("sysid")) {
            _ = self.advance();
            options.sysid = try self.parseSignedInt();
        } else {
            break;
        }
    }
    return options;
}

/// Parse CREATE ROLE, CREATE USER, or CREATE
/// GROUP (PostgreSQL). The kind word is current
/// on entry.
pub fn parseCreateRole(self: anytype, kind: @FieldType(ast.CreateRole, "kind")) Error!Statement {
    const start = self.advance();
    var stmt: ast.CreateRole = .{
        .span = start.span,
        .kind = kind,
        .name = try self.parseColId(),
    };
    stmt.with_word = self.eatKw(.with);
    stmt.options = try parseRoleOptions(self);
    const boxed = try self.create(ast.CreateRole, stmt);
    return .{ .span = start.span, .kind = .{ .create_role = boxed } };
}

/// Parse ALTER ROLE, ALTER USER, or ALTER GROUP
/// (PostgreSQL). The ALTER keyword is current on
/// entry; the kind word follows.
pub fn parseAlterRole(self: anytype, kind: @FieldType(ast.AlterRole, "kind")) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // ROLE / USER / GROUP
    var stmt: ast.AlterRole = .{
        .span = start.span,
        .kind = kind,
        .name = null,
        .action = undefined,
    };
    if (!self.eatKw(.all)) {
        stmt.name = try self.parseColId();
    }
    if (self.eatKw(.rename)) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .rename_to = try self.parseColId() };
    } else if (self.atWord("add")) {
        _ = self.advance();
        if (!self.eatWord("user")) {
            return self.fail(.unexpected_token, "USER");
        }
        stmt.action = .{ .add_user = try self.parseCommaList(
            Name,
            2,
            @TypeOf(self.*).parseNonReservedName,
        ) };
    } else if (self.atKw(.drop)) {
        _ = self.advance();
        if (!self.eatWord("user")) {
            return self.fail(.unexpected_token, "USER");
        }
        stmt.action = .{ .drop_user = try self.parseCommaList(
            Name,
            2,
            @TypeOf(self.*).parseNonReservedName,
        ) };
    } else if (self.atKw(.in_) or self.atKw(.set) or self.atWord("reset")) {
        var database: ?Name = null;
        if (self.eatKw(.in_)) {
            if (!self.eatWord("database")) {
                return self.fail(.unexpected_token, "DATABASE");
            }
            database = try self.parseColId();
        }
        if (self.eatKw(.set)) {
            stmt.action = .{ .set_parameter = .{
                .database = database,
                .clause = try self.parseSetClauseRest(start.span),
            } };
        } else if (self.eatWord("reset")) {
            var reset: ast.AlterRole.ResetParameter = .{
                .database = database,
            };
            if (!self.eatKw(.all)) {
                reset.parameter = try self.parsePgQualifiedName();
            }
            stmt.action = .{ .reset_parameter = reset };
        } else {
            return self.fail(.unexpected_token, "SET or RESET");
        }
    } else {
        var options: ast.AlterRole.Options = .{};
        options.with_word = self.eatKw(.with);
        options.options = try parseRoleOptions(self);
        stmt.action = .{ .options = options };
    }
    const boxed = try self.create(ast.AlterRole, stmt);
    return .{ .span = start.span, .kind = .{ .alter_role = boxed } };
}

/// Parse CREATE MATERIALIZED VIEW (PostgreSQL).
/// The MATERIALIZED word is current on entry.
pub fn parseCreateMaterializedView(self: anytype, unlogged: bool) Error!Statement {
    const start = self.advance();
    _ = try self.expectKw(.view, "VIEW");
    var stmt: ast.CreateMaterializedView = .{
        .span = start.span,
        .unlogged = unlogged,
        .name = undefined,
        .query = undefined,
    };
    stmt.if_not_exists = try self.eatIfNotExists();
    stmt.name = try self.parsePgQualifiedName();
    if (self.eat(.lparen)) {
        stmt.columns = try self.parseCommaList(
            Name,
            4,
            @TypeOf(self.*).parseColId,
        );
        _ = try self.expect(.rparen, "')'");
    }
    if (self.eatKw(.using)) {
        stmt.access_method = try self.parseColId();
    }
    if (self.atKw(.with) and self.peek(1).kind == .lparen) {
        _ = self.advance();
        _ = self.advance();
        stmt.storage_present = true;
        stmt.storage_params = try self.parseCommaList(
            ast.StorageParam,
            2,
            @TypeOf(self.*).parseStorageParam,
        );
        _ = try self.expect(.rparen, "')'");
    }
    if (self.eatWord("tablespace")) {
        stmt.tablespace = try self.parseColId();
    }
    _ = try self.expectKw(.as, "AS");
    stmt.query = try self.parseQuery();
    stmt.with_data = try self.parseWithDataOpt();
    const boxed = try self.create(ast.CreateMaterializedView, stmt);
    return .{ .span = start.span, .kind = .{ .create_materialized_view = boxed } };
}

/// Parse ALTER MATERIALIZED VIEW (PostgreSQL).
/// The ALTER keyword is current on entry;
/// MATERIALIZED follows.
pub fn parseAlterMaterializedView(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // MATERIALIZED
    _ = try self.expectKw(.view, "VIEW");
    var stmt: ast.AlterMaterializedView = .{
        .span = start.span,
        .name = .{ .span = start.span, .parts = .{} },
        .action = undefined,
    };
    if (self.eatKw(.all)) {
        if (!self.eatKw(.in_)) return self.fail(.unexpected_token, "IN TABLESPACE");
        if (!self.eatWord("tablespace"))
            return self.fail(.unexpected_token, "TABLESPACE");
        stmt.all_in_tablespace = try self.parseColId();
        if (self.eatWord("owned")) {
            _ = try self.expectKw(.by, "BY");
            stmt.owned_by = try self.parseCommaList(
                Name,
                2,
                @TypeOf(self.*).parseRoleName,
            );
        }
        _ = try self.expectKw(.set, "SET TABLESPACE");
        if (!self.eatWord("tablespace"))
            return self.fail(.unexpected_token, "TABLESPACE");
        stmt.action = .{ .set_tablespace = try self.parseColId() };
        const boxed_all = try self.create(ast.AlterMaterializedView, stmt);
        return .{ .span = start.span, .kind = .{ .alter_materialized_view = boxed_all } };
    }
    stmt.if_exists = try self.eatIfExists();
    stmt.name = try self.parsePgQualifiedName();
    if (self.eatKw(.rename)) {
        if (self.eatKw(.column)) {
            const from = try self.parseColId();
            _ = try self.expectKw(.to, "TO");
            stmt.action = .{ .rename_column = .{
                .from = from,
                .to = try self.parseColId(),
            } };
        } else if (self.eatKw(.to)) {
            stmt.action = .{ .rename_to = try self.parseColId() };
        } else {
            const from = try self.parseColId();
            _ = try self.expectKw(.to, "TO");
            stmt.action = .{ .rename_column = .{
                .from = from,
                .to = try self.parseColId(),
            } };
        }
    } else if (self.eatWord("cluster")) {
        _ = try self.expectKw(.on, "ON");
        stmt.action = .{ .cluster_on = try self.parseColId() };
    } else if (self.atKw(.set) and self.peekWordIs(1, "schema")) {
        _ = self.advance();
        _ = self.advance();
        stmt.action = .{ .set_schema = try self.parseColId() };
    } else if (self.eatWord("owner")) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .owner_to = try self.parseRoleName() };
    } else if (self.eatKw(.alter)) {
        _ = self.eatKw(.column);
        const column = try self.parseColId();
        var alter_column: ast.AlterMaterializedView.AlterColumn = .{
            .column = column,
            .action = undefined,
        };
        if (self.eatKw(.set)) {
            if (self.eatWord("statistics")) {
                alter_column.action = .{
                    .set_statistics = try self.parseSignedInt(),
                };
            } else if (self.eatWord("storage")) {
                alter_column.action = .{
                    .set_storage = try self.parseNameLoose(),
                };
            } else {
                _ = try self.expect(.lparen, "'('");
                alter_column.action = .{ .set_options = try self.parseCommaList(
                    ast.StorageParam,
                    2,
                    @TypeOf(self.*).parseStorageParam,
                ) };
                _ = try self.expect(.rparen, "')'");
            }
        } else if (self.eatWord("reset")) {
            _ = try self.expect(.lparen, "'('");
            alter_column.action = .{ .reset_options = try self.parseCommaList(
                QualifiedName,
                2,
                @TypeOf(self.*).parsePgQualifiedName,
            ) };
            _ = try self.expect(.rparen, "')'");
        } else {
            return self.fail(.unexpected_token, "SET or RESET");
        }
        stmt.action = .{ .alter_column = alter_column };
    } else if (self.eatKw(.set)) {
        if (self.eatWord("without")) {
            if (!self.eatWord("cluster"))
                return self.fail(.unexpected_token, "CLUSTER");
            stmt.action = .set_without_cluster;
        } else if (self.eatWord("tablespace")) {
            stmt.action = .{ .set_tablespace = try self.parseColId() };
        } else if (self.atWord("access")) {
            _ = self.advance();
            if (!self.eatWord("method")) {
                return self.fail(.unexpected_token, "METHOD");
            }
            stmt.action = .{ .set_access_method = try self.parseColId() };
        } else {
            _ = try self.expect(.lparen, "'('");
            stmt.action = .{ .set_storage_params = try self.parseCommaList(
                ast.StorageParam,
                2,
                @TypeOf(self.*).parseStorageParam,
            ) };
            _ = try self.expect(.rparen, "')'");
        }
    } else if (self.eatWord("reset")) {
        _ = try self.expect(.lparen, "'('");
        stmt.action = .{ .reset_storage_params = try self.parseCommaList(
            QualifiedName,
            2,
            @TypeOf(self.*).parsePgQualifiedName,
        ) };
        _ = try self.expect(.rparen, "')'");
    } else if (self.eatWord("depends")) {
        _ = try self.expectKw(.on, "ON");
        if (!self.eatWord("extension")) {
            return self.fail(.unexpected_token, "EXTENSION");
        }
        stmt.action = .{ .depends_on_extension = try self.parseColId() };
    } else if (self.atWord("no") and self.peekWordIs(1, "depends")) {
        _ = self.advance();
        _ = self.advance();
        _ = try self.expectKw(.on, "ON");
        if (!self.eatWord("extension")) {
            return self.fail(.unexpected_token, "EXTENSION");
        }
        stmt.action = .{ .no_depends_on_extension = try self.parseColId() };
    } else {
        return self.fail(.unexpected_token, "materialized view action");
    }
    const boxed = try self.create(ast.AlterMaterializedView, stmt);
    return .{ .span = start.span, .kind = .{ .alter_materialized_view = boxed } };
}

/// Parse REFRESH MATERIALIZED VIEW
/// (PostgreSQL). The REFRESH keyword is current
/// on entry.
pub fn parseRefreshMaterializedView(self: anytype) Error!Statement {
    const start = try self.expectKw(.refresh, "REFRESH");
    if (!self.eatWord("materialized")) {
        return self.fail(.unexpected_token, "MATERIALIZED");
    }
    _ = try self.expectKw(.view, "VIEW");
    var stmt: ast.RefreshMaterializedView = .{
        .span = start.span,
        .name = undefined,
    };
    stmt.concurrently = self.eatWord("concurrently");
    stmt.name = try self.parsePgQualifiedName();
    // PostgreSQL rejects the combination (42601):
    // a concurrent refresh needs the populated
    // contents WITH NO DATA discards.
    if (stmt.concurrently and self.atKw(.with) and
        self.peekWordIs(1, "no") and self.peekWordIs(2, "data"))
    {
        return self.fail(.unexpected_token, "WITH DATA");
    }
    stmt.with_data = try self.parseWithDataOpt();
    const boxed = try self.create(ast.RefreshMaterializedView, stmt);
    return .{ .span = start.span, .kind = .{ .refresh_materialized_view = boxed } };
}

/// Parse CREATE CAST (PostgreSQL). The CAST word
/// is current on entry.
pub fn parseCreateCast(self: anytype) Error!Statement {
    const start = self.advance();
    _ = try self.expect(.lparen, "'('");
    var stmt: ast.CreateCast = .{
        .span = start.span,
        .source = try self.parsePgTypeName(),
        .target = undefined,
        .method = undefined,
    };
    _ = try self.expectKw(.as, "AS");
    stmt.target = try self.parsePgTypeName();
    _ = try self.expect(.rparen, "')'");
    if (self.eatKw(.with)) {
        if (self.eatWord("inout")) {
            stmt.method = .inout;
        } else {
            _ = try self.expectKw(.function, "FUNCTION");
            var sig: ast.Grant.FunctionSignature = .{
                .name = try self.parsePgQualifiedName(),
            };
            if (self.eat(.lparen)) {
                var args: SmallVector(ast.TypeName, 2) = .{};
                if (!self.at(.rparen)) {
                    args = try self.parseCommaList(
                        ast.TypeName,
                        2,
                        @TypeOf(self.*).parsePgTypeName,
                    );
                }
                _ = try self.expect(.rparen, "')'");
                sig.args = args;
            }
            stmt.method = .{ .function = sig };
        }
    } else if (self.eatWord("without")) {
        _ = try self.expectKw(.function, "FUNCTION");
        stmt.method = .without_function;
    } else {
        return self.fail(.unexpected_token, "WITH or WITHOUT");
    }
    if (self.eatKw(.as)) {
        if (self.eatWord("assignment")) {
            stmt.context = .assignment;
        } else if (self.eatWord("implicit")) {
            stmt.context = .implicit;
        } else if (self.eatWord("explicit")) {
            stmt.context = .explicit;
        } else {
            return self.fail(.unexpected_token, "ASSIGNMENT, IMPLICIT, or EXPLICIT");
        }
    }
    const boxed = try self.create(ast.CreateCast, stmt);
    return .{ .span = start.span, .kind = .{ .create_cast = boxed } };
}

/// Parse CREATE OPERATOR (PostgreSQL). The
/// OPERATOR word is current on entry; OPERATOR
/// CLASS and FAMILY are dispatched elsewhere.
pub fn parseCreateOperator(self: anytype) Error!Statement {
    const start = self.advance();
    var stmt: ast.CreateOperator = .{
        .span = start.span,
        .name = try self.parseOperatorName(),
    };
    _ = try self.expect(.lparen, "'('");
    while (!self.at(.rparen)) {
        if (self.eatWord("function")) {
            _ = try self.expect(.eq, "'='");
            stmt.function = try self.parsePgQualifiedName();
        } else if (self.eatWord("procedure")) {
            _ = try self.expect(.eq, "'='");
            stmt.function = try self.parsePgQualifiedName();
            stmt.procedure_word = true;
        } else if (self.eatWord("leftarg")) {
            _ = try self.expect(.eq, "'='");
            stmt.leftarg = try self.parsePgTypeName();
        } else if (self.eatWord("rightarg")) {
            _ = try self.expect(.eq, "'='");
            stmt.rightarg = try self.parsePgTypeName();
        } else if (self.eatWord("commutator")) {
            _ = try self.expect(.eq, "'='");
            stmt.commutator = try self.parseOperatorName();
        } else if (self.eatWord("negator")) {
            _ = try self.expect(.eq, "'='");
            stmt.negator = try self.parseOperatorName();
        } else if (self.eatWord("restrict")) {
            _ = try self.expect(.eq, "'='");
            stmt.restrict = try self.parsePgQualifiedName();
        } else if (self.eatWord("join")) {
            _ = try self.expect(.eq, "'='");
            stmt.join = try self.parsePgQualifiedName();
        } else if (self.eatWord("hashes")) {
            stmt.hashes = true;
        } else if (self.eatWord("merges")) {
            stmt.merges = true;
        } else {
            return self.fail(.unexpected_token, "operator option");
        }
        if (!self.eat(.comma)) break;
    }
    _ = try self.expect(.rparen, "')'");
    const boxed = try self.create(ast.CreateOperator, stmt);
    return .{ .span = start.span, .kind = .{ .create_operator = boxed } };
}

/// Parse ALTER OPERATOR (PostgreSQL). The ALTER
/// keyword is current on entry; OPERATOR
/// follows.
pub fn parseAlterOperator(self: anytype) Error!Statement {
    if (self.peekWordIs(2, "class") or self.peekWordIs(2, "family")) {
        return try @call(.never_inline, @TypeOf(self.*).parseAlterOperatorClass, .{self});
    }
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // OPERATOR
    var stmt: ast.AlterOperator = .{
        .span = start.span,
        .signature = try self.parseOperatorSignature(),
        .action = undefined,
    };
    if (self.eatWord("owner")) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .owner_to = try self.parseRoleName() };
    } else if (self.atKw(.set) and self.peekWordIs(1, "schema")) {
        _ = self.advance();
        _ = self.advance();
        stmt.action = .{ .set_schema = try self.parseColId() };
    } else {
        return self.fail(.unexpected_token, "OWNER TO or SET SCHEMA");
    }
    const boxed = try self.create(ast.AlterOperator, stmt);
    return .{ .span = start.span, .kind = .{ .alter_operator = boxed } };
}

/// Parse CREATE AGGREGATE (PostgreSQL). The
/// AGGREGATE word is current on entry.
pub fn parseCreateAggregate(self: anytype, or_replace: bool) Error!Statement {
    const start = self.advance();
    var stmt: ast.CreateAggregate = .{
        .span = start.span,
        .or_replace = or_replace,
        .name = try self.parseFuncName(),
    };
    _ = try self.expect(.lparen, "'('");
    if (self.eat(.star)) {
        stmt.star = true;
        _ = try self.expect(.rparen, "')'");
    } else {
        if (!self.atKw(.order) and !self.at(.rparen)) {
            stmt.args.direct = try self.parseCommaList(
                ast.FunctionArg,
                2,
                @TypeOf(self.*).parseSignatureArg,
            );
        }
        if (self.eatKw(.order)) {
            _ = try self.expectKw(.by, "BY");
            stmt.args.order_by_present = true;
            stmt.args.ordered = try self.parseCommaList(
                ast.FunctionArg,
                2,
                @TypeOf(self.*).parseSignatureArg,
            );
        }
        _ = try self.expect(.rparen, "')'");
    }
    _ = try self.expect(.lparen, "'('");
    stmt.options = try parseAggregateOptions(self);
    _ = try self.expect(.rparen, "')'");
    const boxed = try self.create(ast.CreateAggregate, stmt);
    return .{ .span = start.span, .kind = .{ .create_aggregate = boxed } };
}

pub fn parseBoolValue(self: anytype) Error!bool {
    if (self.eatWord("true") or self.eatWord("yes") or self.eatWord("on")) return true;
    if (self.eatWord("false") or self.eatWord("no") or self.eatWord("off")) return false;
    const tok = self.cur();
    if (tok.kind == .number) {
        _ = self.advance();
        return !std.mem.eql(u8, tok.text, "0");
    }
    return self.fail(.unexpected_token, "boolean value");
}

fn parseAggregateOptions(self: anytype) Error!ast.CreateAggregate.Options {
    var options: ast.CreateAggregate.Options = .{};
    var unknown: SmallVector(ast.CreateAggregate.Options.Unknown, 2) = .{};
    while (!self.at(.rparen)) {
        if (self.eatWord("sfunc")) {
            _ = try self.expect(.eq, "'='");
            options.sfunc = try self.parsePgQualifiedName();
        } else if (self.eatWord("stype")) {
            _ = try self.expect(.eq, "'='");
            options.stype = try self.parsePgTypeName();
        } else if (self.eatWord("sspace")) {
            _ = try self.expect(.eq, "'='");
            options.sspace = try self.parseSignedInt();
        } else if (self.eatWord("finalfunc_extra")) {
            if (self.eat(.eq)) {
                options.finalfunc_extra = try self.parseBoolValue();
            } else {
                options.finalfunc_extra = true;
            }
        } else if (self.eatWord("finalfunc_modify")) {
            _ = try self.expect(.eq, "'='");
            options.finalfunc_modify = try self.parseColId();
        } else if (self.eatWord("finalfunc")) {
            _ = try self.expect(.eq, "'='");
            options.finalfunc = try self.parsePgQualifiedName();
        } else if (self.eatWord("combinefunc")) {
            _ = try self.expect(.eq, "'='");
            options.combinefunc = try self.parsePgQualifiedName();
        } else if (self.eatWord("serialfunc")) {
            _ = try self.expect(.eq, "'='");
            options.serialfunc = try self.parsePgQualifiedName();
        } else if (self.eatWord("deserialfunc")) {
            _ = try self.expect(.eq, "'='");
            options.deserialfunc = try self.parsePgQualifiedName();
        } else if (self.eatWord("initcond")) {
            _ = try self.expect(.eq, "'='");
            if (!self.atStringLiteral()) {
                return self.fail(.expected_expression, "string literal");
            }
            options.initcond = try self.decodeAnyString(self.advance());
        } else if (self.eatWord("msfunc")) {
            _ = try self.expect(.eq, "'='");
            options.msfunc = try self.parsePgQualifiedName();
        } else if (self.eatWord("minvfunc")) {
            _ = try self.expect(.eq, "'='");
            options.minvfunc = try self.parsePgQualifiedName();
        } else if (self.eatWord("mstype")) {
            _ = try self.expect(.eq, "'='");
            options.mstype = try self.parsePgTypeName();
        } else if (self.eatWord("msspace")) {
            _ = try self.expect(.eq, "'='");
            options.msspace = try self.parseSignedInt();
        } else if (self.eatWord("mfinalfunc_extra")) {
            if (self.eat(.eq)) {
                options.mfinalfunc_extra = try self.parseBoolValue();
            } else {
                options.mfinalfunc_extra = true;
            }
        } else if (self.eatWord("mfinalfunc_modify")) {
            _ = try self.expect(.eq, "'='");
            options.mfinalfunc_modify = try self.parseColId();
        } else if (self.eatWord("mfinalfunc")) {
            _ = try self.expect(.eq, "'='");
            options.mfinalfunc = try self.parsePgQualifiedName();
        } else if (self.eatWord("minitcond")) {
            _ = try self.expect(.eq, "'='");
            if (!self.atStringLiteral()) {
                return self.fail(.expected_expression, "string literal");
            }
            options.minitcond = try self.decodeAnyString(self.advance());
        } else if (self.eatWord("sortop")) {
            _ = try self.expect(.eq, "'='");
            options.sortop = try self.parseOperatorName();
        } else if (self.eatWord("parallel")) {
            _ = try self.expect(.eq, "'='");
            options.parallel = try self.parseColId();
        } else if (self.eatWord("hypothetical")) {
            if (self.eat(.eq)) {
                options.hypothetical = try self.parseBoolValue();
            } else {
                options.hypothetical = true;
            }
        } else {
            // An unrecognized option is accepted
            // with a warning in PostgreSQL; the
            // name and its value are carried for
            // printing.
            const name = try self.parseColId();
            var value: ?[]const u8 = null;
            if (self.eat(.eq)) {
                const tok = self.advance();
                value = try self.dupe(tok.text);
            }
            try unknown.append(self.arena, .{ .name = name, .value = value });
        }
        if (!self.eat(.comma)) break;
    }
    options.unknown = try self.finishList(ast.CreateAggregate.Options.Unknown, 2, &unknown);
    return options;
}

/// Parse ALTER AGGREGATE (PostgreSQL). The ALTER
/// keyword is current on entry; AGGREGATE
/// follows.
pub fn parseAlterAggregate(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // AGGREGATE
    var stmt: ast.AlterAggregate = .{
        .span = start.span,
        .signature = try self.parseAggregateSignature(),
        .action = undefined,
    };
    if (self.eatKw(.rename)) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .rename_to = try self.parseColId() };
    } else if (self.eatWord("owner")) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .owner_to = try self.parseRoleName() };
    } else if (self.atKw(.set) and self.peekWordIs(1, "schema")) {
        _ = self.advance();
        _ = self.advance();
        stmt.action = .{ .set_schema = try self.parseColId() };
    } else {
        return self.fail(.unexpected_token, "RENAME TO, OWNER TO, or SET SCHEMA");
    }
    const boxed = try self.create(ast.AlterAggregate, stmt);
    return .{ .span = start.span, .kind = .{ .alter_aggregate = boxed } };
}
