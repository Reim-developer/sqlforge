//! XML special-form printing, on the printer
//! frame machine.

const std = @import("std");
const ast = @import("ast");
const printer_core = @import("printer.zig");
const machine_mod = @import("machine.zig");
const Ctx = printer_core.Ctx;
const Writer = std.Io.Writer;
const XmlExpr = ast.XmlExpr;

const printName = printer_core.printName;
const printTypeName = printer_core.printTypeName;
const printTableAlias = printer_core.printTableAlias;
const pushFrame = machine_mod.pushFrame;
const popFrame = machine_mod.popFrame;

pub const XmlFrame = struct {
    x: *const XmlExpr,
    stage: enum {
        start,
        item_done,
        single_done,
        version_done,
        path_done,
        passing_done,
    } = .start,
    index: usize = 0,
    phase: u2 = 0,
    started: bool = false,
};

fn pushExpr(ctx: Ctx, f: *XmlFrame, e: *const ast.Expr, stage: @TypeOf(f.stage)) Writer.Error!void {
    f.stage = stage;
    try pushFrame(ctx, .{ .expr = .{ .e = e, .ctx_bp = 0 } });
}

/// The PASSING operand is a primary expression in
/// PostgreSQL, so operator forms print
/// parenthesized.
fn passingNeedsParen(e: *const ast.Expr) bool {
    return switch (e.kind) {
        .binary,
        .between,
        .in_,
        .like,
        .is_null,
        .is_truth,
        .is_distinct_from,
        .quantified,
        .overlaps,
        .cast,
        .collate,
        .at_time_zone,
        .is_json,
        => true,
        else => false,
    };
}

fn printPassing(w: *Writer, by: @TypeOf(@as(XmlExpr.Passing, undefined).by)) Writer.Error!void {
    try w.writeAll(switch (by) {
        .none => " PASSING ",
        .value => " PASSING BY VALUE ",
        .ref => " PASSING BY REF ",
    });
}

pub fn stepXml(w: *Writer, ctx: Ctx, f: *XmlFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            switch (f.x.kind) {
                .element => |e| {
                    try w.writeAll("XMLELEMENT(NAME ");
                    try printName(w, ctx, e.name);
                    f.phase = 0;
                    f.index = 0;
                    f.stage = .item_done;
                    return stepXmlItem(w, ctx, f);
                },
                .forest => {
                    try w.writeAll("XMLFOREST(");
                    f.phase = 2;
                    f.index = 0;
                    f.stage = .item_done;
                    return stepXmlItem(w, ctx, f);
                },
                .pi => |p| {
                    try w.writeAll("XMLPI(NAME ");
                    try printName(w, ctx, p.name);
                    if (p.content) |content| {
                        try w.writeAll(", ");
                        try pushExpr(ctx, f, content, .single_done);
                        return;
                    }
                    try w.writeByte(')');
                    popFrame(ctx);
                },
                .root => |r| {
                    try w.writeAll("XMLROOT(");
                    try pushExpr(ctx, f, r.xml, .single_done);
                },
                .parse => |p| {
                    try w.writeAll(if (p.document)
                        "XMLPARSE(DOCUMENT "
                    else
                        "XMLPARSE(CONTENT ");
                    try pushExpr(ctx, f, p.expr, .single_done);
                },
                .serialize => |s| {
                    try w.writeAll(if (s.document)
                        "XMLSERIALIZE(DOCUMENT "
                    else
                        "XMLSERIALIZE(CONTENT ");
                    try pushExpr(ctx, f, s.expr, .single_done);
                },
                .exists => |e| {
                    try w.writeAll("XMLEXISTS(");
                    try pushExpr(ctx, f, e.path, .path_done);
                },
            }
        },
        .item_done => return stepXmlItem(w, ctx, f),
        .single_done => {
            switch (f.x.kind) {
                .pi, .parse => {
                    try w.writeByte(')');
                    popFrame(ctx);
                },
                .serialize => |s| {
                    try w.writeAll(" AS ");
                    try printTypeName(w, ctx, &s.type_name);
                    try w.writeByte(')');
                    popFrame(ctx);
                },
                .root => |r| {
                    try w.writeAll(", VERSION ");
                    switch (r.version) {
                        .no_value => {
                            try w.writeAll("NO VALUE");
                            f.stage = .version_done;
                            return stepXml(w, ctx, f);
                        },
                        .expr => |e| try pushExpr(ctx, f, e, .version_done),
                    }
                },
                else => unreachable,
            }
        },
        .version_done => {
            const r = f.x.kind.root;
            if (r.standalone) |standalone| {
                try w.writeAll(switch (standalone) {
                    .yes => ", STANDALONE YES",
                    .no => ", STANDALONE NO",
                    .no_value => ", STANDALONE NO VALUE",
                });
            }
            try w.writeByte(')');
            popFrame(ctx);
        },
        .path_done => {
            const e = f.x.kind.exists;
            try printPassing(w, e.passing.by);
            if (passingNeedsParen(e.passing.expr)) try w.writeByte('(');
            try pushExpr(ctx, f, e.passing.expr, .passing_done);
        },
        .passing_done => {
            if (passingNeedsParen(f.x.kind.exists.passing.expr))
                try w.writeByte(')');
            try w.writeByte(')');
            popFrame(ctx);
        },
    }
}

