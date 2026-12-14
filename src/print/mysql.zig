//! MySQL utility statement printing. The canonical
//! forms re-parse to equal ASTs in MySQL mode:
//! synonyms normalize (DESC to DESCRIBE, LOCAL to
//! SESSION in SHOW, CHARSET to CHARACTER SET), and
//! optional words the AST does not record are
//! dropped (WORK, NO CHAIN).

const std = @import("std");
const ast = @import("ast");
const printer_core = @import("printer.zig");
const Ctx = printer_core.Ctx;
const expr_mod = @import("expr.zig");
const stmt_mod = @import("stmt.zig");
const query_mod = @import("query.zig");

const Writer = std.Io.Writer;
const Utility = ast.MysqlUtility;

const printName = printer_core.printName;
const printQualifiedName = printer_core.printQualifiedName;
const printCommaList = printer_core.printCommaList;
const enumText = printer_core.enumText;
const printStringLiteral = expr_mod.printStringLiteral;
const writeExpr = expr_mod.writeExpr;
const printMysqlOptions = stmt_mod.printMysqlOptions;

fn printAccountPart(
    w: *Writer,
    ctx: Ctx,
    part: ast.MysqlAccount.Part,
) Writer.Error!void {
    switch (part) {
        .name => |name| try printName(w, ctx, name),
        .string => |value| try printStringLiteral(w, ctx, value),
    }
}

pub fn printMysqlAccount(
    w: *Writer,
    ctx: Ctx,
    account: ast.MysqlAccount,
) Writer.Error!void {
    if (account.user) |user| {
        try printAccountPart(w, ctx, user);
    } else {
        try w.writeAll("CURRENT_USER");
    }
    if (account.host) |host| {
        try w.writeByte('@');
        try printAccountPart(w, ctx, host);
    }
}

fn printLikeWhere(
    w: *Writer,
    ctx: Ctx,
    tail: Utility.LikeWhere,
) Writer.Error!void {
    if (tail.like) |like| {
        try w.writeAll(" LIKE ");
        try writeExpr(w, ctx, like, 0);
    }
    if (tail.where) |where| {
        try w.writeAll(" WHERE ");
        try writeExpr(w, ctx, where, 0);
    }
}

fn printLikeWhereDb(
    w: *Writer,
    ctx: Ctx,
    tail: Utility.LikeWhereDb,
) Writer.Error!void {
    if (tail.database) |database| {
        try w.writeAll(" FROM ");
        try printName(w, ctx, database);
    }
    try printLikeWhere(w, ctx, .{
        .like = tail.like,
        .where = tail.where,
    });
}

fn printLimitClause(
    w: *Writer,
    ctx: Ctx,
    limit: Utility.LimitClause,
) Writer.Error!void {
    try w.writeAll(" LIMIT ");
    if (limit.offset) |offset| {
        try writeExpr(w, ctx, offset, 0);
        try w.writeAll(", ");
    }
    try writeExpr(w, ctx, limit.count, 0);
}

fn printOptLimitClause(
    w: *Writer,
    ctx: Ctx,
    limit: ?Utility.LimitClause,
) Writer.Error!void {
    if (limit) |value| try printLimitClause(w, ctx, value);
}

fn printOptChannel(
    w: *Writer,
    ctx: Ctx,
    channel: ?[]const u8,
) Writer.Error!void {
    if (channel) |value| {
        try w.writeAll(" FOR CHANNEL ");
        try printStringLiteral(w, ctx, value);
    }
}

fn printShow(
    w: *Writer,
    ctx: Ctx,
    show: *const Utility.Show,
) Writer.Error!void {
    try w.writeAll("SHOW");
    if (show.full) try w.writeAll(" FULL");
    try w.writeAll(enumText(@TypeOf(show.scope), show.scope, .{
        .none = "",
        .global = " GLOBAL",
        .session = " SESSION",
    }));
    switch (show.form) {
        .tables => |tail| {
            try w.writeAll(" TABLES");
            try printLikeWhereDb(w, ctx, tail);
        },
        .table_status => |tail| {
            try w.writeAll(" TABLE STATUS");
            try printLikeWhereDb(w, ctx, tail);
        },
        .open_tables => |tail| {
            try w.writeAll(" OPEN TABLES");
            try printLikeWhereDb(w, ctx, tail);
        },
        .columns => |columns| {
            try w.writeAll(enumText(@TypeOf(columns.kind), columns.kind, .{
                .columns = " COLUMNS",
                .fields = " FIELDS",
                .index = " INDEX",
                .indexes = " INDEXES",
                .keys = " KEYS",
            }));
            try w.writeAll(" FROM ");
            try printQualifiedName(w, ctx, columns.table);
            if (columns.database) |database| {
                try w.writeAll(" FROM ");
                try printName(w, ctx, database);
            }
            try printLikeWhere(w, ctx, .{
                .like = columns.like,
                .where = columns.where,
            });
        },
        .create => |create| {
            try w.writeAll(" CREATE ");
            try w.writeAll(enumText(@TypeOf(create.object), create.object, .{
                .database = "DATABASE",
                .schema = "SCHEMA",
                .table = "TABLE",
                .view = "VIEW",
                .procedure = "PROCEDURE",
                .function = "FUNCTION",
                .trigger = "TRIGGER",
                .event = "EVENT",
            }));
            try w.writeByte(' ');
            try printQualifiedName(w, ctx, create.name);
        },
        .create_user => |account| {
            try w.writeAll(" CREATE USER ");
            try printMysqlAccount(w, ctx, account);
        },
        .databases => |tail| {
            try w.writeAll(" DATABASES");
            try printLikeWhere(w, ctx, tail);
        },
        .schemas => |tail| {
            try w.writeAll(" SCHEMAS");
            try printLikeWhere(w, ctx, tail);
        },
        .variables => |tail| {
            try w.writeAll(" VARIABLES");
            try printLikeWhere(w, ctx, tail);
        },
        .status => |tail| {
            try w.writeAll(" STATUS");
            try printLikeWhere(w, ctx, tail);
        },
        .warnings => |limit| {
            try w.writeAll(" WARNINGS");
            try printOptLimitClause(w, ctx, limit);
        },
        .errors => |limit| {
            try w.writeAll(" ERRORS");
            try printOptLimitClause(w, ctx, limit);
        },
        .count_warnings => try w.writeAll(" COUNT(*) WARNINGS"),
        .count_errors => try w.writeAll(" COUNT(*) ERRORS"),
        .processlist => try w.writeAll(" PROCESSLIST"),
        .grants => |grants| {
            try w.writeAll(" GRANTS");
            if (grants.user) |user| {
                try w.writeAll(" FOR ");
                try printMysqlAccount(w, ctx, user);
                if (grants.using_roles.len != 0) {
                    try w.writeAll(" USING ");
                    try printCommaList(
                        w,
                        ctx,
                        grants.using_roles,
                        ", ",
                        printMysqlAccount,
                    );
                }
            }
        },
        .character_set => |tail| {
            try w.writeAll(" CHARACTER SET");
            try printLikeWhere(w, ctx, tail);
        },
        .collation => |tail| {
            try w.writeAll(" COLLATION");
            try printLikeWhere(w, ctx, tail);
        },
        .engines => try w.writeAll(" ENGINES"),
        .storage_engines => try w.writeAll(" STORAGE ENGINES"),
        .plugins => try w.writeAll(" PLUGINS"),
        .privileges => try w.writeAll(" PRIVILEGES"),
        .profiles => try w.writeAll(" PROFILES"),
        .profile => |profile| {
            try w.writeAll(" PROFILE");
            if (profile.types.len != 0) {
                try w.writeByte(' ');
                for (profile.types.constItems(), 0..) |name, i| {
                    if (i > 0) try w.writeAll(", ");
                    // Profile type names are vocabulary
                    // (BLOCK IO, PAGE FAULTS), printed
                    // bare as stored.
                    try w.writeAll(ctx.interner.str(name.id));
                }
            }
            if (profile.for_query) |for_query| {
                try w.writeAll(" FOR QUERY ");
                try writeExpr(w, ctx, for_query, 0);
            }
            try printOptLimitClause(w, ctx, profile.limit);
        },
        .procedure_status => |tail| {
            try w.writeAll(" PROCEDURE STATUS");
            try printLikeWhere(w, ctx, tail);
        },
        .function_status => |tail| {
            try w.writeAll(" FUNCTION STATUS");
            try printLikeWhere(w, ctx, tail);
        },
        .events => |tail| {
            try w.writeAll(" EVENTS");
            try printLikeWhereDb(w, ctx, tail);
        },
        .triggers => |tail| {
            try w.writeAll(" TRIGGERS");
            try printLikeWhereDb(w, ctx, tail);
        },
        .binary_logs => try w.writeAll(" BINARY LOGS"),
        .binary_log_status => try w.writeAll(" BINARY LOG STATUS"),
        .replicas => try w.writeAll(" REPLICAS"),
        .replica_status => |channel| {
            try w.writeAll(" REPLICA STATUS");
            try printOptChannel(w, ctx, channel.channel);
        },
        .binlog_events => |events| {
            try w.writeAll(" BINLOG EVENTS");
            try printLogEvents(w, ctx, events);
        },
        .relaylog_events => |events| {
            try w.writeAll(" RELAYLOG EVENTS");
            try printLogEvents(w, ctx, events);
        },
        .engine_status => |engine| {
            try w.writeAll(" ENGINE ");
            try printName(w, ctx, engine);
            try w.writeAll(" STATUS");
        },
        .engine_mutex => |engine| {
            try w.writeAll(" ENGINE ");
            try printName(w, ctx, engine);
            try w.writeAll(" MUTEX");
        },
        .function_code => |name| {
            try w.writeAll(" FUNCTION CODE ");
            try printQualifiedName(w, ctx, name);
        },
        .procedure_code => |name| {
            try w.writeAll(" PROCEDURE CODE ");
            try printQualifiedName(w, ctx, name);
        },
    }
}

