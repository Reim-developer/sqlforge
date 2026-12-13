//! User functions and procedures (PostgreSQL
//! `CREATE FUNCTION` / `CREATE PROCEDURE`):
//! registration, signature identity, overload
//! resolution at call sites, and ALTER / DROP
//! validation. Function bodies are opaque to the
//! checker and reported unchecked; signatures,
//! defaults, and call verdicts are decided as
//! PostgreSQL decides them at CREATE and at
//! prepare time.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const objects_mod = @import("objects.zig");
const pg_catalog = @import("pg_catalog.zig");

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const TypeClass = model.TypeClass;
const CheckError = context_mod.CheckError;
const ExprInfo = context_mod.ExprInfo;

/// Identity argument types of a function: IN,
/// INOUT, and VARIADIC parameters in order.
pub fn identityParams(
    self: anytype,
    params: []const model.FunctionParam,
) CheckError![]const []const u8 {
    var out: SmallVector([]const u8, 4) = .{};
    for (params) |param| {
        if (param.mode == .out) continue;
        try out.append(self.alloc, param.type_id);
    }
    return self.finish([]const u8, 4, &out);
}

fn identityEql(a: []const []const u8, b: []const []const u8) bool {
    if (a.len != b.len) return false;
    for (a, b) |x, y| {
        if (!std.mem.eql(u8, x, y)) return false;
    }
    return true;
}

/// The index of the modeled function with this
/// name, schema, and identity, if any.
pub fn findFunctionIndex(
    self: anytype,
    key: []const u8,
    schema_key: []const u8,
    identity: []const []const u8,
) CheckError!?usize {
    for (self.functions, 0..) |*candidate, i| {
        if (!std.mem.eql(u8, candidate.key, key)) continue;
        if (!std.mem.eql(u8, candidate.schema_key, schema_key)) continue;
        const candidate_identity = try self.identityParams(candidate.params);
        if (identityEql(candidate_identity, identity)) return i;
    }
    return null;
}

const languages = [_][]const u8{ "sql", "plpgsql", "c", "internal" };

/// Validate CREATE FUNCTION / PROCEDURE and
/// return the record plus the index it replaces
/// under OR REPLACE, when one exists.
pub const CreateFunctionOutcome = struct {
    record: model.UserFunction,
    replaces: ?usize = null,
};

