//! sqlforge: SQL parsing and schema-checked query validation for Zig.
//!
//! The parser turns SQL text into a typed AST. The schema layer
//! validates parsed queries against a comptime schema derived from
//! DDL, so invalid tables, columns, and type mismatches fail at
//! compile time instead of at runtime.

const std = @import("std");

test {
    std.testing.refAllDecls(@This());
}
