//! XML special-form checking: the child
//! sequence each form checks, the decidable
//! type verdicts, and XMLTABLE binding.

const std = @import("std");
const ast = @import("ast");
const context_mod = @import("context.zig");
const CheckError = context_mod.CheckError;
const ExprInfo = context_mod.ExprInfo;
const Expr = ast.Expr;
const XmlExpr = ast.XmlExpr;
const ColInfo = context_mod.ColInfo;
const SmallVector = @import("mem").SmallVector;

pub fn childCount(x: *const XmlExpr) usize {
    return switch (x.kind) {
        .element => |e| e.attributes.len + e.content.len,
        .forest => |items| items.len,
        .pi => |p| if (p.content != null) 1 else 0,
        .root => |r| 1 + @as(usize, if (r.version == .expr) 1 else 0),
        .parse => 1,
        .serialize => 1,
        .exists => 2,
    };
}

pub fn childAt(x: *const XmlExpr, index: usize) *Expr {
    return switch (x.kind) {
        .element => |e| if (index < e.attributes.len)
            e.attributes[index].value
        else
            e.content[index - e.attributes.len],
        .forest => |items| items[index].value,
        .pi => |p| p.content.?,
        .root => |r| if (index == 0) r.xml else r.version.expr,
        .parse => |p| p.expr,
        .serialize => |s| s.expr,
        .exists => |e| if (index == 0) e.path else e.passing.expr,
    };
}

fn textOk(info: ExprInfo) bool {
    return info.class == .text or info.class == .any or
        info.is_param or context_mod.isNullLiteral(info) or
        (info.literal != null and info.literal.?.is_string);
}

fn xmlOk(info: ExprInfo) bool {
    return info.class == .other or info.class == .any or
        info.is_param or context_mod.isNullLiteral(info) or
        (info.literal != null and info.literal.?.is_string);
}

/// The tail verdict for an XML form after its
/// children checked: result class and declared
/// type, with the decidable operand rules.
pub fn tail(
    self: anytype,
    expr: *const Expr,
    x: *const XmlExpr,
    infos: []const ExprInfo,
    info: *ExprInfo,
) CheckError!void {
    const at = struct {
        fn get(list: []const ExprInfo, i: usize) ExprInfo {
            return if (i < list.len) list[i] else .{ .class = .any, .nullable = true };
        }
    }.get;
    switch (x.kind) {
        .element => |e| {
            for (e.attributes) |attr| {
                if (attr.name == null and attr.value.kind != .column) {
                    try self.fail(expr.span, .constraint_violation, "", "unnamed XML attribute value must be a column reference", .{});
                }
            }
            info.reclassify(.other);
            info.declared = "xml";
        },
        .forest => |items| {
            for (items) |item| {
                if (item.name == null and item.value.kind != .column) {
                    try self.fail(expr.span, .constraint_violation, "", "unnamed XML element value must be a column reference", .{});
                }
            }
            info.reclassify(.other);
            info.declared = "xml";
        },
        .pi => {
            if (x.kind.pi.content != null and !textOk(at(infos, 0))) {
                try self.fail(expr.span, .type_mismatch, "", "XMLPI content must be text", .{});
            }
            info.reclassify(.other);
            info.declared = "xml";
        },
        .root => |r| {
            if (!xmlOk(at(infos, 0))) {
                try self.fail(expr.span, .type_mismatch, "", "XMLROOT operand must be xml", .{});
            }
            if (r.version == .expr and !textOk(at(infos, 1))) {
                try self.fail(expr.span, .type_mismatch, "", "XMLROOT version must be text", .{});
            }
            info.reclassify(.other);
            info.declared = "xml";
        },
        .parse => {
            if (!textOk(at(infos, 0))) {
                try self.fail(expr.span, .type_mismatch, "", "XMLPARSE operand must be text", .{});
            }
            info.reclassify(.other);
            info.declared = "xml";
        },
        .serialize => |s| {
            if (!xmlOk(at(infos, 0))) {
                try self.fail(expr.span, .type_mismatch, "", "XMLSERIALIZE operand must be xml", .{});
            }
            const ti = try self.typeNameInfo(s.type_name, .cast);
            if (ti.class != .text and ti.class != .blob and ti.class != .any) {
                try self.fail(expr.span, .type_mismatch, ti.declared, "cannot cast XMLSERIALIZE result to {s}", .{ti.declared});
            }
            info.reclassify(ti.class);
            info.declared = ti.declared;
            info.element_class = ti.element_class;
        },
        .exists => {
            if (!textOk(at(infos, 0))) {
                try self.fail(expr.span, .type_mismatch, "", "XMLEXISTS path must be text", .{});
            }
            if (!xmlOk(at(infos, 1))) {
                try self.fail(expr.span, .type_mismatch, "", "XMLEXISTS PASSING operand must be xml", .{});
            }
            info.reclassify(.boolean);
            info.declared = "boolean";
        },
    }
}

