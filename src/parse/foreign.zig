//! PostgreSQL foreign-data object parsing:
//! CREATE, ALTER, and DROP forms of foreign
//! data wrappers, servers, and user mappings.
//! Every form here is gated on the PostgreSQL
//! fragment flag at the dispatch site; SQLite
//! mode never reaches this module's entry
//! points.

const ast = @import("ast");
const mem = @import("mem");
const parser_mod = @import("parser.zig");
const SmallVector = mem.SmallVector;
const Error = parser_mod.Error;
const Statement = ast.Statement;
const Name = ast.Name;

/// Parse one OPTIONS (...) list. With
/// `alter_form`, each element may carry ADD,
/// SET, or DROP; the bare spelling means ADD.
/// Without it, elements are bare name and value
/// pairs. The OPTIONS keyword is current.
pub fn parseForeignOptions(
    self: anytype,
    alter_form: bool,
) Error!SmallVector(ast.ForeignOption, 2) {
    _ = self.advance(); // OPTIONS
    _ = try self.expect(.lparen, "'('");
    var options: SmallVector(ast.ForeignOption, 2) = .{};
    while (true) {
        var option: ast.ForeignOption = .{
            .op = .none,
            .name = undefined,
        };
        if (alter_form) {
            if (self.eatKw(.add)) {
                option.op = .add;
            } else if (self.eatKw(.set)) {
                option.op = .set;
            } else if (self.eatKw(.drop)) {
                option.op = .drop;
            }
        }
        // Option names are column labels: any
        // word is admitted.
        option.name = try self.parseNameLoose();
        if (option.op != .drop) {
            if (!self.atStringLiteral())
                return self.fail(.expected_expression, "option value string");
            option.value = try self.decodeAnyString(self.advance());
        }
        try options.append(self.arena, option);
        if (!self.eat(.comma)) break;
    }
    _ = try self.expect(.rparen, "')'");
    return options;
}

/// Parse the optional OPTIONS (...) list into
/// the given fields.
fn parseOptForeignOptions(
    self: anytype,
    alter_form: bool,
    options: *SmallVector(ast.ForeignOption, 2),
    present: *bool,
) Error!void {
    if (self.atWord("options")) {
        present.* = true;
        options.* = try parseForeignOptions(self, alter_form);
    }
}

/// Parse a string literal value.
fn parseStringValue(self: anytype) Error![]const u8 {
    if (!self.atStringLiteral()) {
        return self.fail(.expected_expression, "string literal");
    }
    return self.decodeAnyString(self.advance());
}

/// The three function clauses of a foreign data
/// wrapper, collected in written order.
const FunctionClauses = struct {
    handler: ?ast.ForeignFunctionClause = null,
    validator: ?ast.ForeignFunctionClause = null,
    connection: ?ast.ForeignFunctionClause = null,

    fn any(self: *const FunctionClauses) bool {
        return self.handler != null or
            self.validator != null or
            self.connection != null;
    }
};

/// Parse the HANDLER, VALIDATOR, and CONNECTION
/// clauses in any order. A repeated clause is
/// the conflicting-or-redundant-options syntax
/// error PostgreSQL reports.
fn parseFunctionClauses(
    self: anytype,
) Error!FunctionClauses {
    var clauses: FunctionClauses = .{};
    while (true) {
        const negated = self.eatKw(.no);
        const slot: *?ast.ForeignFunctionClause =
            if (self.eatWord("handler"))
                &clauses.handler
            else if (self.eatWord("validator"))
                &clauses.validator
            else if (self.eatWord("connection"))
                &clauses.connection
            else {
                if (negated)
                    return self.fail(
                        .unexpected_token,
                        "HANDLER, VALIDATOR, or CONNECTION",
                    );
                break;
            };
        if (slot.* != null) {
            return self.fail(
                .unexpected_token,
                "conflicting or redundant options",
            );
        }
        slot.* = if (negated)
            .none
        else
            .{ .function = try self.parsePgQualifiedName() };
    }
    return clauses;
}

/// Parse CREATE FOREIGN DATA WRAPPER. The
/// CREATE keyword is consumed; FOREIGN is
/// current.
pub fn parseCreateForeignDataWrapper(
    self: anytype,
) Error!Statement {
    const start = self.advance(); // FOREIGN
    if (!self.eatWord("data"))
        return self.fail(.unexpected_token, "DATA WRAPPER or TABLE");
    if (!self.eatWord("wrapper"))
        return self.fail(.unexpected_token, "WRAPPER");
    var stmt: ast.CreateForeignDataWrapper = .{
        .span = start.span,
        .name = try self.parseColId(),
    };
    const clauses = try parseFunctionClauses(self);
    stmt.handler = clauses.handler;
    stmt.validator = clauses.validator;
    stmt.connection = clauses.connection;
    try parseOptForeignOptions(
        self,
        false,
        &stmt.options,
        &stmt.options_present,
    );
    return .{
        .span = start.span,
        .kind = .{
            .create_foreign_data_wrapper = try self.create(
                ast.CreateForeignDataWrapper,
                stmt,
            ),
        },
    };
}

