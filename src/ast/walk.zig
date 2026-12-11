//! Comptime AST traversal helpers.
//!
//! One reflective core walks the tree: it recurses
//! through structs, unions, optionals, slices, and
//! pointers by reflection, in pre-order. Two visitor
//! shapes sit on the core:
//!
//! - `walkNodes` visits every node of one target type
//!   (infallible visitor).
//! - `walkCtx` visits every value together with the
//!   context it was reached through: the nearest
//!   enclosing struct (type and pointer), the field of
//!   that struct, and the union type and variant
//!   crossed since that struct, when any. Collections
//!   (slices, arrays, SmallVectors), optionals, and
//!   pointers are transparent: the context passes
//!   through them unchanged. The visitor is fallible
//!   and returns a `WalkAction`; `skip` prunes the
//!   subtree under the visited value.
//!
//! The core is a resumable-frame trampoline, not
//! reflective recursion: generic recursion costs
//! several fat frames per AST level and overflows a
//! 1 MiB thread stack on budget-bounded nesting
//! (subqueries, EXPLAIN chains, expression spines).
//! Frames live in a fixed array, so call-stack use
//! is constant; spine shapes iterate through chunk
//! buffers. Both visitor shapes share the core: the
//! traversal shape of the AST has exactly one
//! implementation.

const std = @import("std");
const ast = @import("ast.zig");

const Span = ast.Span;
const Expr = ast.Expr;
const Query = ast.Query;
const QueryBody = ast.QueryBody;
const Statement = ast.Statement;
const TableExpr = ast.TableExpr;
const Join = TableExpr.Join;
const JoinKind = TableExpr.JoinKind;
const Constraint = TableExpr.Constraint;
const SetOp = QueryBody.SetOp;

/// What the core does after visiting a value:
/// descend into its children, or prune the subtree.
pub const WalkAction = enum { descend, skip };

/// Visit every `Node` reachable from `root` in pre-order. The
/// visitor is called with the context and a pointer to each node;
/// traversal then continues into that node's children.
pub fn walkNodes(
    comptime Node: type,
    comptime Root: type,
    root: *const Root,
    ctx: anytype,
    comptime visit_fn: fn (@TypeOf(ctx), *const Node) void,
) void {
    const Wrap = struct {
        ctx: @TypeOf(ctx),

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
        ) Error!WalkAction {
            _ = U;
            _ = parent;
            _ = field;
            _ = variant;
            if (T == Node) visit_fn(self.ctx, node);
            return .descend;
        }
    };
    var wrap: Wrap = .{ .ctx = ctx };
    walkCtx(root, &wrap) catch unreachable;
}

/// Visit every value reachable from `root` in pre-order,
/// with the context each value was reached through.
///
/// `visitor` points to a struct type declaring
/// `pub const Error` and a generic `visit` called as
/// `visit(T, P, U, visitor, node, parent, field,
/// variant)` where `T` is the visited value's type,
/// `P` the nearest enclosing struct type (`void` at
/// the root), `U` the union type crossed since that
/// struct (`void` when none), `parent` a pointer to
/// the enclosing struct (null at the root), `field`
/// the field of `P` the value was reached through,
/// and `variant` the variant of `U` crossed. `field`
/// and `variant` are comptime-known strings (or
/// null). Any error aborts the walk and propagates.
pub fn walkCtx(root: anytype, visitor: anytype) std.meta.Child(@TypeOf(visitor)).Error!void {
    const Root = @typeInfo(@TypeOf(root)).pointer.child;
    const Visitor = std.meta.Child(@TypeOf(visitor));
    var walker: Walker(Visitor) = .{ .visitor = visitor };
    defer walker.deinit();
    try walker.pushFrame(Root, void, void, null, null, root, null);
    try walker.run();
}

