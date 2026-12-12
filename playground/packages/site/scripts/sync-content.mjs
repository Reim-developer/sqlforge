import { mkdirSync, readdirSync, readFileSync, writeFileSync } from "node:fs";
import { MODULES } from "./api-reference.mjs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

// Generates the Starlight guide and examples pages from
// the repository documentation. docs/*.md and examples/
// are the single sources; this script adds frontmatter,
// removes the document title heading (Starlight renders
// the frontmatter title), and rewrites repository links
// to site routes. Generated files are build artifacts
// and are not committed.

const here = dirname(fileURLToPath(import.meta.url));
const siteRoot = join(here, "..");
const repoRoot = join(siteRoot, "..", "..", "..");
const docsDir = join(repoRoot, "docs");
const examplesDir = join(repoRoot, "examples");
const outDir = join(siteRoot, "src", "content", "docs");

const BASE = "/sqlforge";
const REPO = "https://github.com/Reim-developer/sqlforge";

const ROUTES = new Map([
  ["grammar.md", `${BASE}/guide/grammar/`],
  ["schema.md", `${BASE}/guide/schema/`],
  ["performance.md", `${BASE}/guide/performance/`],
  ["testing.md", `${BASE}/guide/testing/`],
  ["stability.md", `${BASE}/guide/stability/`],
  ["cli.md", `${BASE}/guide/cli/`],
  ["api.md", `${BASE}/reference/api/`],
]);

const GUIDES = [
  {
    file: "grammar.md",
    out: "guide/grammar.md",
    title: "Supported grammar",
    description:
      "The SQLite grammar sqlforge parses: dialect selection, statements, expressions, dialect differences, and the documented limitations.",
  },
  {
    file: "schema.md",
    out: "guide/schema.md",
    title: "Schema checking",
    description:
      "Compile-time and runtime schema checking in sqlforge: schema derivation from DDL, checked queries, diagnostics, and unchecked constructs.",
  },
  {
    file: "performance.md",
    out: "guide/performance.md",
    title: "Benchmarking guide",
    description:
      "How to benchmark sqlforge: workloads, commands, environment recording, comparison methodology, and design guarantees.",
  },
  {
    file: "testing.md",
    out: "guide/testing.md",
    title: "Testing",
    description:
      "The verification surfaces of sqlforge: test suites, differential corpora, mutation fuzzing, attack surfaces, and the regression rule.",
  },
  {
    file: "stability.md",
    out: "guide/stability.md",
    title: "Stability policy",
    description:
      "sqlforge versioning and stability: 0.x semantics, the API surface under stability, and the 1.0 criterion.",
  },
  {
    file: "cli.md",
    out: "guide/cli.md",
    title: "Command-line interface",
    description:
      "The sqlforge command-line interface: subcommands, flags, exit codes, JSON output documents, and supported platforms.",
  },
  {
    file: "api.md",
    out: "reference/api.md",
    title: "API reference",
    description:
      "The sqlforge API: entry points, dialect selection, ownership, the error model, AST structure, printing, traversal, comment trivia, and identifier extraction.",
  },
];

function rewriteLinks(markdown) {
  return markdown.replace(/\]\(([^)\s]+)\)/g, (match, target) => {
    if (target.startsWith("#") || /^[a-z]+:/.test(target)) return match;
    const [path, anchor] = target.split("#");
    const suffix = anchor === undefined ? "" : `#${anchor}`;
    const base = path.split("/").pop() ?? path;
    const route = ROUTES.get(base);
    if (route !== undefined && !path.includes("examples/")) {
      return `](${route}${suffix})`;
    }
    if (path.includes("examples/")) {
      return `](${REPO}/blob/master/examples/${base}${suffix})`;
    }
    if (base === "CHANGELOG.md") {
      return `](${REPO}/blob/master/CHANGELOG.md${suffix})`;
    }
    return match;
  });
}