/// Parse ALTER FOREIGN DATA WRAPPER. The ALTER
/// keyword is current on entry; FOREIGN
/// follows.
pub fn parseAlterForeignDataWrapper(
    self: anytype,
) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // FOREIGN
    if (!self.eatWord("data"))
        return self.fail(.unexpected_token, "DATA WRAPPER or TABLE");
    if (!self.eatWord("wrapper"))
        return self.fail(.unexpected_token, "WRAPPER");
    var stmt: ast.AlterForeignDataWrapper = .{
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
        var clauses: ast.AlterForeignDataWrapper.Clauses = .{};
        const functions = try parseFunctionClauses(self);
        clauses.handler = functions.handler;
        clauses.validator = functions.validator;
        clauses.connection = functions.connection;
        try parseOptForeignOptions(
            self,
            true,
            &clauses.options,
            &clauses.options_present,
        );
        if (!functions.any() and !clauses.options_present) {
            return self.fail(
                .unexpected_token,
                "HANDLER, VALIDATOR, CONNECTION, OPTIONS, RENAME TO, or OWNER TO",
            );
        }
        stmt.action = .{ .clauses = clauses };
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_foreign_data_wrapper = try self.create(
                ast.AlterForeignDataWrapper,
                stmt,
            ),
        },
    };
}

/// Parse CREATE SERVER. The CREATE keyword is
/// consumed; SERVER is current.
pub fn parseCreateServer(self: anytype) Error!Statement {
    const start = self.advance(); // SERVER
    var stmt: ast.CreateServer = .{
        .span = start.span,
        .if_not_exists = try self.eatIfNotExists(),
        .name = try self.parseColId(),
        .fdw = undefined,
    };
    if (self.eatWord("type")) {
        stmt.type_ = try parseStringValue(self);
    }
    if (self.eatWord("version")) {
        stmt.version = try parseStringValue(self);
    }
    if (!self.eatWord("foreign"))
        return self.fail(.unexpected_token, "FOREIGN DATA WRAPPER");
    if (!self.eatWord("data"))
        return self.fail(.unexpected_token, "DATA WRAPPER");
    if (!self.eatWord("wrapper"))
        return self.fail(.unexpected_token, "WRAPPER");
    stmt.fdw = try self.parseColId();
    try parseOptForeignOptions(
        self,
        false,
        &stmt.options,
        &stmt.options_present,
    );
    return .{
        .span = start.span,
        .kind = .{
            .create_server = try self.create(ast.CreateServer, stmt),
        },
    };
}

/// Parse ALTER SERVER. The ALTER keyword is
/// current on entry; SERVER follows.
pub fn parseAlterServer(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // SERVER
    var stmt: ast.AlterServer = .{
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
        var clauses: ast.AlterServer.Clauses = .{};
        if (self.eatWord("version")) {
            clauses.version = try parseStringValue(self);
        }
        try parseOptForeignOptions(
            self,
            true,
            &clauses.options,
            &clauses.options_present,
        );
        if (clauses.version == null and !clauses.options_present) {
            return self.fail(
                .unexpected_token,
                "VERSION, OPTIONS, RENAME TO, or OWNER TO",
            );
        }
        stmt.action = .{ .clauses = clauses };
    }
    return .{
        .span = start.span,
        .kind = .{
            .alter_server = try self.create(ast.AlterServer, stmt),
        },
    };
}

/// Parse the role a user mapping binds: a role
/// name, PUBLIC, or a session role
/// specification.
pub fn parseUserMappingRole(
    self: anytype,
) Error!ast.UserMappingRole {
    if (self.eatWord("public")) return .public;
    if (self.eatWord("current_role")) return .current_role;
    if (self.eatWord("current_user")) return .current_user;
    if (self.eatWord("session_user")) return .session_user;
    if (self.atWord("user")) {
        _ = self.advance();
        return .user;
    }
    return .{ .role = try self.parseColId() };
}