/// The traversal core: a resumable-frame trampoline.
///
/// Reflective recursion costs several fat generic
/// frames per AST level (about 8 KiB per frame in
/// Debug builds), so budget-bounded nesting (32
/// subquery levels, 200 EXPLAINs, 1000-deep
/// expression spines) overflows a 1 MiB thread
/// stack. The trampoline keeps one small frame per
/// ancestor value in a fixed array instead: call
/// stack use is constant, frame-array use is the
/// path length. Path length for non-spine shapes is
/// bounded by the parser's recursion budget (256
/// units, a handful of values per unit), well under
/// the array size; if the array ever fills, the
/// subtree runs under a fresh walker (one array of
/// stack per overflow level, same implementation).
///
/// Spine shapes (join, set-operation, and
/// expression spines) are depth-unbounded or
/// 1000-deep, so their frames iterate spine levels
/// through chunk buffers claimed from a small pool:
/// heads outermost to innermost, the innermost
/// subtree, tails innermost to outermost. When the
/// pool is exhausted (spine nesting deeper than the
/// pool), a spine node falls back to generic
/// field-by-field descent, which the frame array
/// absorbs. Visit order and skip semantics are
/// exactly the reflective formulation's.
fn Walker(comptime Visitor: type) type {
    return struct {
        visitor: *Visitor,
        first: ?*Chunk = null,
        top: ?*Chunk = null,

        const Self = @This();

        /// Frames per heap chunk. Chunks are allocated
        /// on demand and reused after pops; the whole
        /// chain is freed when the walk ends, so walk
        /// depth is bounded by heap, not by a fixed
        /// frame array or the call stack.
        const chunk_frames = 512;

        const Chunk = struct {
            frames: [chunk_frames]Frame = undefined,
            count: usize = 0,
            prev: ?*Chunk = null,
            next: ?*Chunk = null,
        };

        /// A claimed spine buffer: the collected spine
        /// nodes, heap-grown to the spine's full length
        /// so no chunk boundary splits a spine.
        const SpineBuf = struct {
            items: std.ArrayList(*const anyopaque) = .empty,
        };

        const Frame = struct {
            step: *const fn (*Self, *Frame) Visitor.Error!void,
            /// The generic reflective step, restored if
            /// a spine claim or collection fails.
            generic_step: *const fn (*Self, *Frame) Visitor.Error!void = undefined,
            value: *const anyopaque,
            parent: *const anyopaque,
            state: u32 = 0,
            aux: u32 = 0,
            aux2: u32 = 0,
            spine: ?*SpineBuf = null,
        };

        fn deinit(self: *Self) void {
            var chunk = self.first;
            while (chunk) |c| {
                const next = c.next;
                std.heap.page_allocator.destroy(c);
                chunk = next;
            }
            self.first = null;
            self.top = null;
        }

        fn run(self: *Self) Visitor.Error!void {
            while (self.top) |chunk| {
                if (chunk.count == 0) break;
                const frame = &chunk.frames[chunk.count - 1];
                try frame.step(self, frame);
            }
        }

        fn pop(self: *Self) void {
            const chunk = self.top.?;
            chunk.count -= 1;
            if (chunk.count == 0) {
                if (chunk.prev) |prev| self.top = prev;
            }
        }

        /// The chunk a push lands in, allocating (or
        /// reusing a previously allocated chunk) when
        /// the current top is full. Null on allocation
        /// failure; the caller falls back to a fresh
        /// sub-walker, preserving semantics.
        fn pushChunk(self: *Self) ?*Chunk {
            if (self.top) |chunk| {
                if (chunk.count < chunk_frames) return chunk;
                if (chunk.next) |next| {
                    next.count = 0;
                    self.top = next;
                    return next;
                }
                const next = std.heap.page_allocator.create(Chunk) catch return null;
                next.* = .{ .prev = chunk };
                chunk.next = next;
                self.top = next;
                return next;
            }
            const chunk = std.heap.page_allocator.create(Chunk) catch return null;
            chunk.* = .{};
            self.first = chunk;
            self.top = chunk;
            return chunk;
        }

        fn pushFrame(
            self: *Self,
            comptime T: type,
            comptime P: type,
            comptime U: type,
            comptime field: ?[]const u8,
            comptime variant: ?[]const u8,
            value: *const T,
            parent: ?*const P,
        ) Visitor.Error!void {
            const chunk = self.pushChunk() orelse {
                var sub: Self = .{ .visitor = self.visitor };
                defer sub.deinit();
                try sub.pushFrame(T, P, U, field, variant, value, parent);
                try sub.run();
                return;
            };
            const step = stepFn(Visitor, T, P, U, field, variant);
            chunk.frames[chunk.count] = .{
                .step = step,
                .generic_step = step,
                .value = @ptrCast(value),
                .parent = if (P == void) undefined else @ptrCast(parent.?),
            };
            chunk.count += 1;
        }

        fn claimSpine(self: *Self, f: *Frame, comptime kind: enum { join, set_op, expr }) bool {
            _ = self;
            const buf = std.heap.page_allocator.create(SpineBuf) catch return false;
            buf.* = .{};
            f.spine = buf;
            f.state = 0;
            f.aux2 = 0;
            f.step = switch (kind) {
                .join => spineStepJoin,
                .set_op => spineStepSetOp,
                .expr => spineStepExpr,
            };
            return true;
        }

        fn releaseSpine(self: *Self, f: *Frame) void {
            _ = self;
            const buf = f.spine.?;
            buf.items.deinit(std.heap.page_allocator);
            std.heap.page_allocator.destroy(buf);
            f.spine = null;
        }

        fn spineBuf(self: *Self, comptime T: type, f: *Frame) []*const T {
            _ = self;
            return @ptrCast(f.spine.?.items.items);
        }

        /// Abandon a spine whose buffer could not grow:
        /// restore the generic reflective step so the
        /// node descends field by field instead.
        fn abandonSpine(self: *Self, f: *Frame) void {
            self.releaseSpine(f);
            f.step = f.generic_step;
            f.state = 1;
        }

        // Spine frame state packing: stage in bits
        // 0-3, sub-step in bits 4-7, spine index in
        // bits 8+. aux holds the pool slot; aux2 the
        // collected chunk length.
        fn spineState(stage: u32, sub: u32, idx: u32) u32 {
            return stage | (sub << 4) | (idx << 8);
        }

        fn spineStepJoin(self: *Self, f: *Frame) Visitor.Error!void {
            // TableExpr carries no fields after `kind`,
            // so a kind skip needs no trailing visits.
            // If one is added, this assertion fails and
            // the join spine gains a reflective tail
            // like the set-op spine's.
            comptime std.debug.assert(std.meta.fieldIndex(TableExpr, "kind").? == @typeInfo(TableExpr).@"struct".field_names.len - 1);
            const buf = self.spineBuf(TableExpr, f);
            const stage = f.state & 0xf;
            const sub = (f.state >> 4) & 0xf;
            const idx = f.state >> 8;
            switch (stage) {
                0 => {
                    var count: usize = 0;
                    var scan: *const TableExpr = @ptrCast(@alignCast(f.value));
                    while (scan.kind == .join) {
                        count += 1;
                        scan = scan.kind.join.left;
                    }
                    f.spine.?.items.ensureTotalCapacity(std.heap.page_allocator, count) catch {
                        self.abandonSpine(f);
                        return;
                    };
                    var cur: *const TableExpr = @ptrCast(@alignCast(f.value));
                    while (cur.kind == .join) {
                        f.spine.?.items.appendAssumeCapacity(cur);
                        cur = cur.kind.join.left;
                    }
                    f.aux2 = @intCast(count);
                    f.state = spineState(1, 0, 0);
                },
                1 => {
                    const n = f.aux2;
                    if (idx >= n) {
                        f.state = spineState(2, 0, 0);
                        return;
                    }
                    const node = buf[idx];
                    const join = &node.kind.join;
                    switch (sub) {
                        0 => {
                            if (idx > 0) {
                                const parent_join = &buf[idx - 1].kind.join;
                                const paction = try Visitor.visit(*TableExpr, Join, void, self.visitor, &parent_join.left, parent_join, "left", null);
                                if (paction == .skip) {
                                    f.state = spineState(3, 0, idx);
                                    return;
                                }
                                const action = try Visitor.visit(TableExpr, Join, void, self.visitor, node, parent_join, "left", null);
                                if (action == .skip) {
                                    f.state = spineState(3, 0, idx);
                                    return;
                                }
                            }
                            f.state = spineState(1, 1, idx);
                        },
                        1 => {
                            f.state = spineState(1, 2, idx);
                            try self.pushFrame(Span, TableExpr, void, "span", null, &node.span, node);
                        },
                        2 => {
                            f.state = spineState(1, 3, idx);
                            try self.pushFrame(bool, TableExpr, void, "lateral", null, &node.lateral, node);
                        },
                        3 => {
                            const action = try Visitor.visit(TableExpr.Kind, TableExpr, void, self.visitor, &node.kind, node, "kind", null);
                            if (action == .skip) {
                                f.state = spineState(3, 0, idx);
                                return;
                            }
                            f.state = spineState(1, 4, idx);
                        },
                        4 => {
                            const action = try Visitor.visit(Join, TableExpr, TableExpr.Kind, self.visitor, join, node, "kind", "join");
                            if (action == .skip) {
                                f.state = spineState(3, 0, idx);
                                return;
                            }
                            // Join's `left` is its first
                            // field: kind and natural are
                            // tail fields, visited after
                            // the left subtree.
                            f.state = spineState(1, 0, idx + 1);
                        },
                        else => unreachable,
                    }
                },
                2 => {
                    const n = f.aux2;
                    f.state = spineState(3, 0, n);
                    try self.pushFrame(*TableExpr, Join, void, "left", null, &buf[n - 1].kind.join.left, &buf[n - 1].kind.join);
                },
                3 => {
                    if (idx == 0) {
                        self.releaseSpine(f);
                        self.pop();
                        return;
                    }
                    const join = &buf[idx - 1].kind.join;
                    switch (sub) {
                        0 => {
                            f.state = spineState(3, 1, idx);
                            try self.pushFrame(JoinKind, Join, void, "kind", null, &join.kind, join);
                        },
                        1 => {
                            f.state = spineState(3, 2, idx);
                            try self.pushFrame(bool, Join, void, "natural", null, &join.natural, join);
                        },
                        2 => {
                            f.state = spineState(3, 3, idx);
                            try self.pushFrame(*TableExpr, Join, void, "right", null, &join.right, join);
                        },
                        3 => {
                            f.state = spineState(3, 0, idx - 1);
                            try self.pushFrame(?Constraint, Join, void, "constraint", null, &join.constraint, join);
                        },
                        else => unreachable,
                    }
                },
                else => unreachable,
            }
        }

        fn spineStepSetOp(self: *Self, f: *Frame) Visitor.Error!void {
            const buf = self.spineBuf(QueryBody, f);
            const stage = f.state & 0xf;
            const sub = (f.state >> 4) & 0xf;
            const idx = f.state >> 8;
            switch (stage) {
                0 => {
                    var count: usize = 0;
                    var scan: *const QueryBody = @ptrCast(@alignCast(f.value));
                    while (scan.kind == .set_op) {
                        count += 1;
                        scan = scan.kind.set_op.left;
                    }
                    f.spine.?.items.ensureTotalCapacity(std.heap.page_allocator, count) catch {
                        self.abandonSpine(f);
                        return;
                    };
                    var cur: *const QueryBody = @ptrCast(@alignCast(f.value));
                    while (cur.kind == .set_op) {
                        f.spine.?.items.appendAssumeCapacity(cur);
                        cur = cur.kind.set_op.left;
                    }
                    f.aux2 = @intCast(count);
                    f.state = spineState(1, 0, 0);
                },
                1 => {
                    const n = f.aux2;
                    if (idx >= n) {
                        f.state = spineState(2, 0, 0);
                        return;
                    }
                    const node = buf[idx];
                    const set_op = &node.kind.set_op;
                    switch (sub) {
                        0 => {
                            if (idx > 0) {
                                const parent_op = &buf[idx - 1].kind.set_op;
                                const paction = try Visitor.visit(*QueryBody, SetOp, void, self.visitor, &parent_op.left, parent_op, "left", null);
                                if (paction == .skip) {
                                    f.state = spineState(3, 0, idx);
                                    return;
                                }
                                const action = try Visitor.visit(QueryBody, SetOp, void, self.visitor, node, parent_op, "left", null);
                                if (action == .skip) {
                                    f.state = spineState(3, 0, idx);
                                    return;
                                }
                            }
                            f.state = spineState(1, 1, idx);
                        },
                        1 => {
                            f.state = spineState(1, 2, idx);
                            try self.pushFrame(Span, QueryBody, void, "span", null, &node.span, node);
                        },
                        2 => {
                            const action = try Visitor.visit(QueryBody.Kind, QueryBody, void, self.visitor, &node.kind, node, "kind", null);
                            if (action == .skip) {
                                f.state = spineState(4, 0, idx);
                                return;
                            }
                            f.state = spineState(1, 3, idx);
                        },
                        3 => {
                            const action = try Visitor.visit(SetOp, QueryBody, QueryBody.Kind, self.visitor, set_op, node, "kind", "set_op");
                            if (action == .skip) {
                                f.state = spineState(4, 0, idx);
                                return;
                            }
                            f.state = spineState(1, 4, idx);
                        },
                        4 => {
                            f.state = spineState(1, 5, idx);
                            try self.pushFrame(@TypeOf(set_op.op), SetOp, void, "op", null, &set_op.op, set_op);
                        },
                        5 => {
                            f.state = spineState(1, 0, idx + 1);
                            try self.pushFrame(bool, SetOp, void, "all", null, &set_op.all, set_op);
                        },
                        else => unreachable,
                    }
                },
                2 => {
                    const n = f.aux2;
                    f.state = spineState(3, 0, n);
                    try self.pushFrame(*QueryBody, SetOp, void, "left", null, &buf[n - 1].kind.set_op.left, &buf[n - 1].kind.set_op);
                },
                3 => {
                    if (idx == 0) {
                        self.releaseSpine(f);
                        self.pop();
                        return;
                    }
                    switch (sub) {
                        0 => {
                            f.state = spineState(3, 1, idx);
                            try self.pushFrame(*QueryBody, SetOp, void, "right", null, &buf[idx - 1].kind.set_op.right, &buf[idx - 1].kind.set_op);
                        },
                        else => {
                            // Reflective tail: every
                            // QueryBody field after `kind`
                            // (the height fields), in
                            // declaration order.
                            const trailing = comptime blk: {
                                const names = @typeInfo(QueryBody).@"struct".field_names;
                                const kind_idx = std.meta.fieldIndex(QueryBody, "kind").?;
                                break :blk names[kind_idx + 1 ..];
                            };
                            if (sub - 1 >= trailing.len) {
                                f.state = spineState(3, 0, idx - 1);
                                return;
                            }
                            f.state = spineState(3, sub + 1, idx);
                            const node = buf[idx - 1];
                            inline for (trailing, 0..) |field_name, ti| {
                                if (ti == sub - 1) {
                                    try self.pushFrame(@FieldType(QueryBody, field_name), QueryBody, void, field_name, null, &@field(node, field_name), node);
                                }
                            }
                        },
                    }
                },
                4 => {
                    // A kind or variant skip pruned this
                    // node's kind subtree; its trailing
                    // fields are still visited, then the
                    // spine tails resume below it.
                    const trailing = comptime blk: {
                        const names = @typeInfo(QueryBody).@"struct".field_names;
                        const kind_idx = std.meta.fieldIndex(QueryBody, "kind").?;
                        break :blk names[kind_idx + 1 ..];
                    };
                    if (sub >= trailing.len) {
                        f.state = spineState(3, 0, idx);
                        return;
                    }
                    f.state = spineState(4, sub + 1, idx);
                    const node = buf[idx];
                    inline for (trailing, 0..) |field_name, ti| {
                        if (ti == sub) {
                            try self.pushFrame(@FieldType(QueryBody, field_name), QueryBody, void, field_name, null, &@field(node, field_name), node);
                        }
                    }
                },
                else => unreachable,
            }
        }

        fn spineStepExpr(self: *Self, f: *Frame) Visitor.Error!void {
            const buf = self.spineBuf(Expr, f);
            const stage = f.state & 0xf;
            const sub = (f.state >> 4) & 0xf;
            const idx = f.state >> 8;
            switch (stage) {
                0 => {
                    var count: usize = 0;
                    var scan: *const Expr = @ptrCast(@alignCast(f.value));
                    while (spineChild(scan)) |child| {
                        count += 1;
                        scan = child;
                    }
                    f.spine.?.items.ensureTotalCapacity(std.heap.page_allocator, count) catch {
                        self.abandonSpine(f);
                        return;
                    };
                    var cur: *const Expr = @ptrCast(@alignCast(f.value));
                    while (spineChild(cur)) |child| {
                        f.spine.?.items.appendAssumeCapacity(cur);
                        cur = child;
                    }
                    f.aux2 = @intCast(count);
                    f.state = spineState(1, 0, 0);
                },
                1 => {
                    const n = f.aux2;
                    if (idx >= n) {
                        f.state = spineState(2, 0, 0);
                        return;
                    }
                    const node = buf[idx];
                    switch (sub) {
                        0 => {
                            if (idx > 0) {
                                const paction = try visitSpinePointer(self, buf[idx - 1]);
                                if (paction == .skip) {
                                    f.state = spineState(3, 0, idx);
                                    return;
                                }
                                const action = try visitSpineExpr(self, buf[idx - 1], node);
                                if (action == .skip) {
                                    f.state = spineState(3, 0, idx);
                                    return;
                                }
                            }
                            f.state = spineState(1, 1, idx);
                        },
                        1 => {
                            f.state = spineState(1, 2, idx);
                            try self.pushFrame(Span, Expr, void, "span", null, &node.span, node);
                        },
                        2 => {
                            const action = try Visitor.visit(Expr.Kind, Expr, void, self.visitor, &node.kind, node, "kind", null);
                            if (action == .skip) {
                                f.state = spineState(3, 0, idx);
                                try pushExprTrailing(self, node);
                                return;
                            }
                            f.state = spineState(1, 3, idx);
                        },
                        3 => {
                            const action = try visitSpineVariant(self, node);
                            if (action == .skip) {
                                f.state = spineState(3, 0, idx);
                                try pushExprTrailing(self, node);
                                return;
                            }
                            f.state = spineState(1, 4, idx);
                        },
                        else => try spinePreField(self, f, node, sub - 4, idx),
                    }
                },
                2 => {
                    const n = f.aux2;
                    f.state = spineState(3, 0, n);
                    try pushSpineChild(self, buf[n - 1]);
                },
                3 => {
                    if (idx == 0) {
                        self.releaseSpine(f);
                        self.pop();
                        return;
                    }
                    try spineTailField(self, f, buf[idx - 1], sub, idx);
                },
                else => unreachable,
            }
        }

        fn visitSpineExpr(self: *Self, parent: *const Expr, child: *const Expr) Visitor.Error!WalkAction {
            switch (parent.kind) {
                .unary => |*v| return Visitor.visit(Expr, Expr.Unary, void, self.visitor, child, v, "expr", null),
                .binary => |*v| return Visitor.visit(Expr, Expr.Binary, void, self.visitor, child, v, "left", null),
                .is_null => |*v| return Visitor.visit(Expr, Expr.IsNull, void, self.visitor, child, v, "expr", null),
                .is_truth => |*v| return Visitor.visit(Expr, Expr.IsTruth, void, self.visitor, child, v, "expr", null),
                .is_distinct_from => |*v| return Visitor.visit(Expr, Expr.IsDistinctFrom, void, self.visitor, child, v, "left", null),
                .between => |*v| return Visitor.visit(Expr, Expr.Between, void, self.visitor, child, v, "expr", null),
                .in_ => |*v| return Visitor.visit(Expr, Expr.In, void, self.visitor, child, v, "expr", null),
                .like => |*v| return Visitor.visit(Expr, Expr.Like, void, self.visitor, child, v, "expr", null),
                .cast => |*v| return Visitor.visit(Expr, Expr.Cast, void, self.visitor, child, v, "expr", null),
                .subscript => |*v| return Visitor.visit(Expr, Expr.Subscript, void, self.visitor, child, v, "base", null),
                .field => |*v| return Visitor.visit(Expr, Expr.Field, void, self.visitor, child, v, "base", null),
                .collate => |*v| return Visitor.visit(Expr, Expr.Collate, void, self.visitor, child, v, "expr", null),
                .quantified => |*v| return Visitor.visit(Expr, Expr.Quantified, void, self.visitor, child, v, "left", null),
                else => unreachable,
            }
        }

        fn visitSpineVariant(self: *Self, node: *const Expr) Visitor.Error!WalkAction {
            switch (node.kind) {
                .unary => |*v| return Visitor.visit(Expr.Unary, Expr, Expr.Kind, self.visitor, v, node, "kind", "unary"),
                .binary => |*v| return Visitor.visit(Expr.Binary, Expr, Expr.Kind, self.visitor, v, node, "kind", "binary"),
                .is_null => |*v| return Visitor.visit(Expr.IsNull, Expr, Expr.Kind, self.visitor, v, node, "kind", "is_null"),
                .is_truth => |*v| return Visitor.visit(Expr.IsTruth, Expr, Expr.Kind, self.visitor, v, node, "kind", "is_truth"),
                .is_distinct_from => |*v| return Visitor.visit(Expr.IsDistinctFrom, Expr, Expr.Kind, self.visitor, v, node, "kind", "is_distinct_from"),
                .between => |*v| return Visitor.visit(Expr.Between, Expr, Expr.Kind, self.visitor, v, node, "kind", "between"),
                .in_ => |*v| return Visitor.visit(Expr.In, Expr, Expr.Kind, self.visitor, v, node, "kind", "in_"),
                .like => |*v| return Visitor.visit(Expr.Like, Expr, Expr.Kind, self.visitor, v, node, "kind", "like"),
                .cast => |*v| return Visitor.visit(Expr.Cast, Expr, Expr.Kind, self.visitor, v, node, "kind", "cast"),
                .subscript => |*v| return Visitor.visit(Expr.Subscript, Expr, Expr.Kind, self.visitor, v, node, "kind", "subscript"),
                .field => |*v| return Visitor.visit(Expr.Field, Expr, Expr.Kind, self.visitor, v, node, "kind", "field"),
                .collate => |*v| return Visitor.visit(Expr.Collate, Expr, Expr.Kind, self.visitor, v, node, "kind", "collate"),
                .quantified => |*v| return Visitor.visit(Expr.Quantified, Expr, Expr.Kind, self.visitor, v, node, "kind", "quantified"),
                else => unreachable,
            }
        }

        fn visitSpinePointer(self: *Self, parent: *const Expr) Visitor.Error!WalkAction {
            switch (parent.kind) {
                .unary => |*v| return Visitor.visit(*Expr, Expr.Unary, void, self.visitor, &v.expr, v, "expr", null),
                .binary => |*v| return Visitor.visit(*Expr, Expr.Binary, void, self.visitor, &v.left, v, "left", null),
                .is_null => |*v| return Visitor.visit(*Expr, Expr.IsNull, void, self.visitor, &v.expr, v, "expr", null),
                .is_truth => |*v| return Visitor.visit(*Expr, Expr.IsTruth, void, self.visitor, &v.expr, v, "expr", null),
                .is_distinct_from => |*v| return Visitor.visit(*Expr, Expr.IsDistinctFrom, void, self.visitor, &v.left, v, "left", null),
                .between => |*v| return Visitor.visit(*Expr, Expr.Between, void, self.visitor, &v.expr, v, "expr", null),
                .in_ => |*v| return Visitor.visit(*Expr, Expr.In, void, self.visitor, &v.expr, v, "expr", null),
                .like => |*v| return Visitor.visit(*Expr, Expr.Like, void, self.visitor, &v.expr, v, "expr", null),
                .cast => |*v| return Visitor.visit(*Expr, Expr.Cast, void, self.visitor, &v.expr, v, "expr", null),
                .subscript => |*v| return Visitor.visit(*Expr, Expr.Subscript, void, self.visitor, &v.base, v, "base", null),
                .field => |*v| return Visitor.visit(*Expr, Expr.Field, void, self.visitor, &v.base, v, "base", null),
                .collate => |*v| return Visitor.visit(*Expr, Expr.Collate, void, self.visitor, &v.expr, v, "expr", null),
                .quantified => |*v| return Visitor.visit(*Expr, Expr.Quantified, void, self.visitor, &v.left, v, "left", null),
                else => unreachable,
            }
        }

        fn pushSpineChild(self: *Self, parent: *const Expr) Visitor.Error!void {
            switch (parent.kind) {
                .unary => |*v| return self.pushFrame(*Expr, Expr.Unary, void, "expr", null, &v.expr, v),
                .binary => |*v| return self.pushFrame(*Expr, Expr.Binary, void, "left", null, &v.left, v),
                .is_null => |*v| return self.pushFrame(*Expr, Expr.IsNull, void, "expr", null, &v.expr, v),
                .is_truth => |*v| return self.pushFrame(*Expr, Expr.IsTruth, void, "expr", null, &v.expr, v),
                .is_distinct_from => |*v| return self.pushFrame(*Expr, Expr.IsDistinctFrom, void, "left", null, &v.left, v),
                .between => |*v| return self.pushFrame(*Expr, Expr.Between, void, "expr", null, &v.expr, v),
                .in_ => |*v| return self.pushFrame(*Expr, Expr.In, void, "expr", null, &v.expr, v),
                .like => |*v| return self.pushFrame(*Expr, Expr.Like, void, "expr", null, &v.expr, v),
                .cast => |*v| return self.pushFrame(*Expr, Expr.Cast, void, "expr", null, &v.expr, v),
                .subscript => |*v| return self.pushFrame(*Expr, Expr.Subscript, void, "base", null, &v.base, v),
                .field => |*v| return self.pushFrame(*Expr, Expr.Field, void, "base", null, &v.base, v),
                .collate => |*v| return self.pushFrame(*Expr, Expr.Collate, void, "expr", null, &v.expr, v),
                .quantified => |*v| return self.pushFrame(*Expr, Expr.Quantified, void, "left", null, &v.left, v),
                else => unreachable,
            }
        }

        fn spinePreField(self: *Self, f: *Frame, node: *const Expr, pre_idx: u32, idx: u32) Visitor.Error!void {
            switch (node.kind) {
                .unary => |*v| return preField(self, f, "unary", "expr", v, pre_idx, idx),
                .binary => |*v| return preField(self, f, "binary", "left", v, pre_idx, idx),
                .is_null => |*v| return preField(self, f, "is_null", "expr", v, pre_idx, idx),
                .is_truth => |*v| return preField(self, f, "is_truth", "expr", v, pre_idx, idx),
                .is_distinct_from => |*v| return preField(self, f, "is_distinct_from", "left", v, pre_idx, idx),
                .between => |*v| return preField(self, f, "between", "expr", v, pre_idx, idx),
                .in_ => |*v| return preField(self, f, "in_", "expr", v, pre_idx, idx),
                .like => |*v| return preField(self, f, "like", "expr", v, pre_idx, idx),
                .cast => |*v| return preField(self, f, "cast", "expr", v, pre_idx, idx),
                .subscript => |*v| return preField(self, f, "subscript", "base", v, pre_idx, idx),
                .field => |*v| return preField(self, f, "field", "base", v, pre_idx, idx),
                .collate => |*v| return preField(self, f, "collate", "expr", v, pre_idx, idx),
                .quantified => |*v| return preField(self, f, "quantified", "left", v, pre_idx, idx),
                else => unreachable,
            }
        }

        fn preField(
            self: *Self,
            f: *Frame,
            comptime vname: []const u8,
            comptime fname: []const u8,
            v: *const @FieldType(Expr.Kind, vname),
            pre_idx: u32,
            idx: u32,
        ) Visitor.Error!void {
            const V = @FieldType(Expr.Kind, vname);
            const spine_idx = comptime std.meta.fieldIndex(V, fname).?;
            if (pre_idx >= spine_idx) {
                f.state = spineState(1, 0, idx + 1);
                return;
            }
            f.state = spineState(1, 4 + pre_idx + 1, idx);
            inline for (@typeInfo(V).@"struct".field_names, 0..) |field_name, fi| {
                if (fi == pre_idx) {
                    try self.pushFrame(@FieldType(V, field_name), V, void, field_name, null, &@field(v, field_name), v);
                }
            }
        }

        fn spineTailField(self: *Self, f: *Frame, node: *const Expr, sub: u32, idx: u32) Visitor.Error!void {
            switch (node.kind) {
                .unary => |*v| return tailField(self, f, "unary", "expr", node, v, sub, idx),
                .binary => |*v| return tailField(self, f, "binary", "left", node, v, sub, idx),
                .is_null => |*v| return tailField(self, f, "is_null", "expr", node, v, sub, idx),
                .is_truth => |*v| return tailField(self, f, "is_truth", "expr", node, v, sub, idx),
                .is_distinct_from => |*v| return tailField(self, f, "is_distinct_from", "left", node, v, sub, idx),
                .between => |*v| return tailField(self, f, "between", "expr", node, v, sub, idx),
                .in_ => |*v| return tailField(self, f, "in_", "expr", node, v, sub, idx),
                .like => |*v| return tailField(self, f, "like", "expr", node, v, sub, idx),
                .cast => |*v| return tailField(self, f, "cast", "expr", node, v, sub, idx),
                .subscript => |*v| return tailField(self, f, "subscript", "base", node, v, sub, idx),
                .field => |*v| return tailField(self, f, "field", "base", node, v, sub, idx),
                .collate => |*v| return tailField(self, f, "collate", "expr", node, v, sub, idx),
                .quantified => |*v| return tailField(self, f, "quantified", "left", node, v, sub, idx),
                else => unreachable,
            }
        }

        fn tailField(
            self: *Self,
            f: *Frame,
            comptime vname: []const u8,
            comptime fname: []const u8,
            node: *const Expr,
            v: *const @FieldType(Expr.Kind, vname),
            sub: u32,
            idx: u32,
        ) Visitor.Error!void {
            const V = @FieldType(Expr.Kind, vname);
            const spine_idx = comptime std.meta.fieldIndex(V, fname).?;
            const field_count = @typeInfo(V).@"struct".field_names.len;
            const post_count = field_count - spine_idx - 1;
            if (sub < post_count) {
                f.state = spineState(3, sub + 1, idx);
                inline for (@typeInfo(V).@"struct".field_names, 0..) |field_name, fi| {
                    if (fi == spine_idx + 1 + sub) {
                        try self.pushFrame(@FieldType(V, field_name), V, void, field_name, null, &@field(v, field_name), v);
                    }
                }
                return;
            }
            // Reflective tail: every Expr field after
            // `kind` (depth, wheight, and any future
            // trailing field), in declaration order.
            const trailing = comptime blk: {
                const names = @typeInfo(Expr).@"struct".field_names;
                const kind_idx = std.meta.fieldIndex(Expr, "kind").?;
                break :blk names[kind_idx + 1 ..];
            };
            if (sub - post_count < trailing.len) {
                f.state = spineState(3, sub + 1, idx);
                inline for (trailing, 0..) |field_name, ti| {
                    if (ti == sub - post_count) {
                        try self.pushFrame(@FieldType(Expr, field_name), Expr, void, field_name, null, &@field(node, field_name), node);
                    }
                }
                return;
            }
            f.state = spineState(3, 0, idx - 1);
        }

        /// Push the Expr fields after `kind` in reverse
        /// order, so the frame stack visits them in
        /// declaration order after a kind or variant
        /// skip prunes the kind subtree.
        fn pushExprTrailing(self: *Self, node: *const Expr) Visitor.Error!void {
            const trailing = comptime blk: {
                const names = @typeInfo(Expr).@"struct".field_names;
                const kind_idx = std.meta.fieldIndex(Expr, "kind").?;
                break :blk names[kind_idx + 1 ..];
            };
            comptime var ti: usize = trailing.len;
            inline while (ti > 0) {
                ti -= 1;
                const field_name = trailing[ti];
                try self.pushFrame(@FieldType(Expr, field_name), Expr, void, field_name, null, &@field(node, field_name), node);
            }
        }
    };
}