fn printLogEvents(
    w: *Writer,
    ctx: Ctx,
    events: Utility.Show.LogEvents,
) Writer.Error!void {
    try printOptChannel(w, ctx, events.channel);
    if (events.log_name) |log_name| {
        try w.writeAll(" IN ");
        try printStringLiteral(w, ctx, log_name);
    }
    if (events.from_pos) |from_pos| {
        try w.writeAll(" FROM ");
        try writeExpr(w, ctx, from_pos, 0);
    }
    try printOptLimitClause(w, ctx, events.limit);
}

fn printSetAssignment(
    w: *Writer,
    ctx: Ctx,
    assignment: Utility.Set.Assignment,
) Writer.Error!void {
    switch (assignment) {
        .variable => |variable| {
            try w.writeAll(enumText(@TypeOf(variable.scope), variable.scope, .{
                .none = "",
                .global = "GLOBAL ",
                .session = "SESSION ",
                .local = "LOCAL ",
                .persist = "PERSIST ",
                .persist_only = "PERSIST_ONLY ",
            }));
            if (variable.at_at) try w.writeAll("@@");
            try printQualifiedName(w, ctx, variable.name);
            try w.writeAll(" = ");
            switch (variable.value) {
                .expr => |e| try writeExpr(w, ctx, e, 0),
                .default => try w.writeAll("DEFAULT"),
                .on => try w.writeAll("ON"),
                .off => try w.writeAll("OFF"),
            }
        },
        .user_variable => |user_variable| {
            try w.writeByte('@');
            try w.writeAll(user_variable.name);
            try w.writeAll(" = ");
            try writeExpr(w, ctx, user_variable.value, 0);
        },
        .names => |names| {
            try w.writeAll("NAMES ");
            if (names.charset) |charset| {
                try printName(w, ctx, charset);
            } else {
                try w.writeAll("DEFAULT");
            }
            if (names.collate) |collate| {
                try w.writeAll(" COLLATE ");
                try printName(w, ctx, collate);
            }
        },
        .character_set => |names| {
            try w.writeAll("CHARACTER SET ");
            if (names.charset) |charset| {
                try printName(w, ctx, charset);
            } else {
                try w.writeAll("DEFAULT");
            }
        },
        .password => |password| {
            try w.writeAll("PASSWORD");
            if (password.user) |user| {
                try w.writeAll(" FOR ");
                try printMysqlAccount(w, ctx, user);
            }
            try w.writeAll(" = ");
            try writeExpr(w, ctx, password.value, 0);
        },
        .transaction => |transaction| {
            try w.writeAll(enumText(@TypeOf(transaction.scope), transaction.scope, .{
                .none = "",
                .global = "GLOBAL ",
                .session = "SESSION ",
            }));
            try w.writeAll("TRANSACTION");
            var first = true;
            if (transaction.isolation) |isolation| {
                try w.writeAll(" ISOLATION LEVEL ");
                try w.writeAll(enumText(@TypeOf(isolation), isolation, .{
                    .read_uncommitted = "READ UNCOMMITTED",
                    .read_committed = "READ COMMITTED",
                    .repeatable_read = "REPEATABLE READ",
                    .serializable = "SERIALIZABLE",
                }));
                first = false;
            }
            if (transaction.access) |access| {
                if (!first) try w.writeByte(',');
                try w.writeAll(enumText(@TypeOf(access), access, .{
                    .read_only = " READ ONLY",
                    .read_write = " READ WRITE",
                }));
            }
        },
        .role => |role| {
            try w.writeAll("ROLE ");
            switch (role.kind) {
                .none => try w.writeAll("NONE"),
                .default => try w.writeAll("DEFAULT"),
                .all => try w.writeAll("ALL"),
                .all_except => {
                    try w.writeAll("ALL EXCEPT ");
                    try printCommaList(w, ctx, role.roles, ", ", printMysqlAccount);
                },
                .list => try printCommaList(w, ctx, role.roles, ", ", printMysqlAccount),
            }
        },
        .default_role => |default_role| {
            try w.writeAll("DEFAULT ROLE ");
            switch (default_role.kind) {
                .none => try w.writeAll("NONE"),
                .all => try w.writeAll("ALL"),
                .list => try printCommaList(w, ctx, default_role.roles, ", ", printMysqlAccount),
            }
            try w.writeAll(" TO ");
            try printCommaList(w, ctx, default_role.users, ", ", printMysqlAccount);
        },
    }
}

fn printReplicationOption(
    w: *Writer,
    ctx: Ctx,
    option: Utility.ReplicationOption,
) Writer.Error!void {
    try printName(w, ctx, option.name);
    try w.writeAll(" = ");
    switch (option.value) {
        .expr => |e| try writeExpr(w, ctx, e, 0),
        .names => |names| {
            try w.writeByte('(');
            try printCommaList(w, ctx, names, ", ", printName);
            try w.writeByte(')');
        },
    }
}

fn printQualifiedNameItem(
    w: *Writer,
    ctx: Ctx,
    name: ast.QualifiedName,
) Writer.Error!void {
    try printQualifiedName(w, ctx, name);
}

fn printExprItem(
    w: *Writer,
    ctx: Ctx,
    e: *ast.Expr,
) Writer.Error!void {
    try writeExpr(w, ctx, e, 0);
}

fn printStringItem(
    w: *Writer,
    ctx: Ctx,
    value: []const u8,
) Writer.Error!void {
    try printStringLiteral(w, ctx, value);
}

