const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const mod = b.addModule("sqlforge", .{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
    });

    const test_step = b.step("test", "Run all tests");

    const unit_tests = b.addTest(.{ .root_module = mod });
    test_step.dependOn(&b.addRunArtifact(unit_tests).step);

    const integration_tests = [_][]const u8{
        "tests/corpus_test.zig",
        "tests/roundtrip_test.zig",
        "tests/fuzz_test.zig",
        "tests/regressions.zig",
    };
    for (integration_tests) |path| {
        const t = b.addTest(.{
            .root_module = b.createModule(.{
                .root_source_file = b.path(path),
                .target = target,
                .optimize = optimize,
                .imports = &.{.{ .name = "sqlforge", .module = mod }},
            }),
        });
        test_step.dependOn(&b.addRunArtifact(t).step);
    }

    const examples_step = b.step("examples", "Build and run examples");
    const example_names = [_][]const u8{
        "parse_inspect",
        "round_trip",
        "error_report",
        "walk_ast",
    };
    for (example_names) |name| {
        const exe = b.addExecutable(.{
            .name = name,
            .root_module = b.createModule(.{
                .root_source_file = b.path(b.fmt("examples/{s}.zig", .{name})),
                .target = target,
                .optimize = optimize,
                .imports = &.{.{ .name = "sqlforge", .module = mod }},
            }),
        });
        examples_step.dependOn(&b.addRunArtifact(exe).step);
    }

    const check_tool = b.addExecutable(.{
        .name = "sqlforge-check",
        .root_module = b.createModule(.{
            .root_source_file = b.path("tools/check.zig"),
            .target = target,
            .optimize = .ReleaseFast,
            .imports = &.{.{ .name = "sqlforge", .module = mod }},
        }),
    });
    const check_step = b.step("check-tool", "Build the differential check tool");
    check_step.dependOn(&b.addInstallArtifact(check_tool, .{}).step);

    const bench_exe = b.addExecutable(.{
        .name = "sqlforge-bench",
        .root_module = b.createModule(.{
            .root_source_file = b.path("bench/parse_bench.zig"),
            .target = target,
            .optimize = .ReleaseFast,
            .imports = &.{.{ .name = "sqlforge", .module = mod }},
        }),
    });
    const bench_step = b.step("bench", "Run parse throughput benchmarks");
    bench_step.dependOn(&b.addRunArtifact(bench_exe).step);
}
