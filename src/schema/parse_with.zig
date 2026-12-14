//! Shared lex-and-parse orchestration for the schema
//! layer: one `parseWith` drives the lexer and parser
//! for both interner implementations, and `parseOwned`
//! wraps it with the runtime arena and interner
//! ownership the checker and deriver share.

const std = @import("std");
const ast = @import("ast");
const errors = @import("diag");
const lexer = @import("lex");
const parser_mod = @import("parser");
const parse_dialect = @import("dialect");
const interner_mod = @import("interner");

/// Lex and parse `source` under `desc` with
/// `interner`, allocating from `alloc`. On a parse
/// failure the parser's diagnostic lands in
/// `out_diag` (when the parser produced one) and
/// `error.ParseError` propagates.
pub fn parseWith(
    comptime InternerT: type,
    alloc: std.mem.Allocator,
    interner: *InternerT,
    source: []const u8,
    comptime desc: parse_dialect.Desc,
    out_diag: *?errors.Diagnostic,
) error{ OutOfMemory, ParseError }![]ast.Statement {
    try interner.reserveForSource(source.len);
    const lexed = try lexer.lexWithOptions(alloc, source, lexer.Options.fromDesc(desc));
    // The parser carries its frame stack inline
    // (hundreds of KiB), so at runtime it lives in
    // the arena, not on the call stack; the
    // small-stack regression (112) bounds this
    // frame. At comptime there is no call stack to
    // bound and allocator byte memory cannot hold
    // the typed parser, so it stays a local.
    if (@inComptime()) {
        var p = parser_mod.ParserType(InternerT, desc).init(alloc, interner, source, lexed);
        return p.parseStatements() catch |err| {
            if (p.diag) |pd| out_diag.* = pd;
            return err;
        };
    }
    const p = try alloc.create(parser_mod.ParserType(InternerT, desc));
    p.* = parser_mod.ParserType(InternerT, desc).init(alloc, interner, source, lexed);
    return p.parseStatements() catch |err| {
        if (p.diag) |pd| out_diag.* = pd;
        return err;
    };
}

/// A runtime parse owning its arena and interner.
pub const ParsedOwned = struct {
    arena: std.heap.ArenaAllocator,
    interner: interner_mod.Interner,
    statements: []ast.Statement,

    pub fn deinit(self: *ParsedOwned) void {
        self.interner.deinit();
        self.arena.deinit();
    }
};

/// Parse `source` at runtime under `mode`, owning the
/// arena and interner. `alloc` backs the arena (and
/// the interner directly, matching the callers'
/// ownership shapes).
pub fn parseOwned(
    alloc: std.mem.Allocator,
    source: []const u8,
    mode: parse_dialect.Mode,
    out_diag: *errors.Diagnostic,
) error{ OutOfMemory, ParseError }!ParsedOwned {
    return switch (mode) {
        inline else => |m| try parseOwnedMode(m, alloc, source, out_diag),
    };
}

fn parseOwnedMode(
    comptime mode: parse_dialect.Mode,
    alloc: std.mem.Allocator,
    source: []const u8,
    out_diag: *errors.Diagnostic,
) error{ OutOfMemory, ParseError }!ParsedOwned {
    var arena = std.heap.ArenaAllocator.init(alloc);
    errdefer arena.deinit();
    var interner_state = interner_mod.Interner.init(alloc);
    errdefer interner_state.deinit();
    var diag: ?errors.Diagnostic = null;
    const statements = parseWith(
        interner_mod.Interner,
        arena.allocator(),
        &interner_state,
        source,
        parse_dialect.descForMode(mode),
        &diag,
    ) catch |err| {
        if (diag) |d| out_diag.* = d;
        return err;
    };
    return .{ .arena = arena, .interner = interner_state, .statements = statements };
}
