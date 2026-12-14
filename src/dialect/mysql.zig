//! MySQL dialect plugin.
//!
//! Everything MySQL-specific in the grammar lives
//! here, behind the seam in dialect.zig: the
//! operator table delta, the SELECT modifier and
//! INTO clause hooks, and the keyword tables. This
//! file imports only the seam surface (AST, lexer,
//! diagnostics, memory, and the dialect module);
//! hooks parse through `HookCtx` methods. A test in
//! dialect.zig enforces the isolation mechanically.
//!
//! The modeled version is MySQL 9.7 (the current
//! LTS line). Support is partial: the implemented
//! surface is the core DML and DDL forms; see
//! docs/grammar.md for the boundary.

const ast = @import("ast");
const dialect = @import("dialect.zig");
const Error = dialect.Error;

/// MySQL operators merged over the core table.
/// `||` is logical OR and `^` is bitwise XOR in
/// MySQL, not concatenation and power.
pub const mysql_token_ops = [_]dialect.OpPair{
    .{ .kind = .concat, .op = .or_ },
    .{ .kind = .amp_amp, .op = .and_ },
    .{ .kind = .caret, .op = .bit_xor },
    .{ .kind = .null_safe_eq, .op = .null_safe_eq },
    .{ .kind = .colon_eq, .op = .assign },
};

/// MySQL hook implementations.
pub const MysqlHooks = struct {
    /// No extra statement handlers yet: the core
    /// dispatch table covers the implemented
    /// statement set (REPLACE included).
    pub const statement_handlers = .{};

    /// SELECT modifiers, then ALL, DISTINCT, or
    /// DISTINCTROW. The modifiers are stored on
    /// the core; the distinct form is returned.
    pub fn parseDistinct(ctx: anytype, core: *ast.SelectCore) Error!ast.SelectCore.Distinct {
        var opts: ast.MysqlSelectOptions = .{};
        var any = false;
        var distinct: ast.SelectCore.Distinct = .all;
        var seen_all = false;
        var seen_distinct = false;
        while (true) {
            if (ctx.eatKw(.high_priority)) {
                opts.high_priority = true;
            } else if (ctx.eatKw(.straight_join)) {
                opts.straight_join = true;
            } else if (ctx.eatKw(.sql_big_result)) {
                opts.sql_big_result = true;
            } else if (ctx.eatKw(.sql_small_result)) {
                opts.sql_small_result = true;
            } else if (ctx.eatKw(.sql_buffer_result)) {
                opts.sql_buffer_result = true;
            } else if (ctx.eatKw(.sql_calc_found_rows)) {
                opts.sql_calc_found_rows = true;
            } else if (ctx.eatWord("sql_no_cache")) {
                opts.sql_no_cache = true;
            } else if (ctx.eatKw(.distinct) or ctx.eatKw(.distinctrow)) {
                if (seen_all)
                    return ctx.fail(.unexpected_token, "ALL and DISTINCT");
                seen_distinct = true;
                distinct = .distinct;
                continue;
            } else if (ctx.eatKw(.all)) {
                if (seen_distinct)
                    return ctx.fail(.unexpected_token, "ALL and DISTINCT");
                seen_all = true;
                continue;
            } else break;
            any = true;
        }
        if (any) core.mysql = try ctx.create(ast.MysqlSelectOptions, opts);
        return distinct;
    }

    /// SELECT ... INTO @var, INTO OUTFILE, and
    /// INTO DUMPFILE, written after the select
    /// list. The same clause after the table
    /// references is parsed by the query tail.
    pub fn afterSelectList(ctx: anytype, core: *ast.SelectCore) Error!void {
        if (!ctx.atKw(.into)) return;
        if (core.mysql != null and core.mysql.?.into != null)
            return ctx.fail(.unexpected_token, "duplicate INTO clause");
        const into = try ctx.parseMysqlSelectInto();
        if (core.mysql == null)
            core.mysql = try ctx.create(ast.MysqlSelectOptions, .{});
        core.mysql.?.into = into;
    }

    pub fn parseCteBody(ctx: anytype) Error!ast.Cte.Body {
        return .{ .query = try ctx.parseQuery() };
    }

    pub fn tryParseGroupItem(_: anytype) Error!?ast.GroupItem {
        return null;
    }

    pub fn tryParseTableCommand(_: anytype) Error!?*ast.QueryBody {
        return null;
    }

    pub fn tryParseFetch(_: anytype, _: *ast.Limit) Error!bool {
        return false;
    }
};

