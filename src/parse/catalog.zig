//! PostgreSQL catalog object parsing: access
//! methods, languages, and tablespaces. Every
//! form here is gated on the PostgreSQL
//! fragment flag at the dispatch site; SQLite
//! mode never reaches this module's entry
//! points.

const std = @import("std");
const ast = @import("ast");
const mem = @import("mem");
const parser_mod = @import("parser.zig");
const SmallVector = mem.SmallVector;
const Error = parser_mod.Error;
const Statement = ast.Statement;

/// Parse a string literal value.
fn parseStringValue(self: anytype) Error![]const u8 {
    if (!self.atStringLiteral()) {
        return self.fail(.expected_expression, "string literal");
    }
    return self.decodeAnyString(self.advance());
}

/// Parse CREATE ACCESS METHOD. The CREATE
/// keyword is consumed; ACCESS is current.
pub fn parseCreateAccessMethod(self: anytype) Error!Statement {
    const start = self.advance(); // ACCESS
    if (!self.eatWord("method"))
        return self.fail(.unexpected_token, "METHOD");
    var stmt: ast.CreateAccessMethod = .{
        .span = start.span,
        .name = try self.parseColId(),
        .kind = undefined,
        .handler = undefined,
    };
    if (!self.eatWord("type"))
        return self.fail(.unexpected_token, "TYPE");
    if (self.eatKw(.index)) {
        stmt.kind = .index;
    } else if (self.eatKw(.table)) {
        stmt.kind = .table;
    } else {
        return self.fail(.unexpected_token, "INDEX or TABLE");
    }
    if (!self.eatWord("handler"))
        return self.fail(.unexpected_token, "HANDLER");
    stmt.handler = try self.parsePgQualifiedName();
    return .{
        .span = start.span,
        .kind = .{
            .create_access_method = try self.create(
                ast.CreateAccessMethod,
                stmt,
            ),
        },
    };
}

/// Parse CREATE LANGUAGE. The CREATE keyword
/// and any OR REPLACE are consumed; TRUSTED,
/// PROCEDURAL, or LANGUAGE is current.
pub fn parseCreateLanguage(
    self: anytype,
    or_replace: bool,
) Error!Statement {
    var stmt: ast.CreateLanguage = .{
        .span = self.cur().span,
        .or_replace = or_replace,
        .name = undefined,
    };
    stmt.trusted = self.eatWord("trusted");
    stmt.procedural = self.eatWord("procedural");
    const start = self.advance(); // LANGUAGE
    stmt.span = start.span;
    stmt.name = try self.parseColId();
    if (self.eatWord("handler")) {
        stmt.handler = try self.parsePgQualifiedName();
    }
    if (self.eatWord("inline")) {
        stmt.inline_handler = try self.parsePgQualifiedName();
    }
    if (self.eatWord("validator")) {
        stmt.validator = try self.parsePgQualifiedName();
    }
    return .{
        .span = start.span,
        .kind = .{
            .create_language = try self.create(
                ast.CreateLanguage,
                stmt,
            ),
        },
    };
}

/// Parse ALTER LANGUAGE. The ALTER keyword is
/// current on entry; LANGUAGE follows.
pub fn parseAlterLanguage(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // LANGUAGE
    var stmt: ast.AlterLanguage = .{
        .span = start.span,
        .name = try self.parseColId(),
        .action = undefined,
    };
    if (self.eatKw(.rename)) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .rename_to = try self.parseColId() };
    } else if (self.eatWord("owner")) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .owner_to = try self.parseRoleName() };
    } else {
        return self.fail(.unexpected_token, "RENAME TO or OWNER TO");
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_language = try self.create(
                ast.AlterLanguage,
                stmt,
            ),
        },
    };
}

/// Parse one tablespace option value: a signed
/// numeric literal or a string literal, as
/// PostgreSQL's generic option grammar admits.
fn parseTablespaceOption(
    self: anytype,
) Error!ast.TablespaceOption {
    const name = try self.parseNameLoose();
    _ = try self.expect(.eq, "'='");
    var option: ast.TablespaceOption = .{
        .span = name.span,
        .name = name,
        .value = undefined,
    };
    if (self.atStringLiteral()) {
        option.value = try parseStringValue(self);
        option.string = true;
        return option;
    }
    var sign: []const u8 = "";
    if (self.eat(.minus)) {
        sign = "-";
    } else if (self.eat(.plus)) {
        sign = "+";
    }
    const tok = self.cur();
    if (tok.kind != .number) {
        return self.fail(.expected_expression, "option value");
    }
    _ = self.advance();
    option.value = if (sign.len == 0)
        try self.dupe(tok.text)
    else
        try std.fmt.allocPrint(self.arena, "{s}{s}", .{ sign, tok.text });
    return option;
}

/// Parse a parenthesized tablespace option
/// list. The opening parenthesis is current.
fn parseTablespaceOptions(
    self: anytype,
) Error!SmallVector(ast.TablespaceOption, 2) {
    _ = try self.expect(.lparen, "'('");
    var options: SmallVector(ast.TablespaceOption, 2) = .{};
    while (true) {
        try options.append(self.arena, try parseTablespaceOption(self));
        if (!self.eat(.comma)) break;
    }
    _ = try self.expect(.rparen, "')'");
    return options;
}

/// Parse CREATE TABLESPACE. The CREATE keyword
/// is consumed; TABLESPACE is current.
pub fn parseCreateTablespace(self: anytype) Error!Statement {
    const start = self.advance(); // TABLESPACE
    var stmt: ast.CreateTablespace = .{
        .span = start.span,
        .name = try self.parseColId(),
        .location = undefined,
    };
    if (self.eatWord("owner")) {
        stmt.owner = try self.parseRoleName();
    }
    if (!self.eatWord("location"))
        return self.fail(.unexpected_token, "LOCATION");
    stmt.location = try parseStringValue(self);
    if (self.eatKw(.with)) {
        stmt.options_present = true;
        stmt.options = try parseTablespaceOptions(self);
    }
    return .{
        .span = start.span,
        .kind = .{
            .create_tablespace = try self.create(
                ast.CreateTablespace,
                stmt,
            ),
        },
    };
}

