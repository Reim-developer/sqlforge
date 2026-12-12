//! API reference extraction from Zig doc comments,
//! built on the compiler's own parser.
//!
//! The library source is the single source of truth:
//! this module parses each module entry file with
//! `std.zig.Ast`, follows re-export aliases to the
//! defining declaration, and produces the page models
//! in model.zig - signature, doc comment, container
//! fields, and methods for every exported declaration.
//! Nothing here is a hand-written copy of a
//! declaration; a signature or a description changes
//! in the output exactly when it changes in the
//! source, and every declaration shape the language
//! accepts is handled by the same parser the compiler
//! uses.

const std = @import("std");
const Ast = std.zig.Ast;
const model = @import("model.zig");

const Allocator = std.mem.Allocator;

/// Extraction failures: allocation, unreadable
/// source files, and source that does not parse.
pub const Error = Allocator.Error || std.Io.Dir.ReadFileAllocError || error{ParseFailed};

/// Extract every module page. All returned memory is
/// owned by `arena`.
pub fn extractAll(
    io: std.Io,
    arena: Allocator,
    repo_root: []const u8,
    modules: []const model.ModuleSpec,
    named: []const model.NamedModule,
) !model.Document {
    var extractor = Extractor{
        .io = io,
        .arena = arena,
        .repo_root = repo_root,
        .named = named,
        .files = std.StringHashMap(*File).init(arena),
    };
    var pages: std.ArrayList(model.ModulePage) = .empty;
    for (modules) |spec| {
        try pages.append(arena, try extractor.extractModule(spec));
    }
    return .{ .modules = pages.items };
}

const DeclKind = enum { fn_, const_, var_ };

const Alias = union(enum) {
    import: struct { path: []const u8, member: ?[]const u8 },
    chain: []const []const u8,
};

const Container = struct {
    kind: []const u8,
    header: []const u8,
    fields: []const model.Field,
    methods: []const *Decl,
};

const Decl = struct {
    name: []const u8,
    kind: DeclKind,
    doc: []const u8,
    file: *File,
    container: ?Container = null,
    alias: ?Alias = null,
    signature: []const u8 = "",
    value: []const u8 = "",
};

const File = struct {
    rel: []const u8,
    source: [:0]const u8,
    tree: Ast,
    line_starts: []const usize,
    module_doc: []const u8 = "",
    /// Import name to resolved repository-relative
    /// path; null when the import target is outside
    /// the library (std, build options).
    imports: std.StringHashMap(?[]const u8),
    decls: std.StringHashMap(*Decl),
    decl_list: []const *Decl = &.{},
};

