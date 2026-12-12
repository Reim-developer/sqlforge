// API reference extraction from Zig doc comments.
//
// The library source is the single source of truth: this
// module parses the public declarations of each module
// entry file, follows re-export aliases to the defining
// declaration, and renders one reference page per module
// with the signature, the doc comment, container fields,
// methods, and links to related types. Nothing here is a
// hand-written copy of a declaration; a signature or a
// description changes on the site exactly when it changes
// in the source.
//
// The parser is structural, not a full Zig grammar: it
// masks strings and comments, tracks bracket depth, and
// reads top-level `pub` declarations plus the members of
// container types. That covers the declaration shapes the
// library uses; the generated pages are checked by the
// site test suite for entry counts and signature text.

import { existsSync, readFileSync } from "node:fs";
import { dirname, join, relative } from "node:path";

export const BASE = "/sqlforge";
export const REPO = "https://github.com/Reim-developer/sqlforge";

// Named modules wired in build.zig, mapped to the file
// that defines the module namespace.
const NAMED_MODULES = new Map([
  ["span", "src/ast/span.zig"],
  ["mem", "src/mem/mem.zig"],
  ["diag", "src/diag/errors.zig"],
  ["lex", "src/lex/lexer.zig"],
  ["ast", "src/ast/ast.zig"],
  ["parser", "src/parse/parser.zig"],
  ["printer", "src/print/printer.zig"],
  ["interner", "src/lex/interner.zig"],
  ["schema", "src/schema/schema.zig"],
  ["utils", "src/utils/utils.zig"],
  ["dialect", "src/dialect/dialect.zig"],
]);

// Reference pages, one per public module. The sidebar in
// astro.config.mjs lists the same modules. A title is the
// display name: the module name alone, without its
// qualified path; the id is the stable route.
export const MODULES = [
  { id: "sqlforge", title: "sqlforge", entry: "src/root.zig" },
  { id: "ast", title: "ast", entry: "src/ast/ast.zig" },
  { id: "ast-walk", title: "walk", entry: "src/ast/walk.zig" },
  { id: "schema", title: "schema", entry: "src/schema/schema.zig" },
  { id: "utils", title: "utils", entry: "src/utils/utils.zig" },
  { id: "diag", title: "diag", entry: "src/diag/errors.zig" },
  { id: "lex", title: "lex", entry: "src/lex/lexer.zig" },
  {
    id: "dialect",
    title: "dialect",
    entry: "src/dialect/dialect.zig",
  },
  { id: "printer", title: "printer", entry: "src/print/printer.zig" },
  { id: "parser", title: "parser", entry: "src/parse/parser.zig" },
  { id: "mem", title: "mem", entry: "src/mem/mem.zig" },
  { id: "span", title: "span", entry: "src/ast/span.zig" },
  { id: "interner", title: "interner", entry: "src/lex/interner.zig" },
];

const fileCache = new Map();

// Replace string, character, and comment contents with
// spaces (newlines preserved) so bracket counting never
// sees punctuation inside them. Length is preserved, so
// offsets index the original source.
function maskSource(source) {
  const out = source.split("");
  const blank = (from, to) => {
    for (let i = from; i < to && i < out.length; i += 1) {
      if (out[i] !== "\n") out[i] = " ";
    }
  };
  let i = 0;
  while (i < source.length) {
    const ch = source[i];
    const next = source[i + 1] ?? "";
    if (ch === "/" && next === "/") {
      const end = source.indexOf("\n", i);
      blank(i, end === -1 ? source.length : end);
      i = end === -1 ? source.length : end;
    } else if (ch === '"' || ch === "'") {
      let j = i + 1;
      while (j < source.length && source[j] !== ch && source[j] !== "\n") {
        if (source[j] === "\\") j += 1;
        j += 1;
      }
      blank(i + 1, j);
      i = j + 1;
    } else if (
      ch === "\\" &&
      next === "\\" &&
      (i === 0 ||
        source[i - 1] === "\n" ||
        source[i - 1] === " " ||
        source[i - 1] === "\t")
    ) {
      // Zig multiline string line.
      const end = source.indexOf("\n", i);
      blank(i, end === -1 ? source.length : end);
      i = end === -1 ? source.length : end;
    } else {
      i += 1;
    }
  }
  return out.join("");
}

