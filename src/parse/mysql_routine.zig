//! MySQL stored-program parsing: CREATE PROCEDURE,
//! FUNCTION, TRIGGER, and EVENT, ALTER PROCEDURE,
//! FUNCTION, and EVENT, and compound routine body
//! statements. Gated on the MySQL fragment flag at
//! the dispatch sites.

const std = @import("std");
const ast = @import("ast");
const lexer = @import("lex");
const mem = @import("mem");
const parser_mod = @import("parser.zig");
const SmallVector = mem.SmallVector;
const Span = ast.Span;
const Token = lexer.Token;
const Error = parser_mod.Error;
const Name = ast.Name;
const Statement = ast.Statement;
const Utility = ast.MysqlUtility;
const Body = Utility.RoutineBody;

fn box(self: anytype, span: Span, kind: Utility.Kind) Error!Statement {
    return .{
        .span = span,
        .kind = .{ .mysql_utility = try self.create(Utility, .{
            .span = span,
            .kind = kind,
        }) },
    };
}

fn expectWord(self: anytype, word: []const u8) Error!void {
    if (!self.eatWord(word)) {
        return self.fail(.unexpected_token, word);
    }
}

fn makeBody(
    self: anytype,
    span: Span,
    kind: Body.Kind,
) Error!*Body {
    return try self.create(Body, .{
        .span = span,
        .kind = kind,
    });
}

fn parseCharacteristics(
    self: anytype,
) Error!Utility.RoutineCharacteristics {
    var chars: Utility.RoutineCharacteristics = .{};
    while (true) {
        if (self.eatWord("language")) {
            try expectWord(self, "sql");
            chars.language_sql = true;
        } else if (self.eatWord("deterministic")) {
            chars.deterministic = true;
        } else if (self.atWord("not") and
            self.peekWordIs(1, "deterministic"))
        {
            _ = self.advance();
            _ = self.advance();
            chars.deterministic = false;
        } else if (self.eatWord("contains")) {
            try expectWord(self, "sql");
            chars.data_access = .contains_sql;
        } else if (self.eatWord("no")) {
            try expectWord(self, "sql");
            chars.data_access = .no_sql;
        } else if (self.eatWord("reads")) {
            try expectWord(self, "sql");
            try expectWord(self, "data");
            chars.data_access = .reads_sql_data;
        } else if (self.eatWord("modifies")) {
            try expectWord(self, "sql");
            try expectWord(self, "data");
            chars.data_access = .modifies_sql_data;
        } else if (self.eatWord("sql")) {
            try expectWord(self, "security");
            if (self.eatWord("definer")) {
                chars.sql_security = .definer;
            } else {
                try expectWord(self, "invoker");
                chars.sql_security = .invoker;
            }
        } else if (self.eatWord("comment")) {
            chars.comment = try self.parseMysqlString();
        } else break;
    }
    return chars;
}

fn parseParams(
    self: anytype,
) Error!SmallVector(Utility.RoutineParam, 2) {
    var params: SmallVector(Utility.RoutineParam, 2) = .{};
    _ = try self.expect(.lparen, "'('");
    if (self.eat(.rparen)) return params;
    while (true) {
        var param: Utility.RoutineParam = .{
            .column = undefined,
        };
        if (self.eatWord("inout")) {
            param.mode = .inout;
        } else if (self.eatWord("out")) {
            param.mode = .out;
        } else {
            _ = self.eatWord("in");
            param.mode = .in;
        }
        param.column = try self.parseColumnDef();
        try params.append(self.arena, param);
        if (!self.eat(.comma)) break;
    }
    _ = try self.expect(.rparen, "')'");
    return params;
}

/// Parse a RETURNS type: a type name with optional
/// charset and collation, carried as a column
/// definition whose name is unused.
fn parseReturnsType(self: anytype) Error!ast.ColumnDef {
    const start = self.cur();
    const ty = try self.parseTypeName(false, .column_def);
    var def: ast.ColumnDef = .{
        .span = start.span,
        .name = try self.internName(start.span, ""),
        .type_name = if (ty.names.len > 0) ty else null,
    };
    while (true) {
        if (self.eatWord("character")) {
            try expectWord(self, "set");
            try def.constraints.append(self.arena, .{
                .span = start.span,
                .kind = .{
                    .character_set = try self.parseNameLoose(),
                },
            });
        } else if (self.eatWord("charset")) {
            try def.constraints.append(self.arena, .{
                .span = start.span,
                .kind = .{
                    .character_set = try self.parseNameLoose(),
                },
            });
        } else if (self.eatWord("collate")) {
            try def.constraints.append(self.arena, .{
                .span = start.span,
                .kind = .{ .collate = .{
                    .name = try self.parseNameLoose(),
                } },
            });
        } else break;
    }
    return def;
}