fn stepFn(
    comptime Visitor: type,
    comptime T: type,
    comptime P: type,
    comptime U: type,
    comptime field: ?[]const u8,
    comptime variant: ?[]const u8,
) *const fn (*Walker(Visitor), *Walker(Visitor).Frame) Visitor.Error!void {
    const Impl = struct {
        fn step(w: *Walker(Visitor), f: *Walker(Visitor).Frame) Visitor.Error!void {
            const value: *const T = @ptrCast(@alignCast(f.value));
            const parent: ?*const P = if (P == void) null else @ptrCast(@alignCast(f.parent));
            if (f.state == 0) {
                const action = try Visitor.visit(T, P, U, w.visitor, value, parent, field, variant);
                if (action == .skip) {
                    w.pop();
                    return;
                }
                f.state = 1;
                if (T == TableExpr and value.kind == .join) {
                    if (w.claimSpine(f, .join)) return;
                }
                if (T == QueryBody and value.kind == .set_op) {
                    if (w.claimSpine(f, .set_op)) return;
                }
                if (T == Expr and spineChild(value) != null) {
                    if (w.claimSpine(f, .expr)) return;
                }
            }
            const child_idx = f.state - 1;
            switch (@typeInfo(T)) {
                .@"struct" => |info| {
                    // SmallVector storage past `len` is
                    // uninitialized; walk live elements only.
                    if (comptime @hasDecl(T, "is_small_vector")) {
                        const items = value.constItems();
                        if (child_idx >= items.len) {
                            w.pop();
                            return;
                        }
                        f.state += 1;
                        try w.pushFrame(T.Element, P, U, field, variant, &items[child_idx], parent);
                        return;
                    }
                    if (child_idx >= info.field_names.len) {
                        w.pop();
                        return;
                    }
                    f.state += 1;
                    inline for (info.field_names, 0..) |field_name, fi| {
                        if (fi == child_idx) {
                            try w.pushFrame(@FieldType(T, field_name), T, void, field_name, null, &@field(value, field_name), value);
                        }
                    }
                },
                .@"union" => |info| {
                    if (child_idx >= 1) {
                        w.pop();
                        return;
                    }
                    f.state += 1;
                    inline for (info.field_names) |field_name| {
                        if (std.meta.activeTag(value.*) == @field(std.meta.Tag(T), field_name)) {
                            try w.pushFrame(@FieldType(T, field_name), P, T, field, field_name, &@field(value, field_name), parent);
                        }
                    }
                },
                .optional => |info| {
                    if (child_idx >= 1) {
                        w.pop();
                        return;
                    }
                    f.state += 1;
                    if (value.*) |*inner| {
                        try w.pushFrame(info.child, P, U, field, variant, inner, parent);
                    }
                },
                .pointer => |info| {
                    switch (info.size) {
                        .one => {
                            if (child_idx >= 1) {
                                w.pop();
                                return;
                            }
                            f.state += 1;
                            try w.pushFrame(info.child, P, U, field, variant, value.*, parent);
                        },
                        .slice => {
                            if (info.child == u8 or child_idx >= value.*.len) {
                                w.pop();
                                return;
                            }
                            f.state += 1;
                            try w.pushFrame(info.child, P, U, field, variant, &value.*[child_idx], parent);
                        },
                        else => w.pop(),
                    }
                },
                .array => |info| {
                    if (child_idx >= value.len) {
                        w.pop();
                        return;
                    }
                    f.state += 1;
                    try w.pushFrame(info.child, P, U, field, variant, &value[child_idx], parent);
                },
                else => w.pop(),
            }
        }
    };
    return Impl.step;
}

