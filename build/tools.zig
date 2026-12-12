//! Documentation, examples, the differential check
//! tool, and benchmarks.

const std = @import("std");
const modules = @import("modules.zig");

pub fn add(b: *std.Build, mods: modules.Modules, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode) void {
    const mod = mods.sqlforge;

    // API reference: Zig autodoc over the public module,
    // generated from doc comments in the source.
    const docs_obj = b.addObject(.{
        .name = "sqlforge",
        .root_module = mod,
    });
    const docs_step = b.step("docs", "Generate the API reference (autodoc)");
    docs_step.dependOn(&b.addInstallDirectory(.{
        .source_dir = docs_obj.getEmittedDocs(),
        .install_dir = .prefix,
        .install_subdir = "docs",
    }).step);

    const examples_step = b.step("examples", "Build and run examples");
    const example_names = [_][]const u8{
        "parse_inspect",
        "round_trip",
        "error_report",
        "walk_ast",
        "schema_check",
        "schema_runtime",
        "comment_trivia",
        "utils_names",
        "utils_unresolved",
        "postgres_partitioning",
        "postgres_schema",
        "postgres_ddl_objects",
        "postgres_alter_index",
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

    // Benchmarks: zbench is a lazy dependency, so
    // consumers of the library never fetch it; it
    // materializes only when the bench step runs.
    const bench_step = b.step("bench", "Run parse throughput benchmarks");
    if (b.lazyDependency("zbench", .{
        .target = target,
        .optimize = .ReleaseFast,
    })) |zbench_dep| {
        const bench_exe = b.createModule(.{
            .root_source_file = b.path("bench/parse_bench.zig"),
            .target = target,
            .optimize = .ReleaseFast,
            .imports = &.{
                .{ .name = "sqlforge", .module = mod },
                .{ .name = "zbench", .module = zbench_dep.module("zbench") },
            },
        });
        bench_exe.addAnonymousImport("accept_corpus", .{
            .root_source_file = b.path("tests/corpus/accept/basic.sql"),
        });
        bench_exe.addAnonymousImport("tcl_corpus", .{
            .root_source_file = b.path("tests/corpus/sqlite_tcl/statements-00.sql"),
        });
        const bench = b.addExecutable(.{
            .name = "sqlforge-bench",
            .root_module = bench_exe,
        });
        bench_step.dependOn(&b.addRunArtifact(bench).step);
    }
}