pub fn checkCreateFunction(
    self: anytype,
    cf: *const ast.CreateFunction,
) CheckError!?CreateFunctionOutcome {
    const parts = cf.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    const schema_key = (try self.objectSchemaKey(cf.name)) orelse return null;

    var params: SmallVector(model.FunctionParam, 4) = .{};
    var shell_in_signature = false;
    var saw_default = false;
    var variadic_count: usize = 0;
    for (cf.args.constItems(), 0..) |arg, arg_index| {
        const ti = try self.typeNameInfo(arg.type_name, .function_signature);
        if (ti.shell) shell_in_signature = true;
        const mode: @FieldType(model.FunctionParam, "mode") = switch (arg.mode) {
            .in => .in,
            .out => .out,
            .inout => .inout,
            .variadic => .variadic,
        };
        if (mode == .variadic) {
            variadic_count += 1;
            if (arg_index != cf.args.len - 1) {
                try self.fail(arg.span, .constraint_violation, display, "VARIADIC parameter must be the last parameter", .{});
            }
            if (ti.class != .array) {
                try self.fail(arg.span, .constraint_violation, display, "VARIADIC parameter must be an array type", .{});
            }
        }
        var param_name: []const u8 = "";
        var param_key: []const u8 = "";
        if (arg.name) |name| {
            param_name = self.nameText(name);
            param_key = try self.nameKey(name);
            for (params.constItems()) |existing| {
                if (existing.key.len > 0 and std.mem.eql(u8, existing.key, param_key)) {
                    try self.fail(arg.span, .duplicate_column, param_name, "parameter name used more than once: {s}", .{param_name});
                }
            }
        }
        if (mode != .out) {
            if (arg.default != null) {
                saw_default = true;
            } else if (saw_default and mode != .variadic) {
                try self.fail(arg.span, .constraint_violation, display, "input parameters after one with a default value must also have defaults", .{});
            }
        }
        if (arg.default) |default_expr| {
            if (mode == .out) {
                try self.fail(arg.span, .constraint_violation, display, "OUT parameter cannot have a default", .{});
            }
            const scope = try self.newScope(null);
            const info = try self.checkExpr(default_expr, scope, .{
                .allow_agg = false,
                .allow_window = false,
                .allow_set_returning = false,
            });
            const target: context_mod.ColInfo = .{
                .name = param_name,
                .key = param_key,
                .class = ti.class,
                .nullable = true,
                .declared = ti.declared,
                .element_class = ti.element_class,
                .type_key = ti.type_key,
                .type_schema_key = ti.type_schema_key,
            };
            try self.checkAssignable(arg.span, &target, info, false);
        }
        try params.append(self.alloc, .{
            .name = param_name,
            .key = param_key,
            .mode = mode,
            .class = ti.class,
            .element_class = ti.element_class,
            .declared = ti.declared,
            .type_id = ti.type_id,
            .has_default = arg.default != null,
        });
    }
    if (variadic_count > 1) {
        try self.fail(cf.span, .constraint_violation, display, "only one VARIADIC parameter is allowed", .{});
    }

    var record: model.UserFunction = .{
        .name = display,
        .key = key,
        .schema_key = schema_key,
        .procedure = cf.procedure,
        .params = try self.finish(model.FunctionParam, 4, &params),
    };

    // OUT parameters form the result record when
    // no RETURNS clause overrides it.
    var out_columns: SmallVector(model.Column, 4) = .{};
    for (record.params) |param| {
        if (param.mode != .out and param.mode != .inout) continue;
        try out_columns.append(self.alloc, .{
            .name = param.name,
            .key = param.key,
            .declared = param.declared,
            .class = param.class,
            .element_class = param.element_class,
        });
    }

    if (cf.procedure) {
        if (cf.returns != null) {
            try self.fail(cf.span, .constraint_violation, display, "procedure cannot have a RETURNS clause", .{});
        }
        record.return_declared = "void";
        record.return_type_id = "void";
        record.return_class = .other;
    } else if (cf.returns) |returns| {
        switch (returns) {
            .type => |ty| {
                const ti = try self.typeNameInfo(ty, .function_signature);
                if (ti.shell) shell_in_signature = true;
                record.return_class = ti.class;
                record.return_element_class = ti.element_class;
                record.return_declared = ti.declared;
                record.return_type_id = ti.type_id;
            },
            .setof => |ty| {
                const ti = try self.typeNameInfo(ty, .function_signature);
                if (ti.shell) shell_in_signature = true;
                record.return_class = ti.class;
                record.return_element_class = ti.element_class;
                record.return_declared = ti.declared;
                record.return_type_id = ti.type_id;
                record.returns_setof = true;
            },
            .table => |columns| {
                record.return_declared = "record";
                record.return_type_id = "record";
                record.return_class = .other;
                record.returns_setof = true;
                var table_columns: SmallVector(model.Column, 4) = .{};
                for (columns.constItems()) |column| {
                    const column_key = try self.nameKey(column.name);
                    for (table_columns.constItems()) |existing| {
                        if (std.mem.eql(u8, existing.key, column_key)) {
                            try self.fail(column.span, .duplicate_column, self.nameText(column.name), "parameter name used more than once: {s}", .{self.nameText(column.name)});
                        }
                    }
                    for (record.params) |param| {
                        if (param.key.len > 0 and std.mem.eql(u8, param.key, column_key)) {
                            try self.fail(column.span, .duplicate_column, self.nameText(column.name), "parameter name used more than once: {s}", .{self.nameText(column.name)});
                        }
                    }
                    const ti = try self.typeNameInfo(column.type_name, .column);
                    try table_columns.append(self.alloc, .{
                        .name = self.nameText(column.name),
                        .key = column_key,
                        .declared = ti.declared,
                        .class = ti.class,
                        .element_class = ti.element_class,
                        .type_key = ti.type_key,
                        .type_schema_key = ti.type_schema_key,
                    });
                }
                record.returns_table = try self.finish(model.Column, 4, &table_columns);
            },
        }
    } else if (out_columns.len > 0) {
        record.return_declared = "record";
        record.return_type_id = "record";
        record.return_class = .other;
    } else {
        try self.fail(cf.span, .constraint_violation, display, "function result type must be specified", .{});
        return null;
    }
    if (record.returns_table.len == 0 and out_columns.len > 0 and
        std.mem.eql(u8, record.return_declared, "record"))
    {
        record.returns_table = try self.finish(model.Column, 4, &out_columns);
    }

    // Options.
    const options = cf.options;
    var language_key: []const u8 = "";
    if (options.language) |language| {
        language_key = try self.nameKey(language);
        var known = self.languageKnown(language_key);
        for (languages) |name| {
            if (std.mem.eql(u8, name, language_key)) known = true;
        }
        if (!known) {
            try self.fail(language.span, .constraint_violation, self.nameText(language), "language does not exist: {s}", .{self.nameText(language)});
            return null;
        }
    }
    record.language_key = language_key;
    // A shell type in the signature is admitted
    // only for a language whose implementation is
    // outside the database: SQL and PL/pgSQL
    // functions cannot accept or return one.
    if (shell_in_signature and
        (std.mem.eql(u8, language_key, "sql") or
            std.mem.eql(u8, language_key, "plpgsql")))
    {
        try self.fail(cf.span, .constraint_violation, display, "function cannot accept or return a shell type: {s}", .{display});
    }
    if (options.volatility) |volatility| {
        record.volatility = switch (volatility) {
            .immutable => .immutable,
            .stable => .stable,
            .volatile_ => .volatile_,
        };
    }
    if (options.strictness) |strictness| {
        record.strict = strictness == .strict;
    }
    if (options.cost) |cost| {
        const value = std.fmt.parseFloat(f64, cost) catch 0;
        if (value <= 0) {
            try self.fail(cf.span, .constraint_violation, display, "COST must be positive", .{});
        }
    }
    if (options.rows) |rows| {
        const value = std.fmt.parseFloat(f64, rows) catch 0;
        if (!record.returns_setof) {
            try self.fail(cf.span, .constraint_violation, display, "ROWS is not applicable when function does not return a set", .{});
        } else if (value <= 0) {
            try self.fail(cf.span, .constraint_violation, display, "ROWS must be positive", .{});
        }
    }
    if (options.support) |support| {
        const support_parts = support.parts.constItems();
        const support_key = try self.nameKey(support_parts[support_parts.len - 1]);
        const in_catalog = pg_catalog.lookupFunctions(support_key).len > 0;
        const in_model = blk: {
            for (self.functions) |candidate| {
                if (std.mem.eql(u8, candidate.key, support_key)) break :blk true;
            }
            break :blk false;
        };
        if (!in_catalog and !in_model) {
            try self.fail(support.span, .unknown_function, self.nameText(support_parts[support_parts.len - 1]), "function does not exist: {s}", .{self.nameText(support_parts[support_parts.len - 1])});
        }
    }
    for (options.transform.constItems()) |ty| {
        _ = try self.typeNameInfo(ty, .cast);
    }
    if (options.window) {
        try self.noteUnchecked(cf.span, "window function definition");
    }
    if (options.body != null) {
        // Bodies are opaque: SQL and PL/pgSQL body
        // validation is outside the modeled
        // surface, reported unchecked.
        try self.noteUnchecked(cf.span, if (cf.procedure)
            "procedure body"
        else
            "function body");
    }
    if (std.mem.eql(u8, record.return_declared, "trigger") and
        std.mem.eql(u8, language_key, "sql"))
    {
        try self.fail(cf.span, .constraint_violation, display, "SQL functions cannot return type trigger", .{});
    }

    // Duplicate identity and OR REPLACE rules.
    const identity = try self.identityParams(record.params);
    const existing_index = try self.findFunctionIndex(key, schema_key, identity);
    if (existing_index) |index| {
        const existing = self.functions[index];
        if (!cf.or_replace) {
            try self.fail(cf.name.span, .duplicate_object, display, "function already exists with same argument types: {s}", .{display});
            return null;
        }
        if (existing.procedure != record.procedure or
            !std.mem.eql(u8, existing.return_type_id, record.return_type_id) or
            existing.returns_setof != record.returns_setof or
            existing.returns_table.len != record.returns_table.len)
        {
            try self.fail(cf.name.span, .constraint_violation, display, "cannot change return type of existing function: {s}", .{display});
            return null;
        }
        for (existing.returns_table, record.returns_table) |old_column, new_column| {
            if (!std.mem.eql(u8, old_column.key, new_column.key) or
                old_column.class != new_column.class)
            {
                try self.fail(cf.name.span, .constraint_violation, display, "cannot change return type of existing function: {s}", .{display});
                return null;
            }
        }
        try self.recordResolution(cf.name.span, .function, .resolved, display, "", 0);
        return .{ .record = record, .replaces = index };
    }
    try self.recordResolution(cf.name.span, .function, .resolved, display, "", 0);
    return .{ .record = record };
}

