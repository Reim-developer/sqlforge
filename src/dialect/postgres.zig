//! PostgreSQL dialect plugin.
//!
//! Everything PostgreSQL-specific in the grammar lives
//! here, behind the seam in dialect.zig: the operator
//! table delta, DISTINCT ON, SELECT INTO,
//! data-modifying CTEs, ROLLUP/CUBE/GROUPING SETS, the
//! TABLE command, and FETCH FIRST. This file imports
//! only the seam surface (AST, lexer, diagnostics,
//! memory, and the dialect module); hooks parse through
//! `HookCtx` methods. A test in dialect.zig enforces
//! the isolation mechanically.
//!
//! One descriptor ships: `postgres`, with SELECT
//! INTO and data-modifying CTEs enabled.

const ast = @import("ast");
const dialect = @import("dialect.zig");
const mem = @import("mem");
const Error = dialect.Error;
const SmallVector = mem.SmallVector;

/// PostgreSQL operators merged over the core table.
pub const pg_token_ops = [_]dialect.OpPair{
    .{ .kind = .caret, .op = .pow },
    .{ .kind = .hash_arrow, .op = .json_path },
    .{ .kind = .hash_arrow_text, .op = .json_path_text },
    .{ .kind = .at_gt, .op = .contains },
    .{ .kind = .lt_at, .op = .contained_by },
    .{ .kind = .question, .op = .key_exists },
    .{ .kind = .question_pipe, .op = .key_exists_any },
    .{ .kind = .question_amp, .op = .key_exists_all },
    .{ .kind = .tilde, .op = .regex_match },
    .{ .kind = .tilde_star, .op = .regex_imatch },
    .{ .kind = .bang_tilde, .op = .regex_not_match },
    .{ .kind = .bang_tilde_star, .op = .regex_not_imatch },
    .{ .kind = .caret_at, .op = .starts_with },
    .{ .kind = .at_at, .op = .at_at },
};

