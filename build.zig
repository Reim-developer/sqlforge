const std = @import("std");

const Modules = struct {
    span: *std.Build.Module,
    mem: *std.Build.Module,
    interner: *std.Build.Module,
    diag: *std.Build.Module,
    lex: *std.Build.Module,
    ast: *std.Build.Module,
    dialect: *std.Build.Module,
    parser: *std.Build.Module,
    printer: *std.Build.Module,
    schema: *std.Build.Module,
    utils: *std.Build.Module,
    sqlforge: *std.Build.Module,
};

/// Create the subsystem module graph. `fuzz` enables
/// coverage instrumentation on every module for the
/// libFuzzer harness build.
fn makeModules(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode, fuzz: bool) Modules {
    const span_mod = b.createModule(.{
        .root_source_file = b.path("src/ast/span.zig"),
        .target = target,
        .optimize = optimize,
        .fuzz = fuzz,
    });
    const mem_mod = b.createModule(.{
        .root_source_file = b.path("src/mem/mem.zig"),
        .target = target,
        .optimize = optimize,
        .fuzz = fuzz,
    });
    const interner_mod = b.createModule(.{
        .root_source_file = b.path("src/lex/interner.zig"),
        .target = target,
        .optimize = optimize,
        .fuzz = fuzz,
        .imports = &.{.{ .name = "mem", .module = mem_mod }},
    });
    const diag_mod = b.createModule(.{
        .root_source_file = b.path("src/diag/errors.zig"),
        .target = target,
        .optimize = optimize,
        .fuzz = fuzz,
        .imports = &.{.{ .name = "span", .module = span_mod }},
    });
    const lex_mod = b.createModule(.{
        .root_source_file = b.path("src/lex/lexer.zig"),
        .target = target,
        .optimize = optimize,
        .fuzz = fuzz,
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
        .fuzz = fuzz,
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
        .fuzz = fuzz,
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
        .fuzz = fuzz,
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
        .fuzz = fuzz,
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
        .fuzz = fuzz,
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

    const utils_mod = b.createModule(.{
        .root_source_file = b.path("src/utils/utils.zig"),
        .target = target,
        .optimize = optimize,
        .fuzz = fuzz,
        .imports = &.{
            .{ .name = "span", .module = span_mod },
            .{ .name = "mem", .module = mem_mod },
            .{ .name = "ast", .module = ast_mod },
            .{ .name = "interner", .module = interner_mod },
            .{ .name = "schema", .module = schema_mod },
        },
    });

    const sqlforge_mod = b.createModule(.{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
        .fuzz = fuzz,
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
            .{ .name = "utils", .module = utils_mod },
            .{ .name = "dialect", .module = dialect_mod },
        },
    });

    return .{
        .span = span_mod,
        .mem = mem_mod,
        .interner = interner_mod,
        .diag = diag_mod,
        .lex = lex_mod,
        .ast = ast_mod,
        .dialect = dialect_mod,
        .parser = parser_mod,
        .printer = printer_mod,
        .schema = schema_mod,
        .utils = utils_mod,
        .sqlforge = sqlforge_mod,
    };
}

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // Subsystem modules. Source is grouped by subsystem under
    // src/ (ast, diag, lex, parse, print); cross-subsystem
    // imports go through these named modules, files inside a
    // subsystem import each other by relative path.
    const mods = makeModules(b, target, optimize, false);
    const span_mod = mods.span;
    const mem_mod = mods.mem;
    const interner_mod = mods.interner;
    const diag_mod = mods.diag;
    const lex_mod = mods.lex;
    const ast_mod = mods.ast;
    const dialect_mod = mods.dialect;
    const parser_mod = mods.parser;
    const printer_mod = mods.printer;
    const schema_mod = mods.schema;
    const utils_mod = mods.utils;
    const mod = mods.sqlforge;
    _ = b.modules.getOrPutValue(b.graph.arena, b.graph.dupeString("sqlforge"), mod) catch @panic("OOM");

    const test_step = b.step("test", "Run all tests");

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

    // Unit tests live beside each subsystem module.
    const unit_modules = [_]*std.Build.Module{
        span_mod, mem_mod, interner_mod, diag_mod, lex_mod, ast_mod, dialect_mod, parser_mod, printer_mod, schema_mod, utils_mod, mod,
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
        "tests/regressions.zig",
        "tests/leak_probe_test.zig",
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

    // Compile-fail tests: snippets under
    // tests/compile_fail/ must fail compilation with
    // the expected diagnostic substring. Each snippet
    // compiles against the same module graph as the
    // test suite, driven through the compiler binary
    // with an expected exit code and stderr match.
    const compile_fail_step = b.step("test-compile-fail", "Run the compile-fail suite");
    const compile_fail_cases = [_]struct { file: []const u8, expect: []const u8 }{
        .{ .file = "tests/compile_fail/invalid_ddl.zig", .expect = "DDL parse error" },
        .{ .file = "tests/compile_fail/unknown_column.zig", .expect = "no such column" },
        .{ .file = "tests/compile_fail/aggregate_misuse.zig", .expect = "aggregate function not allowed here" },
        .{ .file = "tests/compile_fail/capacity_overflow.zig", .expect = "exceeded" },
    };
    for (compile_fail_cases) |case| {
        const run = b.addSystemCommand(&.{ b.graph.zig_exe, "build-obj", "-fno-emit-bin" });
        run.addArgs(&.{
            "--dep",                             "sqlforge",
            b.fmt("-Mroot={s}", .{case.file}),   "-Odebug",
            "--dep",                             "span",
            "--dep",                             "mem",
            "--dep",                             "diag",
            "--dep",                             "lex",
            "--dep",                             "ast",
            "--dep",                             "parser",
            "--dep",                             "printer",
            "--dep",                             "interner",
            "--dep",                             "schema",
            "--dep",                             "utils",
            "--dep",                             "dialect",
            "-Msqlforge=src/root.zig",           "-Odebug",
            "-Mspan=src/ast/span.zig",           "-Odebug",
            "-Mmem=src/mem/mem.zig",             "-Odebug",
            "--dep",                             "span",
            "-Mdiag=src/diag/errors.zig",        "-Odebug",
            "--dep",                             "span",
            "--dep",                             "mem",
            "--dep",                             "diag",
            "-Mlex=src/lex/lexer.zig",           "-Odebug",
            "--dep",                             "span",
            "--dep",                             "mem",
            "--dep",                             "interner",
            "-Mast=src/ast/ast.zig",             "-Odebug",
            "--dep",                             "ast",
            "--dep",                             "lex",
            "--dep",                             "diag",
            "--dep",                             "interner",
            "--dep",                             "mem",
            "--dep",                             "dialect",
            "-Mparser=src/parse/parser.zig",     "-Odebug",
            "--dep",                             "ast",
            "--dep",                             "lex",
            "--dep",                             "interner",
            "--dep",                             "mem",
            "--dep",                             "dialect",
            "-Mprinter=src/print/printer.zig",   "-Odebug",
            "--dep",                             "mem",
            "-Minterner=src/lex/interner.zig",   "-Odebug",
            "--dep",                             "span",
            "--dep",                             "mem",
            "--dep",                             "diag",
            "--dep",                             "lex",
            "--dep",                             "ast",
            "--dep",                             "parser",
            "--dep",                             "printer",
            "--dep",                             "interner",
            "--dep",                             "dialect",
            "-Mschema=src/schema/schema.zig",    "-Odebug",
            "--dep",                             "span",
            "--dep",                             "mem",
            "--dep",                             "ast",
            "--dep",                             "interner",
            "--dep",                             "schema",
            "-Mutils=src/utils/utils.zig",       "-Odebug",
            "--dep",                             "ast",
            "--dep",                             "lex",
            "--dep",                             "diag",
            "--dep",                             "mem",
            "-Mdialect=src/dialect/dialect.zig",
        });
        run.expectExitCode(1);
        run.expectStdErrMatch(case.expect);
        compile_fail_step.dependOn(&run.step);
        test_step.dependOn(&run.step);
    }

    // libFuzzer harness: a static library exporting
    // LLVMFuzzerTestOneInput, linked by clang with
    // -fsanitize=fuzzer,address (see docs/testing.md).
    const fuzz_mods = makeModules(b, target, .ReleaseFast, true);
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

    // Playground WebAssembly module: the library compiled
    // for wasm32-freestanding behind the thin entry module
    // in playground/packages/wasm-bridge/zig/. The artifact
    // is a build product, never committed; the site build
    // copies it into the site output.
    const wasm_target = b.resolveTargetQuery(.{
        .cpu_arch = .wasm32,
        .os_tag = .freestanding,
    });
    const wasm_mods = makeModules(b, wasm_target, .ReleaseSmall, false);
    const playground_wasm = b.addExecutable(.{
        .name = "sqlforge-playground",
        .root_module = b.createModule(.{
            .root_source_file = b.path("playground/packages/wasm-bridge/zig/main.zig"),
            .target = wasm_target,
            .optimize = .ReleaseSmall,
            .imports = &.{.{ .name = "sqlforge", .module = wasm_mods.sqlforge }},
        }),
    });
    playground_wasm.entry = .disabled;
    playground_wasm.rdynamic = true;
    playground_wasm.stack_size = 16 * 1024 * 1024;
    const playground_step = b.step("playground-wasm", "Build the playground WebAssembly module");
    playground_step.dependOn(&b.addInstallArtifact(playground_wasm, .{}).step);

    // Playground bridge tests: the wire model and its
    // reflective builder, compiled natively (the wasm
    // entry module itself is freestanding-only).
    const bridge_test = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("playground/packages/wasm-bridge/zig/serialize.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{.{ .name = "sqlforge", .module = mod }},
        }),
    });
    const bridge_run = b.addRunArtifact(bridge_test);
    b.step("test-playground-bridge", "Run the playground bridge tests").dependOn(&bridge_run.step);
    test_step.dependOn(&bridge_run.step);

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
