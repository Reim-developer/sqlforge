const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // Subsystem modules. Source is grouped by subsystem under
    // src/ (ast, diag, lex, parse, print); cross-subsystem
    // imports go through these named modules, files inside a
    // subsystem import each other by relative path.
    const span_mod = b.createModule(.{
        .root_source_file = b.path("src/ast/span.zig"),
        .target = target,
        .optimize = optimize,
    });
    const mem_mod = b.createModule(.{
        .root_source_file = b.path("src/mem/mem.zig"),
        .target = target,
        .optimize = optimize,
    });
    const interner_mod = b.createModule(.{
        .root_source_file = b.path("src/lex/interner.zig"),
        .target = target,
        .optimize = optimize,
        .imports = &.{.{ .name = "mem", .module = mem_mod }},
    });
    const diag_mod = b.createModule(.{
        .root_source_file = b.path("src/diag/errors.zig"),
        .target = target,
        .optimize = optimize,
        .imports = &.{.{ .name = "span", .module = span_mod }},
    });
    const lex_mod = b.createModule(.{
        .root_source_file = b.path("src/lex/lexer.zig"),
        .target = target,
        .optimize = optimize,
        .imports = &.{
            .{ .name = "span", .module = span_mod },
            .{ .name = "mem", .module = mem_mod },
            .{ .name = "diag", .module = diag_mod },
        },
    });
    const ast_mod = b.createModule(.{
        .root_source_file = b.path("src/ast/ast.zig"),
        .target = target,
        .optimize = optimize,
        .imports = &.{
            .{ .name = "span", .module = span_mod },
            .{ .name = "mem", .module = mem_mod },
            .{ .name = "interner", .module = interner_mod },
        },
    });
    // The dialect seam module. Its imports are the
    // isolation boundary for dialect plugins: AST,
    // lexer, diagnostics, and memory only - no parser
    // or printer internals.
    const dialect_mod = b.createModule(.{
        .root_source_file = b.path("src/dialect/dialect.zig"),
        .target = target,
        .optimize = optimize,
        .imports = &.{
            .{ .name = "ast", .module = ast_mod },
            .{ .name = "lex", .module = lex_mod },
            .{ .name = "diag", .module = diag_mod },
            .{ .name = "mem", .module = mem_mod },
        },
    });
    const parser_mod = b.createModule(.{
        .root_source_file = b.path("src/parse/parser.zig"),
        .target = target,
        .optimize = optimize,
        .imports = &.{
            .{ .name = "ast", .module = ast_mod },
            .{ .name = "lex", .module = lex_mod },
            .{ .name = "diag", .module = diag_mod },
            .{ .name = "interner", .module = interner_mod },
            .{ .name = "mem", .module = mem_mod },
            .{ .name = "dialect", .module = dialect_mod },
        },
    });
    const printer_mod = b.createModule(.{
        .root_source_file = b.path("src/print/printer.zig"),
        .target = target,
        .optimize = optimize,
        .imports = &.{
            .{ .name = "span", .module = span_mod },
            .{ .name = "ast", .module = ast_mod },
            .{ .name = "lex", .module = lex_mod },
            .{ .name = "interner", .module = interner_mod },
            .{ .name = "mem", .module = mem_mod },
            .{ .name = "dialect", .module = dialect_mod },
        },
    });

    const schema_mod = b.createModule(.{
        .root_source_file = b.path("src/schema/schema.zig"),
        .target = target,
        .optimize = optimize,
        .imports = &.{
            .{ .name = "span", .module = span_mod },
            .{ .name = "mem", .module = mem_mod },
            .{ .name = "diag", .module = diag_mod },
            .{ .name = "lex", .module = lex_mod },
            .{ .name = "ast", .module = ast_mod },
            .{ .name = "parser", .module = parser_mod },
            .{ .name = "printer", .module = printer_mod },
            .{ .name = "interner", .module = interner_mod },
            .{ .name = "dialect", .module = dialect_mod },
        },
    });

    const mod = b.addModule("sqlforge", .{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
        .imports = &.{
            .{ .name = "span", .module = span_mod },
            .{ .name = "mem", .module = mem_mod },
            .{ .name = "diag", .module = diag_mod },
            .{ .name = "lex", .module = lex_mod },
            .{ .name = "ast", .module = ast_mod },
            .{ .name = "parser", .module = parser_mod },
            .{ .name = "printer", .module = printer_mod },
            .{ .name = "interner", .module = interner_mod },
            .{ .name = "schema", .module = schema_mod },
            .{ .name = "dialect", .module = dialect_mod },
        },
    });

    const test_step = b.step("test", "Run all tests");

    // Unit tests live beside each subsystem module.
    const unit_modules = [_]*std.Build.Module{
        span_mod, mem_mod, interner_mod, diag_mod, lex_mod, ast_mod, dialect_mod, parser_mod, printer_mod, schema_mod, mod,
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

    // Attack-surface suites. Each has its own step so CI
    // can name it as a separate matrix check; all of
    // them also run under the plain test step.
    const attack_suites = [_]struct { step: []const u8, path: []const u8, desc: []const u8 }{
        .{ .step = "test-hostile", .path = "tests/hostile_structure_test.zig", .desc = "Run the hostile-structure suite" },
        .{ .step = "test-bounds", .path = "tests/resource_bounds_test.zig", .desc = "Run the resource-bounds suite" },
    };
    for (attack_suites) |suite| {
        const t = b.addTest(.{
            .root_module = b.createModule(.{
                .root_source_file = b.path(suite.path),
                .target = target,
                .optimize = optimize,
                .imports = &.{.{ .name = "sqlforge", .module = mod }},
            }),
        });
        const run = b.addRunArtifact(t);
        b.step(suite.step, suite.desc).dependOn(&run.step);
        test_step.dependOn(&run.step);
    }

    const examples_step = b.step("examples", "Build and run examples");
    const example_names = [_][]const u8{
        "parse_inspect",
        "round_trip",
        "error_report",
        "walk_ast",
        "schema_check",
        "schema_runtime",
        "comment_trivia",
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

    const zbench_dep = b.dependency("zbench", .{
        .target = target,
        .optimize = .ReleaseFast,
    });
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
    const bench_step = b.step("bench", "Run parse throughput benchmarks");
    bench_step.dependOn(&b.addRunArtifact(bench).step);

    const fuzz_scale_mod = b.createModule(.{
        .root_source_file = b.path("tools/mutation_fuzz.zig"),
        .target = target,
        .optimize = .ReleaseFast,
        .imports = &.{.{ .name = "sqlforge", .module = mod }},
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