/// PostgreSQL hook implementations.
pub const PgHooks = struct {
    /// The TABLE command statement handler.
    pub const statement_handlers = .{
        .{ .table, &stmtTable },
    };

    fn stmtTable(ctx: anytype) Error!ast.Statement {
        const q = try ctx.parseQuery();
        return .{ .span = q.span, .kind = .{ .query = q } };
    }

    pub fn parseDistinct(ctx: anytype, _: *ast.SelectCore) Error!ast.SelectCore.Distinct {
        if (ctx.eatKw(.distinct)) {
            if (ctx.eatKw(.on)) {
                _ = try ctx.expect(.lparen, "'('");
                const exprs = try ctx.parseParenExprList(2);
                // DISTINCT ON () is a syntax error in
                // PostgreSQL; the empty list also has
                // no printed form.
                if (exprs.len == 0) {
                    return ctx.fail(.expected_expression, "DISTINCT ON expression");
                }
                return .{ .distinct_on = exprs };
            }
            return .distinct;
        }
        _ = ctx.eatKw(.all);
        return .all;
    }

    pub fn afterSelectList(ctx: anytype, core: *ast.SelectCore) Error!void {
        if (!@TypeOf(ctx.*).desc.select_into) return;
        if (!ctx.atKw(.into)) return;
        const start = ctx.advance();
        var into: ast.SelectCore.IntoTarget = .{
            .span = start.span,
            .name = undefined,
        };
        if (ctx.eatKw(.global)) {
            into.scope = .global;
        } else if (ctx.eatKw(.local)) {
            into.scope = .local;
        }
        if (ctx.eatKw(.temp) or ctx.eatWord("temporary")) {
            into.temp = true;
        } else if (into.scope != .none) {
            // GLOBAL and LOCAL require TEMP or
            // TEMPORARY in PostgreSQL.
            return ctx.fail(.unexpected_token, "TEMP or TEMPORARY");
        } else if (ctx.eatWord("unlogged")) {
            into.unlogged = true;
        }
        _ = ctx.eatKw(.table);
        into.name = try ctx.parseQualifiedName();
        into.span = start.span.join(into.name.span);
        core.into = into;
    }

    pub fn parseCteBody(ctx: anytype) Error!ast.Cte.Body {
        if (!@TypeOf(ctx.*).desc.dml_cte) {
            return .{ .query = try ctx.parseQuery() };
        }
        var with: ?ast.With = null;
        if (ctx.atKw(.with)) with = try ctx.parseWith();
        const kw = ctx.curKw() orelse return .{ .query = try ctx.parseQuery() };
        switch (kw) {
            .insert => {
                const stmt = try ctx.parseInsert(with, false);
                return .{ .insert = stmt.kind.insert };
            },
            .update => {
                const stmt = try ctx.parseUpdate(with);
                return .{ .update = stmt.kind.update };
            },
            .delete => {
                const stmt = try ctx.parseDelete(with);
                return .{ .delete = stmt.kind.delete };
            },
            .merge => {
                // PostgreSQL parses MERGE in WITH
                // and rejects it semantically; the
                // checker reports the verdict.
                const stmt = try ctx.parseMerge(with);
                return .{ .merge = stmt.kind.merge };
            },
            else => {
                if (with) |w| return .{ .query = try ctx.parseQueryWith(w) };
                return .{ .query = try ctx.parseQuery() };
            },
        }
    }

    pub fn tryParseGroupItem(ctx: anytype) Error!?ast.GroupItem {
        if (ctx.atKw(.rollup) and ctx.peek(1).kind == .lparen) {
            _ = ctx.advance();
            _ = try ctx.expect(.lparen, "'('");
            return .{ .rollup = try ctx.parseParenExprList(4) };
        }
        if (ctx.atKw(.cube) and ctx.peek(1).kind == .lparen) {
            _ = ctx.advance();
            _ = try ctx.expect(.lparen, "'('");
            return .{ .cube = try ctx.parseParenExprList(4) };
        }
        if (ctx.atKw(.grouping) and ctx.peekKw(1) == .sets) {
            _ = ctx.advance();
            _ = try ctx.expectKw(.sets, "SETS");
            _ = try ctx.expect(.lparen, "'('");
            const items = try ctx.parseGroupItemList();
            _ = try ctx.expect(.rparen, "')'");
            return .{ .grouping_sets = items };
        }
        if (ctx.at(.lparen) and ctx.peek(1).kind == .rparen) {
            _ = ctx.advance();
            _ = ctx.advance();
            return .empty;
        }
        return null;
    }

    pub fn tryParseTableCommand(ctx: anytype) Error!?*ast.QueryBody {
        if (!ctx.atKw(.table)) return null;
        // TABLE name is SELECT * FROM name. ONLY and the
        // inheritance star carry no AST distinction here.
        const start = ctx.advance();
        _ = ctx.eatKw(.only);
        const name = try ctx.parseQualifiedName();
        _ = ctx.eat(.star);
        var items: SmallVector(ast.SelectItem, 4) = .{};
        try items.append(ctx.arena(), .{ .span = name.span, .kind = .star });
        var from: SmallVector(ast.TableExpr, 2) = .{};
        try from.append(ctx.arena(), .{
            .span = name.span,
            .kind = .{ .table = .{ .name = name, .alias = null } },
        });
        const core: ast.SelectCore = .{
            .span = start.span.join(name.span),
            .distinct = .all,
            .items = items,
            .from = from,
        };
        return try ctx.create(ast.QueryBody, .{
            .span = core.span,
            .kind = .{ .select = core },
        });
    }

    pub fn tryParseFetch(ctx: anytype, limit: *ast.Limit) Error!bool {
        if (!ctx.atKw(.fetch)) return false;
        const start = ctx.advance();
        if (!ctx.eatKw(.first) and !ctx.eatKw(.next))
            return ctx.fail(.unexpected_token, "FIRST or NEXT");
        if (ctx.atKw(.row) or ctx.atKw(.rows)) {
            limit.count = try ctx.makeExpr(ctx.cur().span, .{ .literal = .{ .number = "1" } });
        } else {
            limit.count = try ctx.parseExpr();
        }
        if (!ctx.eatKw(.row) and !ctx.eatKw(.rows))
            return ctx.fail(.unexpected_token, "ROW or ROWS");
        if (ctx.eatKw(.with)) {
            _ = try ctx.expectKw(.ties, "TIES");
            limit.with_ties = true;
        } else {
            _ = try ctx.expectKw(.only, "ONLY");
        }
        limit.span = start.span.join(limit.count.?.span);
        return true;
    }
};

