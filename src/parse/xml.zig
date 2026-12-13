//! XML special-form parsing: XMLELEMENT,
//! XMLFOREST, XMLPI, XMLROOT, XMLPARSE,
//! XMLSERIALIZE, XMLEXISTS, and XMLTABLE
//! (PostgreSQL forms). The forms parse on the
//! frame machine, like the SQL/JSON forms, so
//! nesting spends heap frames.

const std = @import("std");
const ast = @import("ast");
const mem = @import("mem");
const parser_mod = @import("parser.zig");
const machine_mod = @import("machine.zig");
const SmallVector = mem.SmallVector;
const Span = ast.Span;
const Error = parser_mod.Error;
const Expr = ast.Expr;
const Name = ast.Name;
const XmlExpr = ast.XmlExpr;

const pushFrame = machine_mod.pushFrame;
const popFrame = machine_mod.popFrame;

pub const XmlFrame = struct {
    kind: enum { element, forest, pi, root, parse, serialize, exists },
    stage: enum {
        start,
        attr_value_done,
        content_done,
        forest_value_done,
        single_done,
        root_version_done,
        exists_path_done,
        exists_passing_done,
    } = .start,
    start_span: Span = undefined,
    name: Name = undefined,
    attributes: SmallVector(XmlExpr.NamedOpt, 2) = .{},
    content: SmallVector(*Expr, 2) = .{},
    items: SmallVector(XmlExpr.NamedOpt, 2) = .{},
    pending_value: ?*Expr = null,
    expr1: ?*Expr = null,
    document: bool = true,
    version_no_value: bool = false,
    version_expr: ?*Expr = null,
    standalone: ?XmlExpr.Root.Standalone = null,
    passing_by: XmlExpr.Passing.By = .none,
    passing_paren: bool = false,
};

fn pushExpr(self: anytype, f: *XmlFrame, stage: @TypeOf(f.stage)) Error!void {
    f.stage = stage;
    try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
}

/// Parse a PASSING operand: a primary
/// expression in PostgreSQL, so a cast or
/// operator form needs parentheses.
fn pushPassing(self: anytype, f: *XmlFrame) Error!void {
    if (!self.eatWord("passing"))
        return self.fail(.unexpected_token, "PASSING");
    if (self.eatKw(.by)) {
        if (self.eatWord("value")) {
            f.passing_by = .value;
        } else if (self.eatWord("ref")) {
            f.passing_by = .ref;
        } else {
            return self.fail(.unexpected_token, "VALUE or REF");
        }
    }
    f.passing_paren = self.at(.lparen);
    f.stage = .exists_passing_done;
    try pushFrame(self, .{ .unary = .{} });
}

