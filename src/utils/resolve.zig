//! Resolved extraction: syntactic occurrences merged
//! with the schema checker's own resolution verdicts.
//!
//! The checker records every name-lookup decision in a
//! resolution log (see `schema.checkStatementWithResolutions`);
//! this layer runs that check and merges records into
//! occurrences by span. There is exactly one resolution
//! implementation: the checker's. Occurrences the
//! checker never examined (names inside trigger bodies,
//! constructs outside its validation surface) carry
//! state `unchecked`, never a guessed verdict.

const std = @import("std");
const ast = @import("ast");
const mem = @import("mem");
const schema_mod = @import("schema");
const interner_mod = @import("interner");
const utils = @import("utils.zig");

const Ref = utils.Ref;
const Analysis = utils.Analysis;

pub fn analyze(
    alloc: std.mem.Allocator,
    schema: *const schema_mod.Schema,
    interner: *const interner_mod.Interner,
    source: []const u8,
    stmt: *const ast.Statement,
    options: schema_mod.Options,
) schema_mod.checker.CheckError!Analysis {
    const refs = try utils.allNames(alloc, stmt);
    errdefer alloc.free(refs);

    var log: mem.SmallVector(schema_mod.Resolution, 8) = .{};
    defer log.deinit(alloc);
    var report = try schema_mod.checkStatementWithResolutions(
        alloc,
        schema,
        interner,
        source,
        stmt,
        options,
        &log,
    );
    errdefer report.deinit();

    try merge(alloc, refs, log.constItems());
    return .{ .refs = refs, .report = report, .alloc = alloc };
}

fn severity(state: schema_mod.Resolution.State) u8 {
    return switch (state) {
        .resolved => 0,
        .unchecked => 1,
        .unresolved => 2,
        .ambiguous => 3,
    };
}

fn spanKey(span: utils.Span) u64 {
    return (@as(u64, span.start) << 32) | span.len;
}

fn merge(
    alloc: std.mem.Allocator,
    refs: []Ref,
    records: []const schema_mod.Resolution,
) error{OutOfMemory}!void {
    // One record per span wins. The checker may
    // record the same span twice: with the same
    // verdict (a recursive CTE anchor is checked in
    // two passes), or with a later, stricter verdict
    // (a table binding that resolves, then proves
    // ambiguous under star expansion). The stricter
    // verdict wins; ties keep the first record.
    var by_span = std.AutoHashMap(u64, schema_mod.Resolution).init(alloc);
    defer by_span.deinit();
    for (records) |record| {
        const gop = try by_span.getOrPut(spanKey(record.span));
        if (!gop.found_existing or severity(record.state) > severity(gop.value_ptr.state)) {
            gop.value_ptr.* = record;
        }
    }

    for (refs) |*ref| {
        if (ref.role.isDefinition()) {
            ref.state = .definition;
            continue;
        }
        const record = by_span.get(spanKey(ref.span)) orelse {
            ref.state = .unchecked;
            continue;
        };
        ref.state = switch (record.state) {
            .resolved => .resolved,
            .unresolved => .unresolved,
            .ambiguous => .ambiguous,
            .unchecked => .unchecked,
        };
        if (record.state == .resolved) {
            ref.target = .{
                .kind = switch (record.kind) {
                    .column => .column,
                    .table => .table,
                    .cte => .cte,
                    .alias => .alias,
                    .function => .function,
                    .collation => .collation,
                    .type_name => .type_name,
                    .extract_field => .extract_field,
                    .schema => .schema,
                    .index => .index,
                    .trigger => .trigger,
                    // Field and window records are never
                    // resolved (the checker does not
                    // validate them); map defensively.
                    .field => .column,
                    .window => .alias,
                },
                .binding_display = record.binding_display,
                .column_display = record.column_display,
                .binding_id = record.binding_id,
            };
        }
    }
}
