//! Schema data model: tables, columns, diagnostics, and
//! check reports. Derivation (derive.zig) builds schemas;
//! the checker (check.zig) validates statements against
//! them; both share these types.

const std = @import("std");
const span_mod = @import("span");
const mem = @import("mem");
const dialect_mod = @import("dialect.zig");

pub const Dialect = dialect_mod.Dialect;
pub const TypeClass = dialect_mod.TypeClass;
pub const Span = span_mod.Span;
pub const SmallVector = mem.SmallVector;

/// One column of a table or view.
pub const Column = struct {
    /// Display name as written in the DDL.
    name: []const u8,
    /// Match key under the schema's dialect (see
    /// `Dialect.nameKey`).
    key: []const u8,
    /// Declared type text (type-name words joined by spaces,
    /// lowercased), empty when no type was declared.
    declared: []const u8 = "",
    class: TypeClass = .any,
    nullable: bool = true,
    primary_key: bool = false,
    /// Generated columns (GENERATED ... AS, IDENTITY) reject
    /// direct writes.
    generated: bool = false,
    has_default: bool = false,
};

/// One table or view.
pub const Table = struct {
    name: []const u8,
    key: []const u8,
    columns: []const Column,
    without_rowid: bool = false,
    strict: bool = false,
    is_view: bool = false,
    /// True for a virtual table. Its columns are defined
    /// by the module and are not modeled: `columns` is
    /// empty and column references resolve as unchecked.
    virtual: bool = false,
    /// The virtual table module name, when virtual.
    module: ?[]const u8 = null,

    /// The column with this match key, if any.
    pub fn column(self: *const Table, key: []const u8) ?*const Column {
        for (self.columns) |*c| {
            if (std.mem.eql(u8, c.key, key)) return c;
        }
        return null;
    }

    /// True when the table has an INTEGER PRIMARY KEY column
    /// (a rowid alias under SQLite).
    pub fn hasIntegerPrimaryKey(self: *const Table) bool {
        var pk_count: usize = 0;
        var int_pk = false;
        for (self.columns) |c| {
            if (c.primary_key) {
                pk_count += 1;
                if (c.class == .integer) int_pk = true;
            }
        }
        return pk_count == 1 and int_pk;
    }
};

/// A schema: the tables a checker validates against, under
/// one dialect. Runtime-built schemas own an arena; comptime
/// schemas point at comptime data and own nothing.
pub const Schema = struct {
    tables: []const Table,
    dialect: Dialect,
    arena: ?*std.heap.ArenaAllocator = null,

    pub fn deinit(self: *Schema) void {
        if (self.arena) |arena| {
            const backing = arena.child_allocator;
            arena.deinit();
            backing.destroy(arena);
            self.arena = null;
        }
    }

    /// The table with this match key, if any.
    pub fn table(self: *const Schema, key: []const u8) ?*const Table {
        for (self.tables) |*t| {
            if (std.mem.eql(u8, t.key, key)) return t;
        }
        return null;
    }
};

/// Classification of a schema-checking failure.
pub const DiagnosticKind = enum {
    parse_error,
    unknown_table,
    unknown_column,
    ambiguous_column,
    unknown_schema,
    duplicate_table,
    duplicate_column,
    duplicate_alias,
    arity_mismatch,
    type_mismatch,
    not_null_violation,
    generated_column_write,
    unknown_function,
    function_arity,
    aggregate_misuse,
    ungrouped_column,
    invalid_literal,
    unknown_type,
    ordinal_out_of_range,
    subquery_arity,
    missing_alias,
    constraint_violation,
    unsupported_ddl,
    misplaced_clause,
};

/// One schema-checking failure. `message` is the fully
/// rendered description (allocated by the checker); `name`
/// is the offending identifier text when one exists.
pub const Diagnostic = struct {
    span: Span,
    kind: DiagnosticKind,
    name: []const u8 = "",
    message: []const u8 = "",

    /// Render as `line:col: message` against the source text.
    pub fn render(self: Diagnostic, source: []const u8, writer: *std.Io.Writer) !void {
        const lc = span_mod.lineCol(source, self.span.start);
        try writer.print("{d}:{d}: {s}", .{ lc.line, lc.col, self.message });
    }
};

/// A construct the checker deliberately does not validate.
/// Unchecked constructs are reported, never silently passed.
pub const Unchecked = struct {
    span: Span,
    construct: []const u8,
};

/// One result column of a checked query.
pub const ResultColumn = struct {
    name: []const u8,
    class: TypeClass,
    nullable: bool,
};

/// Outcome classification of a check.
pub const Status = enum { ok, ok_with_unchecked, failed };

/// The kind of statement that was checked.
pub const StatementKind = enum { query, insert, update, delete, ddl, other };

/// The result of checking one statement.
pub const Report = struct {
    status: Status,
    diagnostics: []Diagnostic,
    unchecked: []Unchecked,
    result_columns: []ResultColumn,
    statement_kind: StatementKind,
    arena: ?*std.heap.ArenaAllocator = null,

    pub fn deinit(self: *Report) void {
        if (self.arena) |arena| {
            const backing = arena.child_allocator;
            arena.deinit();
            backing.destroy(arena);
            self.arena = null;
        }
    }
};

/// Checker options.
pub const Options = struct {
    /// How to treat calls to functions outside the built-in
    /// table: report them unchecked (the default, since
    /// user-defined functions exist) or fail.
    unknown_functions: enum { unchecked, @"error" } = .unchecked,
};