pub fn stepXml(self: anytype, f: *XmlFrame) Error!void {
    switch (f.stage) {
        .start => {
            const start = self.advance();
            f.start_span = start.span;
            _ = try self.expect(.lparen, "'('");
            switch (f.kind) {
                .element, .pi => {
                    if (!self.eatWord("name"))
                        return self.fail(.unexpected_token, "NAME");
                    f.name = try self.parseName();
                    if (self.eat(.rparen)) {
                        return finishXml(self, f, start.span);
                    }
                    _ = try self.expect(.comma, "','");
                    if (f.kind == .element and self.atKw(.xmlattributes) and
                        self.peek(1).kind == .lparen)
                    {
                        _ = self.advance(); // XMLATTRIBUTES
                        _ = try self.expect(.lparen, "'('");
                        try pushExpr(self, f, .attr_value_done);
                        return;
                    }
                    try pushExpr(self, f, .content_done);
                },
                .forest => try pushExpr(self, f, .forest_value_done),
                .root => try pushExpr(self, f, .single_done),
                .parse, .serialize => {
                    if (self.eatWord("document")) {
                        f.document = true;
                    } else if (self.eatWord("content")) {
                        f.document = false;
                    } else {
                        return self.fail(.unexpected_token, "DOCUMENT or CONTENT");
                    }
                    try pushExpr(self, f, .single_done);
                },
                .exists => try pushExpr(self, f, .exists_path_done),
            }
        },
        .attr_value_done => {
            var item: XmlExpr.NamedOpt = .{ .value = self.res_expr.? };
            if (self.eatKw(.as)) item.name = try self.parseName();
            try f.attributes.append(self.arena, item);
            if (self.eat(.comma)) {
                try pushExpr(self, f, .attr_value_done);
                return;
            }
            _ = try self.expect(.rparen, "')'");
            if (self.eat(.comma)) {
                try pushExpr(self, f, .content_done);
                return;
            }
            _ = try self.expect(.rparen, "')'");
            return finishXml(self, f, f.start_span);
        },
        .content_done => {
            try f.content.append(self.arena, self.res_expr.?);
            if (f.kind == .element and self.eat(.comma)) {
                try pushExpr(self, f, .content_done);
                return;
            }
            _ = try self.expect(.rparen, "')'");
            return finishXml(self, f, f.start_span);
        },
        .forest_value_done => {
            var item: XmlExpr.NamedOpt = .{ .value = self.res_expr.? };
            if (self.eatKw(.as)) item.name = try self.parseName();
            try f.items.append(self.arena, item);
            if (self.eat(.comma)) {
                try pushExpr(self, f, .forest_value_done);
                return;
            }
            _ = try self.expect(.rparen, "')'");
            return finishXml(self, f, f.start_span);
        },
        .single_done => {
            f.expr1 = self.res_expr.?;
            switch (f.kind) {
                .parse => {
                    _ = try self.expect(.rparen, "')'");
                    return finishXml(self, f, f.start_span);
                },
                .serialize => {
                    _ = try self.expectKw(.as, "AS");
                    const type_name = try self.parseTypeName(true, .pg_type);
                    _ = try self.expect(.rparen, "')'");
                    const payload = try self.create(XmlExpr, .{
                        .span = f.start_span,
                        .kind = .{ .serialize = .{
                            .document = f.document,
                            .expr = f.expr1.?,
                            .type_name = type_name,
                        } },
                    });
                    self.res_expr = try self.makeExpr(f.start_span, .{ .xml = payload });
                    popFrame(self);
                },
                .root => {
                    _ = try self.expect(.comma, "','");
                    if (!self.eatWord("version"))
                        return self.fail(.unexpected_token, "VERSION");
                    if (self.eatWord("no")) {
                        if (!self.eatWord("value")) return self.fail(.unexpected_token, "VALUE");
                        f.version_no_value = true;
                        f.stage = .root_version_done;
                        return stepXml(self, f);
                    }
                    try pushExpr(self, f, .root_version_done);
                },
                else => unreachable,
            }
        },
        .root_version_done => {
            if (!f.version_no_value) f.version_expr = self.res_expr.?;
            if (self.eat(.comma)) {
                if (!self.eatWord("standalone"))
                    return self.fail(.unexpected_token, "STANDALONE");
                if (self.eatWord("yes")) {
                    f.standalone = .yes;
                } else if (self.eatWord("no")) {
                    if (self.eatWord("value")) {
                        f.standalone = .no_value;
                    } else {
                        f.standalone = .no;
                    }
                } else {
                    return self.fail(.unexpected_token, "YES, NO, or NO VALUE");
                }
            }
            _ = try self.expect(.rparen, "')'");
            return finishXml(self, f, f.start_span);
        },
        .exists_path_done => {
            f.expr1 = self.res_expr.?;
            try pushPassing(self, f);
        },
        .exists_passing_done => {
            const operand = self.res_expr.?;
            if (operand.kind == .cast and !f.passing_paren)
                return self.fail(.unexpected_token, "parenthesized PASSING operand");
            _ = try self.expect(.rparen, "')'");
            const payload = try self.create(XmlExpr, .{
                .span = f.start_span,
                .kind = .{ .exists = .{
                    .path = f.expr1.?,
                    .passing = .{ .by = f.passing_by, .expr = operand },
                } },
            });
            self.res_expr = try self.makeExpr(f.start_span, .{ .xml = payload });
            popFrame(self);
        },
    }
}

fn finishXml(self: anytype, f: *XmlFrame, span: Span) Error!void {
    const kind: XmlExpr.Kind = switch (f.kind) {
        .element => .{ .element = .{
            .name = f.name,
            .attributes = try self.finishList(XmlExpr.NamedOpt, 2, &f.attributes),
            .content = try self.finishList(*Expr, 2, &f.content),
        } },
        .forest => .{ .forest = try self.finishList(XmlExpr.NamedOpt, 2, &f.items) },
        .pi => .{ .pi = .{
            .name = f.name,
            .content = if (f.content.len > 0) f.content.constItems()[0] else null,
        } },
        .root => .{ .root = .{
            .xml = f.expr1.?,
            .version = if (f.version_no_value)
                .no_value
            else
                .{ .expr = f.version_expr.? },
            .standalone = f.standalone,
        } },
        .parse => .{ .parse = .{
            .document = f.document,
            .expr = f.expr1.?,
        } },
        .serialize, .exists => unreachable,
    };
    const payload = try self.create(XmlExpr, .{ .span = span, .kind = kind });
    self.res_expr = try self.makeExpr(span, .{ .xml = payload });
    popFrame(self);
}

