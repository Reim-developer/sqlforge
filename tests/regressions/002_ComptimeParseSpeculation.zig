//! Regression 002: comptime parsing of function calls and
//! CTAS column lists failed to compile.
//!
//! Bug: speculative parses (typed-literal speculation in
//! expr.zig, AS-columns speculation in ddl.zig) restored
//! parser state inside a `switch` on the caught error.
//! Zig rejects stores to comptime variables that are
//! control-dependent on an error switch ("store to
//! comptime variable depends on runtime condition"), so
//! any comptime parse reaching the speculation failure
//! path - a function call such as count(*), whose '('
//! makes type-name parsing fail - did not compile.
//!
//! Fix: reshape both catches to the if-return form, whose
//! stores are not control-dependent on a switch.

const std = @import("std");
const sqlforge = @import("sqlforge");

test "comptime parse of a function call" {
    const ok = comptime blk: {
        @setEvalBranchQuota(10_000_000);
        var buf: [256 * 1024]u8 align(64) = undefined;
        var bump = sqlforge.mem.ComptimeBump.init(&buf);
        const alloc = bump.allocator();
        var interner_state = sqlforge.interner.ComptimeInterner.init();
        const src = "SELECT count(*), sum(x) FROM t";
        const lexed = try sqlforge.lex.lex(alloc, src);
        var p = sqlforge.parser.ParserType(sqlforge.interner.ComptimeInterner, sqlforge.dialect.descForMode(.sqlite)).init(alloc, &interner_state, src, lexed);
        const stmts = try p.parseStatements();
        break :blk stmts.len == 1 and stmts[0].kind == .query;
    };
    try std.testing.expect(ok);
}

test "comptime parse of CTAS" {
    // The original case used a CTAS column list, a
    // PostgreSQL form; the SQLite CTAS form exercises
    // the same speculation path.
    const ok = comptime blk: {
        @setEvalBranchQuota(10_000_000);
        var buf: [256 * 1024]u8 align(64) = undefined;
        var bump = sqlforge.mem.ComptimeBump.init(&buf);
        const alloc = bump.allocator();
        var interner_state = sqlforge.interner.ComptimeInterner.init();
        const src = "CREATE TABLE t AS SELECT 1, 2";
        const lexed = try sqlforge.lex.lex(alloc, src);
        var p = sqlforge.parser.ParserType(sqlforge.interner.ComptimeInterner, sqlforge.dialect.descForMode(.sqlite)).init(alloc, &interner_state, src, lexed);
        const stmts = try p.parseStatements();
        break :blk stmts.len == 1 and stmts[0].kind == .create_table;
    };
    try std.testing.expect(ok);
}