pub fn parseMysqlCreateRoutine(
    self: anytype,
    start: Token,
    definer: ?ast.MysqlAccount,
    kind: @FieldType(Utility.CreateRoutine, "kind"),
) Error!Statement {
    var routine: Utility.CreateRoutine = .{
        .kind = kind,
        .definer = definer,
        .name = try self.parseQualifiedNameLoose(),
        .body = undefined,
    };
    routine.params = try parseParams(self);
    if (kind == .function) {
        try expectWord(self, "returns");
        routine.returns = try parseReturnsType(self);
    }
    routine.characteristics = try parseCharacteristics(self);
    routine.body = try parseRoutineBody(self);
    return try box(self, start.span, .{
        .create_routine = routine,
    });
}

pub fn parseMysqlCreateUdf(
    self: anytype,
    start: Token,
    aggregate: bool,
) Error!Statement {
    const name = try self.parseNameLoose();
    try expectWord(self, "returns");
    const returns = try self.parseNameLoose();
    try expectWord(self, "soname");
    const soname = try self.parseMysqlString();
    return try box(self, start.span, .{ .create_udf = .{
        .aggregate = aggregate,
        .name = name,
        .returns = returns,
        .soname = soname,
    } });
}

pub fn parseMysqlCreateTrigger(
    self: anytype,
    start: Token,
    definer: ?ast.MysqlAccount,
) Error!Statement {
    var trigger: Utility.CreateTrigger = .{
        .definer = definer,
        .name = try self.parseQualifiedNameLoose(),
        .timing = undefined,
        .event = undefined,
        .table = undefined,
        .body = undefined,
    };
    if (self.eatWord("before")) {
        trigger.timing = .before;
    } else {
        try expectWord(self, "after");
        trigger.timing = .after;
    }
    if (self.eatWord("insert")) {
        trigger.event = .insert;
    } else if (self.eatWord("update")) {
        trigger.event = .update;
    } else {
        try expectWord(self, "delete");
        trigger.event = .delete;
    }
    _ = try self.expectKw(.on, "ON");
    trigger.table = try self.parseQualifiedNameLoose();
    try expectWord(self, "for");
    try expectWord(self, "each");
    try expectWord(self, "row");
    if (self.eatWord("follows")) {
        trigger.order = .{
            .kind = .follows,
            .name = try self.parseNameLoose(),
        };
    } else if (self.eatWord("precedes")) {
        trigger.order = .{
            .kind = .precedes,
            .name = try self.parseNameLoose(),
        };
    }
    trigger.body = try parseRoutineBody(self);
    return try box(self, start.span, .{
        .create_trigger = trigger,
    });
}

fn parseIntervalUnit(self: anytype) Error!Name {
    return try self.parseNameLoose();
}

fn parseEventSchedule(self: anytype) Error!Utility.EventSchedule {
    try expectWord(self, "on");
    try expectWord(self, "schedule");
    if (self.eatWord("at")) {
        return .{
            .kind = .at,
            .value = try self.parseExpr(),
        };
    }
    try expectWord(self, "every");
    var schedule: Utility.EventSchedule = .{
        .kind = .every,
        .value = try self.parseExpr(),
        .unit = try parseIntervalUnit(self),
    };
    if (self.eatWord("starts")) {
        schedule.starts = try self.parseExpr();
    }
    if (self.eatWord("ends")) {
        schedule.ends = try self.parseExpr();
    }
    return schedule;
}

fn parseOnCompletion(self: anytype) Error!?bool {
    if (!self.eatWord("on")) return null;
    try expectWord(self, "completion");
    if (self.eatWord("not")) {
        try expectWord(self, "preserve");
        return false;
    }
    try expectWord(self, "preserve");
    return true;
}

fn parseEventState(
    self: anytype,
) Error!?Utility.MysqlEventState {
    if (self.eatWord("enable")) return .enable;
    if (self.eatWord("disable")) {
        if (self.eatWord("on")) {
            try expectWord(self, "slave");
            return .disable_on_slave;
        }
        return .disable;
    }
    return null;
}

