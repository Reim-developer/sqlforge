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

    pub fn parseDistinct(ctx: anytype) Error!ast.SelectCore.Distinct {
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

/// The SQLite dialect descriptor.
pub const sqlite: dialect.Desc = .{
    .mode = .sqlite,
    .Hooks = BaseHooks,
    .pg_ops = false,
    .pg_fragments = false,
    .sqlite_fragments = true,
    .dollar_quoting = false,
    .e_strings = false,
    .pg_operator_runs = false,
    .nested_comments = false,
    .bracket_names = true,
    .question_params = true,
    .named_params = true,
    .dollar_params = true,
    .select_into = false,
    .dml_cte = false,
    .concat_bp = ast.bp.concat,
    .json_arrow_bp = ast.bp.concat,
    .unary_minus_bp = ast.bp.unary_operand,
    .pow_right_assoc = true,
    .extra_token_ops = &.{},
    .max_expr_depth = 1000,
    .height_mode = .sqlite_accumulating,
    .bare_compound_arms = true,
};