const Extractor = struct {
    io: std.Io,
    arena: Allocator,
    repo_root: []const u8,
    named: []const model.NamedModule,
    files: std.StringHashMap(*File),

    fn extractModule(self: *Extractor, spec: model.ModuleSpec) !model.ModulePage {
        const file = try self.parseFile(spec.entry);
        var entries: std.ArrayList(model.Entry) = .empty;
        var missing: std.ArrayList([]const u8) = .empty;
        for (file.decl_list) |decl| {
            const resolved = try self.resolveAlias(file, decl, 0);
            if (resolved == .module) {
                const target = resolved.module;
                try entries.append(self.arena, .{
                    .name = decl.name,
                    .kind = "module",
                    .doc = decl.doc,
                    .signature = try std.fmt.allocPrint(
                        self.arena,
                        "pub const {s} = @import(\"{s}\");",
                        .{ decl.name, self.moduleImportName(target) },
                    ),
                    .fields = &.{},
                    .methods = &.{},
                    .source = file.rel,
                    .module_target = target,
                });
                continue;
            }
            const target = if (resolved == .decl) resolved.decl else decl;
            const doc = pickDoc(decl.doc, target.doc);
            if (doc.len == 0) {
                try missing.append(self.arena, try std.fmt.allocPrint(
                    self.arena,
                    "{s}.{s} ({s})",
                    .{ spec.title, decl.name, target.file.rel },
                ));
            }
            var kind: []const u8 = undefined;
            var signature: []const u8 = undefined;
            if (target.kind == .fn_) {
                kind = "function";
                signature = try self.dedentSignature(target.signature, decl.name);
            } else if (target.container) |container| {
                kind = container.kind;
                signature = try self.containerSignature(target, decl.name);
            } else if (target.alias != null) {
                // Unresolved alias: the target lives
                // outside the library (build options).
                // Show the declaration exactly as
                // written.
                kind = if (std.mem.startsWith(u8, decl.value, "@import"))
                    "constant"
                else
                    "alias";
                signature = try std.fmt.allocPrint(
                    self.arena,
                    "pub const {s} = {s};",
                    .{ decl.name, decl.value },
                );
            } else {
                kind = if (isTypeValue(target.value)) "type" else "constant";
                signature = try self.dedentSignature(
                    try self.truncateValue(target),
                    decl.name,
                );
            }
            var methods: std.ArrayList(model.Method) = .empty;
            if (target.container) |container| {
                for (container.methods) |method| {
                    const method_signature = if (method.kind == .fn_)
                        try self.dedentSignature(method.signature, method.name)
                    else if (method.container != null)
                        try self.containerSignature(method, method.name)
                    else if (method.signature.len > 0)
                        try self.dedentSignature(method.signature, method.name)
                    else
                        try std.fmt.allocPrint(
                            self.arena,
                            "pub const {s} = {s};",
                            .{ method.name, method.value },
                        );
                    try methods.append(self.arena, .{
                        .name = method.name,
                        .doc = method.doc,
                        .signature = method_signature,
                        .fields = if (method.container) |c| c.fields else &.{},
                        .source = target.file.rel,
                    });
                }
            }
            try entries.append(self.arena, .{
                .name = decl.name,
                .kind = kind,
                .doc = doc,
                .signature = signature,
                .fields = if (target.container) |c| c.fields else &.{},
                .methods = methods.items,
                .source = target.file.rel,
                .module_target = null,
            });
        }
        return .{
            .id = spec.id,
            .title = spec.title,
            .entry = spec.entry,
            .module_doc = file.module_doc,
            .entries = entries.items,
            .missing_docs = missing.items,
        };
    }

    const Resolved = union(enum) {
        decl: *Decl,
        module: []const u8,
        none,
    };

    /// Follow a re-export alias to the defining
    /// declaration. `depth` bounds alias cycles.
    fn resolveAlias(
        self: *Extractor,
        file: *File,
        decl: *Decl,
        depth: usize,
    ) !Resolved {
        const alias = decl.alias orelse return .{ .decl = decl };
        if (depth > 64) return .none;
        var target_file = file;
        var parts: []const []const u8 = undefined;
        switch (alias) {
            .import => |imp| {
                const resolved = try self.resolveImport(file.rel, imp.path);
                const path = resolved orelse return .none;
                const member = imp.member orelse return .{ .module = path };
                target_file = try self.parseFile(path);
                parts = try self.arena.dupe([]const u8, &.{member});
            },
            .chain => |chain| {
                parts = chain;
                if (file.imports.get(chain[0])) |imported| {
                    const path = imported orelse return .none;
                    if (chain.len == 1) return .{ .module = path };
                    target_file = try self.parseFile(path);
                    parts = chain[1..];
                } else if (file.decls.get(chain[0])) |local| {
                    // A local alias to a module:
                    // `pub const errors = diag;` then
                    // `errors.Diagnostic`.
                    if (local.alias != null and chain.len > 1) {
                        const base = try self.resolveAlias(file, local, depth + 1);
                        if (base != .module) return .none;
                        target_file = try self.parseFile(base.module);
                        parts = chain[1..];
                    }
                }
            },
        }
        var current = target_file.decls.get(parts[0]) orelse return .none;
        for (parts[1..]) |part| {
            const container = current.container orelse return .none;
            var found: ?*Decl = null;
            for (container.methods) |method| {
                if (std.mem.eql(u8, method.name, part)) found = method;
            }
            current = found orelse return .none;
        }
        if (current.alias != null) {
            return self.resolveAlias(current.file, current, depth + 1);
        }
        return .{ .decl = current };
    }

    fn resolveImport(
        self: *Extractor,
        from_rel: []const u8,
        import_path: []const u8,
    ) !?[]const u8 {
        if (std.mem.endsWith(u8, import_path, ".zig")) {
            const dir = std.fs.path.dirname(from_rel) orelse ".";
            const joined = try std.fs.path.join(self.arena, &.{ dir, import_path });
            const normalized = try normalizePath(self.arena, joined);
            const abs = try std.fs.path.join(self.arena, &.{ self.repo_root, normalized });
            std.Io.Dir.cwd().access(self.io, abs, .{}) catch return null;
            return normalized;
        }
        for (self.named) |entry| {
            if (std.mem.eql(u8, entry.name, import_path)) return entry.root;
        }
        return null;
    }

    fn moduleImportName(self: *Extractor, rel_path: []const u8) []const u8 {
        for (self.named) |entry| {
            if (std.mem.eql(u8, entry.root, rel_path)) return entry.name;
        }
        return std.fs.path.basename(rel_path);
    }

    fn parseFile(self: *Extractor, rel: []const u8) !*File {
        if (self.files.get(rel)) |cached| return cached;
        const abs = try std.fs.path.join(self.arena, &.{ self.repo_root, rel });
        const raw = try std.Io.Dir.cwd().readFileAlloc(self.io, abs, self.arena, .limited(64 << 20));
        const source = try self.arena.dupeSentinel(u8, raw, 0);
        const tree = try Ast.parse(self.arena, source, .{ .mode = .zig });
        if (tree.errors.len > 0) {
            std.debug.print("api-extract: {s} does not parse\n", .{rel});
            return error.ParseFailed;
        }
        const file = try self.arena.create(File);
        file.* = .{
            .rel = rel,
            .source = source,
            .tree = tree,
            .line_starts = try lineStarts(self.arena, source),
            .imports = std.StringHashMap(?[]const u8).init(self.arena),
            .decls = std.StringHashMap(*Decl).init(self.arena),
        };
        // Cache before walking declarations so cyclic
        // imports terminate.
        try self.files.put(rel, file);
        file.module_doc = try self.moduleDoc(file);

        var decl_list: std.ArrayList(*Decl) = .empty;
        for (tree.rootDecls()) |node| {
            if (tree.fullVarDecl(node)) |var_decl| {
                const name = tokenText(file, var_decl.ast.mut_token + 1);
                if (var_decl.ast.init_node.unwrap()) |init| {
                    if (importPath(file, init)) |path| {
                        const resolved = try self.resolveImport(rel, path);
                        try file.imports.put(name, resolved);
                    }
                }
                if (var_decl.visib_token != null) {
                    const kind: DeclKind = if (std.mem.eql(
                        u8,
                        tokenText(file, var_decl.ast.mut_token),
                        "var",
                    )) .var_ else .const_;
                    const decl = try self.buildDecl(file, node, kind, name);
                    try file.decls.put(name, decl);
                    try decl_list.append(self.arena, decl);
                }
            } else if (fnDecl(file, node)) |info| {
                if (info.visib) {
                    const decl = try self.buildDecl(file, node, .fn_, info.name);
                    try file.decls.put(info.name, decl);
                    try decl_list.append(self.arena, decl);
                }
            }
        }
        file.decl_list = decl_list.items;
        return file;
    }

    fn moduleDoc(self: *Extractor, file: *File) ![]const u8 {
        var lines: std.ArrayList([]const u8) = .empty;
        var token: Ast.TokenIndex = 0;
        while (token < file.tree.tokens.len and
            file.tree.tokenTag(token) == .container_doc_comment)
        {
            try lines.append(self.arena, docLine(tokenText(file, token)));
            token += 1;
        }
        return joinDoc(self.arena, lines.items);
    }

    /// The doc comment immediately above a token:
    /// consecutive `///` lines with no blank line
    /// between them or the declaration.
    fn docAbove(self: *Extractor, file: *File, first_token: Ast.TokenIndex) ![]const u8 {
        var lines: std.ArrayList([]const u8) = .empty;
        var token = first_token;
        var expected_line = lineOf(file, tokenOffset(file, first_token));
        while (token > 0) {
            token -= 1;
            if (file.tree.tokenTag(token) != .doc_comment) break;
            const line = lineOf(file, tokenOffset(file, token));
            if (line + 1 != expected_line) break;
            expected_line = line;
            try lines.append(self.arena, docLine(tokenText(file, token)));
        }
        std.mem.reverse([]const u8, lines.items);
        return joinDoc(self.arena, lines.items);
    }

    fn buildDecl(
        self: *Extractor,
        file: *File,
        node: Ast.Node.Index,
        kind: DeclKind,
        name: []const u8,
    ) Error!*Decl {
        const decl = try self.arena.create(Decl);
        const first = file.tree.firstToken(node);
        decl.* = .{
            .name = name,
            .kind = kind,
            .doc = try self.docAbove(file, first),
            .file = file,
        };
        if (kind == .fn_) {
            decl.signature = fnSignature(file, node);
            return decl;
        }
        const var_decl = file.tree.fullVarDecl(node).?;
        const init = var_decl.ast.init_node.unwrap() orelse {
            decl.signature = declText(file, node);
            return decl;
        };
        decl.value = nodeText(file, init);

        var buffer: [2]Ast.Node.Index = undefined;
        if (file.tree.fullContainerDecl(&buffer, init)) |container| {
            if (file.tree.nodeTag(init) != .root) {
                decl.container = try self.buildContainer(file, node, container);
                return decl;
            }
        }
        if (file.tree.nodeTag(init) == .error_set_decl) {
            decl.container = try self.buildErrorSet(file, node, init);
            return decl;
        }
        if (importAlias(file, init)) |alias| {
            decl.alias = alias;
            return decl;
        }
        if (!isTypeValue(decl.value)) {
            if (try self.chainParts(file, init)) |parts| {
                decl.alias = .{ .chain = parts };
                return decl;
            }
        }
        decl.signature = declText(file, node);
        return decl;
    }

    fn buildContainer(
        self: *Extractor,
        file: *File,
        decl_node: Ast.Node.Index,
        container: Ast.full.ContainerDecl,
    ) !Container {
        const kind = tokenText(file, container.ast.main_token);
        const header = headerText(file, decl_node, container.ast.main_token);
        var fields: std.ArrayList(model.Field) = .empty;
        var methods: std.ArrayList(*Decl) = .empty;
        for (container.ast.members) |member| {
            if (file.tree.fullContainerField(member)) |field| {
                try fields.append(self.arena, try self.buildField(file, field));
            } else if (file.tree.fullVarDecl(member)) |var_decl| {
                if (var_decl.visib_token != null) {
                    const name = tokenText(file, var_decl.ast.mut_token + 1);
                    const kind_: DeclKind = if (std.mem.eql(
                        u8,
                        tokenText(file, var_decl.ast.mut_token),
                        "var",
                    )) .var_ else .const_;
                    try methods.append(
                        self.arena,
                        try self.buildDecl(file, member, kind_, name),
                    );
                }
            } else if (fnDecl(file, member)) |info| {
                if (info.visib) {
                    try methods.append(
                        self.arena,
                        try self.buildDecl(file, member, .fn_, info.name),
                    );
                }
            }
        }
        return .{
            .kind = kind,
            .header = header,
            .fields = fields.items,
            .methods = methods.items,
        };
    }

    fn buildErrorSet(
        self: *Extractor,
        file: *File,
        decl_node: Ast.Node.Index,
        init: Ast.Node.Index,
    ) !Container {
        const tokens = file.tree.nodeData(init).token_and_token;
        var fields: std.ArrayList(model.Field) = .empty;
        var token = tokens[0] + 1;
        while (token < tokens[1]) : (token += 1) {
            if (file.tree.tokenTag(token) != .identifier) continue;
            try fields.append(self.arena, .{
                .name = unquoteName(tokenText(file, token)),
                .type = "",
                .default = "",
                .doc = try self.docAbove(file, token),
            });
        }
        return .{
            .kind = "error set",
            .header = headerText(file, decl_node, file.tree.nodeMainToken(init)),
            .fields = fields.items,
            .methods = &.{},
        };
    }

    fn buildField(
        self: *Extractor,
        file: *File,
        field: Ast.full.ContainerField,
    ) !model.Field {
        var name = unquoteName(tokenText(file, field.ast.main_token));
        var type_text: []const u8 = "";
        if (field.ast.type_expr.unwrap()) |type_node| {
            if (field.ast.tuple_like) {
                // A tuple field: the written type is
                // the whole member. It is presented as
                // a variant-style name, matching the
                // declaration as written.
                name = nodeText(file, type_node);
            } else {
                const start = tokenOffset(file, file.tree.firstToken(type_node));
                var end = nodeEnd(file, type_node);
                if (field.ast.align_expr.unwrap()) |align_node| {
                    end = @max(end, nodeEnd(file, align_node));
                }
                type_text = std.mem.trim(u8, file.source[start..end], " \t\r\n");
            }
        }
        return .{
            .name = name,
            .type = type_text,
            .default = if (field.ast.value_expr.unwrap()) |value|
                nodeText(file, value)
            else
                "",
            .doc = try self.docAbove(file, field.firstToken()),
        };
    }

    /// The identifier chain of an alias value
    /// (`a`, `a.b`, `a.b.c`), or null when the value
    /// is any other expression.
    fn chainParts(
        self: *Extractor,
        file: *File,
        node: Ast.Node.Index,
    ) !?[]const []const u8 {
        var parts: std.ArrayList([]const u8) = .empty;
        var current = node;
        while (true) {
            switch (file.tree.nodeTag(current)) {
                .identifier => {
                    try parts.append(
                        self.arena,
                        tokenText(file, file.tree.nodeMainToken(current)),
                    );
                    break;
                },
                .field_access => {
                    const data = file.tree.nodeData(current).node_and_token;
                    try parts.append(self.arena, tokenText(file, data[1]));
                    current = data[0];
                },
                else => return null,
            }
        }
        std.mem.reverse([]const u8, parts.items);
        return parts.items;
    }

    fn dedentSignature(
        self: *Extractor,
        signature: []const u8,
        display_name: []const u8,
    ) ![]const u8 {
        var lines: std.ArrayList([]const u8) = .empty;
        var it = std.mem.splitScalar(u8, signature, '\n');
        while (it.next()) |line| {
            try lines.append(self.arena, std.mem.trimEnd(u8, line, " \t\r"));
        }
        var cut: usize = std.math.maxInt(usize);
        for (lines.items[1..]) |line| {
            if (std.mem.trim(u8, line, " \t").len == 0) continue;
            const indent = line.len - std.mem.trimStart(u8, line, " ").len;
            cut = @min(cut, indent);
        }
        if (cut == std.math.maxInt(usize)) cut = 0;
        var out: std.ArrayList([]const u8) = .empty;
        for (lines.items, 0..) |line, index| {
            const piece = if (index == 0)
                std.mem.trim(u8, line, " \t")
            else if (line.len > cut)
                line[cut..]
            else
                "";
            try out.append(self.arena, piece);
        }
        const joined = try std.mem.join(self.arena, "\n", out.items);
        const renamed = try renameDecl(self.arena, joined, display_name);
        return std.mem.trim(u8, renamed, " \t\r\n");
    }

    fn containerSignature(
        self: *Extractor,
        decl: *Decl,
        display_name: []const u8,
    ) ![]const u8 {
        const container = decl.container.?;
        const header = try self.dedentSignature(container.header, display_name);
        var out: std.ArrayList(u8) = .empty;
        try out.print(self.arena, "{s} {{\n", .{header});
        for (container.fields) |field| {
            if (field.type.len > 0) {
                if (field.default.len > 0) {
                    try out.print(self.arena, "    {s}: {s} = {s},\n", .{
                        field.name, field.type, field.default,
                    });
                } else {
                    try out.print(self.arena, "    {s}: {s},\n", .{
                        field.name, field.type,
                    });
                }
            } else if (field.default.len > 0) {
                try out.print(self.arena, "    {s} = {s},\n", .{
                    field.name, field.default,
                });
            } else {
                try out.print(self.arena, "    {s},\n", .{field.name});
            }
        }
        try out.appendSlice(self.arena, "};");
        return out.items;
    }

    fn truncateValue(self: *Extractor, decl: *Decl) ![]const u8 {
        const text = decl.signature;
        if (text.len <= 240) return text;
        const first_line = if (std.mem.indexOfScalar(u8, text, '\n')) |nl|
            text[0..nl]
        else
            text;
        return std.fmt.allocPrint(self.arena, "{s} ...;", .{first_line});
    }
};

