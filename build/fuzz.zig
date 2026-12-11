//! Fuzz steps: the libFuzzer harness library and the
//! seeded mutation fuzzer.

const std = @import("std");
const modules = @import("modules.zig");

pub fn add(b: *std.Build, mods: modules.Modules, target: std.Build.ResolvedTarget) void {
    // libFuzzer harness: a static library exporting
    // LLVMFuzzerTestOneInput, linked by clang with
    // -fsanitize=fuzzer,address (see docs/testing.md).
    const fuzz_mods = modules.makeModules(b, target, .ReleaseFast, true);
    const fuzz_harness = b.addLibrary(.{
        .name = "sqlforge-fuzz",
        .linkage = .static,
        .root_module = b.createModule(.{
            .root_source_file = b.path("tests/fuzz_harness.zig"),
            .target = target,
            .optimize = .ReleaseFast,
            .link_libc = true,
            .fuzz = true,
            .imports = &.{.{ .name = "sqlforge", .module = fuzz_mods.sqlforge }},
        }),
    });
    const fuzz_harness_step = b.step("fuzz-harness", "Build the libFuzzer harness library");
    fuzz_harness_step.dependOn(&b.addInstallArtifact(fuzz_harness, .{}).step);

    const fuzz_scale_mod = b.createModule(.{
        .root_source_file = b.path("tools/mutation_fuzz.zig"),
        .target = target,
        .optimize = .ReleaseFast,
        .imports = &.{.{ .name = "sqlforge", .module = mods.sqlforge }},
    });
    fuzz_scale_mod.addAnonymousImport("accept_corpus", .{
        .root_source_file = b.path("tests/corpus/accept/basic.sql"),
    });
    fuzz_scale_mod.addAnonymousImport("tcl_corpus", .{
        .root_source_file = b.path("tests/corpus/sqlite_tcl/statements-00.sql"),
    });
    fuzz_scale_mod.addAnonymousImport("sqlsmith_corpus", .{
        .root_source_file = b.path("tests/corpus/sqlsmith/statements-00.sql"),
    });
    const fuzz_scale = b.addExecutable(.{
        .name = "sqlforge-mutation-fuzz",
        .root_module = fuzz_scale_mod,
    });
    const fuzz_scale_step = b.step("fuzz-scale", "Run the seeded mutation fuzzer");
    const fuzz_count = b.option(usize, "fuzz-count", "Mutation count for fuzz-scale") orelse 1_000_000;
    const fuzz_seed = b.option(u64, "fuzz-seed", "Seed for fuzz-scale") orelse 0x5eed;
    const fuzz_scale_run = b.addRunArtifact(fuzz_scale);
    fuzz_scale_run.addArg("--count");
    fuzz_scale_run.addArg(b.fmt("{d}", .{fuzz_count}));
    fuzz_scale_run.addArg("--seed");
    fuzz_scale_run.addArg(b.fmt("{d}", .{fuzz_seed}));
    fuzz_scale_step.dependOn(&fuzz_scale_run.step);
}
