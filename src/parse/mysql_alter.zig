//! MySQL ALTER TABLE action parsing: column and
//! index actions, table options as actions,
//! partition actions, and the ALGORITHM and LOCK
//! trailers. Gated on the MySQL fragment flag at
//! the dispatch site in parseAlterAction.

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const mem = @import("mem");
const parser_mod = @import("parser.zig");
const SmallVector = mem.SmallVector;
const Error = parser_mod.Error;
const Name = ast.Name;
const Action = ast.AlterTable.Action;

fn expectWord(self: anytype, word: []const u8) Error!void {
    if (!self.eatWord(word)) {
        return self.fail(.unexpected_token, word);
    }
}

fn parsePosition(
    self: anytype,
) Error!?ast.AlterTable.ColumnPosition {
    if (self.eatWord("first")) return .first;
    if (self.eatWord("after")) {
        return .{ .after = try self.parseNameLoose() };
    }
    return null;
}

fn parseNameList(
    self: anytype,
) Error!SmallVector(Name, 2) {
    var list: SmallVector(Name, 2) = .{};
    while (true) {
        try list.append(self.arena, try self.parseNameLoose());
        if (!self.eat(.comma)) break;
    }
    return list;
}

/// Partition definitions as option entries:
/// PARTITION name VALUES LESS THAN (expr) or
/// VALUES IN (expr, ...) or VALUES LESS THAN
/// MAXVALUE, with per-partition options.
fn parsePartitionDefinitions(
    self: anytype,
) Error![]ast.MysqlOption {
    var list: SmallVector(ast.MysqlOption, 4) = .{};
    while (self.atKw(.partition)) {
        const start = self.advance();
        const name = try self.parseNameLoose();
        const name_text = self.interner.str(name.id);
        var buf: [128]u8 = undefined;
        var len: usize = 0;
        const prefix = "PARTITION ";
        @memcpy(buf[0..prefix.len], prefix);
        len = prefix.len;
        @memcpy(buf[len .. len + name_text.len], name_text);
        len += name_text.len;
        var value: ast.MysqlOption.Value = .none;
        var paren_value = false;
        if (self.eatWord("values")) {
            if (self.eatWord("less")) {
                _ = try self.expectKw(.than, "THAN");
                const word = " VALUES LESS THAN";
                @memcpy(buf[len .. len + word.len], word);
                len += word.len;
                if (self.eatWord("maxvalue")) {
                    const mv = " MAXVALUE";
                    @memcpy(buf[len .. len + mv.len], mv);
                    len += mv.len;
                } else {
                    _ = try self.expect(.lparen, "'('");
                    const expr = try self.parseExpr();
                    var value_expr = expr;
                    if (self.at(.comma)) {
                        var items: SmallVector(*ast.Expr, 4) = .{};
                        try items.append(self.arena, expr);
                        while (self.eat(.comma)) {
                            try items.append(
                                self.arena,
                                try self.parseExpr(),
                            );
                        }
                        value_expr = try self.makeExpr(
                            expr.span,
                            .{ .row = items },
                        );
                    }
                    _ = try self.expect(.rparen, "')'");
                    value = .{ .expr = value_expr };
                    paren_value = true;
                }
            } else if (self.eatWord("in")) {
                const word = " VALUES IN";
                @memcpy(buf[len .. len + word.len], word);
                len += word.len;
                _ = try self.expect(.lparen, "'('");
                const expr = try self.parseExpr();
                var value_expr = expr;
                if (self.at(.comma)) {
                    var items: SmallVector(*ast.Expr, 4) = .{};
                    try items.append(self.arena, expr);
                    while (self.eat(.comma)) {
                        try items.append(
                            self.arena,
                            try self.parseExpr(),
                        );
                    }
                    value_expr = try self.makeExpr(
                        expr.span,
                        .{ .row = items },
                    );
                }
                _ = try self.expect(.rparen, "')'");
                value = .{ .expr = value_expr };
                paren_value = true;
            }
        }
        try list.append(self.arena, .{
            .span = start.span,
            .name = try self.internName(
                start.span,
                buf[0..len],
            ),
            .value = value,
            .no_equals = true,
            .paren_value = paren_value,
        });
        // Per-partition options (ENGINE, COMMENT,
        // MAX_ROWS, and the rest) ride as their own
        // option entries.
        const options = try self.parseMysqlTableOptions();
        for (options) |option| {
            try list.append(self.arena, option);
        }
        if (!self.eat(.comma)) break;
    }
    return try self.finishList(ast.MysqlOption, 4, &list);
}