/// Parse CREATE USER MAPPING. The CREATE
/// keyword is consumed; USER is current and
/// MAPPING follows.
pub fn parseCreateUserMapping(
    self: anytype,
) Error!Statement {
    const start = self.advance(); // USER
    _ = self.advance(); // MAPPING
    var stmt: ast.CreateUserMapping = .{
        .span = start.span,
        .if_not_exists = try self.eatIfNotExists(),
        .role = undefined,
        .server = undefined,
    };
    if (!self.eatWord("for"))
        return self.fail(.unexpected_token, "FOR");
    stmt.role = try parseUserMappingRole(self);
    if (!self.eatWord("server"))
        return self.fail(.unexpected_token, "SERVER");
    stmt.server = try self.parseColId();
    try parseOptForeignOptions(
        self,
        false,
        &stmt.options,
        &stmt.options_present,
    );
    return .{
        .span = start.span,
        .kind = .{
            .create_user_mapping = try self.create(
                ast.CreateUserMapping,
                stmt,
            ),
        },
    };
}

/// Parse ALTER USER MAPPING. The ALTER keyword
/// is current on entry; USER MAPPING follows.
pub fn parseAlterUserMapping(
    self: anytype,
) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // USER
    _ = self.advance(); // MAPPING
    var stmt: ast.AlterUserMapping = .{
        .span = start.span,
        .role = undefined,
        .server = undefined,
        .options = undefined,
    };
    if (!self.eatWord("for"))
        return self.fail(.unexpected_token, "FOR");
    stmt.role = try parseUserMappingRole(self);
    if (!self.eatWord("server"))
        return self.fail(.unexpected_token, "SERVER");
    stmt.server = try self.parseColId();
    if (!self.atWord("options"))
        return self.fail(.unexpected_token, "OPTIONS");
    stmt.options = try parseForeignOptions(self, true);
    return .{
        .span = start.span,
        .kind = .{
            .alter_user_mapping = try self.create(
                ast.AlterUserMapping,
                stmt,
            ),
        },
    };
}

/// Parse DROP USER MAPPING. The DROP keyword is
/// consumed; USER is current and MAPPING
/// follows.
pub fn parseDropUserMapping(
    self: anytype,
    start_span: ast.Span,
) Error!Statement {
    _ = self.advance(); // USER
    _ = self.advance(); // MAPPING
    var stmt: ast.DropUserMapping = .{
        .span = start_span,
        .if_exists = try self.eatIfExists(),
        .role = undefined,
        .server = undefined,
    };
    if (!self.eatWord("for"))
        return self.fail(.unexpected_token, "FOR");
    stmt.role = try parseUserMappingRole(self);
    if (!self.eatWord("server"))
        return self.fail(.unexpected_token, "SERVER");
    stmt.server = try self.parseColId();
    return .{
        .span = start_span,
        .kind = .{
            .drop_user_mapping = try self.create(
                ast.DropUserMapping,
                stmt,
            ),
        },
    };
}

/// Parse CREATE FOREIGN TABLE. The CREATE
/// keyword is consumed; FOREIGN is current and
/// TABLE follows.
pub fn parseCreateForeignTable(
    self: anytype,
) Error!Statement {
    const start = self.advance(); // FOREIGN
    _ = self.advance(); // TABLE
    var table: ast.CreateTable = .{
        .span = start.span,
        .temp = false,
        .if_not_exists = try self.eatIfNotExists(),
        .name = try self.parseQualifiedNameOrString(),
    };
    if (self.atKw(.partition) and self.peekKw(1) == .of) {
        table.partition_of = try self.create(
            ast.PartitionOf,
            try self.parsePartitionOf(),
        );
    } else {
        _ = try self.expect(.lparen, "'('");
        if (!self.at(.rparen)) {
            while (true) {
                if (self.atKw(.like)) {
                    try table.like_sources.append(
                        self.arena,
                        try self.parseLikeSource(),
                    );
                } else if (self.atTableConstraintStart()) {
                    try table.constraints.append(
                        self.arena,
                        try self.parseTableConstraint(),
                    );
                    while (self.atTableConstraintStart()) {
                        try table.constraints.append(
                            self.arena,
                            try self.parseTableConstraint(),
                        );
                    }
                } else {
                    try table.columns.append(
                        self.arena,
                        try self.parseColumnDef(),
                    );
                }
                if (!self.eat(.comma)) break;
            }
        }
        _ = try self.expect(.rparen, "')'");
        if (self.eatWord("inherits")) {
            _ = try self.expect(.lparen, "'('");
            table.inherits = try self.parseCommaList(
                ast.QualifiedName,
                2,
                @TypeOf(self.*).parseQualifiedName,
            );
            _ = try self.expect(.rparen, "')'");
        }
    }
    if (!self.eatWord("server"))
        return self.fail(.unexpected_token, "SERVER");
    var stmt: ast.CreateForeignTable = .{
        .span = start.span,
        .table = table,
        .server = try self.parseColId(),
    };
    try parseOptForeignOptions(
        self,
        false,
        &stmt.options,
        &stmt.options_present,
    );
    return .{
        .span = start.span,
        .kind = .{
            .create_foreign_table = try self.create(
                ast.CreateForeignTable,
                stmt,
            ),
        },
    };
}