/// The outcome of matching a call against the
/// modeled user functions of one name.
pub const UserFnMatch = union(enum) {
    matched: Matched,
    none,
    ambiguous,
    /// The only match is a procedure, which
    /// cannot be called as a function.
    procedure: *const model.UserFunction,

    pub const Matched = struct {
        function: *const model.UserFunction,
        score: i32,
    };
};

fn argScore(param: TypeClass, arg: ExprInfo) i32 {
    if (param == .any) return 0;
    if (arg.class == .any or arg.is_param or context_mod.isNullLiteral(arg)) return 1;
    if (arg.literal != null and arg.literal.?.is_string) return 2;
    if (arg.class == param) return 4;
    if (arg.class.isNumericFamily() and param.isNumericFamily()) return 3;
    if ((param == .money and arg.class.isNumericFamily()) or
        (arg.class == .money and param.isNumericFamily())) return 3;
    return 2;
}

/// Score one candidate against a call, or null
/// when it cannot accept the arguments. Named
/// notation, defaults, and a trailing VARIADIC
/// parameter follow PostgreSQL: a variadic
/// parameter needs at least one element unless
/// it carries a default.
fn scoreCandidate(
    self: anytype,
    candidate: *const model.UserFunction,
    args: []const ExprInfo,
    arg_names: []const ?[]const u8,
    variadic_last: bool,
) ?i32 {
    var identity: [128]*const model.FunctionParam = undefined;
    var identity_len: usize = 0;
    for (candidate.params) |*param| {
        if (param.mode == .out) continue;
        if (identity_len >= identity.len) return null;
        identity[identity_len] = param;
        identity_len += 1;
    }
    const params = identity[0..identity_len];
    const variadic = params.len > 0 and params[params.len - 1].mode == .variadic;
    const fixed_len = if (variadic) params.len - 1 else params.len;
    var seen: [128]bool = @splat(false);
    var positional: usize = 0;
    var variadic_supplied: usize = 0;
    var score: i32 = 0;
    for (args, 0..) |arg, i| {
        var index: usize = undefined;
        if (arg_names[i]) |arg_name| {
            index = params.len + 1;
            for (params, 0..) |param, pi| {
                if (param.key.len > 0 and std.mem.eql(u8, param.key, arg_name)) {
                    index = pi;
                    break;
                }
            }
            if (index == params.len + 1) return null;
        } else {
            index = positional;
            positional += 1;
        }
        if (variadic_last and i == args.len - 1 and variadic and
            index >= fixed_len)
        {
            // VARIADIC array argument fills the
            // variadic parameter as one array.
            const param = params[params.len - 1];
            if (!self.argCompat(param.class, param.element_class, arg))
                return null;
            variadic_supplied += 1;
            score += argScore(param.class, arg);
        } else if (index < fixed_len) {
            if (seen[index]) return null;
            seen[index] = true;
            const param = params[index];
            // A value of the parameter's own user
            // type matches exactly; argCompat only
            // models catalog parameter classes.
            const same_user_type = arg.type_key.len > 0 and
                param.type_id.len > arg.type_key.len and
                std.mem.endsWith(u8, param.type_id, arg.type_key) and
                param.type_id[param.type_id.len - arg.type_key.len - 1] == '.';
            if (!same_user_type and
                !self.argCompat(param.class, param.element_class, arg)) return null;
            // A user-typed parameter rejects a
            // string literal outside its type, as
            // the catalog matcher cannot decide.
            if (arg.literal != null and arg.literal.?.is_string and
                param.type_id.len > 0)
            {
                if (std.mem.indexOfScalar(u8, param.type_id, '.')) |dot| {
                    if (self.findTypeIn(param.type_id[dot + 1 ..], param.type_id[0..dot], false)) |ty| {
                        if (!self.userTypeLiteralValid(ty, arg.literal.?.text)) return null;
                    }
                }
            }
            score += argScore(param.class, arg);
        } else if (variadic) {
            const param = params[params.len - 1];
            // The variadic parameter's element class
            // is the array element class.
            if (!self.argCompat(param.element_class, .any, arg)) return null;
            variadic_supplied += 1;
            score += argScore(param.element_class, arg);
        } else {
            return null;
        }
    }
    for (params[0..fixed_len], 0..) |param, pi| {
        if (!seen[pi] and !param.has_default) return null;
    }
    if (variadic and variadic_supplied == 0 and
        !params[params.len - 1].has_default) return null;
    return score;
}