/// Print a MySQL utility statement.
pub fn printMysqlUtility(
    w: *Writer,
    ctx: Ctx,
    utility: *const Utility,
) Writer.Error!void {
    switch (utility.kind) {
        .show => |*show| try printShow(w, ctx, show),
        .describe => |describe| {
            try w.writeAll("DESCRIBE ");
            try printQualifiedName(w, ctx, describe.table);
            if (describe.column) |column| {
                try w.writeByte(' ');
                switch (column) {
                    .name => |name| try printName(w, ctx, name),
                    .string => |value| try printStringLiteral(w, ctx, value),
                }
            }
        },
        .set => |set| {
            try w.writeAll("SET ");
            try printCommaList(w, ctx, set.assignments, ", ", printSetAssignment);
        },
        .start_transaction => |transaction| {
            try w.writeAll("START TRANSACTION");
            var first = true;
            if (transaction.consistent_snapshot) {
                try w.writeAll(" WITH CONSISTENT SNAPSHOT");
                first = false;
            }
            if (transaction.access) |access| {
                if (!first) try w.writeByte(',');
                try w.writeAll(enumText(@TypeOf(access), access, .{
                    .read_only = " READ ONLY",
                    .read_write = " READ WRITE",
                }));
            }
        },
        .lock_tables => |lock| {
            try w.writeAll("LOCK TABLES ");
            for (lock.tables.constItems(), 0..) |table, i| {
                if (i > 0) try w.writeAll(", ");
                try printQualifiedName(w, ctx, table.name);
                if (table.alias) |alias| {
                    try w.writeAll(" AS ");
                    try printName(w, ctx, alias);
                }
                try w.writeAll(enumText(@TypeOf(table.mode), table.mode, .{
                    .read = " READ",
                    .read_local = " READ LOCAL",
                    .write = " WRITE",
                }));
            }
        },
        .lock_instance => try w.writeAll("LOCK INSTANCE FOR BACKUP"),
        .unlock => |unlock| try w.writeAll(enumText(@TypeOf(unlock.kind), unlock.kind, .{
            .tables = "UNLOCK TABLES",
            .instance = "UNLOCK INSTANCE",
        })),
        .call => |call| {
            try w.writeAll("CALL ");
            try printQualifiedName(w, ctx, call.name);
            try w.writeByte('(');
            try printCommaList(w, ctx, call.args, ", ", printExprItem);
            try w.writeByte(')');
        },
        .prepare => |prepare| {
            try w.writeAll("PREPARE ");
            try printName(w, ctx, prepare.name);
            try w.writeAll(" FROM ");
            try writeExpr(w, ctx, prepare.source, 0);
        },
        .execute => |execute| {
            try w.writeAll("EXECUTE ");
            try printName(w, ctx, execute.name);
            if (execute.using.len != 0) {
                try w.writeAll(" USING ");
                for (execute.using.constItems(), 0..) |name, i| {
                    if (i > 0) try w.writeAll(", ");
                    try w.writeByte('@');
                    try w.writeAll(name);
                }
            }
        },
        .deallocate => |deallocate| {
            try w.writeAll(if (deallocate.drop_word)
                "DROP PREPARE "
            else
                "DEALLOCATE PREPARE ");
            try printName(w, ctx, deallocate.name);
        },
        .use_database => |name| {
            try w.writeAll("USE ");
            try printName(w, ctx, name);
        },
        .create_database => |create| {
            try w.writeAll(if (create.schema_word)
                "CREATE SCHEMA "
            else
                "CREATE DATABASE ");
            if (create.if_not_exists) try w.writeAll("IF NOT EXISTS ");
            try printName(w, ctx, create.name);
            try printMysqlOptions(w, ctx, create.options);
        },
        .drop_database => |drop| {
            try w.writeAll(if (drop.schema_word)
                "DROP SCHEMA "
            else
                "DROP DATABASE ");
            if (drop.if_exists) try w.writeAll("IF EXISTS ");
            try printName(w, ctx, drop.name);
        },
        .alter_database => |alter| {
            try w.writeAll(if (alter.schema_word)
                "ALTER SCHEMA"
            else
                "ALTER DATABASE");
            if (alter.name) |name| {
                try w.writeByte(' ');
                try printName(w, ctx, name);
            }
            try printMysqlOptions(w, ctx, alter.options);
        },
        .flush => |flush| {
            try w.writeAll("FLUSH");
            if (flush.local) try w.writeAll(" LOCAL");
            try w.writeByte(' ');
            try printCommaList(w, ctx, flush.targets, ", ", printFlushTarget);
        },
        .reset => |reset| {
            try w.writeAll("RESET ");
            switch (reset.kind) {
                .binary_logs_and_gtids => |to| {
                    try w.writeAll("BINARY LOGS AND GTIDS");
                    if (to) |value| {
                        try w.writeAll(" TO ");
                        try writeExpr(w, ctx, value, 0);
                    }
                },
                .replica => |replica| {
                    try w.writeAll("REPLICA");
                    if (replica.all) try w.writeAll(" ALL");
                    try printOptChannel(w, ctx, replica.channel);
                },
                .persist => |name| {
                    try w.writeAll("PERSIST");
                    if (name) |value| {
                        try w.writeByte(' ');
                        try printName(w, ctx, value);
                    }
                },
            }
        },
        .kill => |kill| {
            try w.writeAll("KILL");
            try w.writeAll(enumText(@TypeOf(kill.kind), kill.kind, .{
                .none = " ",
                .connection = " CONNECTION ",
                .query = " QUERY ",
            }));
            try writeExpr(w, ctx, kill.id, 0);
        },
        .do_ => |do_| {
            try w.writeAll("DO ");
            try printCommaList(w, ctx, do_.exprs, ", ", printExprItem);
        },
        .help => |topic| {
            try w.writeAll("HELP ");
            try printStringLiteral(w, ctx, topic);
        },
        .checksum => |checksum| {
            try w.writeAll("CHECKSUM TABLE ");
            try printCommaList(w, ctx, checksum.tables, ", ", printQualifiedNameItem);
            try w.writeAll(enumText(@TypeOf(checksum.mode), checksum.mode, .{
                .none = "",
                .quick = " QUICK",
                .extended = " EXTENDED",
            }));
        },
        .table_maintenance => |maintenance| {
            try w.writeAll(enumText(@TypeOf(maintenance.kind), maintenance.kind, .{
                .check = "CHECK",
                .analyze = "ANALYZE",
                .optimize = "OPTIMIZE",
                .repair = "REPAIR",
            }));
            if (maintenance.local) try w.writeAll(" LOCAL");
            try w.writeAll(" TABLE ");
            try printCommaList(w, ctx, maintenance.tables, ", ", printQualifiedNameItem);
            for (maintenance.options.constItems()) |option| {
                try w.writeByte(' ');
                switch (option) {
                    .word => |word| try w.writeAll(enumText(@TypeOf(word), word, .{
                        .for_upgrade = "FOR UPGRADE",
                        .quick = "QUICK",
                        .fast = "FAST",
                        .medium = "MEDIUM",
                        .extended = "EXTENDED",
                        .changed = "CHANGED",
                        .use_frm = "USE_FRM",
                    })),
                    .update_histogram => |histogram| {
                        try w.writeAll("UPDATE HISTOGRAM ON ");
                        try printCommaList(w, ctx, histogram.columns, ", ", printName);
                        if (histogram.buckets) |buckets| {
                            try w.writeAll(" WITH ");
                            try writeExpr(w, ctx, buckets, 0);
                            try w.writeAll(" BUCKETS");
                        }
                    },
                    .drop_histogram => |histogram| {
                        try w.writeAll("DROP HISTOGRAM ON ");
                        try printCommaList(w, ctx, histogram.columns, ", ", printName);
                    },
                }
            }
        },
        .handler => |handler| {
            try w.writeAll("HANDLER ");
            switch (handler.action) {
                .open => |open| {
                    try printQualifiedName(w, ctx, open.table);
                    try w.writeAll(" OPEN");
                    if (open.alias) |alias| {
                        try w.writeAll(" AS ");
                        try printName(w, ctx, alias);
                    }
                },
                .close => |table| {
                    try printQualifiedName(w, ctx, table);
                    try w.writeAll(" CLOSE");
                },
                .read => |read| {
                    try printQualifiedName(w, ctx, read.table);
                    try w.writeAll(" READ");
                    if (read.index) |index| {
                        try w.writeByte(' ');
                        try printName(w, ctx, index);
                    }
                    if (read.direction) |direction| {
                        try w.writeAll(enumText(@TypeOf(direction), direction, .{
                            .first = " FIRST",
                            .next = " NEXT",
                            .prev = " PREV",
                            .last = " LAST",
                        }));
                    }
                    if (read.comparison) |comparison| {
                        try w.writeAll(enumText(@TypeOf(comparison.op), comparison.op, .{
                            .eq = " = (",
                            .lt = " < (",
                            .le = " <= (",
                            .gt = " > (",
                            .ge = " >= (",
                        }));
                        try printCommaList(w, ctx, comparison.values, ", ", printExprItem);
                        try w.writeByte(')');
                    }
                    if (read.where) |where| {
                        try w.writeAll(" WHERE ");
                        try writeExpr(w, ctx, where, 0);
                    }
                    try printOptLimitClause(w, ctx, read.limit);
                },
            }
        },
        .xa => |xa| {
            try w.writeAll("XA ");
            try w.writeAll(enumText(@TypeOf(xa.action), xa.action, .{
                .start = "START",
                .begin = "BEGIN",
                .end = "END",
                .prepare = "PREPARE",
                .commit = "COMMIT",
                .rollback = "ROLLBACK",
                .recover = "RECOVER",
            }));
            if (xa.xid) |xid| {
                try w.writeByte(' ');
                try writeExpr(w, ctx, xid.gtrid, 0);
                if (xid.bqual) |bqual| {
                    try w.writeAll(", ");
                    try writeExpr(w, ctx, bqual, 0);
                }
                if (xid.format_id) |format_id| {
                    try w.writeAll(", ");
                    try writeExpr(w, ctx, format_id, 0);
                }
            }
            if (xa.join_or_resume) |join_or_resume| {
                try w.writeAll(enumText(@TypeOf(join_or_resume), join_or_resume, .{
                    .join = " JOIN",
                    .@"resume" = " RESUME",
                }));
            }
            if (xa.suspended) {
                try w.writeAll(" SUSPEND");
                if (xa.for_migrate) try w.writeAll(" FOR MIGRATE");
            }
            if (xa.one_phase) try w.writeAll(" ONE PHASE");
            if (xa.convert_xid) try w.writeAll(" CONVERT XID");
        },
        .rename_table => |rename| {
            try w.writeAll("RENAME TABLE ");
            for (rename.pairs.constItems(), 0..) |pair, i| {
                if (i > 0) try w.writeAll(", ");
                try printQualifiedName(w, ctx, pair.from);
                try w.writeAll(" TO ");
                try printQualifiedName(w, ctx, pair.to);
            }
        },
        .binlog => |value| {
            try w.writeAll("BINLOG ");
            try printStringLiteral(w, ctx, value);
        },
        .change_replication => |change| {
            try w.writeAll(enumText(@TypeOf(change.kind), change.kind, .{
                .source = "CHANGE REPLICATION SOURCE TO ",
                .filter = "CHANGE REPLICATION FILTER ",
            }));
            try printCommaList(w, ctx, change.options, ", ", printReplicationOption);
            try printOptChannel(w, ctx, change.channel);
        },
        .replica_control => |control| {
            try w.writeAll(enumText(@TypeOf(control.action), control.action, .{
                .start = "START ",
                .stop = "STOP ",
            }));
            try w.writeAll(enumText(@TypeOf(control.kind), control.kind, .{
                .replica = "REPLICA",
                .group_replication = "GROUP_REPLICATION",
            }));
            for (control.threads.constItems(), 0..) |thread, i| {
                try w.writeAll(if (i == 0) " " else ", ");
                try w.writeAll(ctx.interner.str(thread.id));
            }
            if (control.until) |until| {
                try w.writeAll(" UNTIL ");
                switch (until) {
                    .sql_before_gtids => |value| {
                        try w.writeAll("SQL_BEFORE_GTIDS = ");
                        try printStringLiteral(w, ctx, value);
                    },
                    .sql_after_gtids => |value| {
                        try w.writeAll("SQL_AFTER_GTIDS = ");
                        try printStringLiteral(w, ctx, value);
                    },
                    .sql_after_mts_gaps => try w.writeAll("SQL_AFTER_MTS_GAPS"),
                    .master_log => |log| {
                        try w.writeAll("MASTER_LOG_FILE = ");
                        try printStringLiteral(w, ctx, log.file);
                        try w.writeAll(", MASTER_LOG_POS = ");
                        try writeExpr(w, ctx, log.pos, 0);
                    },
                    .relay_log => |log| {
                        try w.writeAll("RELAY_LOG_FILE = ");
                        try printStringLiteral(w, ctx, log.file);
                        try w.writeAll(", RELAY_LOG_POS = ");
                        try writeExpr(w, ctx, log.pos, 0);
                    },
                }
            }
            for (control.options.constItems()) |option| {
                try w.writeByte(' ');
                try printReplicationOption(w, ctx, option);
            }
            try printOptChannel(w, ctx, control.channel);
        },
        .install => |install| {
            try w.writeAll("INSTALL ");
            switch (install.kind) {
                .plugin => |plugin| {
                    try w.writeAll("PLUGIN ");
                    try printName(w, ctx, plugin.name);
                    try w.writeAll(" SONAME ");
                    try printStringLiteral(w, ctx, plugin.soname);
                },
                .component => |component| {
                    try w.writeAll("COMPONENT ");
                    try printCommaList(w, ctx, component.urns, ", ", printStringItem);
                    if (component.set_options.len != 0) {
                        try w.writeAll(" SET");
                        try printMysqlOptions(w, ctx, component.set_options);
                    }
                },
            }
        },
        .uninstall => |uninstall| {
            try w.writeAll("UNINSTALL ");
            switch (uninstall.kind) {
                .plugin => |name| {
                    try w.writeAll("PLUGIN ");
                    try printName(w, ctx, name);
                },
                .component => |urns| {
                    try w.writeAll("COMPONENT ");
                    try printCommaList(w, ctx, urns, ", ", printStringItem);
                },
            }
        },
        .clone => |clone| {
            try w.writeAll("CLONE ");
            switch (clone.kind) {
                .local => |directory| {
                    try w.writeAll("LOCAL DATA DIRECTORY = ");
                    try printStringLiteral(w, ctx, directory);
                },
                .instance => |instance| {
                    try w.writeAll("INSTANCE FROM ");
                    try printName(w, ctx, instance.user);
                    try w.writeByte('@');
                    try printName(w, ctx, instance.host);
                    try w.writeByte(':');
                    try writeExpr(w, ctx, instance.port, 0);
                    try w.writeAll(" IDENTIFIED BY ");
                    try printStringLiteral(w, ctx, instance.password);
                    try w.writeAll(" DATA DIRECTORY = ");
                    try printStringLiteral(w, ctx, instance.directory);
                    if (instance.require_ssl) |require_ssl| {
                        try w.writeAll(if (require_ssl)
                            " REQUIRE SSL"
                        else
                            " REQUIRE NO SSL");
                    }
                },
            }
        },
        .shutdown => try w.writeAll("SHUTDOWN"),
        .restart => try w.writeAll("RESTART"),
        .cache_index => |cache| {
            try w.writeAll("CACHE INDEX ");
            try printCommaList(w, ctx, cache.tables, ", ", printCacheTable);
            try w.writeAll(" IN ");
            try printName(w, ctx, cache.cache);
        },
        .load_index => |load| {
            try w.writeAll("LOAD INDEX INTO CACHE ");
            try printCommaList(w, ctx, load.tables, ", ", printLoadTable);
        },
        .explain_for_connection => |id| {
            try w.writeAll("EXPLAIN FOR CONNECTION ");
            try writeExpr(w, ctx, id, 0);
        },
        .grant => |grant| try printGrant(w, ctx, grant),
        .revoke => |revoke| try printRevoke(w, ctx, revoke),
        .create_user => |create| {
            try w.writeAll("CREATE USER ");
            if (create.if_not_exists) {
                try w.writeAll("IF NOT EXISTS ");
            }
            try printCommaList(w, ctx, create.accounts, ", ", printAccountSpec);
            try printAccountOptions(w, ctx, create.options);
        },
        .alter_user => |alter| {
            try w.writeAll("ALTER USER ");
            if (alter.if_exists) try w.writeAll("IF EXISTS ");
            if (alter.current) {
                try w.writeAll("USER()");
                for (alter.accounts.constItems()) |spec| {
                    for (spec.auth.constItems(), 0..) |factor, idx| {
                        if (idx > 0) try w.writeAll(" AND");
                        try w.writeByte(' ');
                        try printAuthFactor(w, ctx, factor);
                    }
                }
            } else {
                try printCommaList(w, ctx, alter.accounts, ", ", printAccountSpec);
            }
            if (alter.discard_old_password) {
                try w.writeAll(" DISCARD OLD PASSWORD");
            }
            try printAccountOptions(w, ctx, alter.options);
        },
        .drop_user => |drop| {
            try w.writeAll("DROP USER ");
            if (drop.if_exists) try w.writeAll("IF EXISTS ");
            try printCommaList(w, ctx, drop.accounts, ", ", printMysqlAccount);
        },
        .create_role => |create| {
            try w.writeAll("CREATE ROLE ");
            if (create.if_not_exists) {
                try w.writeAll("IF NOT EXISTS ");
            }
            try printCommaList(w, ctx, create.accounts, ", ", printMysqlAccount);
        },
        .drop_role => |drop| {
            try w.writeAll("DROP ROLE ");
            if (drop.if_exists) try w.writeAll("IF EXISTS ");
            try printCommaList(w, ctx, drop.accounts, ", ", printMysqlAccount);
        },
        .create_routine => |routine| {
            try w.writeAll("CREATE ");
            try printDefiner(w, ctx, routine.definer);
            try w.writeAll(switch (routine.kind) {
                .procedure => "PROCEDURE ",
                .function => "FUNCTION ",
            });
            try printQualifiedName(w, ctx, routine.name);
            try w.writeByte('(');
            for (routine.params.constItems(), 0..) |param, idx| {
                if (idx > 0) try w.writeAll(", ");
                if (routine.kind == .procedure) {
                    try w.writeAll(switch (param.mode) {
                        .in => "IN ",
                        .out => "OUT ",
                        .inout => "INOUT ",
                    });
                }
                try stmt_mod.printColumnDef(w, ctx, &param.column);
            }
            try w.writeByte(')');
            if (routine.returns) |*returns| {
                try w.writeAll(" RETURNS ");
                try printReturnsType(w, ctx, returns);
            }
            try printCharacteristics(w, ctx, routine.characteristics);
            try w.writeByte(' ');
            try printRoutineBody(w, ctx, routine.body);
        },
        .create_udf => |udf| {
            try w.writeAll(if (udf.aggregate)
                "CREATE AGGREGATE FUNCTION "
            else
                "CREATE FUNCTION ");
            try printName(w, ctx, udf.name);
            try w.writeAll(" RETURNS ");
            try printName(w, ctx, udf.returns);
            try w.writeAll(" SONAME ");
            try printStringLiteral(w, ctx, udf.soname);
        },
        .create_trigger => |trigger| {
            try w.writeAll("CREATE ");
            try printDefiner(w, ctx, trigger.definer);
            try w.writeAll("TRIGGER ");
            try printQualifiedName(w, ctx, trigger.name);
            try w.writeAll(switch (trigger.timing) {
                .before => " BEFORE ",
                .after => " AFTER ",
            });
            try w.writeAll(switch (trigger.event) {
                .insert => "INSERT",
                .update => "UPDATE",
                .delete => "DELETE",
            });
            try w.writeAll(" ON ");
            try printQualifiedName(w, ctx, trigger.table);
            try w.writeAll(" FOR EACH ROW");
            if (trigger.order) |order| {
                try w.writeAll(switch (order.kind) {
                    .follows => " FOLLOWS ",
                    .precedes => " PRECEDES ",
                });
                try printName(w, ctx, order.name);
            }
            try w.writeByte(' ');
            try printRoutineBody(w, ctx, trigger.body);
        },
        .create_event => |event| {
            try w.writeAll("CREATE ");
            try printDefiner(w, ctx, event.definer);
            try w.writeAll("EVENT ");
            if (event.if_not_exists) {
                try w.writeAll("IF NOT EXISTS ");
            }
            try printQualifiedName(w, ctx, event.name);
            try w.writeByte(' ');
            try printEventSchedule(w, ctx, event.schedule);
            try printEventTail(w, ctx, event.on_completion_preserve, event.state, event.comment);
            try w.writeAll(" DO ");
            try printRoutineBody(w, ctx, event.body);
        },
        .alter_routine => |alter| {
            try w.writeAll(switch (alter.kind) {
                .procedure => "ALTER PROCEDURE ",
                .function => "ALTER FUNCTION ",
            });
            try printQualifiedName(w, ctx, alter.name);
            try printCharacteristics(w, ctx, alter.characteristics);
        },
        .alter_event => |alter| {
            try w.writeAll("ALTER ");
            try printDefiner(w, ctx, alter.definer);
            try w.writeAll("EVENT ");
            try printQualifiedName(w, ctx, alter.name);
            if (alter.schedule) |schedule| {
                try w.writeByte(' ');
                try printEventSchedule(w, ctx, schedule);
            }
            if (alter.on_completion_preserve) |preserve| {
                try w.writeAll(if (preserve)
                    " ON COMPLETION PRESERVE"
                else
                    " ON COMPLETION NOT PRESERVE");
            }
            if (alter.rename_to) |name| {
                try w.writeAll(" RENAME TO ");
                try printQualifiedName(w, ctx, name);
            }
            try printEventTail(w, ctx, null, alter.state, alter.comment);
            if (alter.body) |body| {
                try w.writeAll(" DO ");
                try printRoutineBody(w, ctx, body);
            }
        },
        .alter_view => |view| {
            try w.writeAll("ALTER ");
            try stmt_mod.printMysqlViewHeader(w, ctx, view.algorithm, view.definer, view.sql_security);
            try w.writeAll("VIEW ");
            try printQualifiedName(w, ctx, view.name);
            if (view.columns.len > 0) {
                try w.writeAll(" (");
                try printCommaList(w, ctx, view.columns, ", ", printNameItem);
                try w.writeByte(')');
            }
            try w.writeAll(" AS ");
            try query_mod.printQuery(w, ctx, view.query);
            if (view.check_option) |check_option| {
                try w.writeAll(switch (check_option) {
                    .plain => " WITH CHECK OPTION",
                    .local => " WITH LOCAL CHECK OPTION",
                    .cascaded => " WITH CASCADED CHECK OPTION",
                });
            }
        },
        .rename_user => |rename| {
            try w.writeAll("RENAME USER ");
            for (rename.pairs.constItems(), 0..) |pair, idx| {
                if (idx > 0) try w.writeAll(", ");
                try printMysqlAccount(w, ctx, pair.from);
                try w.writeAll(" TO ");
                try printMysqlAccount(w, ctx, pair.to);
            }
        },
    }
}

