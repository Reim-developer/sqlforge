// Regression 114: spine walks must visit exactly
// the reflective pre-order sequence.
//
// Bug: the ast module root carried no test pull-in
// block, so walk.zig's spine-vs-reflective oracle
// test never compiled or ran (it also used
// @fromBackingInt on InternedId, a u32). Reviving
// it exposed three divergences: the expression
// spine never visited `wheight`, the set-op spine
// never visited `qheight`/`wheight`/`side_height`,
// and no spine visited the spine-child pointer
// field (*Expr, *QueryBody, *TableExpr) the
// reflective walk visits before the child node.
// Any consumer keying on field identity (height
// audits, name collection with parent context)
// silently missed those values on spine shapes.
//
// Fix: ast.zig pulls in its submodule tests; the
// spine steppers visit trailing fields reflectively
// (every field after `kind`, in declaration order,
// including after kind/variant skips) and visit
// spine-child pointer fields before the child.
// Teeth: with the walk fixes reverted, the oracle
// tests in walk.zig fail (3396 expected entries,
// 3234 found); the wheight count below is 0 on the
// old spine stepper.
const std = @import("std");
const sqlforge = @import("sqlforge");
const testing = std.testing;

const ast = sqlforge.ast;

test "regression 114: spine walk visits height and pointer fields" {
    const alloc = testing.allocator;
    var parsed = try sqlforge.parse(alloc, "SELECT a + b + c FROM t UNION ALL SELECT a FROM t UNION ALL SELECT a FROM t", .sqlite);
    defer parsed.deinit();

    const Counter = struct {
        wheights: usize = 0,
        qheights: usize = 0,
        expr_ptrs: usize = 0,
        body_ptrs: usize = 0,

        pub const Error = error{};

        pub fn visit(
            comptime T: type,
            comptime P: type,
            comptime U: type,
            self: *@This(),
            node: *const T,
            parent: ?*const P,
            comptime field: ?[]const u8,
            comptime variant: ?[]const u8,
        ) Error!ast.walk.WalkAction {
            _ = U;
            _ = node;
            _ = parent;
            _ = variant;
            if (T == u32 and field != null and std.mem.eql(u8, field.?, "wheight")) self.wheights += 1;
            if (T == u32 and field != null and std.mem.eql(u8, field.?, "qheight")) self.qheights += 1;
            if (T == *ast.Expr) self.expr_ptrs += 1;
            if (T == *ast.QueryBody) self.body_ptrs += 1;
            return .descend;
        }
    };
    var counter: Counter = .{};
    try ast.walk.walkCtx(&parsed.statements[0], &counter);
    // Two binary spine nodes plus three leaf columns
    // and the a/b/c leaves: every Expr contributes a
    // wheight, including the two on the spine.
    try testing.expect(counter.wheights >= 5);
    // Query plus three QueryBody nodes (two set-op
    // spines, three select arms share bodies): every
    // QueryBody contributes a qheight.
    try testing.expect(counter.qheights >= 3);
    try testing.expect(counter.expr_ptrs >= 2);
    try testing.expect(counter.body_ptrs >= 2);
}