/// Parse ALTER TABLESPACE. The ALTER keyword
/// is current on entry; TABLESPACE follows.
pub fn parseAlterTablespace(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // TABLESPACE
    var stmt: ast.AlterTablespace = .{
        .span = start.span,
        .name = try self.parseColId(),
        .action = undefined,
    };
    if (self.eatKw(.rename)) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .rename_to = try self.parseColId() };
    } else if (self.eatWord("owner")) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .owner_to = try self.parseRoleName() };
    } else if (self.eatKw(.set)) {
        stmt.action = .{
            .set_options = try parseTablespaceOptions(self),
        };
    } else if (self.eatWord("reset")) {
        _ = try self.expect(.lparen, "'('");
        const names = try self.parseCommaList(
            ast.Name,
            2,
            @TypeOf(self.*).parseNameLoose,
        );
        _ = try self.expect(.rparen, "')'");
        stmt.action = .{ .reset_options = names };
    } else {
        return self.fail(
            .unexpected_token,
            "RENAME TO, OWNER TO, SET, or RESET",
        );
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_tablespace = try self.create(
                ast.AlterTablespace,
                stmt,
            ),
        },
    };
}

/// Parse CREATE COLLATION. The CREATE keyword
/// is consumed; COLLATION is current.
pub fn parseCreateCollation(self: anytype) Error!Statement {
    const start = self.advance(); // COLLATION
    var stmt: ast.CreateCollation = .{
        .span = start.span,
        .name = try self.parsePgQualifiedName(),
    };
    if (self.eatKw(.from)) {
        stmt.from = try self.parseCollateName();
    } else {
        _ = try self.expect(.lparen, "'('");
        while (true) {
            const opt_name = try self.parseColId();
            _ = try self.expect(.eq, "'='");
            const value: ast.CollationOption.Value = blk: {
                if (self.atStringLiteral()) {
                    break :blk .{
                        .string = try parseStringValue(self),
                    };
                }
                if (self.eatWord("true")) {
                    break :blk .{ .boolean = true };
                }
                if (self.eatWord("false")) {
                    break :blk .{ .boolean = false };
                }
                break :blk .{
                    .name = try self.parseColId(),
                };
            };
            try stmt.options.append(self.arena, .{
                .span = opt_name.span,
                .name = opt_name,
                .value = value,
            });
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
    }
    return .{
        .span = start.span,
        .kind = .{
            .create_collation = try self.create(
                ast.CreateCollation,
                stmt,
            ),
        },
    };
}

/// Parse ALTER COLLATION. The ALTER keyword is
/// consumed; COLLATION is current.
pub fn parseAlterCollation(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // COLLATION
    var stmt: ast.AlterCollation = .{
        .span = start.span,
        .name = try self.parseCollateName(),
        .action = undefined,
    };
    if (self.eatKw(.rename)) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .rename_to = try self.parseColId(),
        };
    } else if (self.eatWord("owner")) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .owner_to = try self.parseRoleName(),
        };
    } else if (self.eatKw(.set)) {
        if (!self.eatWord("schema"))
            return self.fail(.unexpected_token, "SCHEMA");
        stmt.action = .{
            .set_schema = try self.parseColId(),
        };
    } else if (self.eatWord("refresh")) {
        if (!self.eatWord("version"))
            return self.fail(.unexpected_token, "VERSION");
        stmt.action = .refresh_version;
    } else {
        return self.fail(
            .unexpected_token,
            "RENAME TO, OWNER TO, SET SCHEMA, or REFRESH VERSION",
        );
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_collation = try self.create(
                ast.AlterCollation,
                stmt,
            ),
        },
    };
}

/// Parse CREATE CONVERSION. The CREATE keyword
/// is consumed; DEFAULT or CONVERSION is
/// current.
pub fn parseCreateConversion(self: anytype) Error!Statement {
    var stmt: ast.CreateConversion = .{
        .span = self.cur().span,
        .name = undefined,
        .source_encoding = undefined,
        .target_encoding = undefined,
        .function = undefined,
    };
    stmt.is_default = self.eatKw(.default);
    const start = self.advance(); // CONVERSION
    stmt.span = start.span;
    stmt.name = try self.parsePgQualifiedName();
    if (!self.eatKw(.for_))
        return self.fail(.unexpected_token, "FOR");
    stmt.source_encoding = try parseStringValue(self);
    if (!self.eatKw(.to))
        return self.fail(.unexpected_token, "TO");
    stmt.target_encoding = try parseStringValue(self);
    if (!self.eatKw(.from))
        return self.fail(.unexpected_token, "FROM");
    stmt.function = try self.parsePgQualifiedName();
    return .{
        .span = start.span,
        .kind = .{
            .create_conversion = try self.create(
                ast.CreateConversion,
                stmt,
            ),
        },
    };
}

/// Parse ALTER CONVERSION. The ALTER keyword
/// is consumed; CONVERSION is current.
pub fn parseAlterConversion(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // CONVERSION
    var stmt: ast.AlterConversion = .{
        .span = start.span,
        .name = try self.parsePgQualifiedName(),
        .action = undefined,
    };
    if (self.eatKw(.rename)) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .rename_to = try self.parseColId(),
        };
    } else if (self.eatWord("owner")) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .owner_to = try self.parseRoleName(),
        };
    } else if (self.eatKw(.set)) {
        if (!self.eatWord("schema"))
            return self.fail(.unexpected_token, "SCHEMA");
        stmt.action = .{
            .set_schema = try self.parseColId(),
        };
    } else {
        return self.fail(
            .unexpected_token,
            "RENAME TO, OWNER TO, or SET SCHEMA",
        );
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_conversion = try self.create(
                ast.AlterConversion,
                stmt,
            ),
        },
    };
}

/// Parse one CREATE DATABASE option:
/// `name [=] value`, where CONNECTION LIMIT is
/// the two-word name.
fn parseDatabaseOption(
    self: anytype,
) Error!ast.DatabaseOption {
    var option: ast.DatabaseOption = .{
        .span = self.cur().span,
        .name = try self.parseColId(),
        .value = undefined,
    };
    // CONNECTION LIMIT is one option name.
    const text = self.interner.str(option.name.id);
    if (std.ascii.eqlIgnoreCase(text, "connection") and
        self.atWord("limit"))
    {
        _ = self.advance();
        option.name = try self.internName(
            option.span,
            "connection_limit",
        );
    }
    option.equals = self.eat(.eq);
    const t = self.cur();
    option.value = switch (t.kind) {
        .string, .e_string, .u_string, .dollar_string => .{
            .string = try parseStringValue(self),
        },
        .number, .minus, .plus => .{
            .number = try self.parseSignedNumberText(),
        },
        else => blk: {
            if (self.eatWord("true")) {
                break :blk .{ .boolean = true };
            }
            if (self.eatWord("false")) {
                break :blk .{ .boolean = false };
            }
            break :blk .{
                .name = try self.parseColId(),
            };
        },
    };
    return option;
}