/// The spine child of an expression: the operand the
/// parser's iterative loops descend through when
/// building deep trees (binary left operands, postfix
/// bases, and their kin). Null for forms whose depth
/// the parser's recursion budget bounds directly.
fn spineChild(e: *const Expr) ?*const Expr {
    return switch (e.kind) {
        .unary => |*v| v.expr,
        .binary => |*v| v.left,
        .is_null => |*v| v.expr,
        .is_truth => |*v| v.expr,
        .is_distinct_from => |*v| v.left,
        .between => |*v| v.expr,
        .in_ => |*v| v.expr,
        .like => |*v| v.expr,
        .cast => |*v| v.expr,
        .subscript => |*v| v.base,
        .field => |*v| v.base,
        .collate => |*v| v.expr,
        .quantified => |*v| v.left,
        else => null,
    };
}

/// Visit every expression in a statement, pre-order.
pub fn walkExprs(
    stmt: *const Statement,
    ctx: anytype,
    comptime visit: fn (@TypeOf(ctx), *const Expr) void,
) void {
    walkNodes(Expr, Statement, stmt, ctx, visit);
}

/// Visit every expression in a query, pre-order.
pub fn walkQueryExprs(
    query: *const Query,
    ctx: anytype,
    comptime visit: fn (@TypeOf(ctx), *const Expr) void,
) void {
    walkNodes(Expr, Query, query, ctx, visit);
}

