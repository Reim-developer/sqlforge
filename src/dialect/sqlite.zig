//! SQLite, the base dialect.
//!
//! The core grammar is SQLite-shaped, so the base hooks
//! are the plain forms: DISTINCT without ON, query-only
//! CTE bodies, expression-only GROUP BY items, no TABLE
//! command, no FETCH clause. PostgreSQL constructs live
//! in the plugin (postgres.zig) behind the same hooks.

const ast = @import("ast");
const dialect = @import("dialect.zig");
const Error = dialect.Error;

/// Base (SQLite) hook implementations.
pub const BaseHooks = struct {
    /// No extra statement handlers: the core dispatch
    /// table covers the SQLite statement set.
    pub const statement_handlers = .{};

    pub fn parseDistinct(ctx: anytype, _: *ast.SelectCore) Error!ast.SelectCore.Distinct {
        if (ctx.eatKw(.distinct)) return .distinct;
        _ = ctx.eatKw(.all);
        return .all;
    }

    pub fn afterSelectList(_: anytype, _: *ast.SelectCore) Error!void {}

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

/// Keywords that can never be a bare identifier:
/// SQLite's reserved set. Every other keyword falls
/// back to an identifier in name positions (SQLite's
/// %fallback mechanism), so "SELECT end FROM t" names
/// a column while "SELECT select FROM t" is a syntax
/// error.
pub const sqlite_hard_reserved = [_]dialect.Keyword{ .add, .all, .alter, .and_, .as, .autoincrement, .between, .case, .check, .collate, .commit, .constraint, .create, .default, .deferrable, .delete, .distinct, .drop, .else_, .escape, .except, .exists, .foreign, .from, .group, .having, .in_, .index, .insert, .intersect, .into, .is, .isnull, .join, .limit, .not, .notnull, .nothing, .null, .on, .or_, .order, .primary, .references, .returning, .select, .set, .table, .then, .to, .transaction, .union_, .unique, .update, .using, .values, .when, .where };

/// Keywords that can never be a bare select-item alias.
pub const sqlite_alias_stop = [_]dialect.Keyword{ .from, .where, .having, .union_, .intersect, .except, .returning, .values, .join, .inner, .left, .right, .full, .cross, .natural, .on, .using, .into, .set, .distinct, .all, .when, .then, .else_, .or_, .and_, .not, .is, .isnull, .notnull, .between, .in_, .like, .glob, .regexp, .match, .escape, .collate, .exists, .case };

/// Keywords that can never be a bare table alias.
pub const sqlite_table_alias_stop = [_]dialect.Keyword{ .where, .group, .order, .having, .limit, .offset, .union_, .intersect, .except, .join, .inner, .left, .right, .full, .cross, .natural, .on, .using, .fetch, .returning, .values, .indexed, .not, .with, .set, .from };

/// Keywords that may appear inside a type name.
pub const sqlite_type_words = [_]dialect.Keyword{ .with, .without };

/// Keywords that start join syntax.
pub const sqlite_join_keywords = [_]dialect.Keyword{ .cross, .full, .indexed, .inner, .left, .natural, .outer, .right };

/// The SQLite dialect descriptor.
pub const sqlite: dialect.Desc = .{
    .mode = .sqlite,
    .Hooks = BaseHooks,
    .pg_ops = false,
    .pg_fragments = false,
    .sqlite_fragments = true,
    .mysql_fragments = false,
    .backtick_names = true,
    .hash_comments = false,
    .mysql_strings = false,
    .mysql_operators = false,
    .dollar_quoting = false,
    .e_strings = false,
    .pg_operator_runs = false,
    .nested_comments = false,
    .bracket_names = true,
    .pg_identifiers = false,
    .question_params = true,
    .named_params = true,
    .dollar_params = true,
    .select_into = false,
    .dml_cte = false,
    .concat_bp = ast.bp.concat,
    .relational_bp = ast.bp.relational,
    .json_arrow_bp = ast.bp.concat,
    .bit_or_bp = ast.bp.bitwise,
    .bit_and_bp = ast.bp.bitwise,
    .shift_bp = ast.bp.bitwise,
    .bit_xor_bp = ast.bp.pow,
    .unary_minus_bp = ast.bp.unary_operand,
    .pow_right_assoc = true,
    .extra_token_ops = &.{},
    .max_expr_depth = 1000,
    .height_mode = .sqlite_accumulating,
    .bare_compound_arms = true,
    .hard_reserved = &sqlite_hard_reserved,
    // SQLite has no keyword name classes; the
    // hard-reserved set alone decides name
    // positions (the %fallback mechanism).
    .reserved_keywords = &.{},
    .col_name_keywords = &.{},
    .type_func_name_keywords = &.{},
    .type_name_keywords = &.{},
    .alias_stop = &sqlite_alias_stop,
    .table_alias_stop = &sqlite_table_alias_stop,
    .type_words = &sqlite_type_words,
    .join_keywords = &sqlite_join_keywords,
};