/// Parse CREATE DATABASE. The CREATE keyword
/// is consumed; DATABASE is current.
pub fn parseCreateDatabase(self: anytype) Error!Statement {
    const start = self.advance(); // DATABASE
    var stmt: ast.CreateDatabase = .{
        .span = start.span,
        .name = try self.parseColId(),
    };
    stmt.with_word = self.eatKw(.with);
    while (!self.at(.semicolon) and !self.at(.eof)) {
        try stmt.options.append(
            self.arena,
            try parseDatabaseOption(self),
        );
    }
    return .{
        .span = start.span,
        .kind = .{
            .create_database = try self.create(
                ast.CreateDatabase,
                stmt,
            ),
        },
    };
}

/// Parse ALTER DATABASE. The ALTER keyword is
/// current on entry.
pub fn parseAlterDatabase(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // DATABASE
    var stmt: ast.AlterDatabase = .{
        .span = start.span,
        .name = try self.parseColId(),
        .action = undefined,
    };
    if (self.eatKw(.rename)) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .rename_to = try self.parseColId(),
        };
    } else if (self.eatWord("owner")) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .owner_to = try self.parseRoleName(),
        };
    } else if (self.eatKw(.set)) {
        if (self.eatWord("tablespace")) {
            stmt.action = .{
                .set_tablespace = try self.parseColId(),
            };
        } else {
            stmt.action = .{
                .set_parameter = try self.parseSetClauseRest(start.span),
            };
        }
    } else if (self.eatWord("reset")) {
        if (self.eatKw(.all)) {
            stmt.action = .{ .reset_parameter = null };
        } else {
            stmt.action = .{
                .reset_parameter = try self.parsePgQualifiedName(),
            };
        }
    } else if (self.eatKw(.with) or
        self.peekWordIs(0, "connection") or
        self.peekWordIs(0, "allow_connections") or
        self.peekWordIs(0, "is_template"))
    {
        var options: SmallVector(ast.DatabaseOption, 2) = .{};
        while (!self.at(.semicolon) and !self.at(.eof)) {
            try options.append(
                self.arena,
                try parseDatabaseOption(self),
            );
        }
        stmt.action = .{ .with_options = options };
    } else if (self.eatWord("refresh")) {
        if (!self.eatKw(.collation))
            return self.fail(.unexpected_token, "COLLATION");
        if (!self.eatWord("version"))
            return self.fail(.unexpected_token, "VERSION");
        stmt.action = .refresh_collation_version;
    } else {
        return self.fail(
            .unexpected_token,
            "RENAME TO, OWNER TO, SET, RESET, WITH, or REFRESH COLLATION VERSION",
        );
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_database = try self.create(
                ast.AlterDatabase,
                stmt,
            ),
        },
    };
}

/// Parse ALTER SYSTEM. The ALTER keyword is
/// current on entry.
pub fn parseAlterSystem(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // SYSTEM
    var stmt: ast.AlterSystem = .{
        .span = start.span,
        .action = undefined,
    };
    if (self.eatKw(.set)) {
        stmt.action = .{
            .set_parameter = try self.parseSetClauseRest(start.span),
        };
    } else if (self.eatWord("reset")) {
        if (self.eatKw(.all)) {
            stmt.action = .{ .reset_parameter = null };
        } else {
            stmt.action = .{
                .reset_parameter = try self.parsePgQualifiedName(),
            };
        }
    } else {
        return self.fail(.unexpected_token, "SET or RESET");
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_system = try self.create(
                ast.AlterSystem,
                stmt,
            ),
        },
    };
}

/// Parse CREATE EVENT TRIGGER. The CREATE
/// keyword is consumed; EVENT is current.
pub fn parseCreateEventTrigger(self: anytype) Error!Statement {
    const start = self.advance(); // EVENT
    if (!self.eatKw(.trigger))
        return self.fail(.unexpected_token, "TRIGGER");
    var stmt: ast.CreateEventTrigger = .{
        .span = start.span,
        .name = try self.parseColId(),
        .event = undefined,
        .function = undefined,
    };
    if (!self.eatKw(.on))
        return self.fail(.unexpected_token, "ON");
    stmt.event = try self.parseColId();
    if (self.eatKw(.when)) {
        if (!self.eatWord("tag"))
            return self.fail(.unexpected_token, "TAG");
        if (!self.eatKw(.in_))
            return self.fail(.unexpected_token, "IN");
        _ = try self.expect(.lparen, "'('");
        stmt.tags_present = true;
        while (true) {
            try stmt.tags.append(
                self.arena,
                try parseStringValue(self),
            );
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
    }
    if (!self.eatWord("execute"))
        return self.fail(.unexpected_token, "EXECUTE");
    if (self.eatKw(.function)) {
        stmt.procedure_word = false;
    } else if (self.eatKw(.procedure)) {
        stmt.procedure_word = true;
    } else {
        return self.fail(.unexpected_token, "FUNCTION or PROCEDURE");
    }
    stmt.function = try self.parsePgQualifiedName();
    _ = try self.expect(.lparen, "'('");
    _ = try self.expect(.rparen, "')'");
    return .{
        .span = start.span,
        .kind = .{
            .create_event_trigger = try self.create(
                ast.CreateEventTrigger,
                stmt,
            ),
        },
    };
}

/// Parse ALTER EVENT TRIGGER. The ALTER
/// keyword is current on entry.
pub fn parseAlterEventTrigger(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // EVENT
    if (!self.eatKw(.trigger))
        return self.fail(.unexpected_token, "TRIGGER");
    var stmt: ast.AlterEventTrigger = .{
        .span = start.span,
        .name = try self.parseColId(),
        .action = undefined,
    };
    if (self.eatKw(.rename)) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .rename_to = try self.parseColId(),
        };
    } else if (self.eatWord("owner")) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .owner_to = try self.parseRoleName(),
        };
    } else if (self.eatWord("disable")) {
        stmt.action = .{ .enable = .disable };
    } else if (self.eatWord("enable")) {
        if (self.eatWord("replica")) {
            stmt.action = .{ .enable = .enable_replica };
        } else if (self.eatKw(.always)) {
            stmt.action = .{ .enable = .enable_always };
        } else {
            stmt.action = .{ .enable = .enable };
        }
    } else {
        return self.fail(
            .unexpected_token,
            "RENAME TO, OWNER TO, ENABLE, or DISABLE",
        );
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_event_trigger = try self.create(
                ast.AlterEventTrigger,
                stmt,
            ),
        },
    };
}

