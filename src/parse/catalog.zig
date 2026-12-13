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
        .string, .e_string, .dollar_string => .{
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
    } else if (self.eatKw(.with)) {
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