/// XMLTABLE on the frame machine.
pub const XmlTableFrame = struct {
    stage: enum {
        start,
        namespace_value_done,
        row_done,
        passing_done,
        column_path_done,
        column_default_done,
    } = .start,
    lateral: bool = false,
    start_span: Span = undefined,
    namespaces: SmallVector(XmlExpr.Namespace, 2) = .{},
    row: ?*Expr = null,
    passing_by: XmlExpr.Passing.By = .none,
    passing_paren: bool = false,
    passing: ?*Expr = null,
    columns: SmallVector(ast.XmlTable.Column, 4) = .{},
    pending: ast.XmlTable.Column = undefined,
    pending_default_ns: bool = false,
};

pub fn stepXmlTable(self: anytype, f: *XmlTableFrame) Error!void {
    switch (f.stage) {
        .start => {
            const start = try self.expectKw(.xmltable, "XMLTABLE");
            f.start_span = start.span;
            _ = try self.expect(.lparen, "'('");
            if (self.atKw(.xmlnamespaces) and self.peek(1).kind == .lparen) {
                _ = self.advance(); // XMLNAMESPACES
                _ = try self.expect(.lparen, "'('");
                return stepNamespace(self, f);
            }
            f.stage = .row_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .namespace_value_done => {
            var ns: XmlExpr.Namespace = .{
                .uri = self.res_expr.?,
                .is_default = f.pending_default_ns,
            };
            if (!f.pending_default_ns and self.eatKw(.as))
                ns.alias = try self.parseName();
            try f.namespaces.append(self.arena, ns);
            if (self.eat(.comma)) return stepNamespace(self, f);
            _ = try self.expect(.rparen, "')'");
            _ = try self.expect(.comma, "','");
            f.stage = .row_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
        },
        .row_done => {
            f.row = self.res_expr.?;
            if (!self.eatWord("passing"))
                return self.fail(.unexpected_token, "PASSING");
            if (self.eatKw(.by)) {
                if (self.eatWord("value")) {
                    f.passing_by = .value;
                } else if (self.eatWord("ref")) {
                    f.passing_by = .ref;
                } else {
                    return self.fail(.unexpected_token, "VALUE or REF");
                }
            }
            f.passing_paren = self.at(.lparen);
            f.stage = .passing_done;
            try pushFrame(self, .{ .unary = .{} });
        },
        .passing_done => {
            f.passing = self.res_expr.?;
            if (f.passing.?.kind == .cast and !f.passing_paren)
                return self.fail(.unexpected_token, "parenthesized PASSING operand");
            if (!self.eatWord("columns"))
                return self.fail(.unexpected_token, "COLUMNS");
            return stepXmlColumn(self, f);
        },
        .column_path_done => {
            f.pending.path = self.res_expr.?;
            return stepXmlColumnTail(self, f);
        },
        .column_default_done => {
            f.pending.default = self.res_expr.?;
            return stepXmlColumnTail(self, f);
        },
    }
}

fn stepNamespace(self: anytype, f: *XmlTableFrame) Error!void {
    f.pending_default_ns = self.eatKw(.default);
    f.stage = .namespace_value_done;
    try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
}

fn stepXmlColumn(self: anytype, f: *XmlTableFrame) Error!void {
    const name = try self.parseName();
    f.pending = .{ .name = name };
    if (self.eatKw(.for_)) {
        _ = try self.expectKw(.ordinality, "ORDINALITY");
        f.pending.ordinality = true;
        return afterXmlColumn(self, f);
    }
    f.pending.type_name = try self.parseTypeName(true, .pg_type);
    return stepXmlColumnTail(self, f);
}

fn stepXmlColumnTail(self: anytype, f: *XmlTableFrame) Error!void {
    while (true) {
        if (self.eatWord("path")) {
            f.stage = .column_path_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
            return;
        }
        if (self.eatKw(.default)) {
            f.stage = .column_default_done;
            try pushFrame(self, .{ .bp = .{ .min_bp = 0 } });
            return;
        }
        if (self.eatKw(.not)) {
            _ = try self.expectKw(.null, "NULL");
            f.pending.not_null = true;
            continue;
        }
        break;
    }
    return afterXmlColumn(self, f);
}

fn afterXmlColumn(self: anytype, f: *XmlTableFrame) Error!void {
    try f.columns.append(self.arena, f.pending);
    if (self.eat(.comma)) return stepXmlColumn(self, f);
    _ = try self.expect(.rparen, "')'");
    const alias = try self.parseOptionalTableAlias();
    const payload = try self.create(ast.XmlTable, .{
        .span = f.start_span,
        .namespaces = try self.finishList(XmlExpr.Namespace, 2, &f.namespaces),
        .row = f.row.?,
        .passing = .{ .by = f.passing_by, .expr = f.passing.? },
        .columns = try self.finishList(ast.XmlTable.Column, 4, &f.columns),
        .alias = alias,
    });
    self.res_table = .{
        .span = f.start_span,
        .lateral = f.lateral,
        .kind = .{ .xml_table = payload },
    };
    popFrame(self);
}