/// Parse CREATE STATISTICS. The CREATE keyword
/// is consumed; STATISTICS is current.
pub fn parseCreateStatistics(self: anytype) Error!Statement {
    const start = self.advance(); // STATISTICS
    var stmt: ast.CreateStatistics = .{
        .span = start.span,
        .name = undefined,
        .table = undefined,
    };
    // The name is optional when the kinds list
    // or ON follows directly.
    if (self.at(.lparen) or self.atKw(.on)) {
        stmt.name = .{
            .span = start.span,
            .parts = .{},
        };
        try stmt.name.parts.append(
            self.arena,
            try self.internName(start.span, ""),
        );
    } else {
        stmt.name = try self.parsePgQualifiedName();
    }
    if (self.eat(.lparen)) {
        stmt.kinds_present = true;
        while (true) {
            try stmt.kinds.append(
                self.arena,
                try self.parseColId(),
            );
            if (!self.eat(.comma)) break;
        }
        _ = try self.expect(.rparen, "')'");
    }
    if (!self.eatKw(.on))
        return self.fail(.unexpected_token, "ON");
    while (true) {
        if (self.eat(.lparen)) {
            const expr = try self.parseExpr();
            _ = try self.expect(.rparen, "')'");
            try stmt.items.append(self.arena, .{
                .expression = expr,
            });
        } else {
            try stmt.items.append(self.arena, .{
                .column = try self.parseColId(),
            });
        }
        if (!self.eat(.comma)) break;
    }
    if (!self.eatKw(.from))
        return self.fail(.unexpected_token, "FROM");
    stmt.table = try self.parsePgQualifiedName();
    return .{
        .span = start.span,
        .kind = .{
            .create_statistics = try self.create(
                ast.CreateStatistics,
                stmt,
            ),
        },
    };
}

/// Parse ALTER STATISTICS. The ALTER keyword
/// is current on entry.
pub fn parseAlterStatistics(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // STATISTICS
    var stmt: ast.AlterStatistics = .{
        .span = start.span,
        .name = try self.parsePgQualifiedName(),
        .action = undefined,
    };
    if (self.eatKw(.rename)) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .rename_to = try self.parseColId(),
        };
    } else if (self.eatWord("owner")) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .owner_to = try self.parseRoleName(),
        };
    } else if (self.eatKw(.set)) {
        if (self.eatWord("schema")) {
            stmt.action = .{
                .set_schema = try self.parseColId(),
            };
        } else if (self.eatWord("statistics")) {
            stmt.action = .{
                .set_statistics = try self.parseSignedNumberText(),
            };
        } else {
            return self.fail(.unexpected_token, "SCHEMA or STATISTICS");
        }
    } else {
        return self.fail(
            .unexpected_token,
            "RENAME TO, OWNER TO, SET SCHEMA, or SET STATISTICS",
        );
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_statistics = try self.create(
                ast.AlterStatistics,
                stmt,
            ),
        },
    };
}