pub fn parseMysqlCreateEvent(
    self: anytype,
    start: Token,
    definer: ?ast.MysqlAccount,
) Error!Statement {
    var event: Utility.CreateEvent = .{
        .definer = definer,
        .name = undefined,
        .schedule = undefined,
        .body = undefined,
    };
    if (self.eatWord("if")) {
        try expectWord(self, "not");
        try expectWord(self, "exists");
        event.if_not_exists = true;
    }
    event.name = try self.parseQualifiedNameLoose();
    event.schedule = try parseEventSchedule(self);
    event.on_completion_preserve = try parseOnCompletion(self);
    event.state = try parseEventState(self);
    if (self.eatWord("comment")) {
        event.comment = try self.parseMysqlString();
    }
    try expectWord(self, "do");
    event.body = try parseRoutineBody(self);
    return try box(self, start.span, .{ .create_event = event });
}

pub fn parseMysqlAlterRoutine(
    self: anytype,
    kind: @FieldType(Utility.AlterRoutine, "kind"),
) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    _ = self.advance(); // PROCEDURE or FUNCTION
    var alter: Utility.AlterRoutine = .{
        .kind = kind,
        .name = try self.parseQualifiedNameLoose(),
    };
    alter.characteristics = try parseCharacteristics(self);
    return try box(self, start.span, .{ .alter_routine = alter });
}

pub fn parseMysqlAlterEvent(self: anytype) Error!Statement {
    const start = try self.expectKw(.alter, "ALTER");
    var definer: ?ast.MysqlAccount = null;
    if (self.eatWord("definer")) {
        _ = self.eat(.eq);
        definer = try self.parseMysqlAccount();
    }
    try expectWord(self, "event");
    var alter: Utility.AlterEvent = .{
        .definer = definer,
        .name = try self.parseQualifiedNameLoose(),
    };
    if (self.atWord("on") and self.peekWordIs(1, "schedule")) {
        alter.schedule = try parseEventSchedule(self);
    }
    alter.on_completion_preserve = try parseOnCompletion(self);
    if (self.eatWord("rename")) {
        _ = try self.expectKw(.to, "TO");
        alter.rename_to = try self.parseQualifiedNameLoose();
    }
    alter.state = try parseEventState(self);
    if (self.eatWord("comment")) {
        alter.comment = try self.parseMysqlString();
    }
    if (self.eatWord("do")) {
        alter.body = try parseRoutineBody(self);
    }
    return try box(self, start.span, .{ .alter_event = alter });
}

/// Parse a list of body statements until a word in
/// the terminator set (else, elseif, end, until)
/// or end of input. Semicolons separate.
fn parseBodyList(
    self: anytype,
) Error!SmallVector(*Body, 2) {
    var list: SmallVector(*Body, 2) = .{};
    while (true) {
        _ = self.eat(.semicolon);
        if (self.at(.eof) or self.atWord("else") or
            self.atWord("elseif") or self.atWord("end") or
            self.atWord("until"))
        {
            break;
        }
        try list.append(self.arena, try parseRoutineBody(self));
        _ = self.eat(.semicolon);
    }
    return list;
}

fn parseConditionValue(
    self: anytype,
) Error!Body.ConditionValue {
    if (self.eatWord("sqlwarning")) return .sqlwarning;
    if (self.eatWord("sqlexception")) return .sqlexception;
    if (self.atWord("not") and self.peekWordIs(1, "found")) {
        _ = self.advance();
        _ = self.advance();
        return .not_found;
    }
    if (self.eatWord("sqlstate")) {
        _ = self.eatWord("value");
        return .{ .sqlstate = try self.parseMysqlString() };
    }
    if (self.at(.number)) {
        return .{ .code = try self.parseExpr() };
    }
    return .{ .name = try self.parseNameLoose() };
}

fn parseSignalAssignments(
    self: anytype,
) Error!SmallVector(Body.Signal.Assignment, 2) {
    var list: SmallVector(Body.Signal.Assignment, 2) = .{};
    if (!self.eatKw(.set)) return list;
    while (true) {
        const name = try self.parseNameLoose();
        _ = try self.expect(.eq, "'='");
        try list.append(self.arena, .{
            .name = name,
            .value = try self.parseExpr(),
        });
        if (!self.eat(.comma)) break;
    }
    return list;
}

