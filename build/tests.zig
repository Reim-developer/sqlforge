//! Test steps: unit tests beside each subsystem
//! module, integration suites, the attack-surface
//! suites, the compile-fail suite, and the playground
//! bridge tests.

const std = @import("std");
const modules = @import("modules.zig");
const tools = @import("tools.zig");
const Modules = modules.Modules;

fn addTestRun(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode, mod: *std.Build.Module, path: []const u8) *std.Build.Step.Run {
    const t = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path(path),
            .target = target,
            .optimize = optimize,
            .imports = &.{.{ .name = "sqlforge", .module = mod }},
        }),
    });
    return b.addRunArtifact(t);
}

/// Create the `test` step and its satellite steps.
pub fn add(b: *std.Build, mods: Modules, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode, tool_tests: tools.ToolTests) *std.Build.Step {
    const test_step = b.step("test", "Run all tests");
    const mod = mods.sqlforge;

    // Unit tests live beside each subsystem module.
    const unit_modules = [_]*std.Build.Module{
        mods.span, mods.mem, mods.interner, mods.diag, mods.lex, mods.ast, mods.dialect, mods.parser, mods.printer, mods.schema, mods.utils, mods.json, mods.diagnostic, mod,
    };
    for (unit_modules) |unit_mod| {
        const t = b.addTest(.{ .root_module = unit_mod });
        test_step.dependOn(&b.addRunArtifact(t).step);
    }

    const integration_tests = [_][]const u8{
        "tests/dialect_test.zig",
        "tests/corpus_test.zig",
        "tests/roundtrip_test.zig",
        "tests/fuzz_test.zig",
        "tests/schema_test.zig",
        "tests/utils_test.zig",
        "tests/json_test.zig",
        "tests/postgres_corpus_checker_test.zig",
        "tests/regressions.zig",
        "tests/leak_probe_test.zig",
    };
    for (integration_tests) |path| {
        test_step.dependOn(&addTestRun(b, target, optimize, mod, path).step);
    }

    // Attack-surface suites. Each has its own step so CI
    // can name it as a separate matrix check; all of
    // them also run under the plain test step.
    const attack_suites = [_]struct { step: []const u8, path: []const u8, desc: []const u8 }{
        .{ .step = "test-hostile", .path = "tests/hostile_structure_test.zig", .desc = "Run the hostile-structure suite" },
        .{ .step = "test-bounds", .path = "tests/resource_bounds_test.zig", .desc = "Run the resource-bounds suite" },
        .{ .step = "test-hostile-postgres", .path = "tests/hostile_postgres_test.zig", .desc = "Run the hostile PostgreSQL suite" },
    };
    for (attack_suites) |suite| {
        const run = addTestRun(b, target, optimize, mod, suite.path);
        b.step(suite.step, suite.desc).dependOn(&run.step);
        test_step.dependOn(&run.step);
    }

    // Compile-fail tests: snippets under
    // tests/compile_fail/ must fail compilation with
    // the expected diagnostic substring. Each snippet
    // compiles against the same module graph as the
    // test suite, driven through the compiler binary
    // with an expected exit code and stderr match. The
    // module arguments are generated from the spec
    // table in modules.zig.
    const compile_fail_step = b.step("test-compile-fail", "Run the compile-fail suite");
    const compile_fail_cases = [_]struct { file: []const u8, expect: []const u8 }{
        .{ .file = "tests/compile_fail/invalid_ddl.zig", .expect = "DDL parse error" },
        .{ .file = "tests/compile_fail/unknown_column.zig", .expect = "no such column" },
        .{ .file = "tests/compile_fail/aggregate_misuse.zig", .expect = "aggregate function not allowed here" },
        .{ .file = "tests/compile_fail/capacity_overflow.zig", .expect = "exceeded" },
    };
    for (compile_fail_cases) |case| {
        const run = b.addSystemCommand(&.{ b.graph.zig_exe, "build-obj", "-fno-emit-bin" });
        modules.addModuleArgs(b, run, mods, case.file);
        run.expectExitCode(1);
        run.expectStdErrMatch(case.expect);
        compile_fail_step.dependOn(&run.step);
        test_step.dependOn(&run.step);
    }

    // Playground bridge tests: the wire model and its
    // reflective builder, compiled natively (the wasm
    // entry module itself is freestanding-only).
    if (tool_tests.cli) |step| test_step.dependOn(step);
    test_step.dependOn(tool_tests.api_extract);

    const bridge_run = addTestRun(b, target, optimize, mod, "playground/packages/wasm-bridge/zig/model.zig");
    b.step("test-playground-bridge", "Run the playground bridge tests").dependOn(&bridge_run.step);
    test_step.dependOn(&bridge_run.step);

    return test_step;
}
