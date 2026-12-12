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

/// True when the current word starts a multiword
/// type form and so cannot be an argument name:
/// DOUBLE PRECISION, TIMESTAMP WITH TIME ZONE,
/// INTERVAL YEAR TO MONTH, BIT VARYING, and the
/// rest. PostgreSQL rejects `time int` as an
/// argument for the same reason.
fn atTypeStarterWord(self: anytype) bool {
    const words = [_][]const u8{
        "double", "time", "timestamp", "interval",
        "bit",    "character", "national",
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
    // Decide name versus type-only. A quoted first
    // word is a type name in PostgreSQL (a quoted
    // argument name does not parse), as is a
    // multiword-type starter, and a first word
    // followed by a dot, type parameters, array
    // brackets, ARRAY, or the end of the argument.
    const type_only = blk: {
        const t = self.cur();
        if (t.kind != .word) break :blk true;
        if (atTypeStarterWord(self)) break :blk true;
        const next = self.peek(1);
        switch (next.kind) {
            .dot, .lparen, .lbracket, .comma, .rparen, .eq => break :blk true,
            else => {},
        }
        if (self.peekKw(1) == .default) break :blk true;
        if (self.peekWordIs(1, "array")) break :blk true;
        break :blk false;
    };
    if (!type_only) {
        arg.name = try self.parseName();
        // The name VARIADIC type form.
        if (self.eatWord("variadic")) {
            if (mode_written) {
                return self.fail(.unexpected_token, "argument type");
            }
            arg.mode = .variadic;
        }
    }
    arg.type_name = try self.parsePgTypeName();
    if (allow_default and (self.eatKw(.default) or self.eat(.eq))) {
        arg.default = try self.parseExpr();
    }
    arg.span = start.join(self.tokens[self.pos - 1].span);
    return arg;
}

/// Parse the RETURNS clause body after RETURNS.
fn parseFunctionReturns(self: anytype) Error!ast.FunctionReturns {
    if (self.eatWord("setof")) {
        return .{ .setof = try self.parsePgTypeName() };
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
    return .{ .type = try self.parsePgTypeName() };
}

/// Parse one RETURNS TABLE column: a name and a
/// type. The name is required.
pub fn parseReturnsTableColumn(self: anytype) Error!ast.FunctionReturns.TableColumn {
    const name = try self.parseName();
    return .{
        .span = name.span,
        .name = name,
        .type_name = try self.parsePgTypeName(),
    };
}

/// Decode a string token of any quoting form to
/// its value.
pub fn decodeAnyString(self: anytype, tok: Token) Error![]const u8 {
    return switch (tok.kind) {
        .string => try self.decodeString(tok),
        .e_string => try self.decodeEString(tok),
        .dollar_string => try self.decodeDollarString(tok),
        else => unreachable,
    };
}

/// True when the current token is a string literal
/// of any quoting form.
pub fn atStringLiteral(self: anytype) bool {
    return switch (self.cur().kind) {
        .string, .e_string, .dollar_string => true,
        else => false,
    };
}

/// Parse a signed numeric literal as written, for
/// COST and ROWS values.
fn parseSignedNumberText(self: anytype) Error![]const u8 {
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
    var clause: ast.FunctionOptions.SetClause = .{
        .span = start.span,
        .name = try self.parseQualifiedNameLoose(),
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
fn parseSetValue(self: anytype) Error!ast.FunctionOptions.SetClause.SetValue {
    const t = self.cur();
    switch (t.kind) {
        .string, .e_string, .dollar_string => {
            _ = self.advance();
            return .{ .string = try decodeAnyString(self, t) };
        },
        .number, .minus, .plus => {
            return .{ .number = try parseSignedNumberText(self) };
        },
        .word, .quoted_ident => {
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
    var cf: ast.CreateFunction = .{
        .span = start.span,
        .or_replace = or_replace,
        .procedure = procedure,
        .name = try self.parseQualifiedName(),
    };
    _ = try self.expect(.lparen, "'('");
    if (!self.at(.rparen)) {
        cf.args = try self.parseCommaList(ast.FunctionArg, 4, @TypeOf(self.*).parseFunctionDefArg);
    }
    _ = try self.expect(.rparen, "')'");
    if (!procedure and self.eatWord("returns")) {
        cf.returns = try parseFunctionReturns(self);
    }
    try parseFunctionOptions(self, &cf.options);
    return .{ .span = start.span, .kind = .{ .create_function = cf } };
}

/// Parse the option clauses of CREATE FUNCTION or
/// PROCEDURE, in any order, until a token that
/// starts no option.
fn parseFunctionOptions(self: anytype, opts: *ast.FunctionOptions) Error!void {
    while (true) {
        if (self.eatWord("language")) {
            if (opts.language != null) return optionConflict(self);
            if (atStringLiteral(self)) {
                const tok = self.advance();
                const text = try decodeAnyString(self, tok);
                opts.language = try self.internName(tok.span, text);
            } else {
                opts.language = try self.parseNameLoose();
            }
            continue;
        }
        if (self.atKw(.as)) {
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
        if (self.atKw(.begin) and self.peekWordIs(1, "atomic")) {
            if (opts.body != null) return optionConflict(self);
            _ = self.advance();
            _ = self.advance();
            var stmts: SmallVector(Statement, 4) = .{};
            while (!self.atKw(.end)) {
                if (self.atEof()) return self.fail(.unexpected_eof, "END");
                try stmts.append(self.arena, try self.parseStatement());
                _ = try self.expect(.semicolon, "';'");
            }
            _ = try self.expectKw(.end, "END");
            opts.body = .{ .atomic = try self.finishList(Statement, 4, &stmts) };
            continue;
        }
        if (self.eatWord("return")) {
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
            opts.support = try self.parseQualifiedName();
            continue;
        }
        if (self.eatKw(.window)) {
            if (opts.window) return optionConflict(self);
            opts.window = true;
            continue;
        }
        if (self.eatWord("transform")) {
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