/// Element attributes (phase 0), element
/// content (phase 1), and forest items
/// (phase 2) print as comma lists.
fn stepXmlItem(w: *Writer, ctx: Ctx, f: *XmlFrame) Writer.Error!void {
    if (f.started) {
        f.started = false;
        const name: ?ast.Name = switch (f.phase) {
            0 => f.x.kind.element.attributes[f.index - 1].name,
            2 => f.x.kind.forest[f.index - 1].name,
            else => null,
        };
        if (name) |n| {
            try w.writeAll(" AS ");
            try printName(w, ctx, n);
        }
    }
    switch (f.phase) {
        0 => {
            const e = f.x.kind.element;
            if (f.index == 0 and e.attributes.len > 0) {
                try w.writeAll(", XMLATTRIBUTES(");
            }
            if (f.index < e.attributes.len) {
                if (f.index > 0) try w.writeAll(", ");
                const attr = e.attributes[f.index];
                f.index += 1;
                f.started = true;
                f.stage = .item_done;
                try pushFrame(ctx, .{ .expr = .{ .e = attr.value, .ctx_bp = 0 } });
                return;
            }
            if (e.attributes.len > 0) try w.writeByte(')');
            f.phase = 1;
            f.index = 0;
            return stepXmlItem(w, ctx, f);
        },
        1 => {
            const e = f.x.kind.element;
            if (f.index < e.content.len) {
                try w.writeAll(", ");
                const content = e.content[f.index];
                f.index += 1;
                f.stage = .item_done;
                try pushFrame(ctx, .{ .expr = .{ .e = content, .ctx_bp = 0 } });
                return;
            }
            try w.writeByte(')');
            popFrame(ctx);
        },
        2 => {
            const items = f.x.kind.forest;
            if (f.index < items.len) {
                if (f.index > 0) try w.writeAll(", ");
                const item = items[f.index];
                f.index += 1;
                f.started = true;
                f.stage = .item_done;
                try pushFrame(ctx, .{ .expr = .{ .e = item.value, .ctx_bp = 0 } });
                return;
            }
            try w.writeByte(')');
            popFrame(ctx);
        },
        else => unreachable,
    }
}

/// XMLTABLE on the printer machine.
pub const XmlTableFrame = struct {
    t: *const ast.XmlTable,
    stage: enum {
        start,
        namespace_done,
        row_done,
        passing_done,
        column_path_done,
        column_default_done,
    } = .start,
    index: usize = 0,
    phase: u2 = 0,
};