fn parseDeclare(self: anytype, start: Token) Error!*Body {
    if (self.atWord("continue") or self.atWord("exit") or
        self.atWord("undo"))
    {
        const kind: @FieldType(Body.DeclareHandler, "kind") =
            if (self.eatWord("continue"))
                .continue_
            else if (self.eatWord("exit"))
                .exit
            else blk: {
                _ = self.advance();
                break :blk .undo;
            };
        try expectWord(self, "handler");
        try expectWord(self, "for");
        var handler: Body.DeclareHandler = .{
            .kind = kind,
            .body = undefined,
        };
        while (true) {
            try handler.conditions.append(
                self.arena,
                try parseConditionValue(self),
            );
            if (!self.eat(.comma)) break;
        }
        handler.body = try parseRoutineBody(self);
        return try makeBody(self, start.span, .{
            .declare_handler = handler,
        });
    }
    // Name-led forms: condition, cursor, variables.
    const first = try self.parseNameLoose();
    if (self.eatWord("condition")) {
        try expectWord(self, "for");
        var condition: Body.DeclareCondition = .{
            .name = first,
        };
        if (self.eatWord("sqlstate")) {
            _ = self.eatWord("value");
            condition.sqlstate = try self.parseMysqlString();
        } else {
            condition.code = try self.parseExpr();
        }
        return try makeBody(self, start.span, .{
            .declare_condition = condition,
        });
    }
    if (self.eatWord("cursor")) {
        try expectWord(self, "for");
        return try makeBody(self, start.span, .{
            .declare_cursor = .{
                .name = first,
                .query = try self.parseQuery(),
            },
        });
    }
    var declare: Body.DeclareVar = .{
        .column = undefined,
    };
    try declare.names.append(self.arena, first);
    while (self.eat(.comma)) {
        try declare.names.append(
            self.arena,
            try self.parseNameLoose(),
        );
    }
    // The type follows the name list; parse it as a
    // returns-style type definition.
    declare.column = try parseReturnsType(self);
    if (self.eatKw(.default)) {
        declare.default = try self.parseExpr();
    }
    return try makeBody(self, start.span, .{
        .declare_var = declare,
    });
}

