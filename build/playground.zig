//! The playground WebAssembly module: the library
//! compiled for wasm32-freestanding behind the thin
//! entry module in playground/packages/wasm-bridge/zig/.
//! The artifact is a build product, never committed.
//! The playground-wasm step installs it under
//! zig-out/bin for the wasm-bridge tests and emits it
//! to playground/packages/site/src/assets/sqlforge.wasm,
//! the path the site imports with Vite ?url handling
//! so the emitted URL carries the configured base
//! path. Both destinations are build-system owned;
//! no script copies the module by hand.

const std = @import("std");
const modules = @import("modules.zig");

pub fn add(b: *std.Build) void {
    const wasm_target = b.resolveTargetQuery(.{
        .cpu_arch = .wasm32,
        .os_tag = .freestanding,
    });
    const wasm_mods = modules.makeModules(b, wasm_target, .ReleaseSmall, false);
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
    // The site asset lives in the source tree, outside
    // the install prefix, so its destination is stated
    // relative to the build root. The file is
    // gitignored; this step is its only producer.
    const site_asset = b.addUpdateSourceFiles();
    site_asset.addCopyFileToSource(
        playground_wasm.getEmittedBin(),
        "playground/packages/site/src/assets/sqlforge.wasm",
    );
    playground_step.dependOn(&site_asset.step);
}