/// Parse one ALTER EXTENSION member object
/// after ADD or DROP.
fn parseExtensionMember(
    self: anytype,
) Error!ast.AlterExtension.Member {
    const Member = ast.AlterExtension.Member;
    var member: Member = .{
        .kind = undefined,
        .name = undefined,
    };
    if (self.eatWord("access")) {
        if (!self.eatWord("method"))
            return self.fail(.unexpected_token, "METHOD");
        member.kind = .access_method;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatWord("aggregate")) {
        member.kind = .aggregate;
        member.name = try self.parsePgQualifiedName();
        member.types = try parseMemberTypes(self);
    } else if (self.eatWord("cast")) {
        member.kind = .cast;
        _ = try self.expect(.lparen, "'('");
        try member.types.append(
            self.arena,
            try self.parsePgTypeName(),
        );
        _ = try self.expectKw(.as, "AS");
        try member.types.append(
            self.arena,
            try self.parsePgTypeName(),
        );
        _ = try self.expect(.rparen, "')'");
        member.name = .{
            .span = self.cur().span,
            .parts = .{},
        };
        try member.name.parts.append(
            self.arena,
            try self.internName(self.cur().span, ""),
        );
    } else if (self.eatKw(.collation)) {
        member.kind = .collation;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatWord("conversion")) {
        member.kind = .conversion;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatWord("domain")) {
        member.kind = .domain;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatWord("event")) {
        if (!self.eatKw(.trigger))
            return self.fail(.unexpected_token, "TRIGGER");
        member.kind = .event_trigger;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatWord("foreign")) {
        if (self.eatKw(.table)) {
            member.kind = .foreign_table;
        } else {
            if (!self.eatWord("data") or !self.eatWord("wrapper"))
                return self.fail(.unexpected_token, "DATA WRAPPER or TABLE");
            member.kind = .foreign_data_wrapper;
        }
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatKw(.function)) {
        member.kind = .function;
        member.name = try self.parsePgQualifiedName();
        member.types = try parseMemberTypes(self);
    } else if (self.eatWord("materialized")) {
        _ = try self.expectKw(.view, "VIEW");
        member.kind = .materialized_view;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatWord("operator")) {
        if (self.eatWord("class")) {
            member.kind = .operator_class;
            member.name = try self.parsePgQualifiedName();
            if (!self.eatKw(.using))
                return self.fail(.unexpected_token, "USING");
            member.extra = try self.parseColId();
        } else if (self.eatWord("family")) {
            member.kind = .operator_family;
            member.name = try self.parsePgQualifiedName();
            if (!self.eatKw(.using))
                return self.fail(.unexpected_token, "USING");
            member.extra = try self.parseColId();
        } else {
            member.kind = .operator;
            const sig = try self.parseOperatorSignature();
            member.operator = sig.op.text;
            if (sig.left) |left| {
                try member.types.append(self.arena, left);
            }
            try member.types.append(self.arena, sig.right);
            member.name = .{
                .span = sig.op.span,
                .parts = .{},
            };
            try member.name.parts.append(
                self.arena,
                try self.internName(sig.op.span, ""),
            );
        }
    } else if (self.eatKw(.procedure)) {
        member.kind = .procedure;
        member.name = try self.parsePgQualifiedName();
        member.types = try parseMemberTypes(self);
    } else if (self.eatWord("publication")) {
        member.kind = .publication;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatWord("routine")) {
        member.kind = .routine;
        member.name = try self.parsePgQualifiedName();
        member.types = try parseMemberTypes(self);
    } else if (self.eatWord("schema")) {
        member.kind = .schema;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatWord("sequence")) {
        member.kind = .sequence;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatWord("server")) {
        member.kind = .server;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatWord("statistics")) {
        member.kind = .statistics;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatKw(.table)) {
        member.kind = .table;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatWord("tablespace")) {
        member.kind = .tablespace;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatWord("text")) {
        if (!self.eatWord("search"))
            return self.fail(.unexpected_token, "SEARCH");
        if (self.eatWord("configuration")) {
            member.kind = .text_search_configuration;
        } else if (self.eatWord("dictionary")) {
            member.kind = .text_search_dictionary;
        } else if (self.eatWord("parser")) {
            member.kind = .text_search_parser;
        } else if (self.eatWord("template")) {
            member.kind = .text_search_template;
        } else {
            return self.fail(.unexpected_token, "text search object kind");
        }
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatWord("transform")) {
        member.kind = .transform;
        if (!self.eatKw(.for_))
            return self.fail(.unexpected_token, "FOR");
        try member.types.append(
            self.arena,
            try self.parsePgTypeName(),
        );
        if (!self.eatWord("language"))
            return self.fail(.unexpected_token, "LANGUAGE");
        member.extra = try self.parseColId();
        member.name = .{
            .span = self.cur().span,
            .parts = .{},
        };
        try member.name.parts.append(
            self.arena,
            try self.internName(self.cur().span, ""),
        );
    } else if (self.eatKw(.type)) {
        member.kind = .type;
        member.name = try self.parsePgQualifiedName();
    } else if (self.eatKw(.view)) {
        member.kind = .view;
        member.name = try self.parsePgQualifiedName();
    } else {
        return self.fail(.unexpected_token, "extension member kind");
    }
    return member;
}

/// Parse a parenthesized type list.
fn parseMemberTypes(
    self: anytype,
) Error!SmallVector(ast.TypeName, 2) {
    var types: SmallVector(ast.TypeName, 2) = .{};
    _ = try self.expect(.lparen, "'('");
    if (!self.at(.rparen)) {
        while (true) {
            try types.append(
                self.arena,
                try self.parsePgTypeName(),
            );
            if (!self.eat(.comma)) break;
        }
    }
    _ = try self.expect(.rparen, "')'");
    return types;
}

/// Parse ALTER EXTENSION. The ALTER keyword is
/// current on entry.
pub fn parseAlterExtension(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // EXTENSION
    var stmt: ast.AlterExtension = .{
        .span = start.span,
        .name = try self.parseColId(),
        .action = undefined,
    };
    if (self.eatWord("update")) {
        if (self.eatKw(.to)) {
            stmt.action = .{
                .update = try parseStringValue(self),
            };
        } else {
            stmt.action = .{ .update = null };
        }
    } else if (self.eatKw(.set)) {
        if (!self.eatWord("schema"))
            return self.fail(.unexpected_token, "SCHEMA");
        stmt.action = .{
            .set_schema = try self.parseColId(),
        };
    } else if (self.eatWord("add")) {
        stmt.action = .{
            .add_member = try parseExtensionMember(self),
        };
    } else if (self.eatKw(.drop)) {
        stmt.action = .{
            .drop_member = try parseExtensionMember(self),
        };
    } else {
        return self.fail(
            .unexpected_token,
            "UPDATE, SET SCHEMA, ADD, or DROP",
        );
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_extension = try self.create(
                ast.AlterExtension,
                stmt,
            ),
        },
    };
}

/// Parse ALTER OPERATOR CLASS or FAMILY. The
/// ALTER keyword is current on entry and
/// OPERATOR is next.
pub fn parseAlterOperatorClass(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // OPERATOR
    var stmt: ast.AlterOperatorClass = .{
        .span = start.span,
        .name = undefined,
        .method = undefined,
        .action = undefined,
    };
    if (self.eatWord("class")) {
        stmt.family = false;
    } else if (self.eatWord("family")) {
        stmt.family = true;
    } else {
        return self.fail(.unexpected_token, "CLASS or FAMILY");
    }
    stmt.name = try self.parsePgQualifiedName();
    if (!self.eatKw(.using))
        return self.fail(.unexpected_token, "USING");
    stmt.method = try self.parseColId();
    if (self.eatKw(.rename)) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .rename_to = try self.parseColId(),
        };
    } else if (self.eatWord("owner")) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .owner_to = try self.parseRoleName(),
        };
    } else if (self.eatKw(.set)) {
        if (!self.eatWord("schema"))
            return self.fail(.unexpected_token, "SCHEMA");
        stmt.action = .{
            .set_schema = try self.parseColId(),
        };
    } else if (self.eatWord("add")) {
        stmt.action = .{
            .add_member = try parseFamilyMember(self, true),
        };
    } else if (self.eatKw(.drop)) {
        stmt.action = .{
            .drop_member = try parseFamilyMember(self, false),
        };
    } else {
        return self.fail(
            .unexpected_token,
            "RENAME TO, OWNER TO, SET SCHEMA, ADD, or DROP",
        );
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_operator_class = try self.create(
                ast.AlterOperatorClass,
                stmt,
            ),
        },
    };
}

