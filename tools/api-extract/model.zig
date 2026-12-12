//! The JSON document the API reference extractor
//! emits: one page model per public module, extracted
//! from the library source with the compiler's own
//! parser (`std.zig.Ast`). The documentation site
//! renders these models; it holds no knowledge of Zig
//! declaration shapes.
//!
//! The schema is versioned. A shape change increments
//! `version` and updates the site renderer in the same
//! change.

/// The current schema version of the emitted document.
pub const schema_version: u32 = 1;

/// The root document.
pub const Document = struct {
    version: u32 = schema_version,
    modules: []const ModulePage,
};

/// One public module and its exported declarations,
/// in source order.
pub const ModulePage = struct {
    id: []const u8,
    title: []const u8,
    entry: []const u8,
    module_doc: []const u8,
    entries: []const Entry,
    /// Exported declarations with no doc comment, as
    /// `module.name (file)` lines. The site build
    /// surfaces these as warnings.
    missing_docs: []const []const u8,
};

/// One exported declaration under its exported name,
/// resolved through re-export aliases to the defining
/// declaration.
pub const Entry = struct {
    name: []const u8,
    /// One of: function, struct, enum, union, opaque,
    /// error set, type, alias, constant, module.
    kind: []const u8,
    doc: []const u8,
    signature: []const u8,
    fields: []const Field,
    methods: []const Method,
    /// The file defining the declaration, relative to
    /// the repository root.
    source: []const u8,
    /// For module entries, the entry file of the
    /// target module; null otherwise.
    module_target: ?[]const u8,
};

/// A container field or enum/error variant.
pub const Field = struct {
    name: []const u8,
    /// The field type as written; empty for variants.
    type: []const u8,
    /// The default or variant value as written; empty
    /// when the field declares none.
    default: []const u8,
    doc: []const u8,
};

/// A public declaration nested in a container:
/// a method or a nested type.
pub const Method = struct {
    name: []const u8,
    doc: []const u8,
    signature: []const u8,
    fields: []const Field,
    source: []const u8,
};

/// A module page to extract: the stable route id, the
/// display title, and the entry source file.
pub const ModuleSpec = struct {
    id: []const u8,
    title: []const u8,
    entry: []const u8,
};

/// A named module wired in the build graph, mapped to
/// the file that defines its namespace, so
/// `@import("name")` aliases resolve to declarations.
pub const NamedModule = struct {
    name: []const u8,
    root: []const u8,
};