const FnInfo = struct { name: []const u8, visib: bool };

fn fnDecl(file: *File, node: Ast.Node.Index) ?FnInfo {
    var buffer: [1]Ast.Node.Index = undefined;
    const proto = file.tree.fullFnProto(&buffer, node) orelse return null;
    const name_token = proto.name_token orelse return null;
    return .{
        .name = tokenText(file, name_token),
        .visib = proto.visib_token != null,
    };
}

fn fnSignature(file: *File, node: Ast.Node.Index) []const u8 {
    const start = tokenOffset(file, file.tree.firstToken(node));
    if (file.tree.nodeTag(node) == .fn_decl) {
        const body = file.tree.nodeData(node).node_and_node[1];
        const end = tokenOffset(file, file.tree.firstToken(body));
        return std.mem.trim(u8, file.source[start..end], " \t\r\n");
    }
    return declText(file, node);
}

/// The declaration text as written, including the
/// terminating semicolon when present.
fn declText(file: *File, node: Ast.Node.Index) []const u8 {
    const start = tokenOffset(file, file.tree.firstToken(node));
    var end = nodeEnd(file, node);
    while (end < file.source.len and
        (file.source[end] == ' ' or file.source[end] == '\t')) end += 1;
    if (end < file.source.len and file.source[end] == ';') end += 1;
    return std.mem.trim(u8, file.source[start..end], " \t\r\n");
}