fn parsePartitionAction(
    self: anytype,
    kind: @FieldType(ast.AlterTable.MysqlPartitionAction, "kind"),
) Error!Action {
    var action: ast.AlterTable.MysqlPartitionAction = .{
        .kind = kind,
    };
    switch (kind) {
        .add => {
            if (self.eat(.lparen)) {
                action.definitions =
                    try parsePartitionDefinitions(self);
                _ = try self.expect(.rparen, "')'");
            } else {
                action.definitions =
                    try parsePartitionDefinitions(self);
            }
        },
        .drop, .truncate => {
            action.names = try parseNameList(self);
        },
        .coalesce => {
            action.count = try self.parseExpr();
        },
        .reorganize => {
            action.names = try parseNameList(self);
            _ = try self.expectKw(.into, "INTO");
            _ = try self.expect(.lparen, "'('");
            action.definitions =
                try parsePartitionDefinitions(self);
            _ = try self.expect(.rparen, "')'");
        },
        .analyze, .check, .optimize, .rebuild, .repair => {
            if (self.eatKw(.all)) {
                action.all = true;
            } else {
                action.names = try parseNameList(self);
            }
        },
        .exchange => {
            action.names = try parseNameList(self);
            _ = try self.expectKw(.with, "WITH");
            _ = try self.expectKw(.table, "TABLE");
            action.table = try self.parseQualifiedNameLoose();
            if (self.eatWord("with")) {
                try expectWord(self, "validation");
                action.validation = true;
            } else if (self.eatWord("without")) {
                try expectWord(self, "validation");
                action.validation = false;
            }
        },
    }
    return .{ .mysql_partition = action };
}

