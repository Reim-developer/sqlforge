//! Documentation, examples, the differential check
//! tool, and benchmarks.

const std = @import("std");
const modules = @import("modules.zig");

/// The test steps owned by the tools, for the test
/// step to depend on. The CLI end-to-end step exists
/// only when the clap dependency is materialized.
pub const ToolTests = struct {
    cli: ?*std.Build.Step,
    api_extract: *std.Build.Step,
};

pub fn add(b: *std.Build, mods: modules.Modules, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode) ToolTests {
    const mod = mods.sqlforge;

    // The API reference extractor: reads the public
    // declarations with the compiler's own parser and
    // emits the page models as JSON for the
    // documentation site. It is a build-time tool;
    // library consumers never build it.
    const api_extract = b.addExecutable(.{
        .name = "api-extract",
        .root_module = b.createModule(.{
            .root_source_file = b.path("tools/api-extract/main.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });
    const api_extract_step = b.step(
        "api-extract",
        "Build the API reference extractor",
    );
    api_extract_step.dependOn(&b.addInstallArtifact(api_extract, .{}).step);
    const api_extract_test = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("tools/api-extract/extract.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });
    const api_extract_test_step = b.step(
        "test-api-extract",
        "Run API reference extractor tests",
    );
    api_extract_test_step.dependOn(&b.addRunArtifact(api_extract_test).step);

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
        "postgres_objects_schema",
        "postgres_alter_index",
        "postgres_statements",
        "postgres_query_extensions",
        "postgres_sql_json",
        "postgres_base_type",
        "postgres_catalog_objects",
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
        const run = b.addRunArtifact(exe);
        if (std.mem.eql(u8, name, "error_report")) {
            // The diagnostic rendering example: its
            // stdout is pinned exactly, so the expected
            // output in its header cannot drift.
            run.expectStdOutEqual(
                "error: expected expression, found ';'\n" ++
                    "  --> 1:41\n" ++
                    "   |\n" ++
                    "1  | SELECT id, name FROM people WHERE age > ;\n" ++
                    "   |                                         ^ expected expression\n" ++
                    "error: no such column: nme\n" ++
                    "  --> 1:8\n" ++
                    "   |\n" ++
                    "1  | SELECT nme FROM people\n" ++
                    "   |        ^^^ no such column\n",
            );
        }
        examples_step.dependOn(&run.step);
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
    // materializes only when the bench step runs. The
    // library gets its own ReleaseFast module graph,
    // like the fuzz harnesses, so the measurement does
    // not depend on the build's optimize option: a
    // plain "zig build bench" must not time a Debug
    // library behind a ReleaseFast bench executable.
    const bench_step = b.step("bench", "Run parse throughput benchmarks");
    if (b.lazyDependency("zbench", .{
        .target = target,
        .optimize = .ReleaseFast,
    })) |zbench_dep| {
        const bench_mods = modules.makeModules(b, target, .ReleaseFast, false);
        const bench_exe = b.createModule(.{
            .root_source_file = b.path("bench/parse_bench.zig"),
            .target = target,
            .optimize = .ReleaseFast,
            .imports = &.{
                .{ .name = "sqlforge", .module = bench_mods.sqlforge },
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

    // The sqlforge CLI: argument parsing by zig-clap, a
    // lazy dependency, so library consumers never fetch
    // it; it materializes only when the cli or test step
    // runs.
    const cli_step = b.step("cli", "Build the sqlforge CLI");
    if (b.lazyDependency("clap", .{})) |clap_dep| {
        const cli_exe = b.addExecutable(.{
            .name = "sqlforge",
            .root_module = b.createModule(.{
                .root_source_file = b.path("cli/main.zig"),
                .target = target,
                .optimize = optimize,
                .imports = &.{
                    .{ .name = "sqlforge", .module = mod },
                    .{ .name = "clap", .module = clap_dep.module("clap") },
                },
            }),
        });
        cli_step.dependOn(&b.addInstallArtifact(cli_exe, .{}).step);

        // End-to-end checks on the real binary, plus
        // unit tests beside the CLI modules.
        const cli_test_step = b.step("test-cli", "Run CLI end-to-end checks");
        const cli_unit = b.addTest(.{
            .root_module = b.createModule(.{
                .root_source_file = b.path("cli/main.zig"),
                .target = target,
                .optimize = optimize,
                .imports = &.{
                    .{ .name = "sqlforge", .module = mod },
                    .{ .name = "clap", .module = clap_dep.module("clap") },
                },
            }),
        });
        cli_test_step.dependOn(&b.addRunArtifact(cli_unit).step);
        const valid = b.addRunArtifact(cli_exe);
        valid.addArgs(&.{ "ast", "--type", "sqlite" });
        valid.setStdIn(.{ .bytes = "SELECT id, name FROM people WHERE age > 18;" });
        valid.expectStdOutMatch("\"version\":1,\"dialect\":\"sqlite\",\"ok\":true");
        valid.expectStdOutMatch("\"kind\":\"Statement\"");
        valid.expectStdOutMatch("\"text\":\"people\"");
        cli_test_step.dependOn(&valid.step);

        const invalid = b.addRunArtifact(cli_exe);
        invalid.addArgs(&.{ "ast", "--type", "sqlite" });
        invalid.setStdIn(.{ .bytes = "SELECT * FORM people;" });
        invalid.expectExitCode(1);
        invalid.expectStdOutMatch("\"ok\":false,\"diagnostic\":{\"kind\":\"unexpected_token\"");
        cli_test_step.dependOn(&invalid.step);

        // Text format: the rendered diagnostic goes to
        // stderr, the canonical print to stdout, and
        // the JSON document contract is untouched.
        const invalid_text = b.addRunArtifact(cli_exe);
        invalid_text.addArgs(&.{ "ast", "--type", "sqlite", "--format", "text" });
        invalid_text.setStdIn(.{ .bytes = "SELECT * FORM people;" });
        invalid_text.expectExitCode(1);
        invalid_text.expectStdErrMatch("error: unexpected identifier");
        invalid_text.expectStdErrMatch("1  | SELECT * FORM people;");
        invalid_text.expectStdErrMatch("^^^^");
        cli_test_step.dependOn(&invalid_text.step);

        const valid_text = b.addRunArtifact(cli_exe);
        valid_text.addArgs(&.{ "ast", "--type", "sqlite", "--format", "text" });
        valid_text.setStdIn(.{ .bytes = "select id from people" });
        valid_text.expectStdOutEqual("SELECT id FROM people;\n");
        cli_test_step.dependOn(&valid_text.step);

        const bad_format = b.addRunArtifact(cli_exe);
        bad_format.addArgs(&.{ "ast", "--type", "sqlite", "--format", "yaml" });
        bad_format.setStdIn(.{ .bytes = "SELECT 1;" });
        bad_format.expectExitCode(2);
        bad_format.expectStdErrMatch("--format must be json or text");
        cli_test_step.dependOn(&bad_format.step);

        const missing_type = b.addRunArtifact(cli_exe);
        missing_type.addArgs(&.{"ast"});
        missing_type.setStdIn(.{ .bytes = "SELECT 1;" });
        missing_type.expectExitCode(2);
        missing_type.expectStdErrMatch("--type is required");
        cli_test_step.dependOn(&missing_type.step);

        const file_input = b.addRunArtifact(cli_exe);
        file_input.addArgs(&.{ "ast", "--type", "sqlite" });
        file_input.addFileArg(b.path("tests/corpus/cli/sqlite.sql"));
        file_input.expectStdOutMatch("\"dialect\":\"sqlite\",\"ok\":true");
        cli_test_step.dependOn(&file_input.step);

        // This CLI release supports SQLite only: any
        // other dialect name is a diagnostic document,
        // not a parse.
        const postgres = b.addRunArtifact(cli_exe);
        postgres.addArgs(&.{ "ast", "--type", "postgres" });
        postgres.addFileArg(b.path("tests/corpus/cli/postgres.sql"));
        postgres.expectExitCode(1);
        postgres.expectStdOutMatch("\"dialect\":\"postgres\",\"ok\":false,\"diagnostic\":{\"kind\":\"unsupported\"");
        postgres.expectStdOutMatch("supports sqlite only");
        cli_test_step.dependOn(&postgres.step);

        const unknown = b.addRunArtifact(cli_exe);
        unknown.addArgs(&.{ "ast", "--type", "mysql" });
        unknown.setStdIn(.{ .bytes = "SELECT 1;" });
        unknown.expectExitCode(1);
        unknown.expectStdOutMatch("\"dialect\":\"mysql\",\"ok\":false,\"diagnostic\":{\"kind\":\"unsupported\"");
        cli_test_step.dependOn(&unknown.step);

        const version = b.addRunArtifact(cli_exe);
        version.addArgs(&.{"--version"});
        version.expectStdOutMatch("sqlforge 0.1.0");
        cli_test_step.dependOn(&version.step);

        return .{ .cli = cli_test_step, .api_extract = api_extract_test_step };
    }
    return .{ .cli = null, .api_extract = api_extract_test_step };
}