fn parseFamilyMember(
    self: anytype,
    add: bool,
) Error!ast.AlterOperatorClass.Member {
    var member: ast.AlterOperatorClass.Member = .{
        .strategy = undefined,
    };
    if (self.eatWord("operator")) {
        member.function = false;
    } else if (self.eatKw(.function)) {
        member.function = true;
    } else {
        return self.fail(.unexpected_token, "OPERATOR or FUNCTION");
    }
    member.strategy = try self.parseSignedNumberText();
    if (add and !member.function) {
        const sig = try self.parseOperatorSignature();
        member.operator = sig.op.text;
        if (sig.left) |left| {
            try member.types.append(self.arena, left);
        }
        try member.types.append(self.arena, sig.right);
    } else if (add and member.function) {
        member.name = try self.parsePgQualifiedName();
        member.types = try parseMemberTypes(self);
    } else {
        member.types = try parseMemberTypes(self);
    }
    return member;
}

/// Parse ALTER SCHEMA. The ALTER keyword is
/// current on entry.
pub fn parseAlterSchema(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // SCHEMA
    var stmt: ast.AlterSchema = .{
        .span = start.span,
        .name = try self.parseColId(),
        .action = undefined,
    };
    if (self.eatKw(.rename)) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .rename_to = try self.parseColId(),
        };
    } else if (self.eatWord("owner")) {
        if (!self.eatKw(.to))
            return self.fail(.unexpected_token, "TO");
        stmt.action = .{
            .owner_to = try self.parseRoleName(),
        };
    } else {
        return self.fail(.unexpected_token, "RENAME TO or OWNER TO");
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_schema = try self.create(
                ast.AlterSchema,
                stmt,
            ),
        },
    };
}

/// Parse the kind word of a text search object:
/// CONFIGURATION, DICTIONARY, PARSER, or
/// TEMPLATE. The TEXT SEARCH words are
/// consumed; the kind word is current.
fn parseTextSearchKind(
    self: anytype,
) Error!ast.TextSearchKind {
    if (self.eatWord("configuration")) return .configuration;
    if (self.eatWord("dictionary")) return .dictionary;
    if (self.eatWord("parser")) return .parser;
    if (self.eatWord("template")) return .template;
    return self.fail(
        .unexpected_token,
        "CONFIGURATION, DICTIONARY, PARSER, or TEMPLATE",
    );
}

/// Parse one text search option value: a string
/// literal, a boolean word, or a qualified
/// name, as PostgreSQL's definition grammar
/// admits.
fn parseTextSearchOption(
    self: anytype,
) Error!ast.TextSearchOption {
    const name = try self.parseNameLoose();
    _ = try self.expect(.eq, "'='");
    var option: ast.TextSearchOption = .{
        .span = name.span,
        .name = name,
        .value = undefined,
    };
    if (self.atStringLiteral()) {
        option.value = .{ .string = try parseStringValue(self) };
    } else if (self.atWord("true") or self.atWord("false")) {
        option.value = .{ .boolean = try self.parseBoolValue() };
    } else {
        // Option values are names; a value may
        // be a keyword spelling (PARSER =
        // default).
        var qn: ast.QualifiedName = .{
            .span = self.cur().span,
            .parts = .{},
        };
        try qn.parts.append(self.arena, try self.parseNameLoose());
        while (self.eat(.dot)) {
            try qn.parts.append(self.arena, try self.parseNameLoose());
        }
        option.value = .{ .name = qn };
    }
    return option;
}

/// Parse a parenthesized text search option
/// list. The opening parenthesis is current.
fn parseTextSearchOptions(
    self: anytype,
) Error!SmallVector(ast.TextSearchOption, 4) {
    _ = try self.expect(.lparen, "'('");
    const options = try self.parseCommaList(
        ast.TextSearchOption,
        4,
        parseTextSearchOption,
    );
    _ = try self.expect(.rparen, "')'");
    return options;
}

/// Parse CREATE TEXT SEARCH CONFIGURATION,
/// DICTIONARY, PARSER, or TEMPLATE. The CREATE
/// keyword is consumed; TEXT is current.
pub fn parseCreateTextSearch(self: anytype) Error!Statement {
    const start = self.advance(); // TEXT
    if (!self.eatWord("search"))
        return self.fail(.unexpected_token, "SEARCH");
    var stmt: ast.CreateTextSearch = .{
        .span = start.span,
        .kind = try parseTextSearchKind(self),
        .name = try self.parsePgQualifiedName(),
    };
    stmt.options = try parseTextSearchOptions(self);
    return .{
        .span = start.span,
        .kind = .{
            .create_text_search = try self.create(
                ast.CreateTextSearch,
                stmt,
            ),
        },
    };
}

/// Parse one mapping dictionary list after
/// WITH.
fn parseMappingDictionaries(
    self: anytype,
) Error!SmallVector(ast.QualifiedName, 2) {
    return self.parseCommaList(
        ast.QualifiedName,
        2,
        @TypeOf(self.*).parsePgQualifiedName,
    );
}

/// Parse ALTER TEXT SEARCH CONFIGURATION,
/// DICTIONARY, PARSER, or TEMPLATE. The ALTER
/// keyword is current on entry; TEXT follows.
pub fn parseAlterTextSearch(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // TEXT
    if (!self.eatWord("search"))
        return self.fail(.unexpected_token, "SEARCH");
    var stmt: ast.AlterTextSearch = .{
        .span = start.span,
        .kind = try parseTextSearchKind(self),
        .name = try self.parsePgQualifiedName(),
        .action = undefined,
    };
    if (self.eatKw(.rename)) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .rename_to = try self.parseColId() };
    } else if (self.eatWord("owner")) {
        // Parsers and templates carry no owner;
        // PostgreSQL rejects the form in its
        // grammar.
        if (stmt.kind == .parser or stmt.kind == .template) {
            return self.fail(.unexpected_token, "RENAME TO or SET SCHEMA");
        }
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .owner_to = try self.parseRoleName() };
    } else if (self.atKw(.set) and self.peekWordIs(1, "schema")) {
        _ = self.advance();
        _ = self.advance();
        stmt.action = .{ .set_schema = try self.parseColId() };
    } else if (stmt.kind == .dictionary and self.at(.lparen)) {
        const options = try parseTextSearchOptions(self);
        var list: SmallVector(ast.TextSearchOption, 2) = .{};
        for (options.constItems()) |option| {
            try list.append(self.arena, option);
        }
        stmt.action = .{ .dictionary_options = list };
    } else if (stmt.kind == .configuration and
        (self.atWord("add") or self.atKw(.alter) or self.atKw(.drop)))
    {
        stmt.action = .{ .mapping = try parseTextSearchMapping(self) };
    } else {
        return self.fail(.unexpected_token, "text search action");
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_text_search = try self.create(
                ast.AlterTextSearch,
                stmt,
            ),
        },
    };
}