fn printFlushTarget(
    w: *Writer,
    ctx: Ctx,
    target: Utility.Flush.Target,
) Writer.Error!void {
    switch (target) {
        .binary_logs => |channel| {
            try w.writeAll("BINARY LOGS");
            try printOptChannel(w, ctx, channel.channel);
        },
        .relay_logs => |channel| {
            try w.writeAll("RELAY LOGS");
            try printOptChannel(w, ctx, channel.channel);
        },
        .tables => |tables| {
            try w.writeAll("TABLES");
            if (tables.names.len != 0) {
                try w.writeByte(' ');
                try printCommaList(w, ctx, tables.names, ", ", printQualifiedNameItem);
            }
            if (tables.with_read_lock) try w.writeAll(" WITH READ LOCK");
            if (tables.for_export) try w.writeAll(" FOR EXPORT");
        },
        .simple => |simple| try w.writeAll(enumText(@TypeOf(simple), simple, .{
            .engine_logs = "ENGINE LOGS",
            .error_logs = "ERROR LOGS",
            .general_log = "GENERAL LOG",
            .logs = "LOGS",
            .optimizer_costs = "OPTIMIZER_COSTS",
            .privileges = "PRIVILEGES",
            .slow_log = "SLOW LOG",
            .status = "STATUS",
            .user_resources = "USER_RESOURCES",
            .des_key_file = "DES_KEY_FILE",
        })),
    }
}