/// The container header: the declaration text up to
/// the opening brace of the container body.
fn headerText(
    file: *File,
    decl_node: Ast.Node.Index,
    main_token: Ast.TokenIndex,
) []const u8 {
    const start = tokenOffset(file, file.tree.firstToken(decl_node));
    var token = main_token + 1;
    var paren: usize = 0;
    while (token < file.tree.tokens.len) : (token += 1) {
        switch (file.tree.tokenTag(token)) {
            .l_paren => paren += 1,
            .r_paren => paren -= 1,
            .l_brace => if (paren == 0) break,
            else => {},
        }
    }
    const end = tokenOffset(file, token);
    return std.mem.trim(u8, file.source[start..end], " \t\r\n");
}

/// The `@import("...")` path of an initializer, when
/// the initializer is exactly that builtin call.
fn importPath(file: *File, init: Ast.Node.Index) ?[]const u8 {
    return switch (file.tree.nodeTag(init)) {
        .builtin_call, .builtin_call_comma => blk: {
            if (!std.mem.eql(
                u8,
                tokenText(file, file.tree.nodeMainToken(init)),
                "@import",
            )) break :blk null;
            const args = file.tree.extraDataSlice(
                file.tree.nodeData(init).extra_range,
                Ast.Node.Index,
            );
            if (args.len != 1) break :blk null;
            break :blk stringLiteral(file, args[0]);
        },
        .builtin_call_two, .builtin_call_two_comma => blk: {
            if (!std.mem.eql(
                u8,
                tokenText(file, file.tree.nodeMainToken(init)),
                "@import",
            )) break :blk null;
            const args = file.tree.nodeData(init).opt_node_and_opt_node;
            const arg = args[0].unwrap() orelse break :blk null;
            if (args[1] != .none) break :blk null;
            break :blk stringLiteral(file, arg);
        },
        else => null,
    };
}

