//! PostgreSQL replication object parsing:
//! CREATE, ALTER, and DROP forms of publications
//! and subscriptions. Every form here is gated on
//! the PostgreSQL fragment flag at the dispatch
//! site; SQLite mode never reaches this module's
//! entry points.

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
const Name = ast.Name;
const QualifiedName = ast.QualifiedName;

comptime {
    _ = std;
    _ = errors;
    _ = interner_mod;
    _ = Keyword;
    _ = Diagnostic;
    _ = Expr;
    _ = Query;
}

/// Parse one publication table entry: [ONLY]
/// name [*] [(columns)] [WHERE (expression)].
/// The TABLE keyword is already consumed, or the
/// entry continues a TABLE list. With
/// `drop_form`, the column list and WHERE clause
/// are not admitted, as in ALTER PUBLICATION
/// DROP.
fn parsePublicationTable(
    self: anytype,
    drop_form: bool,
) Error!ast.PublicationEntry.TableEntry {
    var entry: ast.PublicationEntry.TableEntry = .{
        .name = undefined,
    };
    if (self.eatKw(.only)) {
        entry.only = true;
        if (self.eat(.lparen)) {
            entry.only_paren = true;
            entry.name = try self.parsePgQualifiedName();
            _ = try self.expect(.rparen, "')'");
        } else {
            entry.name = try self.parsePgQualifiedName();
        }
    } else {
        entry.name = try self.parsePgQualifiedName();
    }
    if (!entry.only) entry.star = self.eat(.star);
    if (drop_form) return entry;
    if (self.eat(.lparen)) {
        entry.columns = try self.parseCommaList(
            Name,
            2,
            @TypeOf(self.*).parseColId,
        );
        _ = try self.expect(.rparen, "')'");
    }
    if (self.eatKw(.where)) {
        _ = try self.expect(.lparen, "'('");
        entry.where = try self.parseExpr();
        _ = try self.expect(.rparen, "')'");
    }
    return entry;
}

/// Parse one TABLES IN SCHEMA entry body: a
/// schema name or CURRENT_SCHEMA (null). The
/// TABLES IN SCHEMA keywords are consumed, or
/// the entry continues a schema list.
fn parsePublicationSchema(self: anytype) Error!?Name {
    if (self.eatWord("current_schema")) return null;
    return try self.parseColId();
}

/// Parse a publication object list. With
/// `allow_all`, the ALL TABLES and ALL
/// SEQUENCES forms are admitted and exclude the
/// TABLE and TABLES IN SCHEMA forms, as
/// PostgreSQL's grammar separates the two lists.
/// With `drop_form`, table entries carry no
/// column list or WHERE clause.
fn parsePublicationEntries(
    self: anytype,
    allow_all: bool,
    drop_form: bool,
) Error!SmallVector(ast.PublicationEntry, 2) {
    var entries: SmallVector(ast.PublicationEntry, 2) = .{};
    var group: enum { none, table, schema, all } = .none;
    while (true) {
        if (self.atKw(.all)) {
            if (!allow_all or group == .table or group == .schema) {
                return self.fail(.unexpected_token, "TABLE or TABLES IN SCHEMA");
            }
            _ = self.advance();
            group = .all;
            if (self.eatKw(.table) or self.eatWord("tables")) {
                var all_tables: ast.PublicationEntry.AllTables = .{};
                if (self.eatWord("except")) {
                    all_tables.except_present = true;
                    _ = try self.expect(.lparen, "'('");
                    _ = try self.expectKw(.table, "TABLE");
                    while (true) {
                        try all_tables.except.append(
                            self.arena,
                            try parsePublicationTable(self, true),
                        );
                        if (!self.eat(.comma)) break;
                        _ = self.eatKw(.table);
                    }
                    _ = try self.expect(.rparen, "')'");
                }
                try entries.append(self.arena, .{ .all_tables = all_tables });
            } else if (self.eatWord("sequences")) {
                try entries.append(self.arena, .all_sequences);
            } else {
                return self.fail(.unexpected_token, "TABLES or SEQUENCES");
            }
        } else if (self.atKw(.table)) {
            if (group == .all) {
                return self.fail(.unexpected_token, "ALL TABLES or ALL SEQUENCES");
            }
            _ = self.advance();
            group = .table;
            try entries.append(self.arena, .{
                .table = try parsePublicationTable(self, drop_form),
            });
        } else if (self.atWord("tables")) {
            if (group == .all) {
                return self.fail(.unexpected_token, "ALL TABLES or ALL SEQUENCES");
            }
            _ = self.advance();
            _ = try self.expectKw(.in_, "IN");
            if (!self.eatWord("schema")) {
                return self.fail(.unexpected_token, "SCHEMA");
            }
            group = .schema;
            try entries.append(self.arena, .{
                .schema = try parsePublicationSchema(self),
            });
        } else if (group == .table) {
            try entries.append(self.arena, .{
                .table = try parsePublicationTable(self, drop_form),
            });
        } else if (group == .schema) {
            try entries.append(self.arena, .{
                .schema = try parsePublicationSchema(self),
            });
        } else {
            return self.fail(
                .unexpected_token,
                "TABLE, TABLES IN SCHEMA, ALL TABLES, or ALL SEQUENCES",
            );
        }
        if (!self.eat(.comma)) break;
    }
    return entries;
}