/// Parse one configuration mapping action. ADD,
/// ALTER, or DROP is current.
fn parseTextSearchMapping(
    self: anytype,
) Error!ast.AlterTextSearch.Mapping {
    var mapping: ast.AlterTextSearch.Mapping = .{
        .mode = undefined,
    };
    if (self.eatWord("add")) {
        mapping.mode = .add;
    } else if (self.eatKw(.alter)) {
        mapping.mode = .alter;
    } else {
        _ = try self.expectKw(.drop, "DROP");
        mapping.mode = .drop;
    }
    if (!self.eatWord("mapping"))
        return self.fail(.unexpected_token, "MAPPING");
    if (mapping.mode == .drop) {
        mapping.if_exists = try self.eatIfExists();
    }
    if (self.eatKw(.for_)) {
        mapping.tokens = try self.parseCommaList(
            ast.Name,
            2,
            @TypeOf(self.*).parseNameLoose,
        );
    } else if (mapping.mode != .alter) {
        return self.fail(.unexpected_token, "FOR");
    }
    switch (mapping.mode) {
        .add => {
            _ = try self.expectKw(.with, "WITH");
            mapping.dictionaries = try parseMappingDictionaries(self);
        },
        .alter => {
            if (self.eatWord("replace")) {
                mapping.replace_from = try self.parsePgQualifiedName();
                _ = try self.expectKw(.with, "WITH");
                mapping.dictionaries = try parseMappingDictionaries(self);
                if (mapping.dictionaries.len != 1) {
                    return self.fail(.unexpected_token, "one dictionary");
                }
            } else {
                if (mapping.tokens.len == 0) {
                    return self.fail(.unexpected_token, "FOR or REPLACE");
                }
                _ = try self.expectKw(.with, "WITH");
                mapping.dictionaries = try parseMappingDictionaries(self);
            }
        },
        .drop => {},
    }
    return mapping;
}

/// Parse CREATE [OR REPLACE] TRANSFORM. The
/// CREATE keyword and any OR REPLACE are
/// consumed; TRANSFORM is current.
pub fn parseCreateTransform(
    self: anytype,
    or_replace: bool,
) Error!Statement {
    const start = self.advance(); // TRANSFORM
    _ = try self.expectKw(.for_, "FOR");
    var stmt: ast.CreateTransform = .{
        .span = start.span,
        .or_replace = or_replace,
        .type_name = try self.parsePgTypeName(),
        .language = undefined,
    };
    if (!self.eatWord("language"))
        return self.fail(.unexpected_token, "LANGUAGE");
    stmt.language = try self.parseColId();
    _ = try self.expect(.lparen, "'('");
    while (true) {
        const from_sql = if (self.eatKw(.from))
            true
        else if (self.eatKw(.to))
            false
        else
            return self.fail(.unexpected_token, "FROM SQL or TO SQL");
        if (!self.eatWord("sql"))
            return self.fail(.unexpected_token, "SQL");
        _ = try self.expectKw(.with, "WITH");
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
        if (from_sql) {
            if (stmt.from_function != null) {
                return self.fail(.unexpected_token, "one FROM SQL clause");
            }
            stmt.from_function = sig;
        } else {
            if (stmt.to_function != null) {
                return self.fail(.unexpected_token, "one TO SQL clause");
            }
            stmt.to_function = sig;
        }
        if (!self.eat(.comma)) break;
    }
    _ = try self.expect(.rparen, "')'");
    return .{
        .span = start.span,
        .kind = .{
            .create_transform = try self.create(
                ast.CreateTransform,
                stmt,
            ),
        },
    };
}

/// Parse ALTER TRIGGER. The ALTER keyword is
/// current on entry; TRIGGER follows.
pub fn parseAlterTrigger(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = try self.expectKw(.trigger, "TRIGGER");
    var stmt: ast.AlterTrigger = .{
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
    } else if (self.eatWord("depends")) {
        _ = try self.expectKw(.on, "ON");
        if (!self.eatWord("extension"))
            return self.fail(.unexpected_token, "EXTENSION");
        stmt.action = .{ .depends_on_extension = try self.parseColId() };
    } else if (self.atWord("no") and self.peekWordIs(1, "depends")) {
        _ = self.advance();
        _ = self.advance();
        _ = try self.expectKw(.on, "ON");
        if (!self.eatWord("extension"))
            return self.fail(.unexpected_token, "EXTENSION");
        stmt.action = .{ .no_depends_on_extension = try self.parseColId() };
    } else {
        return self.fail(.unexpected_token, "RENAME TO or DEPENDS ON EXTENSION");
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_trigger = try self.create(ast.AlterTrigger, stmt),
        },
    };
}

/// Parse ALTER VIEW. The ALTER keyword is
/// current on entry; VIEW follows.
pub fn parseAlterView(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = try self.expectKw(.view, "VIEW");
    var stmt: ast.AlterView = .{
        .span = start.span,
        .name = undefined,
        .action = undefined,
    };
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
            // RENAME column TO new_column, the
            // spelling without the COLUMN word.
            const from = try self.parseColId();
            _ = try self.expectKw(.to, "TO");
            stmt.action = .{ .rename_column = .{
                .from = from,
                .to = try self.parseColId(),
            } };
        }
    } else if (self.eatWord("owner")) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .owner_to = try self.parseRoleName() };
    } else if (self.atKw(.set) and self.peekWordIs(1, "schema")) {
        _ = self.advance();
        _ = self.advance();
        stmt.action = .{ .set_schema = try self.parseColId() };
    } else if (self.eatKw(.set)) {
        _ = try self.expect(.lparen, "'('");
        stmt.action = .{ .set_storage_params = try self.parseCommaList(
            ast.StorageParam,
            2,
            @TypeOf(self.*).parseStorageParam,
        ) };
        _ = try self.expect(.rparen, "')'");
    } else if (self.eatWord("reset")) {
        _ = try self.expect(.lparen, "'('");
        stmt.action = .{ .reset_storage_params = try self.parseCommaList(
            ast.QualifiedName,
            2,
            @TypeOf(self.*).parsePgQualifiedName,
        ) };
        _ = try self.expect(.rparen, "')'");
    } else if (self.eatKw(.alter)) {
        _ = self.eatKw(.column);
        const column = try self.parseColId();
        if (self.eatKw(.set)) {
            if (!self.eatKw(.default))
                return self.fail(.unexpected_token, "DEFAULT");
            stmt.action = .{ .alter_column = .{
                .column = column,
                .set_default = try self.parseExpr(),
            } };
        } else if (self.eatKw(.drop)) {
            _ = try self.expectKw(.default, "DEFAULT");
            stmt.action = .{ .alter_column = .{
                .column = column,
                .set_default = null,
            } };
        } else {
            return self.fail(.unexpected_token, "SET DEFAULT or DROP DEFAULT");
        }
    } else {
        return self.fail(.unexpected_token, "view action");
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_view = try self.create(ast.AlterView, stmt),
        },
    };
}