function matchingBrace(masked, open) {
  let depth = 0;
  for (let i = open; i < masked.length; i += 1) {
    if (masked[i] === "{") depth += 1;
    else if (masked[i] === "}") {
      depth -= 1;
      if (depth === 0) return i;
    }
  }
  return masked.length - 1;
}

const CONTAINER_WORDS = new Set(["struct", "enum", "union", "opaque", "error"]);

// Scan a declaration starting at `start`. Returns the end
// offset (exclusive), the body brace offset for functions
// and containers, and whether the declaration is a
// container definition.
function scanDecl(masked, start) {
  let paren = 0;
  let bracket = 0;
  for (let i = start; i < masked.length; i += 1) {
    const ch = masked[i];
    if (ch === "(") paren += 1;
    else if (ch === ")") paren -= 1;
    else if (ch === "[") bracket += 1;
    else if (ch === "]") bracket -= 1;
    else if (ch === "{" && paren === 0 && bracket === 0) {
      const before = masked.slice(start, i).trimEnd();
      const word = /([A-Za-z_][A-Za-z0-9_]*)$/.exec(before)?.[1] ?? "";
      const prev = before[before.length - 1] ?? "";
      if (
        CONTAINER_WORDS.has(word) ||
        prev === "=" ||
        prev === "." ||
        prev === ","
      ) {
        // Container literal or type definition: skip the
        // whole braced region and keep scanning for the
        // terminating semicolon or function body.
        const close = matchingBrace(masked, i);
        // A container definition assigned to a const is
        // the declaration itself.
        if (
          /=\s*(?:packed\s+|extern\s+)?(?:struct|enum|union|opaque)(?:\s*\([^)]*\))?$/.test(
            before,
          )
        ) {
          let end = close + 1;
          while (end < masked.length && /\s/.test(masked[end])) end += 1;
          if (masked[end] === ";") end += 1;
          return { end, bodyOpen: i, bodyClose: close, container: true };
        }
        i = close;
        continue;
      }
      // Function body.
      const close = matchingBrace(masked, i);
      return {
        end: close + 1,
        bodyOpen: i,
        bodyClose: close,
        container: false,
      };
    } else if (ch === ";" && paren === 0 && bracket === 0) {
      return { end: i + 1, bodyOpen: -1, bodyClose: -1, container: false };
    }
  }
  return { end: masked.length, bodyOpen: -1, bodyClose: -1, container: false };
}

function docAbove(lines, lineIndex) {
  const doc = [];
  for (let i = lineIndex - 1; i >= 0; i -= 1) {
    const trimmed = lines[i].trim();
    if (trimmed.startsWith("///") && !trimmed.startsWith("////")) {
      doc.unshift(trimmed.slice(3).replace(/^ /, ""));
    } else {
      break;
    }
  }
  return doc.join("\n").trim();
}

function lineStarts(source) {
  const starts = [0];
  for (let i = 0; i < source.length; i += 1) {
    if (source[i] === "\n") starts.push(i + 1);
  }
  return starts;
}

function lineOf(starts, offset) {
  let lo = 0;
  let hi = starts.length - 1;
  while (lo < hi) {
    const mid = (lo + hi + 1) >> 1;
    if (starts[mid] <= offset) lo = mid;
    else hi = mid - 1;
  }
  return lo;
}