/// Parse one MySQL ALTER TABLE action. Returns
/// null when no MySQL action starts here, so the
/// shared action parser can report the error.
pub fn parseMysqlAlterAction(self: anytype) Error!?Action {
    if (self.eatKw(.add)) {
        if (self.at(.lparen)) {
            _ = self.advance();
            var columns: SmallVector(ast.ColumnDef, 2) = .{};
            while (true) {
                try columns.append(
                    self.arena,
                    try self.parseColumnDef(),
                );
                if (!self.eat(.comma)) break;
            }
            _ = try self.expect(.rparen, "')'");
            return .{ .mysql_add_columns = columns };
        }
        if (self.atKw(.index) or self.atKw(.key) or
            self.atKw(.unique) or self.atKw(.fulltext) or
            self.atKw(.spatial))
        {
            return .{
                .mysql_add_index = try self.parseMysqlIndexDef(),
            };
        }
        if (self.atKw(.primary)) {
            // ADD PRIMARY KEY parses as a table
            // constraint.
            return .{
                .add_constraint = try self.parseTableConstraint(),
            };
        }
        if (self.atKw(.constraint) or self.atKw(.foreign) or
            self.atKw(.check))
        {
            return .{
                .add_constraint = try self.parseTableConstraint(),
            };
        }
        if (self.eatKw(.partition)) {
            return try parsePartitionAction(self, .add);
        }
        _ = self.eatKw(.column);
        const column = try self.parseColumnDef();
        const position = try parsePosition(self);
        return .{ .add_column = .{
            .if_not_exists = false,
            .column = column,
            .position = position,
        } };
    }
    if (self.eatKw(.drop)) {
        if (self.eatKw(.index) or self.eatKw(.key)) {
            return .{
                .mysql_drop_index = try self.parseNameLoose(),
            };
        }
        if (self.eatKw(.primary)) {
            _ = try self.expectKw(.key, "KEY");
            return .mysql_drop_primary_key;
        }
        if (self.eatKw(.foreign)) {
            _ = try self.expectKw(.key, "KEY");
            return .{
                .mysql_drop_foreign_key = try self.parseNameLoose(),
            };
        }
        if (self.eatWord("check")) {
            return .{
                .mysql_drop_check = try self.parseNameLoose(),
            };
        }
        if (self.eatKw(.constraint)) {
            return .{ .drop_constraint = .{
                .if_exists = false,
                .name = try self.parseNameLoose(),
                .behavior = null,
            } };
        }
        if (self.eatKw(.partition)) {
            return try parsePartitionAction(self, .drop);
        }
        _ = self.eatKw(.column);
        return .{ .drop_column = .{
            .if_exists = false,
            .name = try self.parseNameLoose(),
            .behavior = null,
        } };
    }
    if (self.eatKw(.rename)) {
        if (self.eatKw(.column)) {
            const from = try self.parseNameLoose();
            _ = try self.expectKw(.to, "TO");
            return .{ .rename_column = .{
                .from = from,
                .to = try self.parseNameLoose(),
            } };
        }
        if (self.eatKw(.index) or self.eatKw(.key)) {
            const from = try self.parseNameLoose();
            _ = try self.expectKw(.to, "TO");
            return .{ .mysql_rename_index = .{
                .from = from,
                .to = try self.parseNameLoose(),
            } };
        }
        _ = self.eatKw(.to) or self.eatKw(.as);
        return .{
            .mysql_rename_to = try self.parseQualifiedNameLoose(),
        };
    }
    if (self.eatKw(.alter)) {
        if (self.eatKw(.index) or self.eatKw(.key)) {
            const name = try self.parseNameLoose();
            if (self.eatWord("visible")) {
                return .{ .mysql_alter_index = .{
                    .name = name,
                    .visible = true,
                } };
            }
            try expectWord(self, "invisible");
            return .{ .mysql_alter_index = .{
                .name = name,
                .visible = false,
            } };
        }
        _ = self.eatKw(.column);
        const name = try self.parseNameLoose();
        if (self.eatKw(.set)) {
            if (self.eatWord("visible")) {
                return .{ .mysql_alter_column = .{
                    .name = name,
                    .action = .set_visible,
                } };
            }
            if (self.eatWord("invisible")) {
                return .{ .mysql_alter_column = .{
                    .name = name,
                    .action = .set_invisible,
                } };
            }
            _ = try self.expectKw(.default, "DEFAULT");
            return .{ .mysql_alter_column = .{
                .name = name,
                .action = .{
                    .set_default = try self.parseExpr(),
                },
            } };
        }
        _ = try self.expectKw(.drop, "DROP");
        _ = try self.expectKw(.default, "DEFAULT");
        return .{ .mysql_alter_column = .{
            .name = name,
            .action = .drop_default,
        } };
    }
    if (self.eatWord("change")) {
        _ = self.eatKw(.column);
        const from = try self.parseNameLoose();
        const column = try self.parseColumnDef();
        const position = try parsePosition(self);
        return .{ .mysql_change_column = .{
            .from = from,
            .column = column,
            .position = position,
        } };
    }
    if (self.eatWord("modify")) {
        _ = self.eatKw(.column);
        const column = try self.parseColumnDef();
        const position = try parsePosition(self);
        return .{ .mysql_modify_column = .{
            .column = column,
            .position = position,
        } };
    }
    if (self.eatWord("convert")) {
        _ = try self.expectKw(.to, "TO");
        _ = self.eatWord("character");
        _ = self.eatWord("set");
        _ = self.eatWord("charset");
        const charset = try self.parseNameLoose();
        var collate: ?Name = null;
        if (self.eatWord("collate")) {
            collate = try self.parseNameLoose();
        }
        return .{ .mysql_convert_charset = .{
            .charset = charset,
            .collate = collate,
        } };
    }
    if (self.eatWord("force")) return .mysql_force;
    if (self.atKw(.order)) {
        _ = self.advance();
        _ = try self.expectKw(.by, "BY");
        return .{ .mysql_order_by = try parseNameList(self) };
    }
    if (self.eatWord("discard")) {
        try expectWord(self, "tablespace");
        return .mysql_discard_tablespace;
    }
    if (self.eatWord("import")) {
        try expectWord(self, "tablespace");
        return .mysql_import_tablespace;
    }
    if (self.eatWord("algorithm")) {
        _ = self.eat(.eq);
        return .{
            .mysql_algorithm = try self.parseNameLoose(),
        };
    }
    if (self.atWord("lock") and
        (self.peek(1).kind == .eq or
            self.peekWordIs(1, "none") or
            self.peekWordIs(1, "shared") or
            self.peekWordIs(1, "exclusive") or
            self.peekWordIs(1, "default")))
    {
        _ = self.advance();
        _ = self.eat(.eq);
        return .{ .mysql_lock = try self.parseNameLoose() };
    }
    if (self.eatWord("coalesce")) {
        _ = try self.expectKw(.partition, "PARTITION");
        return try parsePartitionAction(self, .coalesce);
    }
    if (self.eatWord("reorganize")) {
        _ = try self.expectKw(.partition, "PARTITION");
        return try parsePartitionAction(self, .reorganize);
    }
    if (self.eatWord("analyze")) {
        _ = try self.expectKw(.partition, "PARTITION");
        return try parsePartitionAction(self, .analyze);
    }
    if (self.eatWord("check")) {
        _ = try self.expectKw(.partition, "PARTITION");
        return try parsePartitionAction(self, .check);
    }
    if (self.eatWord("optimize")) {
        _ = try self.expectKw(.partition, "PARTITION");
        return try parsePartitionAction(self, .optimize);
    }
    if (self.eatWord("rebuild")) {
        _ = try self.expectKw(.partition, "PARTITION");
        return try parsePartitionAction(self, .rebuild);
    }
    if (self.eatWord("repair")) {
        _ = try self.expectKw(.partition, "PARTITION");
        return try parsePartitionAction(self, .repair);
    }
    if (self.eatWord("truncate")) {
        _ = try self.expectKw(.partition, "PARTITION");
        return try parsePartitionAction(self, .truncate);
    }
    if (self.eatWord("exchange")) {
        _ = try self.expectKw(.partition, "PARTITION");
        return try parsePartitionAction(self, .exchange);
    }
    if (self.eatWord("remove")) {
        try expectWord(self, "partitioning");
        return .mysql_remove_partitioning;
    }
    if (self.atKw(.partition) and self.peekKw(1) == .by) {
        return .{
            .mysql_partition_by = try self.parseMysqlPartitionOptions(),
        };
    }
    if (self.eatWord("secondary_load")) {
        return .{ .mysql_secondary = .load };
    }
    if (self.eatWord("secondary_unload")) {
        return .{ .mysql_secondary = .unload };
    }
    // Table options as an action: ENGINE = InnoDB,
    // CHARACTER SET utf8mb4, COMMENT = 'x', and
    // the rest of the table option vocabulary.
    const options = try self.parseMysqlTableOptionsNoComma();
    if (options.len > 0) {
        return .{ .mysql_table_options = options };
    }
    return null;
}