/// MySQL reserved keywords, calibrated against
/// MySQL 9.7 (`INFORMATION_SCHEMA.KEYWORDS` where
/// RESERVED = 1). A reserved keyword is no bare
/// identifier; every other keyword falls back to
/// an identifier in strict name positions.
pub const mysql_reserved_keywords = [_]dialect.Keyword{
    .accessible,          .add,              .all,           .alter,        .analyze,            .and_,
    .as,                  .asc,              .asensitive,    .before,       .between,            .bigint,
    .binary,              .blob,             .both,          .by,           .call,               .cascade,
    .case,                .change,           .char,          .character,    .check,              .collate,
    .column,              .condition,        .constraint,    .continue_,    .convert,            .create,
    .cross,               .cube,             .cume_dist,     .current_date, .current_time,       .current_timestamp,
    .current_user,        .cursor,           .database,      .databases,    .day_hour,           .day_microsecond,
    .day_minute,          .day_second,       .dec,           .decimal,      .declare,            .default,
    .delayed,             .delete,           .dense_rank,    .desc,         .describe,           .deterministic,
    .distinct,            .distinctrow,      .div,           .double,       .drop,               .dual,
    .each,                .else_,            .elseif,        .empty,        .enclosed,           .escaped,
    .except,              .exists,           .exit,          .explain,      .external,           .false_,
    .fetch,               .first_value,      .float,         .float4,       .float8,             .for_,
    .force,               .foreign,          .from,          .fulltext,     .function,           .generated,
    .get,                 .grant,            .group,         .grouping,     .groups,             .having,
    .high_priority,       .hour_microsecond, .hour_minute,   .hour_second,  .if_,                .ignore,
    .in_,                 .index,            .infile,        .inner,        .inout,              .insensitive,
    .insert,              .int,              .int1,          .int2,         .int3,               .int4,
    .int8,                .integer,          .intersect,     .interval,     .into,               .io_after_gtids,
    .io_before_gtids,     .is,               .iterate,       .join,         .json_table,         .key,
    .keys,                .kill,             .lag,           .last_value,   .lateral,            .lead,
    .leading,             .leave,            .left,          .library,      .like,               .limit,
    .linear,              .lines,            .load,          .localtime,    .localtimestamp,     .lock,
    .long,                .longblob,         .longtext,      .loop,         .low_priority,       .match,
    .maxvalue,            .mediumblob,       .mediumint,     .mediumtext,   .middleint,          .minute_microsecond,
    .minute_second,       .mod,              .modifies,      .natural,      .no_write_to_binlog, .not,
    .nth_value,           .ntile,            .null,          .numeric,      .of,                 .on,
    .optimize,            .optimizer_costs,  .option,        .optionally,   .or_,                .order,
    .out,                 .outer,            .outfile,       .over,         .partition,          .percent_rank,
    .precision,           .primary,          .procedure,     .purge,        .qualify,            .range,
    .rank,                .read,             .read_write,    .reads,        .real,               .recursive,
    .references,          .regexp,           .release,       .rename,       .repeat,             .replace,
    .require,             .resignal,         .restrict,      .return_,      .revoke,             .right,
    .rlike,               .row,              .row_number,    .rows,         .schema,             .schemas,
    .second_microsecond,  .select,           .sensitive,     .separator,    .set,                .show,
    .signal,              .smallint,         .spatial,       .specific,     .sql,                .sql_big_result,
    .sql_calc_found_rows, .sql_small_result, .sqlexception,  .sqlstate,     .sqlwarning,         .ssl,
    .starting,            .stored,           .straight_join, .system,       .table,              .tablesample,
    .terminated,          .then,             .tinyblob,      .tinyint,      .tinytext,           .to,
    .trailing,            .trigger,          .true_,         .undo,         .union_,             .unique,
    .unlock,              .unsigned,         .update,        .usage,        .use,                .using,
    .utc_date,            .utc_time,         .utc_timestamp, .values,       .varbinary,          .varchar,
    .varcharacter,        .varying,          .virtual,       .when,         .where,              .while_,
    .window,              .with,             .write,         .xor,          .year_month,         .zerofill,
};