/// Count the expression nodes in a statement.
pub fn countExprs(stmt: *const Statement) usize {
    var count: usize = 0;
    walkExprs(stmt, &count, struct {
        fn visit(c: *usize, _: *const Expr) void {
            c.* += 1;
        }
    }.visit);
    return count;
}

/// Find the first expression matching a predicate, pre-order.
pub fn findExpr(
    stmt: *const Statement,
    ctx: anytype,
    comptime pred: fn (@TypeOf(ctx), *const Expr) bool,
) ?*const Expr {
    var found: ?*const Expr = null;
    const State = struct {
        ctx: @TypeOf(ctx),
        found: *?*const Expr,
    };
    var state: State = .{ .ctx = ctx, .found = &found };
    walkExprs(stmt, &state, struct {
        fn visit(s: *State, e: *const Expr) void {
            if (s.found.* == null and pred(s.ctx, e)) s.found.* = e;
        }
    }.visit);
    return found;
}

test "walkCtx: context reaches names in novel positions" {
    // A synthetic wrapper the AST does not contain:
    // the reflective core must still deliver every
    // embedded Name with its parent context, so new
    // AST fields are traversed without walker changes.
    const Wrapper = struct {
        direct: ast.Name,
        via_union: union(enum) { named: ast.Name, other: u32 },
        via_list: []const ast.Name,
    };
    const names = [_]ast.Name{
        .{ .span = .{ .start = 0, .len = 1 }, .id = 0 },
        .{ .span = .{ .start = 2, .len = 1 }, .id = 0 },
        .{ .span = .{ .start = 4, .len = 1 }, .id = 0 },
    };
    const root: Wrapper = .{
        .direct = names[0],
        .via_union = .{ .named = names[1] },
        .via_list = names[2..3],
    };
    const Seen = struct {
        fields: [3]?[]const u8 = .{ null, null, null },
        variants: [3]?[]const u8 = .{ null, null, null },
        count: usize = 0,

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
        ) Error!WalkAction {
            _ = U;
            _ = node;
            _ = parent;
            if (T == ast.Name) {
                self.fields[self.count] = field;
                self.variants[self.count] = variant;
                self.count += 1;
            }
            return .descend;
        }
    };
    var seen: Seen = .{};
    try walkCtx(&root, &seen);
    try std.testing.expectEqual(@as(usize, 3), seen.count);
    try std.testing.expectEqualStrings("direct", seen.fields[0].?);
    try std.testing.expect(seen.variants[0] == null);
    try std.testing.expectEqualStrings("via_union", seen.fields[1].?);
    try std.testing.expectEqualStrings("named", seen.variants[1].?);
    try std.testing.expectEqualStrings("via_list", seen.fields[2].?);
}