/// The alias of an `@import` initializer, with an
/// optional single member access.
fn importAlias(file: *File, init: Ast.Node.Index) ?Alias {
    if (importPath(file, init)) |path| {
        return .{ .import = .{ .path = path, .member = null } };
    }
    if (file.tree.nodeTag(init) == .field_access) {
        const data = file.tree.nodeData(init).node_and_token;
        if (importPath(file, data[0])) |path| {
            return .{ .import = .{
                .path = path,
                .member = tokenText(file, data[1]),
            } };
        }
    }
    return null;
}

fn stringLiteral(file: *File, node: Ast.Node.Index) ?[]const u8 {
    if (file.tree.nodeTag(node) != .string_literal) return null;
    const text = tokenText(file, file.tree.nodeMainToken(node));
    if (text.len < 2 or text[0] != '"') return null;
    // Import paths are plain; escapes do not occur in
    // them. The quotes are stripped as written.
    return text[1 .. text.len - 1];
}

fn nodeText(file: *File, node: Ast.Node.Index) []const u8 {
    const start = tokenOffset(file, file.tree.firstToken(node));
    const end = nodeEnd(file, node);
    return std.mem.trim(u8, file.source[start..end], " \t\r\n");
}

fn nodeEnd(file: *File, node: Ast.Node.Index) usize {
    const last = file.tree.lastToken(node);
    return tokenOffset(file, last) + tokenText(file, last).len;
}