// Parse the members of a container body: fields and enum
// variants with their doc comments, nested public
// declarations (methods and nested types).
function parseMembers(file, open, close) {
  const { source, masked, lines, starts } = file;
  const fields = [];
  const methods = [];
  let i = open + 1;
  while (i < close) {
    // Skip whitespace and comments (masked to spaces).
    while (i < close && /\s/.test(masked[i])) i += 1;
    if (i >= close) break;
    const memberStart = i;
    const rest = masked.slice(i, close);
    const pubDecl = /^pub\s+(fn|const|var)\s+([A-Za-z_][A-Za-z0-9_]*)/.exec(
      rest,
    );
    if (pubDecl !== null) {
      const scan = scanDecl(masked, i);
      methods.push(buildDecl(file, i, scan, pubDecl[1], pubDecl[2]));
      i = scan.end;
      continue;
    }
    if (/^(?:test|comptime)\b/.test(rest)) {
      const scan = scanDecl(masked, i);
      i = scan.end;
      continue;
    }
    // A field or variant runs to the next top-level comma
    // or semicolon (a nested declaration without `pub`).
    let paren = 0;
    let bracket = 0;
    let brace = 0;
    let j = i;
    let terminator = "";
    while (j < close) {
      const ch = masked[j];
      if (ch === "(") paren += 1;
      else if (ch === ")") paren -= 1;
      else if (ch === "[") bracket += 1;
      else if (ch === "]") bracket -= 1;
      else if (ch === "{") brace += 1;
      else if (ch === "}") brace -= 1;
      else if (
        (ch === "," || ch === ";") &&
        paren === 0 &&
        bracket === 0 &&
        brace === 0
      ) {
        terminator = ch;
        break;
      }
      j += 1;
    }
    const text = source.slice(memberStart, j).trim();
    if (terminator === "," && text.length > 0) {
      const doc = docAbove(lines, lineOf(starts, memberStart));
      const field = /^([A-Za-z_][A-Za-z0-9_]*|@"[^"]+")\s*:\s*([\s\S]+)$/.exec(
        text,
      );
      if (field !== null) {
        const typeAndDefault = field[2].trim();
        const eq = topLevelEquals(typeAndDefault);
        fields.push({
          name: field[1].replace(/^@"|"$/g, ""),
          type: (eq === -1
            ? typeAndDefault
            : typeAndDefault.slice(0, eq)
          ).trim(),
          default: eq === -1 ? "" : typeAndDefault.slice(eq + 1).trim(),
          doc,
        });
      } else {
        const variant =
          /^([A-Za-z_][A-Za-z0-9_]*|@"[^"]+")\s*(?:=\s*([\s\S]+))?$/.exec(text);
        if (variant !== null) {
          fields.push({
            name: variant[1].replace(/^@"|"$/g, ""),
            type: "",
            default: (variant[2] ?? "").trim(),
            doc,
          });
        }
      }
    }
    i = j + 1;
  }
  return { fields, methods };
}

function topLevelEquals(text) {
  const masked = maskSource(text);
  let paren = 0;
  let bracket = 0;
  let brace = 0;
  for (let i = 0; i < masked.length; i += 1) {
    const ch = masked[i];
    if (ch === "(") paren += 1;
    else if (ch === ")") paren -= 1;
    else if (ch === "[") bracket += 1;
    else if (ch === "]") bracket -= 1;
    else if (ch === "{") brace += 1;
    else if (ch === "}") brace -= 1;
    else if (ch === "=" && paren === 0 && bracket === 0 && brace === 0) {
      const prev = masked[i - 1] ?? "";
      const next = masked[i + 1] ?? "";
      if (
        prev !== "=" &&
        prev !== "!" &&
        prev !== "<" &&
        prev !== ">" &&
        next !== "=" &&
        next !== ">"
      ) {
        return i;
      }
    }
  }
  return -1;
}

function buildDecl(file, start, scan, kind, name) {
  const { source, lines, starts } = file;
  const doc = docAbove(lines, lineOf(starts, start));
  const text = source.slice(start, scan.end).trim();
  const decl = {
    name,
    kind,
    doc,
    file: file.rel,
    container: null,
    alias: null,
    signature: "",
    value: "",
  };
  if (kind === "fn") {
    decl.signature = source
      .slice(start, scan.bodyOpen === -1 ? scan.end : scan.bodyOpen)
      .trim();
    return decl;
  }
  const eq = text.indexOf("=");
  const value =
    eq === -1
      ? ""
      : text
          .slice(eq + 1)
          .replace(/;\s*$/, "")
          .trim();
  decl.value = value;
  if (scan.container) {
    const header = source.slice(start, scan.bodyOpen).trim();
    const kindWord =
      /(struct|enum|union|opaque)\s*(?:\([^)]*\))?$/.exec(header)?.[1] ??
      "struct";
    const members = parseMembers(file, scan.bodyOpen, scan.bodyClose);
    decl.container = { kind: kindWord, header, ...members };
    return decl;
  }
  if (/^error\s*\{/.test(value)) {
    const open = source.indexOf("{", start);
    const close = matchingBrace(file.masked, open);
    const members = parseMembers(file, open, close);
    decl.container = {
      kind: "error set",
      header: source.slice(start, open).trim(),
      fields: members.fields,
      methods: [],
    };
    return decl;
  }
  const importAlias =
    /^@import\("([^"]+)"\)(?:\.([A-Za-z_][A-Za-z0-9_]*))?$/.exec(value);
  if (importAlias !== null) {
    decl.alias = { importPath: importAlias[1], member: importAlias[2] ?? null };
    return decl;
  }
  if (
    !isTypeValue(value) &&
    /^[A-Za-z_][A-Za-z0-9_]*(?:\.[A-Za-z_][A-Za-z0-9_]*)*$/.test(value)
  ) {
    decl.alias = { chain: value.split(".") };
    return decl;
  }
  decl.signature = text;
  return decl;
}