/// Match a call against modeled user functions.
/// `schema_key` is null for an unqualified call
/// (main and default schemas; temporary
/// functions are not searched), or the
/// normalized qualifier schema.
pub fn matchUserFunction(
    self: anytype,
    key: []const u8,
    schema_key: ?[]const u8,
    args: []const ExprInfo,
    arg_names: []const ?[]const u8,
    variadic_last: bool,
) UserFnMatch {
    return matchRoutine(self, key, schema_key, args, arg_names, variadic_last, false);
}

/// Match a CALL against modeled procedures. The
/// outcome mirrors `matchUserFunction` with the
/// kinds exchanged: `matched` is a procedure and
/// `procedure` carries the function that matched
/// instead, which CALL rejects.
pub fn matchProcedure(
    self: anytype,
    key: []const u8,
    schema_key: ?[]const u8,
    args: []const ExprInfo,
    arg_names: []const ?[]const u8,
    variadic_last: bool,
) UserFnMatch {
    return matchRoutine(self, key, schema_key, args, arg_names, variadic_last, true);
}

fn matchRoutine(
    self: anytype,
    key: []const u8,
    schema_key: ?[]const u8,
    args: []const ExprInfo,
    arg_names: []const ?[]const u8,
    variadic_last: bool,
    want_procedure: bool,
) UserFnMatch {
    var best: ?UserFnMatch.Matched = null;
    var ambiguous = false;
    var procedure_match: ?*const model.UserFunction = null;
    for (self.functions) |*candidate| {
        if (!std.mem.eql(u8, candidate.key, key)) continue;
        if (schema_key) |want| {
            if (!std.mem.eql(u8, candidate.schema_key, want)) continue;
        } else {
            const in_default = self.default_schema_key.len > 0 and
                std.mem.eql(u8, candidate.schema_key, self.default_schema_key);
            if (!in_default and candidate.schema_key.len != 0) continue;
        }
        const score = scoreCandidate(self, candidate, args, arg_names, variadic_last) orelse continue;
        if (candidate.procedure != want_procedure) {
            procedure_match = candidate;
            continue;
        }
        if (best) |current| {
            if (score > current.score) {
                best = .{ .function = candidate, .score = score };
                ambiguous = false;
            } else if (score == current.score and candidate != current.function) {
                ambiguous = true;
            }
        } else {
            best = .{ .function = candidate, .score = score };
        }
    }
    if (ambiguous) return .ambiguous;
    if (best) |matched| return .{ .matched = matched };
    if (procedure_match) |procedure| return .{ .procedure = procedure };
    return .none;
}

