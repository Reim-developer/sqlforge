//! Fuzz steps: the libFuzzer harness libraries (one
//! per dialect) and the seeded mutation fuzzer.

const std = @import("std");
const modules = @import("modules.zig");

fn addHarness(
    b: *std.Build,
    fuzz_mods: modules.Modules,
    target: std.Build.ResolvedTarget,
    name: []const u8,
    path: []const u8,
    step_name: []const u8,
    step_desc: []const u8,
) void {
    const harness = b.addLibrary(.{
        .name = name,
        .linkage = .static,
        .root_module = b.createModule(.{
            .root_source_file = b.path(path),
            .target = target,
            .optimize = .ReleaseFast,
            .link_libc = true,
            .fuzz = true,
            .imports = &.{.{ .name = "sqlforge", .module = fuzz_mods.sqlforge }},
        }),
    });
    const step = b.step(step_name, step_desc);
    step.dependOn(&b.addInstallArtifact(harness, .{}).step);
}

pub fn add(b: *std.Build, mods: modules.Modules, target: std.Build.ResolvedTarget) void {
    // libFuzzer harnesses: static libraries exporting
    // LLVMFuzzerTestOneInput, linked by clang with
    // -fsanitize=fuzzer,address (see docs/testing.md).
    // One harness per dialect so each coverage session
    // spends its budget on one grammar; the PostgreSQL
    // harness also exercises the JSON serializer and
    // the schema checker.
    const fuzz_mods = modules.makeModules(b, target, .ReleaseFast, true);
    addHarness(b, fuzz_mods, target, "sqlforge-fuzz", "tests/fuzz_harness.zig", "fuzz-harness", "Build the SQLite libFuzzer harness library");
    addHarness(b, fuzz_mods, target, "sqlforge-fuzz-postgres", "tests/fuzz_harness_postgres.zig", "fuzz-harness-postgres", "Build the PostgreSQL libFuzzer harness library");

    const fuzz_scale_mod = b.createModule(.{
        .root_source_file = b.path("tools/mutation_fuzz.zig"),
        .target = target,
        .optimize = .ReleaseFast,
        .imports = &.{.{ .name = "sqlforge", .module = mods.sqlforge }},
    });
    const corpora = [_]struct { name: []const u8, path: []const u8 }{
        .{ .name = "accept_corpus", .path = "tests/corpus/accept/basic.sql" },
        .{ .name = "tcl_corpus", .path = "tests/corpus/sqlite_tcl/statements-00.sql" },
        .{ .name = "sqlsmith_corpus", .path = "tests/corpus/sqlsmith/statements-00.sql" },
        .{ .name = "pg_basic_corpus", .path = "tests/corpus/pg/basic.sql" },
        .{ .name = "pg_only_corpus", .path = "tests/corpus/pg_only/basic.sql" },
        .{ .name = "pg_keyword_corpus", .path = "tests/corpus/pg/keyword_names.sql" },
        .{ .name = "pg_setup_corpus", .path = "tests/corpus/pg/setup.sql" },
        .{ .name = "pg_statements_00", .path = "tests/corpus/pg/statements-00.sql" },
        .{ .name = "pg_statements_01", .path = "tests/corpus/pg/statements-01.sql" },
        .{ .name = "pg_statements_02", .path = "tests/corpus/pg/statements-02.sql" },
        .{ .name = "pg_statements_03", .path = "tests/corpus/pg/statements-03.sql" },
        .{ .name = "mysql_basic_corpus", .path = "tests/corpus/mysql/basic.sql" },
        .{ .name = "mysql_setup_corpus", .path = "tests/corpus/mysql/setup.sql" },
    };
    for (corpora) |corpus| {
        fuzz_scale_mod.addAnonymousImport(corpus.name, .{
            .root_source_file = b.path(corpus.path),
        });
    }
    const fuzz_scale = b.addExecutable(.{
        .name = "sqlforge-mutation-fuzz",
        .root_module = fuzz_scale_mod,
    });
    const fuzz_scale_step = b.step("fuzz-scale", "Run the seeded mutation fuzzer");
    const fuzz_count = b.option(usize, "fuzz-count", "Mutation count for fuzz-scale") orelse 1_000_000;
    const fuzz_seed = b.option(u64, "fuzz-seed", "Seed for fuzz-scale") orelse 0x5eed;
    const fuzz_dialect = b.option([]const u8, "fuzz-dialect", "Dialect for fuzz-scale (sqlite, postgres, or mysql)") orelse "sqlite";
    const fuzz_workers = b.option(usize, "fuzz-workers", "Worker threads for fuzz-scale") orelse 1;
    const fuzz_scale_run = b.addRunArtifact(fuzz_scale);
    fuzz_scale_run.addArg("--count");
    fuzz_scale_run.addArg(b.fmt("{d}", .{fuzz_count}));
    fuzz_scale_run.addArg("--seed");
    fuzz_scale_run.addArg(b.fmt("{d}", .{fuzz_seed}));
    fuzz_scale_run.addArg("--dialect");
    fuzz_scale_run.addArg(fuzz_dialect);
    fuzz_scale_run.addArg("--workers");
    fuzz_scale_run.addArg(b.fmt("{d}", .{fuzz_workers}));
    fuzz_scale_step.dependOn(&fuzz_scale_run.step);
    // Install the runner too, so long sessions can
    // invoke it directly with shard arguments.
    const install_step = b.step("fuzz-tool", "Install the mutation fuzz runner");
    install_step.dependOn(&b.addInstallArtifact(fuzz_scale, .{}).step);
}