/// Parse the optional WITH (...) option list of
/// a publication or subscription statement.
fn parseWithOptions(
    self: anytype,
    options: *SmallVector(ast.Utility.Option, 2),
    present: *bool,
) Error!void {
    if (self.eatKw(.with)) {
        present.* = true;
        options.* = try self.parseOptionList();
    }
}

/// Parse CREATE PUBLICATION. The CREATE keyword
/// is consumed; PUBLICATION is current.
pub fn parseCreatePublication(self: anytype) Error!Statement {
    const start = self.advance();
    var stmt: ast.CreatePublication = .{
        .span = start.span,
        .name = try self.parseColId(),
    };
    if (self.eatWord("for")) {
        stmt.entries = try parsePublicationEntries(self, true, false);
    }
    try parseWithOptions(self, &stmt.options, &stmt.options_present);
    return .{
        .span = start.span,
        .kind = .{
            .create_publication = try self.create(ast.CreatePublication, stmt),
        },
    };
}

/// Parse ALTER PUBLICATION. The ALTER keyword
/// is current on entry; PUBLICATION follows.
pub fn parseAlterPublication(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // PUBLICATION
    var stmt: ast.AlterPublication = .{
        .span = start.span,
        .name = try self.parseColId(),
        .action = undefined,
    };
    if (self.eatKw(.add)) {
        stmt.action = .{
            .add = try parsePublicationEntries(self, false, false),
        };
    } else if (self.eatKw(.drop)) {
        stmt.action = .{
            .drop = try parsePublicationEntries(self, false, true),
        };
    } else if (self.eatKw(.set)) {
        if (self.at(.lparen)) {
            stmt.action = .{ .set_options = try self.parseOptionList() };
        } else {
            stmt.action = .{
                .set_entries = try parsePublicationEntries(self, true, false),
            };
        }
    } else if (self.eatKw(.rename)) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .rename_to = try self.parseColId() };
    } else if (self.eatWord("owner")) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .owner_to = try self.parseRoleName() };
    } else {
        return self.fail(
            .unexpected_token,
            "ADD, DROP, SET, RENAME TO, or OWNER TO",
        );
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_publication = try self.create(ast.AlterPublication, stmt),
        },
    };
}

/// Parse a string literal value.
fn parseStringValue(self: anytype) Error![]const u8 {
    if (!self.atStringLiteral()) {
        return self.fail(.expected_expression, "string literal");
    }
    return self.decodeAnyString(self.advance());
}

