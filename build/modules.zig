//! The subsystem module graph: one spec table drives
//! module creation and the compile-fail command line,
//! so the two cannot drift apart.

const std = @import("std");
const zon = @import("../build.zig.zon");

/// One subsystem module: its import name, root source
/// file, and the modules it imports. The table is in
/// dependency order.
pub const Spec = struct {
    name: []const u8,
    root: []const u8,
    deps: []const []const u8,
};

pub const specs = [_]Spec{
    .{ .name = "span", .root = "src/ast/span.zig", .deps = &.{} },
    .{ .name = "mem", .root = "src/mem/mem.zig", .deps = &.{} },
    .{ .name = "interner", .root = "src/lex/interner.zig", .deps = &.{"mem"} },
    .{ .name = "diag", .root = "src/diag/errors.zig", .deps = &.{"span"} },
    .{ .name = "lex", .root = "src/lex/lexer.zig", .deps = &.{ "span", "mem", "diag" } },
    .{ .name = "ast", .root = "src/ast/ast.zig", .deps = &.{ "span", "mem", "interner" } },
    // The dialect seam module. Its imports are the
    // isolation boundary for dialect plugins: AST,
    // lexer, diagnostics, and memory only - no parser
    // or printer internals.
    .{ .name = "dialect", .root = "src/dialect/dialect.zig", .deps = &.{ "ast", "lex", "diag", "mem" } },
    .{ .name = "parser", .root = "src/parse/parser.zig", .deps = &.{ "ast", "lex", "diag", "interner", "mem", "dialect" } },
    .{ .name = "printer", .root = "src/print/printer.zig", .deps = &.{ "span", "ast", "lex", "interner", "mem", "dialect" } },
    .{ .name = "schema", .root = "src/schema/schema.zig", .deps = &.{ "span", "mem", "diag", "lex", "ast", "parser", "printer", "interner", "dialect" } },
    .{ .name = "utils", .root = "src/utils/utils.zig", .deps = &.{ "span", "mem", "ast", "interner", "schema" } },
    .{ .name = "json", .root = "src/json/json.zig", .deps = &.{ "span", "ast", "interner", "diag", "dialect" } },
    // Diagnostic rendering consumes the parse and
    // schema diagnostic types; it defines no kinds
    // or spans of its own.
    .{ .name = "diagnostic", .root = "src/diagnostic/render.zig", .deps = &.{ "span", "diag", "schema" } },
    .{ .name = "sqlforge", .root = "src/root.zig", .deps = &.{ "span", "mem", "diag", "lex", "ast", "parser", "printer", "interner", "schema", "utils", "json", "dialect", "diagnostic", "build_options" } },
};

/// The created subsystem modules, one field per spec
/// plus the generated build-options module.
pub const Modules = struct {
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
    json: *std.Build.Module,
    diagnostic: *std.Build.Module,
    sqlforge: *std.Build.Module,
    build_options: *std.Build.Module,
    /// The generated build-options source file, for
    /// command lines that name modules by path.
    build_options_file: std.Build.LazyPath,

    /// The module with this spec name.
    pub fn get(self: Modules, name: []const u8) *std.Build.Module {
        inline for (specs) |spec| {
            if (std.mem.eql(u8, spec.name, name)) return @field(self, spec.name);
        }
        if (std.mem.eql(u8, name, "build_options")) return self.build_options;
        unreachable;
    }
};

/// Create the subsystem module graph. `fuzz` enables
/// coverage instrumentation on every module for the
/// libFuzzer harness build.
pub fn makeModules(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode, fuzz: bool) Modules {
    const options = b.addOptions();
    options.addOption([]const u8, "version", zon.version);
    const options_mod = options.createModule();

    var mods: Modules = undefined;
    mods.build_options = options_mod;
    mods.build_options_file = options.getOutput();

    inline for (specs) |spec| {
        var imports: std.ArrayList(std.Build.Module.Import) = .empty;
        for (spec.deps) |dep| {
            imports.append(b.allocator, .{ .name = dep, .module = mods.get(dep) }) catch @panic("OOM");
        }
        const mod = b.createModule(.{
            .root_source_file = b.path(spec.root),
            .target = target,
            .optimize = optimize,
            .fuzz = fuzz,
            .imports = imports.items,
        });
        @field(mods, spec.name) = mod;
    }
    return mods;
}

/// Append the `-M`/`--dep` arguments that compile
/// `root_file` against this module graph, generated
/// from the spec table: the root module depends on
/// `sqlforge`, and every spec emits its `--dep` lines
/// before its `-M` line, in dependency order.
pub fn addModuleArgs(b: *std.Build, run: *std.Build.Step.Run, mods: Modules, root_file: []const u8) void {
    run.addArgs(&.{ "--dep", "sqlforge", b.fmt("-Mroot={s}", .{root_file}), "-Odebug" });
    for (specs) |spec| {
        if (std.mem.eql(u8, spec.name, "sqlforge")) {
            run.addPrefixedFileArg("-Mbuild_options=", mods.build_options_file);
            run.addArg("-Odebug");
        }
        for (spec.deps) |dep| {
            run.addArgs(&.{ "--dep", dep });
        }
        run.addArgs(&.{ b.fmt("-M{s}={s}", .{ spec.name, spec.root }), "-Odebug" });
    }
}