test "walkCtx: join spine visits every node in pre-order" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    // Build a 200-deep left-deep join chain by hand:
    // ((t0 JOIN t1) JOIN t2) ... The chunked spine
    // walk must visit every TableExpr exactly once,
    // spine nodes outermost first.
    const depth = 200;
    const leaf: TableExpr = .{
        .span = .{ .start = 0, .len = 1 },
        .kind = .{ .table = .{ .name = .{ .span = .{ .start = 0, .len = 1 }, .parts = .{} }, .alias = null } },
    };
    var cur = try arena.create(TableExpr);
    cur.* = leaf;
    var i: usize = 0;
    while (i < depth) : (i += 1) {
        const right = try arena.create(TableExpr);
        right.* = leaf;
        const node = try arena.create(TableExpr);
        node.* = .{
            .span = .{ .start = @intCast(i + 1), .len = 1 },
            .kind = .{ .join = .{
                .left = cur,
                .kind = .inner,
                .natural = false,
                .right = right,
                .constraint = null,
            } },
        };
        cur = node;
    }
    const Counter = struct {
        tables: usize = 0,
        joins: usize = 0,
        first_join_start: ?u32 = null,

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
        ) Error!WalkAction {
            _ = U;
            _ = parent;
            _ = field;
            _ = variant;
            if (T == TableExpr) {
                self.tables += 1;
                if (node.kind == .join) {
                    self.joins += 1;
                    if (self.first_join_start == null) self.first_join_start = node.span.start;
                }
            }
            return .descend;
        }
    };
    var counter: Counter = .{};
    try walkCtx(cur, &counter);
    // depth join nodes + depth right leaves + 1 leftmost leaf.
    try std.testing.expectEqual(@as(usize, 2 * depth + 1), counter.tables);
    try std.testing.expectEqual(@as(usize, depth), counter.joins);
    // Outermost join (span start = depth) visited first.
    try std.testing.expectEqual(@as(u32, depth), counter.first_join_start.?);
}