export function parseZigFile(repoRoot, relPath) {
  const cached = fileCache.get(relPath);
  if (cached !== undefined) return cached;
  const abs = join(repoRoot, relPath);
  const source = readFileSync(abs, "utf8");
  const masked = maskSource(source);
  const lines = source.split("\n");
  const starts = lineStarts(source);
  const file = {
    rel: relPath,
    source,
    masked,
    lines,
    starts,
    moduleDoc: "",
    imports: new Map(),
    decls: new Map(),
    declList: [],
  };
  fileCache.set(relPath, file);

  const moduleDocLines = [];
  for (const line of lines) {
    const trimmed = line.trim();
    if (trimmed.startsWith("//!"))
      moduleDocLines.push(trimmed.slice(3).replace(/^ /, ""));
    else if (trimmed.length === 0 && moduleDocLines.length === 0) continue;
    else break;
  }
  file.moduleDoc = moduleDocLines.join("\n").trim();

  for (const line of lines) {
    const imp =
      /^(?:pub\s+)?const\s+([A-Za-z_][A-Za-z0-9_]*)\s*=\s*@import\("([^"]+)"\)/.exec(
        line,
      );
    if (imp !== null) {
      file.imports.set(imp[1], resolveImport(repoRoot, relPath, imp[2]));
    }
  }

  // Top-level public declarations start at column zero.
  let offset = 0;
  for (const line of lines) {
    const match = /^pub\s+(fn|const|var)\s+([A-Za-z_][A-Za-z0-9_]*)/.exec(line);
    if (match !== null) {
      const scan = scanDecl(masked, offset);
      const decl = buildDecl(file, offset, scan, match[1], match[2]);
      file.decls.set(decl.name, decl);
      file.declList.push(decl);
    }
    offset += line.length + 1;
  }
  return file;
}

function resolveImport(repoRoot, fromRel, importPath) {
  if (importPath.endsWith(".zig")) {
    const abs = join(repoRoot, dirname(fromRel), importPath);
    return existsSync(abs) ? relative(repoRoot, abs) : null;
  }
  return NAMED_MODULES.get(importPath) ?? null;
}

// Follow a re-export alias to the defining declaration.
// Returns { decl, file } or null when the target is
// outside the library (std, build options) or a module.
function resolveAlias(repoRoot, file, decl, seen) {
  if (decl.alias === null) return { decl, file };
  const key = `${file.rel}:${decl.name}`;
  if (seen.has(key)) return null;
  seen.add(key);
  let targetFile = file;
  let parts;
  if (decl.alias.importPath !== undefined) {
    const resolved = resolveImport(repoRoot, file.rel, decl.alias.importPath);
    if (resolved === null) return null;
    if (decl.alias.member === null) return { module: resolved };
    targetFile = parseZigFile(repoRoot, resolved);
    parts = [decl.alias.member];
  } else {
    parts = decl.alias.chain;
    const imported = file.imports.get(parts[0]);
    if (imported !== undefined && imported !== null) {
      targetFile = parseZigFile(repoRoot, imported);
      parts = parts.slice(1);
      if (parts.length === 0) return { module: imported };
    } else if (imported === null) {
      return null;
    } else {
      // A local alias to a module: `pub const errors =
      // diag;` then `errors.Diagnostic`.
      const local = file.decls.get(parts[0]);
      if (local !== undefined && local.alias !== null && parts.length > 1) {
        const base = resolveAlias(repoRoot, file, local, seen);
        if (base === null || base.module === undefined) return null;
        targetFile = parseZigFile(repoRoot, base.module);
        parts = parts.slice(1);
      }
    }
  }
  let current = targetFile.decls.get(parts[0]);
  if (current === undefined) return null;
  let currentFile = targetFile;
  for (const part of parts.slice(1)) {
    const nested = current.container?.methods.find((m) => m.name === part);
    if (nested === undefined) return null;
    current = nested;
  }
  if (current.alias !== null) {
    return resolveAlias(repoRoot, currentFile, current, seen);
  }
  return { decl: current, file: currentFile };
}