/// Resolve a DROP / ALTER function signature to
/// a modeled function index. The signature's
/// argument types are canonicalized; an absent
/// argument list needs a unique overload.
/// Returns null after a diagnostic, or when
/// `if_exists` covers a missing function.
pub fn resolveFunctionSignature(
    self: anytype,
    signature: ast.Drop.FunctionSignature,
    procedure: ?bool,
    if_exists: bool,
    span: Span,
) CheckError!?usize {
    const parts = signature.name.parts.constItems();
    const display = self.nameText(parts[parts.len - 1]);
    const key = try self.nameKey(parts[parts.len - 1]);
    const schema_key = (try self.objectSchemaKey(signature.name)) orelse return null;
    var candidates: SmallVector(usize, 4) = .{};
    for (self.functions, 0..) |*candidate, i| {
        if (!std.mem.eql(u8, candidate.key, key)) continue;
        if (parts.len == 1) {
            const in_default = self.default_schema_key.len > 0 and
                std.mem.eql(u8, candidate.schema_key, self.default_schema_key);
            if (!in_default and candidate.schema_key.len != 0) continue;
        } else if (!std.mem.eql(u8, candidate.schema_key, schema_key)) continue;
        try candidates.append(self.alloc, i);
    }
    if (signature.args) |signature_args| {
        var identity: SmallVector([]const u8, 4) = .{};
        for (signature_args.constItems()) |arg| {
            if (arg.mode == .out) continue;
            const ti = try self.typeNameInfo(arg.type_name, .function_signature);
            try identity.append(self.alloc, ti.type_id);
        }
        for (candidates.constItems()) |i| {
            const candidate_identity = try self.identityParams(self.functions[i].params);
            if (!identityEql(candidate_identity, identity.constItems())) continue;
            if (procedure) |want| {
                if (self.functions[i].procedure != want) {
                    try self.fail(span, .constraint_violation, display, "{s} is not a {s}: {s}", .{
                        display,
                        if (want) "procedure" else "function",
                        display,
                    });
                    return null;
                }
            }
            return i;
        }
        if (!if_exists) {
            try self.fail(span, .unknown_function, display, "function does not exist: {s}", .{display});
        }
        return null;
    }
    if (candidates.len == 0) {
        if (!if_exists) {
            try self.fail(span, .unknown_function, display, "function does not exist: {s}", .{display});
        }
        return null;
    }
    if (candidates.len > 1) {
        try self.fail(span, .constraint_violation, display, "function name is not unique: {s}", .{display});
        return null;
    }
    const i = candidates.constItems()[0];
    if (procedure) |want| {
        if (self.functions[i].procedure != want) {
            try self.fail(span, .constraint_violation, display, "{s} is not a {s}: {s}", .{
                display,
                if (want) "procedure" else "function",
                display,
            });
            return null;
        }
    }
    return i;
}

