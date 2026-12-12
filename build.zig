//! Build orchestration. The module graph, test
//! steps, fuzz steps, playground module, and tools
//! live under build/; this file wires them together.
//!
//! Source is grouped by subsystem under src/ (ast,
//! diag, lex, parse, print, schema, utils, dialect);
//! cross-subsystem imports go through the named
//! modules in build/modules.zig, and files inside a
//! subsystem import each other by relative path.

const std = @import("std");
const modules = @import("build/modules.zig");
const tests = @import("build/tests.zig");
const fuzz = @import("build/fuzz.zig");
const playground = @import("build/playground.zig");
const tools = @import("build/tools.zig");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const mods = modules.makeModules(b, target, optimize, false);
    _ = b.modules.getOrPutValue(b.graph.arena, b.graph.dupeString("sqlforge"), mods.sqlforge) catch @panic("OOM");

    const cli_test_step = tools.add(b, mods, target, optimize);
    _ = tests.add(b, mods, target, optimize, cli_test_step);
    fuzz.add(b, mods, target);
    playground.add(b);
}