function dedentSignature(signature, displayName) {
  const lines = signature.split("\n").map((line) => line.replace(/\s+$/, ""));
  const indents = lines
    .slice(1)
    .filter((line) => line.trim().length > 0)
    .map((line) => /^ */.exec(line)[0].length);
  const cut = indents.length === 0 ? 0 : Math.min(...indents);
  const dedented = lines.map((line, index) =>
    index === 0 ? line.trim() : line.slice(cut),
  );
  return dedented
    .join("\n")
    .replace(
      /^pub\s+(fn|const|var)\s+[A-Za-z_][A-Za-z0-9_]*/,
      `pub $1 ${displayName}`,
    )
    .trim();
}

function containerSignature(decl, displayName) {
  const { container } = decl;
  const header = dedentSignature(container.header, displayName);
  const lines = [`${header} {`];
  for (const field of container.fields) {
    if (field.type.length > 0) {
      const suffix = field.default.length > 0 ? ` = ${field.default}` : "";
      lines.push(`    ${field.name}: ${field.type}${suffix},`);
    } else if (field.default.length > 0) {
      lines.push(`    ${field.name} = ${field.default},`);
    } else {
      lines.push(`    ${field.name},`);
    }
  }
  lines.push("};");
  return lines.join("\n");
}

// Build the entry list for one module page. Each entry is
// a resolved declaration under its exported name.
export function extractModule(repoRoot, module) {
  const file = parseZigFile(repoRoot, module.entry);
  const entries = [];
  const missingDocs = [];
  for (const decl of file.declList) {
    const resolved = resolveAlias(repoRoot, file, decl, new Set());
    if (resolved !== null && resolved.module !== undefined) {
      entries.push({
        name: decl.name,
        kind: "module",
        doc: decl.doc,
        signature: `pub const ${decl.name} = @import("${moduleImportName(resolved.module)}");`,
        fields: [],
        methods: [],
        source: file.rel,
        moduleTarget: resolved.module,
      });
      continue;
    }
    const target = resolved?.decl ?? decl;
    const targetFile = resolved?.file ?? file;
    const doc = pickDoc(decl.doc, target.doc);
    if (doc.length === 0) {
      missingDocs.push(`${module.title}.${decl.name} (${targetFile.rel})`);
    }
    let kind;
    let signature;
    if (target.kind === "fn") {
      kind = "function";
      signature = dedentSignature(target.signature, decl.name);
    } else if (target.container !== null) {
      kind = target.container.kind;
      signature = containerSignature(target, decl.name);
    } else if (target.alias !== null) {
      // Unresolved alias: the target lives outside the
      // library (build options) or behind a shape the
      // extractor does not follow. Show the declaration
      // exactly as written.
      kind = decl.value.startsWith("@import") ? "constant" : "alias";
      signature = `pub const ${decl.name} = ${decl.value};`;
    } else {
      kind = isTypeValue(target.value) ? "type" : "constant";
      signature = dedentSignature(truncateValue(target), decl.name);
    }
    const methods = (target.container?.methods ?? []).map((method) => ({
      name: method.name,
      doc: method.doc,
      signature:
        method.kind === "fn"
          ? dedentSignature(method.signature, method.name)
          : method.container !== null
            ? containerSignature(method, method.name)
            : dedentSignature(
                method.signature ||
                  `pub const ${method.name} = ${method.value};`,
                method.name,
              ),
      fields: method.container?.fields ?? [],
      source: targetFile.rel,
    }));
    entries.push({
      name: decl.name,
      kind,
      doc,
      signature,
      fields: target.container?.fields ?? [],
      methods,
      source: targetFile.rel,
      moduleTarget: null,
    });
  }
  const taken = new Set();
  for (const entry of entries) {
    let anchor = entryAnchor(entry);
    if (taken.has(anchor))
      anchor = `${anchor}-${entry.kind.replace(/ /g, "-")}`;
    taken.add(anchor);
    entry.anchor = anchor;
  }
  return { module, moduleDoc: file.moduleDoc, entries, missingDocs };
}

function moduleImportName(relPath) {
  for (const [name, path] of NAMED_MODULES) {
    if (path === relPath) return name;
  }
  return relPath.split("/").pop() ?? relPath;
}

function pickDoc(aliasDoc, targetDoc) {
  if (
    targetDoc.length > 0 &&
    (aliasDoc.length === 0 || /^See \S+\.zig\.?$/.test(aliasDoc))
  ) {
    return targetDoc;
  }
  return aliasDoc.length > 0 ? aliasDoc : targetDoc;
}