test "walkCtx: expression spine matches reflective pre-order" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    // Hand-built mixed spine: every spine form nested
    // once, then 150 binary layers so the walk crosses
    // chunk boundaries. The chunked walk must produce
    // exactly the visit sequence of the plain
    // reflective formulation (the reference below).
    const mk = struct {
        fn leaf(a: std.mem.Allocator, start: u32) !*Expr {
            const e = try a.create(Expr);
            e.* = .{ .span = .{ .start = start, .len = 1 }, .kind = .{ .literal = .{ .number = "1" } }, .depth = 1 };
            return e;
        }
        fn wrap(a: std.mem.Allocator, start: u32, kind: Expr.Kind) !*Expr {
            const e = try a.create(Expr);
            e.* = .{ .span = .{ .start = start, .len = 1 }, .kind = kind, .depth = 2 };
            return e;
        }
        fn name(start: u32) ast.Name {
            return .{ .span = .{ .start = start, .len = 1 }, .id = 0 };
        }
    };
    var cur = try mk.leaf(arena, 0);
    cur = try mk.wrap(arena, 1, .{ .field = .{ .base = cur, .name = mk.name(1) } });
    cur = try mk.wrap(arena, 2, .{ .subscript = .{ .base = cur, .index = try mk.leaf(arena, 2), .slice = null } });
    cur = try mk.wrap(arena, 3, .{ .collate = .{ .expr = cur, .name = mk.name(3) } });
    cur = try mk.wrap(arena, 4, .{ .is_null = .{ .expr = cur, .negated = true } });
    cur = try mk.wrap(arena, 5, .{ .between = .{ .expr = cur, .negated = false, .low = try mk.leaf(arena, 5), .high = try mk.leaf(arena, 5) } });
    cur = try mk.wrap(arena, 6, .{ .unary = .{ .op = .neg, .expr = cur } });
    {
        var list: Expr.InSource = .{ .list = .{} };
        try list.list.append(arena, try mk.leaf(arena, 7));
        try list.list.append(arena, try mk.leaf(arena, 7));
        cur = try mk.wrap(arena, 7, .{ .in_ = .{ .expr = cur, .negated = false, .source = list } });
    }
    cur = try mk.wrap(arena, 8, .{ .like = .{ .expr = cur, .negated = false, .op = .like, .pattern = try mk.leaf(arena, 8), .escape = try mk.leaf(arena, 8) } });
    cur = try mk.wrap(arena, 9, .{ .is_distinct_from = .{ .left = cur, .right = try mk.leaf(arena, 9), .negated = false } });
    cur = try mk.wrap(arena, 10, .{ .quantified = .{ .op = .eq, .quantifier = .any, .left = cur, .right = try mk.leaf(arena, 10) } });
    {
        var type_name: ast.TypeName = .{ .span = .{ .start = 11, .len = 1 }, .names = .{} };
        try type_name.names.append(arena, mk.name(11));
        cur = try mk.wrap(arena, 11, .{ .cast = .{ .expr = cur, .type_name = type_name } });
    }
    cur = try mk.wrap(arena, 12, .{ .is_truth = .{ .expr = cur, .negated = false, .value = .true_ } });
    for (0..150) |i| {
        cur = try mk.wrap(arena, @intCast(100 + i), .{ .binary = .{ .op = .add, .left = cur, .right = try mk.leaf(arena, @intCast(100 + i)) } });
    }

    const Recorder = struct {
        alloc: std.mem.Allocator,
        entries: std.ArrayList([]const u8) = .empty,

        pub const Error = std.mem.Allocator.Error;

        pub fn visit(
            comptime T: type,
            comptime P: type,
            comptime U: type,
            self: *@This(),
            node: *const T,
            parent: ?*const P,
            comptime field: ?[]const u8,
            comptime variant: ?[]const u8,
        ) Error!WalkAction {
            _ = U;
            _ = node;
            _ = parent;
            try self.entries.append(self.alloc, try std.fmt.allocPrint(self.alloc, "{s}|{s}|{s}", .{ @typeName(T), field orelse "-", variant orelse "-" }));
            return .descend;
        }
    };
    var actual: Recorder = .{ .alloc = arena };
    try walkCtx(cur, &actual);

    var expected: std.ArrayList([]const u8) = .empty;
    try refWalk(Expr, cur, null, null, arena, &expected);

    try std.testing.expectEqual(expected.items.len, actual.entries.items.len);
    for (expected.items, actual.entries.items) |e, a| {
        try std.testing.expectEqualStrings(e, a);
    }
}