fn tokenText(file: *File, token: Ast.TokenIndex) []const u8 {
    return file.tree.tokenSlice(token);
}

fn tokenOffset(file: *File, token: Ast.TokenIndex) usize {
    return file.tree.tokens.items(.start)[token];
}

fn unquoteName(name: []const u8) []const u8 {
    if (name.len >= 3 and name[0] == '@' and name[1] == '"') {
        return name[2 .. name.len - 1];
    }
    return name;
}

/// One doc comment line without its marker.
fn docLine(text: []const u8) []const u8 {
    var body = text[3..];
    if (body.len > 0 and body[0] == ' ') body = body[1..];
    return std.mem.trimEnd(u8, body, " \t\r");
}

fn joinDoc(arena: Allocator, lines: []const []const u8) ![]const u8 {
    const joined = try std.mem.join(arena, "\n", lines);
    return std.mem.trim(u8, joined, " \t\r\n");
}

fn lineStarts(arena: Allocator, source: []const u8) ![]const usize {
    var starts: std.ArrayList(usize) = .empty;
    try starts.append(arena, 0);
    for (source, 0..) |ch, index| {
        if (ch == '\n') try starts.append(arena, index + 1);
    }
    return starts.items;
}

fn lineOf(file: *File, offset: usize) usize {
    var lo: usize = 0;
    var hi: usize = file.line_starts.len - 1;
    while (lo < hi) {
        const mid = (lo + hi + 1) / 2;
        if (file.line_starts[mid] <= offset) lo = mid else hi = mid - 1;
    }
    return lo;
}

