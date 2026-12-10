//! sqlforge: SQL parsing and schema-checked query validation for Zig.
//!
//! The parser turns SQL text into a typed AST. The schema layer
//! validates parsed queries against a comptime schema derived from
//! DDL, so invalid tables, columns, and type mismatches fail at
//! compile time instead of at runtime.

const std = @import("std");

pub const span = @import("span.zig");
pub const errors = @import("errors.zig");
pub const lexer = @import("lexer.zig");

pub const Span = span.Span;
pub const Diagnostic = errors.Diagnostic;

test {
    std.testing.refAllDecls(@This());
    _ = span;
    _ = errors;
    _ = lexer;
}