function isTypeValue(value) {
  return /^(?:u\d+|i\d+|f\d+|bool|void|type|usize|isize|noreturn|\*|const\s|fn\s|error\b)/.test(
    value,
  );
}

function truncateValue(decl) {
  const text = decl.signature;
  if (text.length <= 240) return text;
  const firstLine = text.split("\n")[0];
  return `${firstLine} ...;`;
}

export function slugify(heading) {
  return heading
    .toLowerCase()
    .replace(/[^a-z0-9 _-]/g, "")
    .replace(/ /g, "-");
}

// Escape MDX-significant characters outside code spans.
export function escapeMdx(text) {
  return text
    .split(/(`[^`]*`)/g)
    .map((part, index) =>
      index % 2 === 1
        ? part
        : part
            .replace(/\{/g, "\\{")
            .replace(/\}/g, "\\}")
            .replace(/<(?=[A-Za-z/])/g, "\\<"),
    )
    .join("");
}

function firstSentence(doc) {
  const flat = doc.replace(/\s+/g, " ").trim();
  const end = flat.indexOf(". ");
  return end === -1 ? flat : flat.slice(0, end + 1);
}

function tableCell(text) {
  return escapeMdx(text.replace(/\s+/g, " ").trim()).replace(/\|/g, "\\|");
}

// Compact badge labels for the index Kind column: the
// full kind name stays as the accessible label and
// title, so the column sizes to a short nowrap badge
// and never breaks a word like "function" mid-word.
const KIND_BADGES = {
  function: "fn",
  struct: "struct",
  enum: "enum",
  union: "union",
  opaque: "opaque",
  "error set": "error",
  type: "type",
  alias: "alias",
  constant: "const",
  module: "mod",
};

function kindBadge(kind) {
  const label = KIND_BADGES[kind] ?? kind;
  const slug = kind.replace(/ /g, "-");
  return `<span class="api-kind-badge" data-kind="${slug}" role="img" aria-label="${kind}" title="${kind}">${label}</span>`;
}

const GROUP_ORDER = [
  [
    "Types",
    ["struct", "enum", "union", "opaque", "error set", "type", "alias"],
  ],
  ["Functions", ["function"]],
  ["Constants", ["constant"]],
  ["Modules", ["module"]],
];

// Render one module page as MDX. `linkIndex` maps a
// declaration name to its page route and anchor, for
// related-type links.
export function renderModulePage(extracted, linkIndex) {
  const { module, moduleDoc, entries } = extracted;
  const description =
    firstSentence(moduleDoc) || `${module.title} declarations.`;
  const out = [];
  out.push("---");
  out.push(`title: ${JSON.stringify(module.title)}`);
  out.push(`description: ${JSON.stringify(description)}`);
  out.push("tableOfContents: false");
  out.push("---");
  out.push("");
  out.push(
    'import ApiReferenceTools from "@/components/ApiReferenceTools.vue";',
  );
  out.push("");
  if (moduleDoc.length > 0) {
    out.push(escapeMdx(moduleDoc));
    out.push("");
  }
  out.push("<ApiReferenceTools client:load />");
  out.push("");
  out.push("## Index");
  out.push("");
  out.push("| Declaration | Kind | Summary |");
  out.push("| --- | --- | --- |");
  for (const entry of entries) {
    const summary =
      entry.doc.length > 0
        ? firstSentence(entry.doc)
        : entry.kind === "module"
          ? (MODULES.find((candidate) => candidate.entry === entry.moduleTarget)
              ?.title ?? "")
          : "";
    out.push(
      `| [\`${entry.name}\`](#${entry.anchor}) | ${kindBadge(entry.kind)} | ${tableCell(summary)} |`,
    );
  }
  out.push("");
  for (const [group, kinds] of GROUP_ORDER) {
    const groupEntries = entries.filter((entry) => kinds.includes(entry.kind));
    if (groupEntries.length === 0) continue;
    out.push(`## ${group}`);
    out.push("");
    for (const entry of groupEntries) {
      out.push(...renderEntry(entry, module, linkIndex));
    }
  }
  return `${out.join("\n")}\n`;
}

export function entryAnchor(entry) {
  // Anchors keep their established form (`span` the
  // type, `span-module` the module) so existing links
  // keep working; only the visible heading is minimal.
  return slugify(entry.kind === "module" ? `${entry.name} module` : entry.name);
}