fn printCacheTable(
    w: *Writer,
    ctx: Ctx,
    table: Utility.CacheIndex.Table,
) Writer.Error!void {
    try printQualifiedName(w, ctx, table.name);
    if (table.indexes) |indexes| {
        try w.writeAll(" INDEX (");
        try printCommaList(w, ctx, indexes, ", ", printName);
        try w.writeByte(')');
    }
}

fn printLoadTable(
    w: *Writer,
    ctx: Ctx,
    table: Utility.LoadIndex.Table,
) Writer.Error!void {
    try printCacheTable(w, ctx, .{
        .name = table.name,
        .indexes = table.indexes,
    });
    if (table.ignore_leaves) try w.writeAll(" IGNORE LEAVES");
}

fn printRoleSpec(
    w: *Writer,
    ctx: Ctx,
    role: Utility.Set.Role,
) Writer.Error!void {
    switch (role.kind) {
        .none => try w.writeAll("NONE"),
        .default => try w.writeAll("DEFAULT"),
        .all => try w.writeAll("ALL"),
        .all_except => {
            try w.writeAll("ALL EXCEPT ");
            try printCommaList(
                w,
                ctx,
                role.roles,
                ", ",
                printMysqlAccount,
            );
        },
        .list => try printCommaList(
            w,
            ctx,
            role.roles,
            ", ",
            printMysqlAccount,
        ),
    }
}