fn normalizePath(arena: Allocator, path: []const u8) ![]const u8 {
    var parts: std.ArrayList([]const u8) = .empty;
    var it = std.mem.tokenizeAny(u8, path, "/\\");
    while (it.next()) |part| {
        if (part.len == 0 or std.mem.eql(u8, part, ".")) continue;
        if (std.mem.eql(u8, part, "..")) {
            if (parts.items.len > 0) _ = parts.pop();
            continue;
        }
        try parts.append(arena, part);
    }
    return std.mem.join(arena, "/", parts.items);
}

fn pickDoc(alias_doc: []const u8, target_doc: []const u8) []const u8 {
    if (target_doc.len > 0 and
        (alias_doc.len == 0 or isSeeReference(alias_doc)))
    {
        return target_doc;
    }
    return if (alias_doc.len > 0) alias_doc else target_doc;
}

/// A doc comment that only points at another file:
/// `See name.zig.` with nothing else.
fn isSeeReference(doc: []const u8) bool {
    if (!std.mem.startsWith(u8, doc, "See ")) return false;
    var rest = doc[4..];
    if (std.mem.endsWith(u8, rest, ".")) rest = rest[0 .. rest.len - 1];
    return std.mem.endsWith(u8, rest, ".zig") and
        std.mem.indexOfAny(u8, rest, " \t\n") == null;
}

fn isTypeValue(value: []const u8) bool {
    const words = [_][]const u8{
        "bool", "void", "type", "usize", "isize", "noreturn",
    };
    for (words) |word| {
        if (std.mem.eql(u8, value, word)) return true;
    }
    if (value.len > 1 and (value[0] == 'u' or value[0] == 'i' or value[0] == 'f')) {
        const digits = value[1..];
        const all_digits = for (digits) |ch| {
            if (!std.ascii.isDigit(ch)) break false;
        } else true;
        if (all_digits) return true;
    }
    if (std.mem.startsWith(u8, value, "*")) return true;
    if (std.mem.startsWith(u8, value, "const ") or
        std.mem.startsWith(u8, value, "const\t")) return true;
    if (std.mem.startsWith(u8, value, "fn ") or
        std.mem.startsWith(u8, value, "fn\t") or
        std.mem.startsWith(u8, value, "fn(")) return true;
    if (std.mem.startsWith(u8, value, "error") and
        (value.len == 5 or !isIdentChar(value[5]))) return true;
    return false;
}

fn isIdentChar(ch: u8) bool {
    return std.ascii.isAlphanumeric(ch) or ch == '_';
}

/// Replace the declared name in a `pub fn/const/var
/// name` signature head with the exported name.
fn renameDecl(
    arena: Allocator,
    signature: []const u8,
    display_name: []const u8,
) ![]const u8 {
    if (!std.mem.startsWith(u8, signature, "pub ")) return signature;
    const index: usize = 4;
    const kinds = [_][]const u8{ "fn", "const", "var" };
    for (kinds) |kind| {
        if (!std.mem.startsWith(u8, signature[index..], kind)) continue;
        var cursor = index + kind.len;
        if (cursor >= signature.len or !isIdentChar(signature[cursor])) {
            while (cursor < signature.len and
                (signature[cursor] == ' ' or signature[cursor] == '\t'))
            {
                cursor += 1;
            }
            const name_start = cursor;
            while (cursor < signature.len and isIdentChar(signature[cursor])) {
                cursor += 1;
            }
            if (cursor == name_start) return signature;
            return std.fmt.allocPrint(arena, "{s}{s}{s}", .{
                signature[0..name_start],
                display_name,
                signature[cursor..],
            });
        }
    }
    return signature;
}