function renderEntry(entry, module, linkIndex) {
  const out = [];
  // Raw heading markup pins the anchor id: the visible
  // heading is the name alone even when the anchor
  // carries a kind suffix to stay unique.
  const moduleClass = entry.kind === "module" ? ' class="api-module"' : "";
  out.push(
    `<div class="sl-heading-wrapper level-h3"><h3 id="${entry.anchor}"${moduleClass}>${entry.name}</h3></div>`,
  );
  out.push("");
  const defined = `Defined in [\`${entry.source}\`](${REPO}/blob/master/${entry.source}).`;
  if (entry.kind === "module") {
    const target = MODULES.find(
      (candidate) => candidate.entry === entry.moduleTarget,
    );
    const targetLink =
      target === undefined
        ? ""
        : ` [${target.title}](${BASE}/reference/api/${target.id}/)`;
    out.push(`<span class="api-source">${defined}${targetLink}</span>`);
  } else {
    out.push(
      `<span class="api-kind">${entry.kind}</span> <span class="api-source">${defined}</span>`,
    );
  }
  out.push("");
  if (entry.doc.length > 0) {
    out.push(escapeMdx(entry.doc));
    out.push("");
  }
  out.push("```zig");
  out.push(entry.signature);
  out.push("```");
  out.push("");
  if (entry.fields.some((field) => field.doc.length > 0)) {
    const isVariant = entry.fields.every((field) => field.type.length === 0);
    out.push(
      isVariant
        ? "| Variant | Description |"
        : "| Field | Type | Description |",
    );
    out.push(isVariant ? "| --- | --- |" : "| --- | --- | --- |");
    for (const field of entry.fields) {
      if (isVariant) {
        out.push(`| \`${field.name}\` | ${tableCell(field.doc)} |`);
      } else {
        out.push(
          `| \`${field.name}\` | \`${field.type.replace(/\|/g, "\\|")}\` | ${tableCell(field.doc)} |`,
        );
      }
    }
    out.push("");
  }
  for (const method of entry.methods) {
    // The heading is the method name alone; the anchor
    // keeps its established qualified form so existing
    // links keep working.
    out.push(
      `<div class="sl-heading-wrapper level-h4"><h4 id="${slugify(`${entry.name}.${method.name}`)}">${method.name}</h4></div>`,
    );
    out.push("");
    if (method.doc.length > 0) {
      out.push(escapeMdx(method.doc));
      out.push("");
    }
    out.push("```zig");
    out.push(method.signature);
    out.push("```");
    out.push("");
    if (method.fields.some((field) => field.doc.length > 0)) {
      out.push("| Field | Type | Description |");
      out.push("| --- | --- | --- |");
      for (const field of method.fields) {
        out.push(
          `| \`${field.name}\` | \`${field.type.replace(/\|/g, "\\|")}\` | ${tableCell(field.doc)} |`,
        );
      }
      out.push("");
    }
  }
  const related = relatedLinks(entry, module, linkIndex);
  if (related.length > 0) {
    out.push(`Related: ${related.join(", ")}.`);
    out.push("");
  }
  return out;
}

function relatedLinks(entry, module, linkIndex) {
  const haystack = [
    entry.signature,
    ...entry.fields.map((field) => field.type),
    ...entry.methods.map((method) => method.signature),
  ].join("\n");
  const names = new Set(haystack.match(/[A-Z][A-Za-z0-9_]*/g) ?? []);
  names.delete(entry.name);
  const links = [];
  for (const name of names) {
    const targets = linkIndex.get(name);
    if (targets === undefined) continue;
    const target =
      targets.find((candidate) => candidate.moduleId === module.id) ??
      targets[0];
    if (target.moduleId === module.id && target.name === entry.name) continue;
    links.push(
      `[\`${name}\`](${BASE}/reference/api/${target.moduleId}/#${target.anchor})`,
    );
    if (links.length >= 8) break;
  }
  return links;
}

// Map every exported name to the modules that export it.
export function buildLinkIndex(extractedModules) {
  const index = new Map();
  for (const extracted of extractedModules) {
    for (const entry of extracted.entries) {
      const list = index.get(entry.name) ?? [];
      list.push({
        moduleId: extracted.module.id,
        name: entry.name,
        anchor: entry.anchor,
      });
      index.set(entry.name, list);
    }
  }
  return index;
}