function stripTitle(markdown) {
  return markdown.replace(/^# .*\n+/, "");
}

function frontmatter(title, description) {
  return `---\ntitle: ${JSON.stringify(title)}\ndescription: ${JSON.stringify(description)}\n---\n\n`;
}

// The API overview page (docs/api.md) specifies the
// contracts that span declarations; the per-declaration
// reference lives on the generated module pages. This
// section is the index into those pages, replacing the
// former separate autodoc output: one reference, inside
// the site, searchable with the rest of the docs.
const API_MODULE_INDEX = [
  "",
  "## Declaration reference by module",
  "",
  "Every public declaration is specified on its module page, generated from the doc comments in the library source at build time: signature, description, fields, methods, and links to related types.",
  "",
  "| Module | Declarations |",
  "| --- | --- |",
  ...MODULES.map(
    (module) =>
      `| [\`${module.title}\`](${BASE}/reference/api/${module.id}/) | \`${module.entry}\` |`,
  ),
  "",
].join("\n");

for (const guide of GUIDES) {
  const source = readFileSync(join(docsDir, guide.file), "utf8");
  let body = rewriteLinks(stripTitle(source));
  if (guide.file === "api.md") body += API_MODULE_INDEX;
  const outPath = join(outDir, guide.out);
  mkdirSync(dirname(outPath), { recursive: true });
  writeFileSync(outPath, frontmatter(guide.title, guide.description) + body);
  console.log(`synced docs/${guide.file} -> ${guide.out}`);
}

// The examples page is generated from the examples
// directory. Each example is presented by the problem it
// solves: a descriptive title and a when-to-use
// introduction, then the program itself, embedded from
// the example file at build time and never copied by
// hand. The file name appears only as a source
// reference. Where an example runs SQL, a deep link
// opens that SQL in the playground.
const EXAMPLE_PRESENTATION = new Map([
  [
    "parse_inspect.zig",
    {
      title: "Parse a query and inspect the typed AST",
      when: "Use this shape when a tool needs the structure of a query - statement kind, select items, tables, expression shape - rather than its text.",
    },
  ],
  [
    "round_trip.zig",
    {
      title: "Print canonical SQL and verify the round-trip",
      when: "Use canonical printing when SQL must be normalized for comparison, storage, or display, with a guarantee that the printed form parses back to an equal AST.",
    },
  ],
  [
    "error_report.zig",
    {
      title: "Report a syntax error at its exact position",
      when: "Use the diagnostic entry points when a parse failure must be shown to a user with the failing span rendered against the source text.",
    },
  ],
  [
    "comment_trivia.zig",
    {
      title: "Preserve comments through parsing and printing",
      when: "Use comment trivia when comments carry meaning for a formatter or a documentation tool and must survive a parse/print cycle.",
    },
  ],
  [
    "schema_check.zig",
    {
      title: "Check a query literal against a schema at compile time",
      when: "Use compile-time checking when the schema DDL and the query are both known in source: unknown tables and columns become compile errors, and result-column metadata is known at comptime.",
    },
  ],
  [
    "schema_runtime.zig",
    {
      title: "Check queries against a schema at runtime",
      when: "Use runtime checking when queries or DDL arrive as data: the same verdicts, with structured diagnostics, and unchecked constructs reported instead of silently passed.",
    },
  ],
  [
    "walk_ast.zig",
    {
      title: "Collect nodes by walking the AST",
      when: "Use the traversal helpers to gather every node of a type - column references, function calls - without writing a recursive visitor per node kind.",
    },
  ],
  [
    "utils_names.zig",
    {
      title: "List every identifier with its syntactic role",
      when: "Use identifier extraction for linters, highlighters, and rename tools that need name occurrences and spans without a schema.",
    },
  ],
  [
    "utils_unresolved.zig",
    {
      title: "Report the names a schema could not resolve",
      when: "Use the unresolved-name report to explain a checker verdict: which names bound to which identity, and which did not resolve.",
    },
  ],
  [
    "postgres_partitioning.zig",
    {
      title: "Parse PostgreSQL partitioning and IDENTITY DDL",
      when: "Use PostgreSQL mode for declarative partitioning and structured sequence options, with the same AST inspection and canonical printing as SQLite mode.",
    },
  ],
  [
    "postgres_ddl_objects.zig",
    {
      title: "Parse PostgreSQL functions, types, and extensions",
      when: "Use PostgreSQL mode for CREATE FUNCTION with opaque dollar-quoted bodies, CREATE TYPE, CREATE EXTENSION, and DROP forms, with canonical printing of each object definition.",
    },
  ],
  [
    "postgres_alter_index.zig",
    {
      title: "Parse PostgreSQL index and ALTER forms",
      when: "Use PostgreSQL mode for CREATE INDEX CONCURRENTLY, ALTER TABLE VALIDATE CONSTRAINT, ALTER SEQUENCE, and ALTER TYPE, with the same AST inspection as query statements.",
    },
  ],
  [
    "postgres_objects_schema.zig",
    {
      title: "Check PostgreSQL functions, types, and sequences against a schema",
      when: "Use the PostgreSQL schema layer when DDL defines functions, enum types, sequences, and user schemas and statements must be checked against those objects.",
    },
  ],
  [
    "postgres_schema.zig",
    {
      title: "Check PostgreSQL queries against a derived schema",
      when: "Use the PostgreSQL schema layer when DDL uses identity columns, jsonb, arrays, or partitioning and queries must be checked under PostgreSQL prepare-stage typing.",
    },
  ],
]);

// The summary paragraph of an example is its leading
// `//!` block up to the expected-output section.
function exampleSummary(text) {
  const lines = [];
  for (const line of text.split("\n")) {
    const trimmed = line.trim();
    if (trimmed.startsWith("//!")) {
      const body = trimmed.slice(3).trim();
      if (body.startsWith("Expected output")) break;
      lines.push(body);
    } else if (trimmed.length > 0) {
      break;
    }
  }
  return lines.join(" ").replace(/\s+/g, " ").trim();
}

// SQL literals in an example, in source order, for the
// playground deep link. Handles plain string literals,
// Zig multiline strings, and `++` concatenation of
// adjacent literals.
function exampleSql(text) {
  const withoutDocs = text
    .split("\n")
    .filter((line) => !line.trim().startsWith("//!"))
    .join("\n");
  const tokens = [];
  const literal = /"((?:[^"\\]|\\.)*)"/g;
  let match;
  while ((match = literal.exec(withoutDocs)) !== null) {
    tokens.push({
      start: match.index,
      end: match.index + match[0].length,
      value: match[1].replace(/\\n/g, "\n").replace(/\\"/g, '"'),
    });
  }
  let offset = 0;
  let block = null;
  for (const line of withoutDocs.split("\n")) {
    const trimmed = line.trim();
    if (trimmed.startsWith("\\\\")) {
      if (block === null) block = { start: offset, end: offset, lines: [] };
      block.lines.push(trimmed.slice(2));
      block.end = offset + line.length;
    } else if (block !== null) {
      tokens.push({
        start: block.start,
        end: block.end,
        value: block.lines.join("\n"),
      });
      block = null;
    }
    offset += line.length + 1;
  }
  if (block !== null) {
    tokens.push({
      start: block.start,
      end: block.end,
      value: block.lines.join("\n"),
    });
  }
  tokens.sort((a, b) => a.start - b.start);
  const merged = [];
  for (const token of tokens) {
    const previous = merged[merged.length - 1];
    if (
      previous !== undefined &&
      /^\s*\+\+\s*$/.test(withoutDocs.slice(previous.end, token.start))
    ) {
      previous.value += token.value;
      previous.end = token.end;
    } else {
      merged.push({ ...token });
    }
  }
  return merged
    .map((token) => token.value.trim())
    .filter(
      (value) =>
        /^(?:--.*\n|\/\*[\s\S]*?\*\/\s*)?\s*(SELECT|CREATE|WITH|INSERT|UPDATE|DELETE|PRAGMA|ALTER|DROP|EXPLAIN)\b/.test(
          value,
        ) || /^select\b[^;]*\bfrom\b/.test(value),
    )
    .map((statement) => (statement.endsWith(";") ? statement : `${statement};`))
    .join("\n");
}