test "extracts declarations, containers, aliases, and missing docs" {
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/root.zig",
        .data =
        \\//! Root module.
        \\
        \\const inner = @import("inner.zig");
        \\pub const inner_mod = inner;
        \\/// The widget type.
        \\pub const Widget = inner.Widget;
        \\pub const Mode = enum { fast, slow };
        \\pub const Tagged = union(enum) {
        \\    /// A number.
        \\    number: u32,
        \\    text: []const u8,
        \\    pub fn isNumber(self: Tagged) bool {
        \\        return self == .number;
        \\    }
        \\};
        \\/// Adds one.
        \\pub fn addOne(value: u32) u32 {
        \\    return value + 1;
        \\}
        \\pub const undocumented = 42;
        \\
        ,
    });
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/inner.zig",
        .data =
        \\/// A widget with a size.
        \\pub const Widget = struct {
        \\    /// The size.
        \\    size: u32 = 3,
        \\    name: []const u8,
        \\    /// Resizes the widget.
        \\    pub fn resize(self: *Widget, size: u32) void {
        \\        self.size = size;
        \\    }
        \\};
        \\
        ,
    });
    const root = try tmp.dir.realPathFileAlloc(std.testing.io, ".", std.testing.allocator);
    defer std.testing.allocator.free(root);

    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const document = try extractAll(
        std.testing.io,
        arena_state.allocator(),
        root,
        &.{.{ .id = "root", .title = "root", .entry = "src/root.zig" }},
        &.{},
    );
    try std.testing.expectEqual(@as(u32, 1), document.version);
    const page = document.modules[0];
    try std.testing.expectEqualStrings("Root module.", page.module_doc);
    try std.testing.expectEqual(@as(usize, 6), page.entries.len);

    const module_entry = page.entries[0];
    try std.testing.expectEqualStrings("module", module_entry.kind);
    try std.testing.expectEqualStrings("src/inner.zig", module_entry.module_target.?);

    const widget = page.entries[1];
    try std.testing.expectEqualStrings("struct", widget.kind);
    try std.testing.expectEqualStrings("The widget type.", widget.doc);
    try std.testing.expectEqualStrings("src/inner.zig", widget.source);
    try std.testing.expectEqual(@as(usize, 2), widget.fields.len);
    try std.testing.expectEqualStrings("size", widget.fields[0].name);
    try std.testing.expectEqualStrings("3", widget.fields[0].default);
    try std.testing.expectEqual(@as(usize, 1), widget.methods.len);
    try std.testing.expectEqualStrings("resize", widget.methods[0].name);

    const mode = page.entries[2];
    try std.testing.expectEqualStrings("enum", mode.kind);
    try std.testing.expectEqual(@as(usize, 2), mode.fields.len);
    try std.testing.expectEqualStrings("slow", mode.fields[1].name);

    const tagged = page.entries[3];
    try std.testing.expectEqualStrings("union", tagged.kind);
    try std.testing.expectEqual(@as(usize, 2), tagged.fields.len);
    try std.testing.expectEqualStrings("A number.", tagged.fields[0].doc);
    try std.testing.expectEqual(@as(usize, 1), tagged.methods.len);

    const add_one = page.entries[4];
    try std.testing.expectEqualStrings("function", add_one.kind);
    try std.testing.expectEqualStrings(
        "pub fn addOne(value: u32) u32",
        add_one.signature,
    );

    try std.testing.expectEqual(@as(usize, 3), page.missing_docs.len);
    try std.testing.expectEqualStrings(
        "root.undocumented (src/root.zig)",
        page.missing_docs[2],
    );
}

test "error sets and type aliases keep their shapes" {
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();
    try tmp.dir.createDirPath(std.testing.io, "src");
    try tmp.dir.writeFile(std.testing.io, .{
        .sub_path = "src/root.zig",
        .data =
        \\/// Failures.
        \\pub const Error = error{ Broken, Missing };
        \\/// An identifier.
        \\pub const Id = u32;
        \\
        ,
    });
    const root = try tmp.dir.realPathFileAlloc(std.testing.io, ".", std.testing.allocator);
    defer std.testing.allocator.free(root);

    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const document = try extractAll(
        std.testing.io,
        arena_state.allocator(),
        root,
        &.{.{ .id = "root", .title = "root", .entry = "src/root.zig" }},
        &.{},
    );
    const page = document.modules[0];
    try std.testing.expectEqualStrings("error set", page.entries[0].kind);
    try std.testing.expectEqual(@as(usize, 2), page.entries[0].fields.len);
    try std.testing.expectEqualStrings("Missing", page.entries[0].fields[1].name);
    try std.testing.expectEqualStrings("type", page.entries[1].kind);
    try std.testing.expectEqualStrings("pub const Id = u32;", page.entries[1].signature);
}