pub fn stepXmlTable(w: *Writer, ctx: Ctx, f: *XmlTableFrame) Writer.Error!void {
    switch (f.stage) {
        .start => {
            try w.writeAll("XMLTABLE(");
            if (f.t.namespaces.len > 0) {
                try w.writeAll("XMLNAMESPACES(");
                f.index = 0;
                f.stage = .namespace_done;
                return stepNamespace(w, ctx, f);
            }
            f.stage = .row_done;
            try pushFrame(ctx, .{ .expr = .{ .e = f.t.row, .ctx_bp = 0 } });
        },
        .namespace_done => return stepNamespace(w, ctx, f),
        .row_done => {
            try printPassing(w, f.t.passing.by);
            if (passingNeedsParen(f.t.passing.expr)) try w.writeByte('(');
            f.stage = .passing_done;
            try pushFrame(ctx, .{ .expr = .{ .e = f.t.passing.expr, .ctx_bp = 0 } });
        },
        .passing_done => {
            if (passingNeedsParen(f.t.passing.expr)) try w.writeByte(')');
            try w.writeAll(" COLUMNS ");
            f.index = 0;
            return stepXmlColumn(w, ctx, f);
        },
        .column_path_done => {
            f.stage = .column_default_done;
            return stepXmlColumnTail(w, ctx, f);
        },
        .column_default_done => return stepXmlColumnTail(w, ctx, f),
    }
}

fn stepNamespace(w: *Writer, ctx: Ctx, f: *XmlTableFrame) Writer.Error!void {
    // The alias prints after its URI; index
    // already advanced past the entry.
    if (f.index > 0) {
        const prev = f.t.namespaces[f.index - 1];
        if (prev.alias) |alias| {
            try w.writeAll(" AS ");
            try printName(w, ctx, alias);
        }
    }
    if (f.index < f.t.namespaces.len) {
        if (f.index > 0) try w.writeAll(", ");
        const ns = f.t.namespaces[f.index];
        f.index += 1;
        if (ns.is_default) try w.writeAll("DEFAULT ");
        f.stage = .namespace_done;
        try pushFrame(ctx, .{ .expr = .{ .e = ns.uri.?, .ctx_bp = 0 } });
        return;
    }
    try w.writeAll("), ");
    f.stage = .row_done;
    try pushFrame(ctx, .{ .expr = .{ .e = f.t.row, .ctx_bp = 0 } });
}

fn stepXmlColumn(w: *Writer, ctx: Ctx, f: *XmlTableFrame) Writer.Error!void {
    if (f.index >= f.t.columns.len) {
        try w.writeAll(")");
        if (f.t.alias) |alias| try printTableAlias(w, ctx, alias);
        popFrame(ctx);
        return;
    }
    if (f.index > 0) try w.writeAll(", ");
    const column = &f.t.columns[f.index];
    try printName(w, ctx, column.name);
    if (column.ordinality) {
        try w.writeAll(" FOR ORDINALITY");
        f.index += 1;
        return stepXmlColumn(w, ctx, f);
    }
    try w.writeByte(' ');
    try printTypeName(w, ctx, &column.type_name.?);
    f.stage = .column_path_done;
    return stepXmlColumnTail(w, ctx, f);
}

fn stepXmlColumnTail(w: *Writer, ctx: Ctx, f: *XmlTableFrame) Writer.Error!void {
    const column = &f.t.columns[f.index];
    if (f.phase == 0) {
        f.phase = 1;
        if (column.path) |path| {
            try w.writeAll(" PATH ");
            f.stage = .column_path_done;
            try pushFrame(ctx, .{ .expr = .{ .e = path, .ctx_bp = 0 } });
            return;
        }
    }
    if (f.phase == 1) {
        f.phase = 2;
        if (column.default) |default| {
            try w.writeAll(" DEFAULT ");
            f.stage = .column_default_done;
            try pushFrame(ctx, .{ .expr = .{ .e = default, .ctx_bp = 0 } });
            return;
        }
    }
    if (column.not_null) try w.writeAll(" NOT NULL");
    f.index += 1;
    f.phase = 0;
    return stepXmlColumn(w, ctx, f);
}