fn printPrivilege(
    w: *Writer,
    ctx: Ctx,
    privilege: Utility.Privilege,
) Writer.Error!void {
    try w.writeAll(privilege.name);
    if (privilege.columns.len > 0) {
        try w.writeAll(" (");
        try printCommaList(
            w,
            ctx,
            privilege.columns,
            ", ",
            printNameItem,
        );
        try w.writeByte(')');
    }
}

fn printNameItem(
    w: *Writer,
    ctx: Ctx,
    name: ast.Name,
) Writer.Error!void {
    try printName(w, ctx, name);
}

fn printGrantObject(
    w: *Writer,
    ctx: Ctx,
    object: Utility.GrantObject,
) Writer.Error!void {
    switch (object) {
        .name => |name| try printQualifiedName(w, ctx, name),
        .star => try w.writeAll("*.*"),
        .db_star => |name| {
            try printName(w, ctx, name);
            try w.writeAll(".*");
        },
        .table => |name| {
            try w.writeAll("TABLE ");
            try printQualifiedName(w, ctx, name);
        },
        .procedure => |name| {
            try w.writeAll("PROCEDURE ");
            try printQualifiedName(w, ctx, name);
        },
        .function => |name| {
            try w.writeAll("FUNCTION ");
            try printQualifiedName(w, ctx, name);
        },
        .proxy => |account| try printMysqlAccount(w, ctx, account),
    }
}

fn printGrant(
    w: *Writer,
    ctx: Ctx,
    grant: Utility.Grant,
) Writer.Error!void {
    try w.writeAll("GRANT ");
    if (grant.roles.len > 0) {
        try printCommaList(
            w,
            ctx,
            grant.roles,
            ", ",
            printMysqlAccount,
        );
        try w.writeAll(" TO ");
        try printCommaList(
            w,
            ctx,
            grant.accounts,
            ", ",
            printMysqlAccount,
        );
        if (grant.admin_option) {
            try w.writeAll(" WITH ADMIN OPTION");
        }
        return;
    }
    try printCommaList(
        w,
        ctx,
        grant.privileges,
        ", ",
        printPrivilege,
    );
    try w.writeAll(" ON ");
    if (grant.object) |object| {
        try printGrantObject(w, ctx, object);
    }
    try w.writeAll(" TO ");
    try printCommaList(
        w,
        ctx,
        grant.accounts,
        ", ",
        printMysqlAccount,
    );
    if (grant.grant_option) {
        try w.writeAll(" WITH GRANT OPTION");
    }
    if (grant.as_account) |account| {
        try w.writeAll(" AS ");
        try printMysqlAccount(w, ctx, account);
        if (grant.with_role) |role| {
            try w.writeAll(" WITH ROLE ");
            try printRoleSpec(w, ctx, role);
        }
    }
}

fn printRevoke(
    w: *Writer,
    ctx: Ctx,
    revoke: Utility.Revoke,
) Writer.Error!void {
    try w.writeAll("REVOKE ");
    if (revoke.roles.len > 0) {
        try printCommaList(
            w,
            ctx,
            revoke.roles,
            ", ",
            printMysqlAccount,
        );
        try w.writeAll(" FROM ");
        try printCommaList(
            w,
            ctx,
            revoke.accounts,
            ", ",
            printMysqlAccount,
        );
        return;
    }
    try printCommaList(
        w,
        ctx,
        revoke.privileges,
        ", ",
        printPrivilege,
    );
    if (revoke.object) |object| {
        try w.writeAll(" ON ");
        try printGrantObject(w, ctx, object);
    }
    try w.writeAll(" FROM ");
    try printCommaList(
        w,
        ctx,
        revoke.accounts,
        ", ",
        printMysqlAccount,
    );
}

fn printAuthFactor(
    w: *Writer,
    ctx: Ctx,
    factor: Utility.AuthFactor,
) Writer.Error!void {
    try w.writeAll("IDENTIFIED ");
    if (factor.plugin) |plugin| {
        try w.writeAll("WITH ");
        try printName(w, ctx, plugin);
        if (factor.password) |password| {
            try w.writeAll(" BY ");
            try printStringLiteral(w, ctx, password);
        } else if (factor.hash) |hash| {
            try w.writeAll(" AS ");
            try printStringLiteral(w, ctx, hash);
        }
    } else if (factor.random_password) {
        try w.writeAll("BY RANDOM PASSWORD");
    } else if (factor.password) |password| {
        try w.writeAll("BY ");
        try printStringLiteral(w, ctx, password);
    }
    if (factor.replace) |replace| {
        try w.writeAll(" REPLACE ");
        try printStringLiteral(w, ctx, replace);
    }
    if (factor.retain_current) {
        try w.writeAll(" RETAIN CURRENT PASSWORD");
    }
}

