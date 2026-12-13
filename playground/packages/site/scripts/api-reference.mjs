// API reference rendering.
//
// Extraction lives in tools/api-extract, a Zig tool
// built on the compiler's own parser
// (`std.zig.Ast`): it reads the public declarations
// of each module entry file, follows re-export
// aliases to the defining declaration, and emits the
// page models as one versioned JSON document. This
// module runs that tool and renders the models as
// MDX. It holds no knowledge of Zig declaration
// shapes; the library source, read by the compiler's
// parser, is the single source of truth for every
// signature and description on these pages.

import { execFileSync } from "node:child_process";
import { join } from "node:path";

export const BASE = "/sqlforge";
export const REPO = "https://github.com/Reim-developer/sqlforge";

// Named modules wired in build.zig, mapped to the
// file that defines the module namespace, so the
// extractor can resolve `@import("name")` aliases.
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
  ["json", "src/json/json.zig"],
  ["dialect", "src/dialect/dialect.zig"],
  ["diagnostic", "src/diagnostic/render.zig"],
]);

// Reference pages, one per public module. The
// sidebar in astro.config.mjs lists the same
// modules. A title is the display name: the module
// name alone, without its qualified path; the id is
// the stable route.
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
  { id: "diagnostic", title: "diagnostic", entry: "src/diagnostic/render.zig" },
];

// Zig is resolved from PATH, with the ZIG environment
// variable as an explicit override. No toolchain
// location is assumed.
function zigBinary() {
  return process.env.ZIG ?? "zig";
}

// Run the extractor and return the page models, with
// anchors assigned. The document schema is versioned
// in tools/api-extract/model.zig; a version this
// renderer does not understand is a build failure,
// never a silently wrong page.
export function extractModules(repoRoot) {
  const zig = zigBinary();
  execFileSync(zig, ["build", "api-extract"], {
    cwd: repoRoot,
    stdio: "inherit",
  });
  const args = ["--root", repoRoot];
  for (const module of MODULES) {
    args.push("--module", `${module.id}|${module.title}|${module.entry}`);
  }
  for (const [name, root] of NAMED_MODULES) {
    args.push("--named", `${name}=${root}`);
  }
  const stdout = execFileSync(
    join(
      repoRoot,
      "zig-out",
      "bin",
      process.platform === "win32" ? "api-extract.exe" : "api-extract",
    ),
    args,
    { cwd: repoRoot, maxBuffer: 64 * 1024 * 1024 },
  );
  const document = JSON.parse(stdout.toString("utf8"));
  if (document.version !== 1) {
    throw new Error(
      `api-extract schema version ${document.version} is not supported`,
    );
  }
  return document.modules.map((page) => {
    const taken = new Set();
    for (const entry of page.entries) {
      let anchor = entryAnchor(entry);
      if (taken.has(anchor)) {
        anchor = `${anchor}-${entry.kind.replace(/ /g, "-")}`;
      }
      taken.add(anchor);
      entry.anchor = anchor;
    }
    return page;
  });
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
export function renderModulePage(page, linkIndex) {
  const { title, module_doc: moduleDoc, entries } = page;
  const description = firstSentence(moduleDoc) || `${title} declarations.`;
  const out = [];
  out.push("---");
  out.push(`title: ${JSON.stringify(title)}`);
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
          ? (MODULES.find(
              (candidate) => candidate.entry === entry.module_target,
            )?.title ?? "")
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
      out.push(...renderEntry(entry, page, linkIndex));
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

// Long function signatures break at parameter
// boundaries, one parameter per line under a
// four-space indent, with the closing parenthesis and
// return type back at the margin: the zig fmt shape.
// A one-line signature left to the browser wraps at
// whatever column the viewport ends, flush left and
// ragged. Signatures that already span lines (the
// container declarations) and short ones render as
// extracted. The copy button collapses the formatted
// form back to the canonical one-line signature.
const SIGNATURE_WIDTH = 76;

export function formatSignature(signature) {
  if (signature.includes("\n") || signature.length <= SIGNATURE_WIDTH) {
    return signature;
  }
  const open = signature.indexOf("(");
  if (open === -1) return signature;
  let depth = 0;
  let close = -1;
  let inString = false;
  for (let i = open; i < signature.length; i += 1) {
    const ch = signature[i];
    if (inString) {
      if (ch === "\\") i += 1;
      else if (ch === '"') inString = false;
    } else if (ch === '"') inString = true;
    else if (ch === "(" || ch === "[" || ch === "{") depth += 1;
    else if (ch === ")" || ch === "]" || ch === "}") {
      depth -= 1;
      if (depth === 0) {
        close = i;
        break;
      }
    }
  }
  if (close === -1) return signature;
  const params = splitTopLevel(signature.slice(open + 1, close));
  if (params.length < 2) return signature;
  const tail = signature.slice(close + 1).trim();
  const lines = [signature.slice(0, open + 1)];
  for (const param of params) lines.push(`    ${param},`);
  lines.push(tail.length > 0 ? `) ${tail}` : ")");
  return lines.join("\n");
}

// Split a parameter list on top-level commas only:
// commas inside nested brackets or string literals
// belong to the parameter.
function splitTopLevel(text) {
  const parts = [];
  let depth = 0;
  let inString = false;
  let start = 0;
  for (let i = 0; i < text.length; i += 1) {
    const ch = text[i];
    if (inString) {
      if (ch === "\\") i += 1;
      else if (ch === '"') inString = false;
    } else if (ch === '"') inString = true;
    else if (ch === "(" || ch === "[" || ch === "{") depth += 1;
    else if (ch === ")" || ch === "]" || ch === "}") depth -= 1;
    else if (ch === "," && depth === 0) {
      parts.push(text.slice(start, i).trim());
      start = i + 1;
    }
  }
  const last = text.slice(start).trim();
  if (last.length > 0) parts.push(last);
  return parts.filter((part) => part.length > 0);
}

function renderEntry(entry, page, linkIndex) {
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
      (candidate) => candidate.entry === entry.module_target,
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
  out.push(formatSignature(entry.signature));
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
    out.push(formatSignature(method.signature));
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
  const related = relatedLinks(entry, page, linkIndex);
  if (related.length > 0) {
    out.push(`Related: ${related.join(", ")}.`);
    out.push("");
  }
  return out;
}

function relatedLinks(entry, page, linkIndex) {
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
      targets.find((candidate) => candidate.moduleId === page.id) ?? targets[0];
    if (target.moduleId === page.id && target.name === entry.name) continue;
    links.push(
      `[\`${name}\`](${BASE}/reference/api/${target.moduleId}/#${target.anchor})`,
    );
    if (links.length >= 8) break;
  }
  return links;
}

// Map every exported name to the modules that export it.
export function buildLinkIndex(pages) {
  const index = new Map();
  for (const page of pages) {
    for (const entry of page.entries) {
      const list = index.get(entry.name) ?? [];
      list.push({
        moduleId: page.id,
        name: entry.name,
        anchor: entry.anchor,
      });
      index.set(entry.name, list);
    }
  }
  return index;
}
