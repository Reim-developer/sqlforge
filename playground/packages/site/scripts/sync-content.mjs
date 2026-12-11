import { mkdirSync, readdirSync, readFileSync, writeFileSync } from "node:fs";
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

const API_GENERATED_SECTION = `
## Generated declaration reference

The per-declaration reference is generated from the doc comments in the library source with Zig autodoc (\`zig build docs\`) and published with this site: [generated declaration reference](${BASE}/api/generated/). The generated reference specifies every public declaration, AST node field, and diagnostic kind; this page specifies the contracts that span declarations.
`;

for (const guide of GUIDES) {
  const source = readFileSync(join(docsDir, guide.file), "utf8");
  let body = rewriteLinks(stripTitle(source));
  if (guide.file === "api.md") body += API_GENERATED_SECTION;
  const outPath = join(outDir, guide.out);
  mkdirSync(dirname(outPath), { recursive: true });
  writeFileSync(outPath, frontmatter(guide.title, guide.description) + body);
  console.log(`synced docs/${guide.file} -> ${guide.out}`);
}

// The examples page is generated from the examples
// directory: each example is a program, shown with its
// subject line and full source.
function exampleSummary(text) {
  for (const line of text.split("\n")) {
    const trimmed = line.trim();
    if (trimmed.startsWith("//!")) return trimmed.slice(3).trim();
    if (trimmed.length > 0 && !trimmed.startsWith("//")) break;
  }
  return "";
}

const exampleFiles = readdirSync(examplesDir)
  .filter((name) => name.endsWith(".zig"))
  .sort();

let examplesPage =
  frontmatter(
    "Examples",
    "Runnable sqlforge examples: parsing, printing, schema checking, traversal, and identifier extraction programs, each built and run by the test suite.",
  ) +
  "Each example is a small self-contained program in the repository's `examples/` directory. The build step `zig build examples` compiles and runs every example.\n\n";

for (const file of exampleFiles) {
  const source = readFileSync(join(examplesDir, file), "utf8");
  const summary = exampleSummary(source);
  examplesPage += `## ${file}\n\n`;
  if (summary.length > 0) examplesPage += `${summary}\n\n`;
  examplesPage +=
    '```zig title="' + file + '"\n' + source.trimEnd() + "\n```\n\n";
}

const examplesOut = join(outDir, "reference", "examples.md");
mkdirSync(dirname(examplesOut), { recursive: true });
writeFileSync(examplesOut, examplesPage);
console.log(
  `generated reference/examples.md (${exampleFiles.length} examples)`,
);