fn printAccountSpec(
    w: *Writer,
    ctx: Ctx,
    spec: Utility.AccountSpec,
) Writer.Error!void {
    try printMysqlAccount(w, ctx, spec.account);
    for (spec.auth.constItems(), 0..) |factor, idx| {
        if (idx > 0) try w.writeAll(" AND ");
        try w.writeByte(' ');
        try printAuthFactor(w, ctx, factor);
    }
}

fn printAccountOptions(
    w: *Writer,
    ctx: Ctx,
    options: Utility.AccountOptions,
) Writer.Error!void {
    if (options.require) |require| {
        try w.writeAll(" REQUIRE ");
        switch (require) {
            .none => try w.writeAll("NONE"),
            .ssl => try w.writeAll("SSL"),
            .x509 => try w.writeAll("X509"),
            .options => |list| {
                for (list.constItems(), 0..) |option, idx| {
                    if (idx > 0) try w.writeAll(" AND ");
                    try w.writeAll(switch (option.kind) {
                        .subject => "SUBJECT ",
                        .issuer => "ISSUER ",
                        .cipher => "CIPHER ",
                    });
                    try printStringLiteral(w, ctx, option.value);
                }
            },
        }
    }
    if (options.resource_limits.len > 0) {
        try w.writeAll(" WITH");
        for (options.resource_limits.constItems()) |limit| {
            try w.writeByte(' ');
            for (limit.name) |c| {
                try w.writeByte(std.ascii.toUpper(c));
            }
            try w.writeByte(' ');
            try writeExpr(w, ctx, limit.value, 0);
        }
    }
    if (options.password_expire) |expire| {
        try w.writeAll(" PASSWORD EXPIRE");
        switch (expire) {
            .plain => {},
            .default => try w.writeAll(" DEFAULT"),
            .never => try w.writeAll(" NEVER"),
            .interval_days => |days| {
                try w.writeAll(" INTERVAL ");
                try writeExpr(w, ctx, days, 0);
                try w.writeAll(" DAY");
            },
        }
    }
    if (options.password_history) |history| {
        try w.writeAll(" PASSWORD HISTORY ");
        try writeExpr(w, ctx, history, 0);
    }
    if (options.password_reuse_interval) |interval| {
        try w.writeAll(" PASSWORD REUSE INTERVAL ");
        try writeExpr(w, ctx, interval, 0);
        try w.writeAll(" DAY");
    }
    if (options.password_require_current) |require| {
        try w.writeAll(" PASSWORD REQUIRE CURRENT");
        switch (require) {
            .plain => {},
            .default => try w.writeAll(" DEFAULT"),
            .optional => try w.writeAll(" OPTIONAL"),
        }
    }
    if (options.failed_login_attempts) |attempts| {
        try w.writeAll(" FAILED_LOGIN_ATTEMPTS ");
        try writeExpr(w, ctx, attempts, 0);
    }
    if (options.password_lock_time) |lock_time| {
        try w.writeAll(" PASSWORD_LOCK_TIME ");
        switch (lock_time) {
            .days => |days| try writeExpr(w, ctx, days, 0),
            .unbounded => try w.writeAll("UNBOUNDED"),
        }
    }
    if (options.account_lock) |lock| {
        try w.writeAll(if (lock)
            " ACCOUNT LOCK"
        else
            " ACCOUNT UNLOCK");
    }
    if (options.comment) |comment| {
        try w.writeAll(" COMMENT ");
        try printStringLiteral(w, ctx, comment);
    }
    if (options.attribute) |attribute| {
        try w.writeAll(" ATTRIBUTE ");
        try printStringLiteral(w, ctx, attribute);
    }
    if (options.default_role) |role| {
        try w.writeAll(" DEFAULT ROLE ");
        try printRoleSpec(w, ctx, role);
    }
}

fn printDefiner(
    w: *Writer,
    ctx: Ctx,
    definer: ?ast.MysqlAccount,
) Writer.Error!void {
    if (definer) |account| {
        try w.writeAll("DEFINER = ");
        try printMysqlAccount(w, ctx, account);
        try w.writeByte(' ');
    }
}

fn printCharacteristics(
    w: *Writer,
    ctx: Ctx,
    chars: Utility.RoutineCharacteristics,
) Writer.Error!void {
    if (chars.language_sql) try w.writeAll(" LANGUAGE SQL");
    if (chars.deterministic) |deterministic| {
        try w.writeAll(if (deterministic)
            " DETERMINISTIC"
        else
            " NOT DETERMINISTIC");
    }
    if (chars.data_access) |access| {
        try w.writeAll(switch (access) {
            .contains_sql => " CONTAINS SQL",
            .no_sql => " NO SQL",
            .reads_sql_data => " READS SQL DATA",
            .modifies_sql_data => " MODIFIES SQL DATA",
        });
    }
    if (chars.sql_security) |security| {
        try w.writeAll(switch (security) {
            .definer => " SQL SECURITY DEFINER",
            .invoker => " SQL SECURITY INVOKER",
        });
    }
    if (chars.comment) |comment| {
        try w.writeAll(" COMMENT ");
        try printStringLiteral(w, ctx, comment);
    }
}

fn printReturnsType(
    w: *Writer,
    ctx: Ctx,
    def: *const ast.ColumnDef,
) Writer.Error!void {
    if (def.type_name) |*ty| {
        try printer_core.printTypeName(w, ctx, ty);
    }
    for (def.constraints.constItems()) |*constraint| {
        try w.writeByte(' ');
        try stmt_mod.printColumnConstraint(w, ctx, constraint, false);
    }
}

fn printBodyList(
    w: *Writer,
    ctx: Ctx,
    list: anytype,
) Writer.Error!void {
    for (list.constItems()) |body| {
        try w.writeByte(' ');
        try printRoutineBody(w, ctx, body);
        try w.writeByte(';');
    }
}