/// PostgreSQL keyword name classes, calibrated
/// against PostgreSQL 19.0 (`pg_get_keywords()`).
/// Reserved keywords are no bare identifier except
/// as a column label; col-name keywords may name a
/// column or table but not a function or type;
/// type/function-name keywords may name a function
/// or type but not a column or table. Unreserved
/// keywords (ADD, ALTER, DELETE, INDEX, SET, ...)
/// and ordinary words stand in every name position.
pub const pg_reserved_keywords = [_]dialect.Keyword{
    .all,        .analyse,         .analyze,      .and_,         .any,          .array,             .as,           .asc,
    .asymmetric, .both,            .case,         .cast,         .check,        .collate,           .column,       .constraint,
    .create,     .current_catalog, .current_date, .current_role, .current_time, .current_timestamp, .current_user, .default,
    .deferrable, .desc,            .distinct,     .do,           .else_,        .end,               .except,       .false_,
    .fetch,      .for_,            .foreign,      .from,         .grant,        .group,             .having,       .in_,
    .initially,  .intersect,       .into,         .lateral,      .leading,      .limit,             .localtime,    .localtimestamp,
    .not,        .null,            .offset,       .on,           .only,         .or_,               .order,        .placing,
    .primary,    .references,      .returning,    .select,       .session_user, .some,              .symmetric,    .system_user,
    .table,      .then,            .to,           .trailing,     .true_,        .union_,            .unique,       .user,
    .using,      .variadic,        .when,         .where,        .window,       .with,
};

pub const pg_col_name_keywords = [_]dialect.Keyword{
    .between,     .bigint,        .bit,            .boolean,       .char,        .character,      .coalesce,
    .dec,         .decimal,       .exists,         .extract,       .float,       .greatest,       .grouping,
    .inout,       .int,           .integer,        .interval,      .json,        .json_array,     .json_arrayagg,
    .json_exists, .json_object,   .json_objectagg, .json_query,    .json_scalar, .json_serialize, .json_table,
    .json_value,  .least,         .merge_action,   .national,      .nchar,       .none,           .normalize,
    .nullif,      .numeric,       .out,            .overlay,       .position,    .precision,      .real,
    .row,         .setof,         .smallint,       .substring,     .time,        .timestamp,      .treat,
    .trim,        .values,        .varchar,        .xmlattributes, .xmlconcat,   .xmlelement,     .xmlexists,
    .xmlforest,   .xmlnamespaces, .xmlparse,       .xmlpi,         .xmlroot,     .xmlserialize,   .xmltable,
};

pub const pg_type_func_name_keywords = [_]dialect.Keyword{
    .authorization,  .binary,      .collation, .concurrently, .cross,
    .current_schema, .freeze,      .full,      .ilike,        .inner,
    .is,             .isnull,      .join,      .left,         .like,
    .natural,        .notnull,     .outer,     .overlaps,     .right,
    .similar,        .tablesample, .verbose,
};

/// PostgreSQL hard-reserved keywords for strict
/// (column-identifier) name positions: the
/// reserved and type/function-name classes.
/// Col-name and unreserved keywords fall back to
/// identifiers there, so ADD and BETWEEN name
/// columns while LEFT and SELECT do not.
pub const pg_hard_reserved = pg_reserved_keywords ++
    pg_type_func_name_keywords;

/// Keywords that may appear in a PostgreSQL type
/// name: WITH and WITHOUT (TIMESTAMP WITH TIME
/// ZONE), TO (INTERVAL YEAR TO MONTH), the
/// col-name keywords that are type names (INT,
/// TIMESTAMP, VARCHAR, ...), and the
/// type/function-name class (BINARY, LEFT, ...).
/// Col-name keywords that are not type names
/// (BETWEEN, EXTRACT, COALESCE, ...) end a type
/// name, so `x::int BETWEEN 1 AND 2` keeps its
/// operator.
pub const pg_type_words = @import("sqlite.zig").sqlite_type_words ++
    [_]dialect.Keyword{
        .to,        .bigint,    .bit,      .boolean,
        .char,      .character, .dec,      .decimal,
        .float,     .int,       .integer,  .interval,
        .json,      .national,  .nchar,    .numeric,
        .precision, .real,      .smallint, .time,
        .timestamp, .varchar,   .date,     .text,
        .xml,       .name,      .bool,     .point,
        .hour,      .minute,    .second,   .year,
        .month,     .day,       .xid,      .float4,
        .float8,    .int2,      .int4,     .int8,
    } ++ pg_type_func_name_keywords;