/// Programmatic schema construction.
pub const Builder = struct {
    alloc: std.mem.Allocator,
    dialect: Dialect,
    tables: SmallVector(TableBuilder, 4) = .{},

    pub const TableBuilder = struct {
        name: []const u8,
        columns: SmallVector(Column, 8) = .{},
        without_rowid: bool = false,
        strict: bool = false,
        is_view: bool = false,
        virtual: bool = false,
        module: ?[]const u8 = null,
    };

    pub const ColumnSpec = struct {
        name: []const u8,
        declared: []const u8 = "",
        class: ?TypeClass = null,
        nullable: bool = true,
        primary_key: bool = false,
        generated: bool = false,
        has_default: bool = false,
    };

    pub const Error = error{ DuplicateTable, DuplicateColumn, OutOfMemory };

    pub fn init(alloc: std.mem.Allocator, dialect: Dialect) Builder {
        return .{ .alloc = alloc, .dialect = dialect };
    }

    pub fn deinit(self: *Builder) void {
        for (self.tables.items()) |*t| {
            for (t.columns.constItems()) |c| self.alloc.free(c.key);
            t.columns.deinit(self.alloc);
        }
        self.tables.deinit(self.alloc);
    }

    /// Add a table. Names are treated as unquoted
    /// identifiers for match-key purposes.
    pub fn addTable(self: *Builder, name: []const u8, columns: []const ColumnSpec) Error!void {
        var key_buf: [256]u8 = undefined;
        const key = self.dialect.nameKey(name, false, &key_buf);
        for (self.tables.constItems()) |t| {
            var tbuf: [256]u8 = undefined;
            if (std.mem.eql(u8, self.dialect.nameKey(t.name, false, &tbuf), key)) {
                return error.DuplicateTable;
            }
        }
        var tb: TableBuilder = .{ .name = name };
        errdefer tb.columns.deinit(self.alloc);
        for (columns) |spec| {
            var cbuf: [256]u8 = undefined;
            const ckey = self.dialect.nameKey(spec.name, false, &cbuf);
            for (tb.columns.constItems()) |c| {
                if (std.mem.eql(u8, c.key, ckey)) return error.DuplicateColumn;
            }
            const class = spec.class orelse
                self.dialect.class_of_declared(spec.declared) orelse .any;
            try tb.columns.append(self.alloc, .{
                .name = spec.name,
                .key = try self.alloc.dupe(u8, ckey),
                .declared = spec.declared,
                .class = class,
                .nullable = spec.nullable,
                .primary_key = spec.primary_key,
                .generated = spec.generated,
                .has_default = spec.has_default,
            });
        }
        try self.tables.append(self.alloc, tb);
    }

    /// Add a virtual table. Its columns are defined by
    /// the module and are not modeled; column references
    /// against it resolve as unchecked.
    pub fn addVirtualTable(self: *Builder, name: []const u8, module: []const u8) Error!void {
        var key_buf: [256]u8 = undefined;
        const key = self.dialect.nameKey(name, false, &key_buf);
        for (self.tables.constItems()) |t| {
            var tbuf: [256]u8 = undefined;
            if (std.mem.eql(u8, self.dialect.nameKey(t.name, false, &tbuf), key)) {
                return error.DuplicateTable;
            }
        }
        try self.tables.append(self.alloc, .{
            .name = name,
            .virtual = true,
            .module = module,
        });
    }

    /// Finish the schema. The returned schema owns an arena
    /// holding its tables and keys; column name and declared
    /// slices borrow from the specs passed to `addTable`.
    pub fn build(self: *Builder) Error!Schema {
        const arena = try self.alloc.create(std.heap.ArenaAllocator);
        errdefer self.alloc.destroy(arena);
        arena.* = std.heap.ArenaAllocator.init(self.alloc);
        errdefer arena.deinit();
        const alloc = arena.allocator();
        var tables: SmallVector(Table, 4) = .{};
        for (self.tables.items()) |*tb| {
            var key_buf: [256]u8 = undefined;
            const key = try alloc.dupe(u8, self.dialect.nameKey(tb.name, false, &key_buf));
            const cols = try alloc.dupe(Column, tb.columns.constItems());
            for (cols) |*c| c.key = try alloc.dupe(u8, c.key);
            try tables.append(alloc, .{
                .name = tb.name,
                .key = key,
                .columns = cols,
                .without_rowid = tb.without_rowid,
                .strict = tb.strict,
                .is_view = tb.is_view,
                .virtual = tb.virtual,
                .module = tb.module,
            });
        }
        return .{
            .tables = try mem.finishSlice(alloc, Table, tables.constItems()),
            .dialect = self.dialect,
            .arena = arena,
        };
    }
};

test "builder produces a lookupable schema" {
    const alloc = std.testing.allocator;
    var builder = Builder.init(alloc, dialect_mod.sqlite);
    defer builder.deinit();
    try builder.addTable("People", &.{
        .{ .name = "id", .declared = "integer", .nullable = false, .primary_key = true },
        .{ .name = "name", .declared = "text", .nullable = false },
    });
    var schema = try builder.build();
    defer schema.deinit();
    const t = schema.table("people").?;
    try std.testing.expectEqual(@as(usize, 2), t.columns.len);
    try std.testing.expectEqual(TypeClass.integer, t.column("id").?.class);
    try std.testing.expect(t.hasIntegerPrimaryKey());
    try std.testing.expectError(error.DuplicateTable, builder.addTable("PEOPLE", &.{}));
}