/// Validate ALTER FUNCTION / PROCEDURE and
/// return the mutated record.
pub fn alterFunction(
    self: anytype,
    stmt: *const ast.AlterFunction,
) CheckError!?objects_mod.AlterOutcome(model.UserFunction) {
    const index = (try self.resolveFunctionSignature(
        stmt.signature,
        if (stmt.routine) null else stmt.procedure,
        false,
        stmt.span,
    )) orelse return null;
    var record = self.functions[index];
    switch (stmt.action) {
        .options => |options| {
            if (options.options.volatility) |volatility| {
                record.volatility = switch (volatility) {
                    .immutable => .immutable,
                    .stable => .stable,
                    .volatile_ => .volatile_,
                };
            }
            if (options.options.strictness) |strictness| {
                record.strict = strictness == .strict;
            }
            if (options.options.cost) |cost| {
                const value = std.fmt.parseFloat(f64, cost) catch 0;
                if (value <= 0) {
                    try self.fail(stmt.span, .constraint_violation, record.name, "COST must be positive", .{});
                }
            }
            if (options.options.rows) |rows| {
                const value = std.fmt.parseFloat(f64, rows) catch 0;
                if (!record.returns_setof) {
                    try self.fail(stmt.span, .constraint_violation, record.name, "ROWS is not applicable when function does not return a set", .{});
                } else if (value <= 0) {
                    try self.fail(stmt.span, .constraint_violation, record.name, "ROWS must be positive", .{});
                }
            }
            if (options.options.support) |support| {
                try self.checkHandlerFunction(
                    support,
                    &.{"internal"},
                    null,
                    "support function",
                );
            }
            if (options.options.set_clauses.len > 0 or options.resets.len > 0) {
                try self.noteUnchecked(stmt.span, "ALTER FUNCTION SET clause");
            }
        },
        .rename_to => |new_name| {
            const new_key = try self.nameKey(new_name);
            const identity = try self.identityParams(record.params);
            if (try self.findFunctionIndex(new_key, record.schema_key, identity)) |existing| {
                if (existing != index) {
                    try self.fail(new_name.span, .duplicate_object, self.nameText(new_name), "function already exists with same argument types: {s}", .{self.nameText(new_name)});
                    return null;
                }
            }
            record.name = self.nameText(new_name);
            record.key = new_key;
        },
        .owner_to => |role| {
            if (!try self.checkRole(role)) return null;
        },
        .set_schema => |schema_name| {
            const skey = try self.nameKey(schema_name);
            if (!self.knownSchema(skey)) {
                try self.fail(schema_name.span, .unknown_schema, self.nameText(schema_name), "schema does not exist: {s}", .{self.nameText(schema_name)});
                return null;
            }
            const target = self.relationSchemaKey(skey);
            const identity = try self.identityParams(record.params);
            if (try self.findFunctionIndex(record.key, target, identity)) |existing| {
                if (existing != index) {
                    try self.fail(schema_name.span, .duplicate_object, record.name, "function already exists in schema: {s}", .{record.name});
                    return null;
                }
            }
            record.schema_key = target;
        },
        .depends_on_extension => |dep| {
            const ekey = try self.nameKey(dep.name);
            if (self.findExtension(ekey) == null) {
                try self.fail(dep.name.span, .constraint_violation, self.nameText(dep.name), "extension does not exist: {s}", .{self.nameText(dep.name)});
                return null;
            }
        },
    }
    return .{ .index = index, .value = record };
}

/// True when any modeled function or procedure of
/// this name is visible to an unqualified or
/// qualified call. A call that matches none of
/// them is a rejection even under
/// `unknown_functions = .unchecked`, because the
/// schema does describe the name.
pub fn userFunctionNameVisible(
    self: anytype,
    key: []const u8,
    schema_key: ?[]const u8,
) bool {
    for (self.functions) |candidate| {
        if (!std.mem.eql(u8, candidate.key, key)) continue;
        if (schema_key) |want| {
            if (std.mem.eql(u8, candidate.schema_key, want)) return true;
        } else {
            const in_default = self.default_schema_key.len > 0 and
                std.mem.eql(u8, candidate.schema_key, self.default_schema_key);
            if (in_default or candidate.schema_key.len == 0) return true;
        }
    }
    return false;
}
