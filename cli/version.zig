//! The CLI version: the single source of truth for
//! `sqlforge --version`.
//!
//! The CLI, the library, and the JSON document schema
//! version independently. The library version lives in
//! `build.zig.zon`; the JSON schema version is
//! `sqlforge.json.schema_version`. A change to one does
//! not imply a change to the others.

const std = @import("std");

/// CLI version, Semantic Versioning. While the major
/// version is 0, a minor release may change the CLI
/// surface documented in `docs/cli.md`.
pub const version = "0.1.0";

test "cli version is a semantic version" {
    _ = try std.SemanticVersion.parse(version);
}