/// Bind XMLTABLE: namespace URIs, the row
/// expression, and the PASSING operand check
/// in the enclosing scope; columns bind under
/// the alias with their declared types.
pub fn bindXmlTable(self: anytype, te: *const ast.TableExpr, scope: *context_mod.Scope) CheckError!void {
    const xt = te.kind.xml_table;
    const ectx: context_mod.ExprCtx = .{
        .allow_agg = false,
        .allow_window = false,
        .allow_set_returning = false,
    };
    for (xt.namespaces) |ns| {
        if (ns.is_default) {
            try self.fail(xt.span, .constraint_violation, "", "DEFAULT namespace is not supported", .{});
        }
        if (ns.uri) |uri| {
            const uri_info = try self.checkExpr(uri, scope, ectx);
            if (!textOk(uri_info)) {
                try self.fail(uri.span, .type_mismatch, "", "XMLNAMESPACES URI must be text", .{});
            }
        }
    }
    const row_info = try self.checkExpr(xt.row, scope, ectx);
    if (!textOk(row_info)) {
        try self.fail(xt.row.span, .type_mismatch, "", "XMLTABLE row expression must be text", .{});
    }
    const passing_info = try self.checkExpr(xt.passing.expr, scope, ectx);
    if (!xmlOk(passing_info)) {
        try self.fail(xt.passing.expr.span, .type_mismatch, "", "XMLTABLE PASSING operand must be xml", .{});
    }
    var cols: SmallVector(ColInfo, 4) = .{};
    for (xt.columns) |column| {
        const key = try self.nameKey(column.name);
        for (cols.constItems()) |existing| {
            if (std.mem.eql(u8, existing.key, key)) {
                try self.fail(column.name.span, .duplicate_column, self.nameText(column.name), "duplicate XMLTABLE column: {s}", .{self.nameText(column.name)});
            }
        }
        if (column.ordinality) {
            try cols.append(self.alloc, .{
                .name = self.nameText(column.name),
                .key = key,
                .class = .integer,
                .nullable = false,
                .declared = "bigint",
            });
            continue;
        }
        const ti = try self.typeNameInfo(column.type_name.?, .column);
        if (column.path) |path| {
            const path_info = try self.checkExpr(path, scope, ectx);
            if (!textOk(path_info)) {
                try self.fail(path.span, .type_mismatch, "", "XMLTABLE column PATH must be text", .{});
            }
        }
        if (column.default) |default| {
            _ = try self.checkExpr(default, scope, ectx);
        }
        try cols.append(self.alloc, .{
            .name = self.nameText(column.name),
            .key = key,
            .class = ti.class,
            .nullable = !column.not_null,
            .declared = ti.declared,
            .element_class = ti.element_class,
            .type_key = ti.type_key,
            .type_schema_key = ti.type_schema_key,
        });
    }
    const merged = try self.finish(ColInfo, 4, &cols);
    const binding = try self.bindingFromCols(merged, xt.alias, "", "", null);
    try scope.bindings.append(self.alloc, binding);
}
