//! libFuzzer harness: parse, print, reparse, and
//! require structural equality. A round-trip failure
//! panics, which libFuzzer reports as a crash with
//! the reproducing input. Built as a static library
//! by the fuzz-harness build step and linked with
//! clang's fuzzer runtime; see docs/testing.md.

const std = @import("std");
const sqlforge = @import("sqlforge");

/// One arena reused across iterations, reset with
/// retained capacity after each input. Creating and
/// destroying an arena over the page allocator per
/// iteration churns mmap/munmap pairs; under ASan
/// the shadow and quarantine bookkeeping for that
/// churn grows RSS without bound even though every
/// allocation is freed. Reuse keeps the working set
/// at the high-water mark of a single iteration.
var arena_state: ?std.heap.ArenaAllocator = null;

export fn LLVMFuzzerTestOneInput(data: [*]const u8, size: usize) c_int {
    const input = data[0..size];
    if (arena_state == null) {
        arena_state = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    }
    var arena = &arena_state.?;
    defer _ = arena.reset(.retain_capacity);
    const allocator = arena.allocator();
    var parsed = sqlforge.parse(allocator, input, .sqlite) catch return 0;
    defer parsed.deinit();
    const printed = parsed.printStatementsAlloc(allocator) catch return 0;
    defer allocator.free(printed);
    var reparsed = sqlforge.parse(allocator, printed, .sqlite) catch {
        @panic("round-trip reparse failed");
    };
    defer reparsed.deinit();
    if (parsed.statements.len != reparsed.statements.len) {
        @panic("round-trip statement count mismatch");
    }
    for (parsed.statements, reparsed.statements) |*a, *b| {
        if (!parsed.eqlStatement(a, &reparsed, b)) {
            @panic("round-trip AST mismatch");
        }
    }
    // The comment-preserving print must also reparse
    // to equal statements.
    const printed_comments = parsed.printStatementsAllocWithComments(allocator) catch return 0;
    defer allocator.free(printed_comments);
    var reparsed_comments = sqlforge.parse(allocator, printed_comments, .sqlite) catch {
        @panic("comment round-trip reparse failed");
    };
    defer reparsed_comments.deinit();
    if (parsed.statements.len != reparsed_comments.statements.len) {
        @panic("comment round-trip statement count mismatch");
    }
    for (parsed.statements, reparsed_comments.statements) |*a, *b| {
        if (!parsed.eqlStatement(a, &reparsed_comments, b)) {
            @panic("comment round-trip AST mismatch");
        }
    }
    if (parsed.comments.len != reparsed_comments.comments.len) {
        @panic("comment round-trip comment count mismatch");
    }
    return 0;
}