/// Parse CREATE SUBSCRIPTION. The CREATE keyword
/// is consumed; SUBSCRIPTION is current.
pub fn parseCreateSubscription(self: anytype) Error!Statement {
    const start = self.advance();
    var stmt: ast.CreateSubscription = .{
        .span = start.span,
        .name = try self.parseColId(),
        .source = undefined,
        .publications = undefined,
    };
    if (self.eatWord("connection")) {
        stmt.source = .{ .connection = try parseStringValue(self) };
    } else if (self.eatWord("server")) {
        stmt.source = .{ .server = try self.parseColId() };
    } else {
        return self.fail(.unexpected_token, "CONNECTION or SERVER");
    }
    if (!self.eatWord("publication")) {
        return self.fail(.unexpected_token, "PUBLICATION");
    }
    stmt.publications = try self.parseCommaList(
        Name,
        2,
        @TypeOf(self.*).parseColId,
    );
    try parseWithOptions(self, &stmt.options, &stmt.options_present);
    return .{
        .span = start.span,
        .kind = .{
            .create_subscription = try self.create(ast.CreateSubscription, stmt),
        },
    };
}

/// Parse the PUBLICATION name list and optional
/// WITH (...) list of an ALTER SUBSCRIPTION
/// publication change. The SET, ADD, or DROP
/// keyword is consumed.
fn parseSubscriptionPublicationChange(
    self: anytype,
) Error!ast.AlterSubscription.PublicationChange {
    if (!self.eatWord("publication")) {
        return self.fail(.unexpected_token, "PUBLICATION");
    }
    var change: ast.AlterSubscription.PublicationChange = .{
        .publications = try self.parseCommaList(
            Name,
            2,
            @TypeOf(self.*).parseColId,
        ),
    };
    try parseWithOptions(self, &change.options, &change.options_present);
    return change;
}

/// Parse ALTER SUBSCRIPTION. The ALTER keyword
/// is current on entry; SUBSCRIPTION follows.
pub fn parseAlterSubscription(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // SUBSCRIPTION
    var stmt: ast.AlterSubscription = .{
        .span = start.span,
        .name = try self.parseColId(),
        .action = undefined,
    };
    if (self.eatWord("connection")) {
        stmt.action = .{ .connection = try parseStringValue(self) };
    } else if (self.eatWord("server")) {
        stmt.action = .{ .server = try self.parseColId() };
    } else if (self.eatKw(.set)) {
        if (self.at(.lparen)) {
            stmt.action = .{ .set_options = try self.parseOptionList() };
        } else {
            stmt.action = .{
                .set_publication = try parseSubscriptionPublicationChange(self),
            };
        }
    } else if (self.eatKw(.add)) {
        stmt.action = .{
            .add_publication = try parseSubscriptionPublicationChange(self),
        };
    } else if (self.eatKw(.drop)) {
        stmt.action = .{
            .drop_publication = try parseSubscriptionPublicationChange(self),
        };
    } else if (self.eatWord("refresh")) {
        if (self.eatWord("publication")) {
            var refresh: ast.AlterSubscription.Refresh = .{};
            try parseWithOptions(
                self,
                &refresh.options,
                &refresh.options_present,
            );
            stmt.action = .{ .refresh_publication = refresh };
        } else if (self.eatWord("sequences")) {
            stmt.action = .refresh_sequences;
        } else {
            return self.fail(.unexpected_token, "PUBLICATION or SEQUENCES");
        }
    } else if (self.eatWord("enable")) {
        stmt.action = .enable;
    } else if (self.eatWord("disable")) {
        stmt.action = .disable;
    } else if (self.eatWord("skip")) {
        stmt.action = .{ .skip = try self.parseOptionListEq() };
    } else if (self.eatKw(.rename)) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .rename_to = try self.parseColId() };
    } else if (self.eatWord("owner")) {
        _ = try self.expectKw(.to, "TO");
        stmt.action = .{ .owner_to = try self.parseRoleName() };
    } else {
        return self.fail(.unexpected_token, "subscription action");
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_subscription = try self.create(ast.AlterSubscription, stmt),
        },
    };
}