fn printRoutineBody(
    w: *Writer,
    ctx: Ctx,
    body: *const Utility.RoutineBody,
) Writer.Error!void {
    switch (body.kind) {
        .statement => |stmt| try stmt_mod.printStatement(w, ctx, stmt),
        .block => |block| {
            if (block.label) |label| {
                try printName(w, ctx, label);
                try w.writeAll(": ");
            }
            try w.writeAll("BEGIN");
            try printBodyList(w, ctx, block.statements);
            try w.writeAll(" END");
            if (block.label) |label| {
                try w.writeByte(' ');
                try printName(w, ctx, label);
            }
        },
        .if_ => |if_stmt| {
            for (if_stmt.branches.constItems(), 0..) |branch, idx| {
                try w.writeAll(if (idx == 0) "IF " else " ELSEIF ");
                try writeExpr(w, ctx, branch.condition, 0);
                try w.writeAll(" THEN");
                try printBodyList(w, ctx, branch.statements);
            }
            if (if_stmt.else_statements.len > 0) {
                try w.writeAll(" ELSE");
                try printBodyList(w, ctx, if_stmt.else_statements);
            }
            try w.writeAll(" END IF");
        },
        .case_ => |case_stmt| {
            try w.writeAll("CASE");
            if (case_stmt.operand) |operand| {
                try w.writeByte(' ');
                try writeExpr(w, ctx, operand, 0);
            }
            for (case_stmt.branches.constItems()) |branch| {
                try w.writeAll(" WHEN ");
                try writeExpr(w, ctx, branch.condition, 0);
                try w.writeAll(" THEN");
                try printBodyList(w, ctx, branch.statements);
            }
            if (case_stmt.else_statements.len > 0) {
                try w.writeAll(" ELSE");
                try printBodyList(w, ctx, case_stmt.else_statements);
            }
            try w.writeAll(" END CASE");
        },
        .while_ => |while_stmt| {
            if (while_stmt.label) |label| {
                try printName(w, ctx, label);
                try w.writeAll(": ");
            }
            try w.writeAll("WHILE ");
            try writeExpr(w, ctx, while_stmt.condition, 0);
            try w.writeAll(" DO");
            try printBodyList(w, ctx, while_stmt.statements);
            try w.writeAll(" END WHILE");
            if (while_stmt.label) |label| {
                try w.writeByte(' ');
                try printName(w, ctx, label);
            }
        },
        .repeat_ => |repeat_stmt| {
            if (repeat_stmt.label) |label| {
                try printName(w, ctx, label);
                try w.writeAll(": ");
            }
            try w.writeAll("REPEAT");
            try printBodyList(w, ctx, repeat_stmt.statements);
            try w.writeAll(" UNTIL ");
            try writeExpr(w, ctx, repeat_stmt.condition, 0);
            try w.writeAll(" END REPEAT");
            if (repeat_stmt.label) |label| {
                try w.writeByte(' ');
                try printName(w, ctx, label);
            }
        },
        .loop_ => |loop_stmt| {
            if (loop_stmt.label) |label| {
                try printName(w, ctx, label);
                try w.writeAll(": ");
            }
            try w.writeAll("LOOP");
            try printBodyList(w, ctx, loop_stmt.statements);
            try w.writeAll(" END LOOP");
            if (loop_stmt.label) |label| {
                try w.writeByte(' ');
                try printName(w, ctx, label);
            }
        },
        .return_ => |value| {
            try w.writeAll("RETURN");
            if (value) |expr| {
                try w.writeByte(' ');
                try writeExpr(w, ctx, expr, 0);
            }
        },
        .leave => |name| {
            try w.writeAll("LEAVE ");
            try printName(w, ctx, name);
        },
        .iterate => |name| {
            try w.writeAll("ITERATE ");
            try printName(w, ctx, name);
        },
        .declare_var => |declare| {
            try w.writeAll("DECLARE ");
            try printCommaList(w, ctx, declare.names, ", ", printNameItem);
            try w.writeByte(' ');
            try printReturnsType(w, ctx, &declare.column);
            if (declare.default) |default| {
                try w.writeAll(" DEFAULT ");
                try writeExpr(w, ctx, default, 0);
            }
        },
        .declare_condition => |condition| {
            try w.writeAll("DECLARE ");
            try printName(w, ctx, condition.name);
            try w.writeAll(" CONDITION FOR ");
            if (condition.sqlstate) |sqlstate| {
                try w.writeAll("SQLSTATE ");
                try printStringLiteral(w, ctx, sqlstate);
            } else if (condition.code) |code| {
                try writeExpr(w, ctx, code, 0);
            }
        },
        .declare_cursor => |cursor| {
            try w.writeAll("DECLARE ");
            try printName(w, ctx, cursor.name);
            try w.writeAll(" CURSOR FOR ");
            try query_mod.printQuery(w, ctx, cursor.query);
        },
        .declare_handler => |handler| {
            try w.writeAll(switch (handler.kind) {
                .continue_ => "DECLARE CONTINUE HANDLER FOR ",
                .exit => "DECLARE EXIT HANDLER FOR ",
                .undo => "DECLARE UNDO HANDLER FOR ",
            });
            for (handler.conditions.constItems(), 0..) |condition, idx| {
                if (idx > 0) try w.writeAll(", ");
                switch (condition) {
                    .sqlstate => |sqlstate| {
                        try w.writeAll("SQLSTATE ");
                        try printStringLiteral(w, ctx, sqlstate);
                    },
                    .code => |code| try writeExpr(w, ctx, code, 0),
                    .sqlwarning => try w.writeAll("SQLWARNING"),
                    .not_found => try w.writeAll("NOT FOUND"),
                    .sqlexception => try w.writeAll("SQLEXCEPTION"),
                    .name => |name| try printName(w, ctx, name),
                }
            }
            try w.writeByte(' ');
            try printRoutineBody(w, ctx, handler.body);
        },
        .signal => |signal| try printSignal(w, ctx, "SIGNAL", signal),
        .resignal => |signal| try printSignal(w, ctx, "RESIGNAL", signal),
        .diagnostics => |diagnostics| {
            try w.writeAll("GET ");
            if (diagnostics.stacked) try w.writeAll("STACKED ");
            if (diagnostics.current) try w.writeAll("CURRENT ");
            try w.writeAll("DIAGNOSTICS ");
            if (diagnostics.condition) |condition| {
                try w.writeAll("CONDITION ");
                try writeExpr(w, ctx, condition, 0);
                try w.writeByte(' ');
            }
            for (diagnostics.assignments.constItems(), 0..) |assignment, idx| {
                if (idx > 0) try w.writeAll(", ");
                try writeExpr(w, ctx, assignment.target, 0);
                try w.writeAll(" = ");
                try printName(w, ctx, assignment.item);
            }
        },
        .open_cursor => |name| {
            try w.writeAll("OPEN ");
            try printName(w, ctx, name);
        },
        .fetch => |fetch| {
            try w.writeAll("FETCH ");
            try printName(w, ctx, fetch.cursor);
            try w.writeAll(" INTO ");
            try printCommaList(w, ctx, fetch.targets, ", ", printNameItem);
        },
        .close_cursor => |name| {
            try w.writeAll("CLOSE ");
            try printName(w, ctx, name);
        },
    }
}

fn printSignal(
    w: *Writer,
    ctx: Ctx,
    head: []const u8,
    signal: Utility.RoutineBody.Signal,
) Writer.Error!void {
    try w.writeAll(head);
    if (signal.sqlstate) |sqlstate| {
        try w.writeAll(" SQLSTATE ");
        try printStringLiteral(w, ctx, sqlstate);
    }
    if (signal.assignments.len > 0) {
        try w.writeAll(" SET ");
        for (signal.assignments.constItems(), 0..) |assignment, idx| {
            if (idx > 0) try w.writeAll(", ");
            try printName(w, ctx, assignment.name);
            try w.writeAll(" = ");
            try writeExpr(w, ctx, assignment.value, 0);
        }
    }
}

fn printEventSchedule(
    w: *Writer,
    ctx: Ctx,
    schedule: Utility.EventSchedule,
) Writer.Error!void {
    try w.writeAll("ON SCHEDULE ");
    switch (schedule.kind) {
        .at => {
            try w.writeAll("AT ");
            try writeExpr(w, ctx, schedule.value, 0);
        },
        .every => {
            try w.writeAll("EVERY ");
            try writeExpr(w, ctx, schedule.value, 0);
            if (schedule.unit) |unit| {
                try w.writeByte(' ');
                try printName(w, ctx, unit);
            }
            if (schedule.starts) |starts| {
                try w.writeAll(" STARTS ");
                try writeExpr(w, ctx, starts, 0);
            }
            if (schedule.ends) |ends| {
                try w.writeAll(" ENDS ");
                try writeExpr(w, ctx, ends, 0);
            }
        },
    }
}

fn printEventTail(
    w: *Writer,
    ctx: Ctx,
    on_completion_preserve: ?bool,
    state: ?Utility.MysqlEventState,
    comment: ?[]const u8,
) Writer.Error!void {
    if (on_completion_preserve) |preserve| {
        try w.writeAll(if (preserve)
            " ON COMPLETION PRESERVE"
        else
            " ON COMPLETION NOT PRESERVE");
    }
    if (state) |value| {
        try w.writeAll(switch (value) {
            .enable => " ENABLE",
            .disable => " DISABLE",
            .disable_on_slave => " DISABLE ON SLAVE",
        });
    }
    if (comment) |text| {
        try w.writeAll(" COMMENT ");
        try printStringLiteral(w, ctx, text);
    }
}