/// Keywords that stand alone as a PostgreSQL
/// type name: the col-name type names and the
/// type/function-name class.
pub const pg_type_name_keywords = [_]dialect.Keyword{
    .bigint, .bit,      .boolean, .char,      .character, .dec,   .decimal,
    .float,  .int,      .integer, .interval,  .json,      .nchar, .numeric,
    .real,   .smallint, .time,    .timestamp, .varchar,
} ++ pg_type_func_name_keywords;

/// PostgreSQL bare-alias stop keywords: the SQLite
/// set plus WITH, CREATE, and FETCH. CREATE is
/// reserved in PostgreSQL and starts the next
/// element of a CREATE SCHEMA element list, so it
/// never reads as a bare alias there. FETCH starts
/// the FETCH FIRST clause after a select list with
/// no FROM or ORDER BY.
pub const pg_alias_stop = @import("sqlite.zig").sqlite_alias_stop ++
    [_]dialect.Keyword{ .with, .create, .fetch };

/// PostgreSQL table-alias stop keywords: the
/// SQLite set plus CREATE, for the same reason,
/// and the query-extension clause words that
/// follow a table primary or end a FROM clause:
/// FOR (locking), TABLESAMPLE, and WINDOW.
/// Each remains an alias after AS where
/// PostgreSQL allows one; TABLESAMPLE is a
/// type/function-name keyword, so AS TABLESAMPLE
/// rejects through the hard-reserved table.
pub const pg_table_alias_stop = @import("sqlite.zig").sqlite_table_alias_stop ++
    [_]dialect.Keyword{ .create, .for_, .tablesample, .window };

/// Explicit PostgreSQL mode.
pub const postgres: dialect.Desc = .{
    .mode = .postgres,
    .Hooks = PgHooks,
    .pg_ops = true,
    .pg_fragments = true,
    .sqlite_fragments = false,
    .mysql_fragments = false,
    .backtick_names = false,
    .hash_comments = false,
    .mysql_strings = false,
    .mysql_operators = false,
    .dollar_quoting = true,
    .e_strings = true,
    .pg_operator_runs = true,
    .nested_comments = true,
    .bracket_names = false,
    .pg_identifiers = true,
    .question_params = false,
    .named_params = false,
    .dollar_params = true,
    .select_into = true,
    .dml_cte = true,
    .concat_bp = 45,
    .relational_bp = ast.bp.comparison,
    .json_arrow_bp = 45,
    .bit_or_bp = ast.bp.bitwise,
    .bit_and_bp = ast.bp.bitwise,
    .shift_bp = ast.bp.bitwise,
    .bit_xor_bp = ast.bp.pow,
    .unary_minus_bp = 70,
    .pow_right_assoc = false,
    .extra_token_ops = &pg_token_ops,
    // PostgreSQL has no grammar-level expression
    // depth bound; its parser rejects only through
    // the stack-depth resource limit (default
    // max_stack_depth), which accepts several
    // thousand nested calls, operators, and CASE
    // forms. The bound here is a resource guard
    // calibrated above those default-stack
    // acceptances, with plain tree-depth
    // accounting; traversal stack use is constant
    // in depth, so the guard bounds memory, not
    // call stack.
    .max_expr_depth = 8192,
    .height_mode = .plain,
    .bare_compound_arms = false,
    // Keyword tables: the PostgreSQL name classes
    // above. WITH is reserved in PostgreSQL
    // (CREATE TABLE foo (with baz) is a syntax
    // error) and cannot be a bare alias;
    // ORDINALITY is unreserved and remains an
    // ordinary identifier.
    .hard_reserved = &pg_hard_reserved,
    .reserved_keywords = &pg_reserved_keywords,
    .col_name_keywords = &pg_col_name_keywords,
    .type_func_name_keywords = &pg_type_func_name_keywords,
    .type_name_keywords = &pg_type_name_keywords,
    .alias_stop = &pg_alias_stop,
    .table_alias_stop = &pg_table_alias_stop,
    .type_words = &pg_type_words,
    .join_keywords = &@import("sqlite.zig").sqlite_join_keywords,
};