const exampleFiles = readdirSync(examplesDir)
  .filter((name) => name.endsWith(".zig"))
  .sort((a, b) => {
    const order = [...EXAMPLE_PRESENTATION.keys()];
    return order.indexOf(a) - order.indexOf(b);
  });

let examplesPage =
  frontmatter(
    "Examples",
    "Runnable sqlforge examples by use case: parsing, printing, schema checking, traversal, and identifier extraction programs, each built and run by the test suite.",
  ) +
  "Each example is a small self-contained program in the repository's `examples/` directory, presented by the problem it solves. The build step `zig build examples` compiles and runs every example; the code below is embedded from the example files at build time.\n\n";

for (const file of exampleFiles) {
  const source = readFileSync(join(examplesDir, file), "utf8");
  const presentation = EXAMPLE_PRESENTATION.get(file);
  const summary = exampleSummary(source);
  const title = presentation?.title ?? file;
  examplesPage += `## ${title}\n\n`;
  if (presentation !== undefined) examplesPage += `${presentation.when}\n\n`;
  if (summary.length > 0) examplesPage += `${summary}\n\n`;
  const sql = exampleSql(source);
  if (sql.length > 0) {
    const dialect = file.startsWith("postgres_") ? "postgres" : "sqlite";
    const href = `${BASE}/playground/?sql=${encodeURIComponent(sql).replace(/\(/g, "%28").replace(/\)/g, "%29")}&dialect=${dialect}`;
    examplesPage += `[Open this SQL in the playground](${href})\n\n`;
  }
  examplesPage +=
    '```zig title="' + file + '"\n' + source.trimEnd() + "\n```\n\n";
  examplesPage += `<p class="example-source">Source: <a href="${REPO}/blob/master/examples/${file}"><code>examples/${file}</code></a></p>\n\n`;
}

const examplesOut = join(outDir, "reference", "examples.md");
mkdirSync(dirname(examplesOut), { recursive: true });
writeFileSync(examplesOut, examplesPage);
console.log(
  `generated reference/examples.md (${exampleFiles.length} examples)`,
);
