//! PostgreSQL utility statement validation:
//! transaction control beyond BEGIN, CALL, DO,
//! cursors, COPY, LOCK, notifications,
//! maintenance, SECURITY LABEL, owned-object,
//! and foreign-schema statements. Decidable
//! verdicts (unknown relations, columns, roles,
//! procedures, and cursors, invalid option
//! combinations) mirror PostgreSQL 19.0 at
//! prepare; installation properties the modeled
//! schema does not carry are reported unchecked.

const std = @import("std");
const ast = @import("ast");
const span_mod = @import("span");
const mem = @import("mem");
const model = @import("model.zig");
const context_mod = @import("context.zig");
const pg_catalog = @import("pg_catalog.zig");

const Span = span_mod.Span;
const SmallVector = mem.SmallVector;
const CheckError = context_mod.CheckError;
const ResultColumn = model.ResultColumn;

/// Check one utility statement and return its
/// result columns (FETCH and CALL return rows;
/// the rest return none).
pub fn checkUtility(
    self: anytype,
    stmt: *const ast.Utility,
) CheckError![]const ResultColumn {
    switch (stmt.kind) {
        .abort, .start_transaction => return &.{},
        .commit_prepared, .rollback_prepared, .prepare_transaction => {
            // Prepared-transaction existence is
            // installation state.
            try self.noteUnchecked(stmt.span, "prepared transaction");
            return &.{};
        },
    }
}