/// Parse one routine body statement.
pub fn parseRoutineBody(self: anytype) Error!*Body {
    const start = self.cur();
    // Label: name ':' compound statement.
    var label: ?Name = null;
    if (start.kind == .word and self.peek(1).kind == .colon) {
        label = try self.parseNameLoose();
        _ = self.advance(); // colon
    }
    if (self.eatWord("begin")) {
        var block: Body.Block = .{ .label = label };
        block.statements = try parseBodyList(self);
        try expectWord(self, "end");
        if (label != null and self.atNameStart()) {
            _ = try self.parseNameLoose();
        }
        return try makeBody(self, start.span, .{ .block = block });
    }
    if (self.eatWord("if")) {
        var if_stmt: Body.If = .{};
        while (true) {
            const condition = try self.parseExpr();
            try expectWord(self, "then");
            try if_stmt.branches.append(self.arena, .{
                .condition = condition,
                .statements = try parseBodyList(self),
            });
            if (!self.eatWord("elseif")) break;
        }
        if (self.eatWord("else")) {
            if_stmt.else_statements = try parseBodyList(self);
        }
        try expectWord(self, "end");
        try expectWord(self, "if");
        return try makeBody(self, start.span, .{ .if_ = if_stmt });
    }
    if (self.eatWord("case")) {
        var case_stmt: Body.Case = .{};
        if (!self.atWord("when")) {
            case_stmt.operand = try self.parseExpr();
        }
        while (self.eatWord("when")) {
            const condition = try self.parseExpr();
            try expectWord(self, "then");
            try case_stmt.branches.append(self.arena, .{
                .condition = condition,
                .statements = try parseBodyList(self),
            });
        }
        if (self.eatWord("else")) {
            case_stmt.else_statements = try parseBodyList(self);
        }
        try expectWord(self, "end");
        try expectWord(self, "case");
        return try makeBody(self, start.span, .{
            .case_ = case_stmt,
        });
    }
    if (self.eatWord("while")) {
        const condition = try self.parseExpr();
        try expectWord(self, "do");
        var while_stmt: Body.While = .{
            .label = label,
            .condition = condition,
        };
        while_stmt.statements = try parseBodyList(self);
        try expectWord(self, "end");
        try expectWord(self, "while");
        if (label != null and self.atNameStart()) {
            _ = try self.parseNameLoose();
        }
        return try makeBody(self, start.span, .{
            .while_ = while_stmt,
        });
    }
    if (self.eatWord("repeat")) {
        var repeat_stmt: Body.Repeat = .{
            .label = label,
            .condition = undefined,
        };
        repeat_stmt.statements = try parseBodyList(self);
        try expectWord(self, "until");
        repeat_stmt.condition = try self.parseExpr();
        try expectWord(self, "end");
        try expectWord(self, "repeat");
        if (label != null and self.atNameStart()) {
            _ = try self.parseNameLoose();
        }
        return try makeBody(self, start.span, .{
            .repeat_ = repeat_stmt,
        });
    }
    if (self.eatWord("loop")) {
        var loop_stmt: Body.Loop = .{ .label = label };
        loop_stmt.statements = try parseBodyList(self);
        try expectWord(self, "end");
        try expectWord(self, "loop");
        if (label != null and self.atNameStart()) {
            _ = try self.parseNameLoose();
        }
        return try makeBody(self, start.span, .{
            .loop_ = loop_stmt,
        });
    }
    if (self.eatWord("declare")) {
        return try parseDeclare(self, start);
    }
    if (self.eatWord("return")) {
        if (self.at(.semicolon) or self.atWord("end") or
            self.at(.eof))
        {
            return try makeBody(self, start.span, .{
                .return_ = null,
            });
        }
        return try makeBody(self, start.span, .{
            .return_ = try self.parseExpr(),
        });
    }
    if (self.eatWord("leave")) {
        return try makeBody(self, start.span, .{
            .leave = try self.parseNameLoose(),
        });
    }
    if (self.eatWord("iterate")) {
        return try makeBody(self, start.span, .{
            .iterate = try self.parseNameLoose(),
        });
    }
    if (self.eatWord("signal")) {
        var signal: Body.Signal = .{};
        try expectWord(self, "sqlstate");
        _ = self.eatWord("value");
        signal.sqlstate = try self.parseMysqlString();
        signal.assignments = try parseSignalAssignments(self);
        return try makeBody(self, start.span, .{
            .signal = signal,
        });
    }
    if (self.eatWord("resignal")) {
        var signal: Body.Signal = .{};
        if (self.eatWord("sqlstate")) {
            _ = self.eatWord("value");
            signal.sqlstate = try self.parseMysqlString();
        }
        signal.assignments = try parseSignalAssignments(self);
        return try makeBody(self, start.span, .{
            .resignal = signal,
        });
    }
    if (self.eatWord("get")) {
        var diagnostics: Body.Diagnostics = .{};
        if (self.eatWord("stacked")) {
            diagnostics.stacked = true;
        } else if (self.eatWord("current")) {
            diagnostics.current = true;
        }
        try expectWord(self, "diagnostics");
        if (self.eatWord("condition")) {
            diagnostics.condition = try self.parseExpr();
        }
        while (true) {
            // The target is a user variable or a
            // local variable name; a full expression
            // parse would consume the assignment as
            // a comparison.
            const target = if (self.at(.at_param)) blk: {
                const t = self.advance();
                const name = try self.internName(
                    t.span,
                    t.text[1..],
                );
                break :blk try self.makeExpr(t.span, .{
                    .parameter = .{ .named = .{
                        .sigil = '@',
                        .name = name.id,
                    } },
                });
            } else blk: {
                const name = try self.parseNameLoose();
                var qn: ast.QualifiedName = .{
                    .span = name.span,
                    .parts = .{},
                };
                try qn.parts.append(self.arena, name);
                break :blk try self.makeExpr(name.span, .{
                    .column = qn,
                });
            };
            _ = try self.expect(.eq, "'='");
            const item = try self.parseNameLoose();
            try diagnostics.assignments.append(self.arena, .{
                .target = target,
                .item = item,
            });
            if (!self.eat(.comma)) break;
        }
        return try makeBody(self, start.span, .{
            .diagnostics = diagnostics,
        });
    }
    if (self.eatWord("open")) {
        return try makeBody(self, start.span, .{
            .open_cursor = try self.parseNameLoose(),
        });
    }
    if (self.eatWord("close")) {
        return try makeBody(self, start.span, .{
            .close_cursor = try self.parseNameLoose(),
        });
    }
    if (self.eatWord("fetch")) {
        _ = self.eatWord("next");
        _ = self.eatWord("from");
        var fetch: Body.Fetch = .{
            .cursor = try self.parseNameLoose(),
        };
        try expectWord(self, "into");
        while (true) {
            try fetch.targets.append(
                self.arena,
                try self.parseNameLoose(),
            );
            if (!self.eat(.comma)) break;
        }
        return try makeBody(self, start.span, .{ .fetch = fetch });
    }
    // Plain SQL statement.
    const stmt = try self.create(
        Statement,
        try self.parseStatement(),
    );
    return try makeBody(self, start.span, .{
        .statement = stmt,
    });
}