/// Parse ALTER LARGE OBJECT. The ALTER keyword
/// is current on entry; LARGE follows.
pub fn parseAlterLargeObject(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // LARGE
    if (!self.eatWord("object"))
        return self.fail(.unexpected_token, "OBJECT");
    const tok = self.cur();
    if (tok.kind != .number)
        return self.fail(.unexpected_token, "large object OID");
    _ = self.advance();
    var stmt: ast.AlterLargeObject = .{
        .span = start.span,
        .oid = try self.dupe(tok.text),
        .owner = undefined,
    };
    if (!self.eatWord("owner"))
        return self.fail(.unexpected_token, "OWNER TO");
    _ = try self.expectKw(.to, "TO");
    stmt.owner = try self.parseRoleName();
    return .{
        .span = start.span,
        .kind = .{
            .alter_large_object = try self.create(
                ast.AlterLargeObject,
                stmt,
            ),
        },
    };
}

/// Parse ALTER DEFAULT PRIVILEGES. The ALTER
/// keyword is current on entry; DEFAULT
/// follows.
pub fn parseAlterDefaultPrivileges(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = try self.expectKw(.default, "DEFAULT");
    if (!self.eatWord("privileges"))
        return self.fail(.unexpected_token, "PRIVILEGES");
    var stmt: ast.AlterDefaultPrivileges = .{
        .span = start.span,
        .target = undefined,
        .grantees = .{},
    };
    if (self.eatKw(.for_)) {
        if (!self.eatWord("role") and !self.eatWord("user"))
            return self.fail(.unexpected_token, "ROLE or USER");
        stmt.for_roles = try self.parseCommaList(
            ast.Name,
            2,
            @TypeOf(self.*).parseRoleName,
        );
    }
    if (self.eatKw(.in_)) {
        if (!self.eatWord("schema"))
            return self.fail(.unexpected_token, "SCHEMA");
        stmt.schemas = try self.parseCommaList(
            ast.Name,
            2,
            @TypeOf(self.*).parseColId,
        );
    }
    if (self.eatKw(.grant)) {
        stmt.revoke = false;
    } else if (self.eatWord("revoke")) {
        stmt.revoke = true;
        if (self.eatKw(.grant)) {
            if (!self.eatWord("option"))
                return self.fail(.unexpected_token, "OPTION");
            if (!self.eatKw(.for_))
                return self.fail(.unexpected_token, "FOR");
            stmt.grant_option_for = true;
        }
    } else {
        return self.fail(.unexpected_token, "GRANT or REVOKE");
    }
    if (self.eatKw(.all)) {
        stmt.privileges_word = self.eatWord("privileges");
        var columns: SmallVector(ast.Name, 2) = .{};
        if (self.eat(.lparen)) {
            columns = try self.parseCommaList(
                ast.Name,
                2,
                @TypeOf(self.*).parseColId,
            );
            _ = try self.expect(.rparen, "')'");
        }
        stmt.all = columns;
    } else {
        while (true) {
            var privilege: ast.Grant.Privilege = .{
                .name = try self.parseNameLoose(),
            };
            if (self.eat(.lparen)) {
                privilege.columns = try self.parseCommaList(
                    ast.Name,
                    2,
                    @TypeOf(self.*).parseColId,
                );
                _ = try self.expect(.rparen, "')'");
            }
            try stmt.privileges.append(self.arena, privilege);
            if (!self.eat(.comma)) break;
        }
    }
    _ = try self.expectKw(.on, "ON");
    if (self.eatWord("tables")) {
        stmt.target = .tables;
    } else if (self.eatWord("sequences")) {
        stmt.target = .sequences;
    } else if (self.eatWord("functions")) {
        stmt.target = .functions;
    } else if (self.eatWord("routines")) {
        stmt.target = .routines;
    } else if (self.eatWord("types")) {
        stmt.target = .types;
    } else if (self.eatWord("schemas")) {
        stmt.target = .schemas;
    } else if (self.eatWord("large")) {
        if (!self.eatWord("objects"))
            return self.fail(.unexpected_token, "OBJECTS");
        stmt.target = .large_objects;
    } else {
        return self.fail(.unexpected_token, "TABLES, SEQUENCES, FUNCTIONS, ROUTINES, TYPES, SCHEMAS, or LARGE OBJECTS");
    }
    if (stmt.revoke) {
        _ = try self.expectKw(.from, "FROM");
    } else {
        _ = try self.expectKw(.to, "TO");
    }
    stmt.grantees = try self.parseCommaList(
        ast.Grant.Grantee,
        2,
        @TypeOf(self.*).parseGrantee,
    );
    if (!stmt.revoke and self.eatKw(.with)) {
        if (!self.eatKw(.grant))
            return self.fail(.unexpected_token, "GRANT OPTION");
        if (!self.eatWord("option"))
            return self.fail(.unexpected_token, "OPTION");
        stmt.with_grant_option = true;
    }
    self.parseOptBehavior(&stmt.behavior);
    return .{
        .span = start.span,
        .kind = .{
            .alter_default_privileges = try self.create(
                ast.AlterDefaultPrivileges,
                stmt,
            ),
        },
    };
}