/// Keywords that may appear in a MySQL type name:
/// the type names themselves (several are
/// reserved) and the UNSIGNED and ZEROFILL
/// attributes.
pub const mysql_type_words = [_]dialect.Keyword{
    .bigint,          .binary,       .bit,                .blob,       .bool,       .boolean,
    .char,            .character,    .date,               .datetime,   .dec,        .decimal,
    .double,          .enum_,        .float,              .int,        .integer,    .json,
    .longblob,        .longtext,     .mediumblob,         .mediumint,  .mediumtext, .national,
    .nchar,           .numeric,      .precision,          .real,       .serial,     .set,
    .smallint,        .text,         .time,               .timestamp,  .tinyblob,   .tinyint,
    .tinytext,        .unsigned,     .varbinary,          .varchar,    .varying,    .year,
    .zerofill,        .geometry,     .point,              .linestring, .polygon,    .multipoint,
    .multilinestring, .multipolygon, .geometrycollection, .signed,     .int1,       .int2,
    .int3,            .int4,         .int8,               .float4,     .float8,     .middleint,
    .long,
};

/// Keywords that stand alone as a MySQL type name.
pub const mysql_type_name_keywords = mysql_type_words;

/// MySQL bare-alias stop keywords: the SQLite set
/// plus the clause words that follow a select
/// item in MySQL (INTO, FOR, LOCK, PROCEDURE,
/// WINDOW, STRAIGHT_JOIN).
pub const mysql_alias_stop = @import("sqlite.zig").sqlite_alias_stop ++
    [_]dialect.Keyword{
        .into,          .for_,   .lock,   .window,    .procedure,
        .straight_join, .union_, .except, .intersect,
    };

/// MySQL table-alias stop keywords: the SQLite
/// set plus the clause and hint words that follow
/// a table primary in MySQL.
pub const mysql_table_alias_stop = @import("sqlite.zig").sqlite_table_alias_stop ++
    [_]dialect.Keyword{
        .for_,          .lock,      .window, .procedure, .into,
        .straight_join, .partition, .use,    .ignore,    .force,
    };

/// Keywords that start join syntax in MySQL.
pub const mysql_join_keywords = [_]dialect.Keyword{
    .cross, .full,          .inner, .left, .natural, .outer,
    .right, .straight_join,
};

/// The MySQL dialect descriptor (MySQL 9.7).
pub const mysql: dialect.Desc = .{
    .mode = .mysql,
    .Hooks = MysqlHooks,
    .pg_ops = false,
    .pg_fragments = false,
    .sqlite_fragments = false,
    .mysql_fragments = true,
    .backtick_names = true,
    .hash_comments = true,
    .mysql_strings = true,
    .mysql_operators = true,
    .dollar_quoting = false,
    .e_strings = false,
    .pg_operator_runs = false,
    .nested_comments = false,
    .bracket_names = false,
    .pg_identifiers = false,
    .question_params = true,
    .named_params = false,
    .dollar_params = false,
    .select_into = false,
    .dml_cte = false,
    .concat_bp = ast.bp.or_,
    .relational_bp = ast.bp.comparison,
    .json_arrow_bp = 85,
    .bit_or_bp = 48,
    .bit_and_bp = 52,
    .shift_bp = 55,
    .bit_xor_bp = 75,
    .unary_minus_bp = 82,
    .pow_right_assoc = false,
    .extra_token_ops = &mysql_token_ops,
    // MySQL bounds expression nesting through its
    // parser stack; the bound here is a resource
    // guard with plain tree-depth accounting,
    // calibrated above ordinary nesting.
    .max_expr_depth = 1000,
    .height_mode = .plain,
    .bare_compound_arms = false,
    .hard_reserved = &mysql_reserved_keywords,
    .reserved_keywords = &mysql_reserved_keywords,
    .col_name_keywords = &.{},
    .type_func_name_keywords = &.{},
    .type_name_keywords = &mysql_type_name_keywords,
    .alias_stop = &mysql_alias_stop,
    .table_alias_stop = &mysql_table_alias_stop,
    .type_words = &mysql_type_words,
    .join_keywords = &mysql_join_keywords,
};
