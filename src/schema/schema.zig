//! Schema model and schema-checked query validation.
//!
//! A `Schema` is a set of tables with typed columns, derived
//! from DDL (`fromDdl`) or built programmatically (`Builder`).
//! The checker (`check`) validates a statement against a
//! schema: table and column existence, arity, and type-class
//! compatibility, returning structured diagnostics as values.
//! The comptime layer (`comptimeSchema`) derives the schema
//! from a DDL literal at compile time and turns checker
//! diagnostics into compile errors.
//!
//! Dialect differences live behind the `Dialect` seam in
//! dialect.zig; the checker core reads only that struct.

const std = @import("std");

pub const dialect_mod = @import("dialect.zig");
pub const model = @import("model.zig");
pub const derive = @import("derive.zig");
pub const checker = @import("check.zig");
pub const comptime_api = @import("comptime_api.zig");

pub const Dialect = dialect_mod.Dialect;
pub const TypeClass = dialect_mod.TypeClass;
pub const sqlite = dialect_mod.sqlite;
pub const postgres = dialect_mod.postgres;
pub const mysql = dialect_mod.mysql;

pub const Span = model.Span;
pub const Column = model.Column;
pub const Table = model.Table;
pub const Schema = model.Schema;
pub const Diagnostic = model.Diagnostic;
pub const DiagnosticKind = model.DiagnosticKind;
pub const Unchecked = model.Unchecked;
pub const ResultColumn = model.ResultColumn;
pub const Status = model.Status;
pub const StatementKind = model.StatementKind;
pub const Report = model.Report;
pub const Options = model.Options;
pub const Builder = model.Builder;
pub const Index = model.Index;
pub const Trigger = model.Trigger;
pub const UserSchema = model.UserSchema;
pub const Extension = model.Extension;
pub const Sequence = model.Sequence;
pub const FunctionParam = model.FunctionParam;
pub const UserFunction = model.UserFunction;
pub const UserType = model.UserType;
pub const Objects = model.Objects;
pub const OperatorClass = model.OperatorClass;

/// Derive a schema from DDL text. See derive.zig.
pub const fromDdl = derive.fromDdl;
pub const fromDdlWithDiagnostic = derive.fromDdlWithDiagnostic;
pub const fromParsed = derive.fromParsed;
pub const fromParsedWithDiagnostic = derive.fromParsedWithDiagnostic;
pub const DeriveError = derive.DeriveError;

/// Check one SQL statement against a schema. See check.zig.
pub const check = checker.check;
pub const checkStatement = checker.checkStatement;
pub const checkStatementWithResolutions = checker.checkStatementWithResolutions;
pub const Resolution = checker.Resolution;

/// Comptime schema derivation and checking. See
/// comptime_api.zig.
pub const comptimeSchema = comptime_api.comptimeSchema;
pub const comptimeSchemaWith = comptime_api.comptimeSchemaWith;

test {
    _ = dialect_mod;
    _ = model;
    _ = derive;
    _ = checker;
    _ = comptime_api;
}