/// Plain reflective reference walk (test oracle):
/// visits every value in pre-order with no spine
/// handling. Only safe at modest depths.
fn refWalk(
    comptime T: type,
    value: *const T,
    comptime field: ?[]const u8,
    comptime variant: ?[]const u8,
    alloc: std.mem.Allocator,
    entries: *std.ArrayList([]const u8),
) std.mem.Allocator.Error!void {
    try entries.append(alloc, try std.fmt.allocPrint(alloc, "{s}|{s}|{s}", .{ @typeName(T), field orelse "-", variant orelse "-" }));
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            if (comptime @hasDecl(T, "is_small_vector")) {
                for (value.constItems()) |*item| try refWalk(T.Element, item, field, variant, alloc, entries);
                return;
            }
            inline for (info.field_names) |field_name| {
                try refWalk(@FieldType(T, field_name), &@field(value, field_name), field_name, null, alloc, entries);
            }
        },
        .@"union" => |info| {
            inline for (info.field_names) |field_name| {
                if (std.meta.activeTag(value.*) == @field(std.meta.Tag(T), field_name)) {
                    try refWalk(@FieldType(T, field_name), &@field(value, field_name), field, field_name, alloc, entries);
                }
            }
        },
        .optional => |info| {
            if (value.*) |*inner| try refWalk(info.child, inner, field, variant, alloc, entries);
        },
        .pointer => |info| {
            switch (info.size) {
                .one => try refWalk(info.child, value.*, field, variant, alloc, entries),
                .slice => {
                    if (info.child != u8) {
                        for (value.*) |*item| try refWalk(info.child, item, field, variant, alloc, entries);
                    }
                },
                else => {},
            }
        },
        .array => |info| {
            for (value) |*item| try refWalk(info.child, item, field, variant, alloc, entries);
        },
        else => {},
    }
}

test "walkCtx: expression spine skip prunes like the reflective walk" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    // (leaf + leaf) + leaf, outermost span start 3.
    const leaf = struct {
        fn make(a: std.mem.Allocator, start: u32) !*Expr {
            const e = try a.create(Expr);
            e.* = .{ .span = .{ .start = start, .len = 1 }, .kind = .{ .literal = .{ .number = "1" } }, .depth = 1 };
            return e;
        }
    }.make;
    const inner = try arena.create(Expr);
    inner.* = .{ .span = .{ .start = 2, .len = 1 }, .kind = .{ .binary = .{ .op = .add, .left = try leaf(arena, 0), .right = try leaf(arena, 1) } }, .depth = 2 };
    const outer = try arena.create(Expr);
    outer.* = .{ .span = .{ .start = 3, .len = 1 }, .kind = .{ .binary = .{ .op = .add, .left = inner, .right = try leaf(arena, 4) } }, .depth = 3 };

    // Skipping the inner Expr prunes its subtree; the
    // outer right leaf and both depth fields remain.
    const Skipper = struct {
        exprs: usize = 0,
        depths: usize = 0,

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
        ) Error!WalkAction {
            _ = U;
            _ = parent;
            _ = variant;
            if (T == Expr) {
                self.exprs += 1;
                if (node.span.start == 2) return .skip;
            }
            if (T == u32 and field != null and std.mem.eql(u8, field.?, "depth")) self.depths += 1;
            return .descend;
        }
    };
    var skipper: Skipper = .{};
    try walkCtx(outer, &skipper);
    // Outer Expr, inner Expr (skipped), outer right leaf.
    try std.testing.expectEqual(@as(usize, 3), skipper.exprs);
    // Depth fields: outer Expr and the right leaf; the
    // skipped inner Expr contributes none.
    try std.testing.expectEqual(@as(usize, 2), skipper.depths);
}

test "walkCtx: set-op spine matches reflective pre-order" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    const leaf = struct {
        fn make(a: std.mem.Allocator, start: u32) !*QueryBody {
            const b = try a.create(QueryBody);
            b.* = .{
                .span = .{ .start = start, .len = 1 },
                .kind = .{ .values = &.{} },
                .qheight = start,
                .wheight = start + 1,
                .side_height = start + 2,
            };
            return b;
        }
    }.make;
    var cur = try leaf(arena, 0);
    for (0..40) |i| {
        const node = try arena.create(QueryBody);
        node.* = .{
            .span = .{ .start = @intCast(100 + i), .len = 1 },
            .kind = .{ .set_op = .{ .op = .union_, .all = i % 2 == 0, .left = cur, .right = try leaf(arena, @intCast(200 + i)) } },
            .qheight = @intCast(i),
            .wheight = @intCast(i + 1),
            .side_height = @intCast(i + 2),
        };
        cur = node;
    }

    const Recorder = struct {
        alloc: std.mem.Allocator,
        entries: std.ArrayList([]const u8) = .empty,

        pub const Error = std.mem.Allocator.Error;

        pub fn visit(
            comptime T: type,
            comptime P: type,
            comptime U: type,
            self: *@This(),
            node: *const T,
            parent: ?*const P,
            comptime field: ?[]const u8,
            comptime variant: ?[]const u8,
        ) Error!WalkAction {
            _ = U;
            _ = node;
            _ = parent;
            try self.entries.append(self.alloc, try std.fmt.allocPrint(self.alloc, "{s}|{s}|{s}", .{ @typeName(T), field orelse "-", variant orelse "-" }));
            return .descend;
        }
    };
    var actual: Recorder = .{ .alloc = arena };
    try walkCtx(cur, &actual);

    var expected: std.ArrayList([]const u8) = .empty;
    try refWalk(QueryBody, cur, null, null, arena, &expected);

    try std.testing.expectEqual(expected.items.len, actual.entries.items.len);
    for (expected.items, actual.entries.items) |e, a| {
        try std.testing.expectEqualStrings(e, a);
    }
}

test "walkCtx: join spine matches reflective pre-order" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    const leaf: TableExpr = .{
        .span = .{ .start = 0, .len = 1 },
        .kind = .{ .table = .{ .name = .{ .span = .{ .start = 0, .len = 1 }, .parts = .{} }, .alias = null } },
    };
    var cur = try arena.create(TableExpr);
    cur.* = leaf;
    for (0..40) |i| {
        const right = try arena.create(TableExpr);
        right.* = leaf;
        const node = try arena.create(TableExpr);
        node.* = .{
            .span = .{ .start = @intCast(i + 1), .len = 1 },
            .lateral = i % 3 == 0,
            .kind = .{ .join = .{
                .left = cur,
                .kind = .left,
                .natural = i % 2 == 0,
                .right = right,
                .constraint = null,
            } },
        };
        cur = node;
    }

    const Recorder = struct {
        alloc: std.mem.Allocator,
        entries: std.ArrayList([]const u8) = .empty,

        pub const Error = std.mem.Allocator.Error;

        pub fn visit(
            comptime T: type,
            comptime P: type,
            comptime U: type,
            self: *@This(),
            node: *const T,
            parent: ?*const P,
            comptime field: ?[]const u8,
            comptime variant: ?[]const u8,
        ) Error!WalkAction {
            _ = U;
            _ = node;
            _ = parent;
            try self.entries.append(self.alloc, try std.fmt.allocPrint(self.alloc, "{s}|{s}|{s}", .{ @typeName(T), field orelse "-", variant orelse "-" }));
            return .descend;
        }
    };
    var actual: Recorder = .{ .alloc = arena };
    try walkCtx(cur, &actual);

    var expected: std.ArrayList([]const u8) = .empty;
    try refWalk(TableExpr, cur, null, null, arena, &expected);

    try std.testing.expectEqual(expected.items.len, actual.entries.items.len);
    for (expected.items, actual.entries.items) |e, a| {
        try std.testing.expectEqualStrings(e, a);
    }
}
