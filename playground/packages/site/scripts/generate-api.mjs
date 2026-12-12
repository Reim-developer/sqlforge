import { mkdirSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import {
  buildLinkIndex,
  extractModules,
  renderModulePage,
} from "./api-reference.mjs";

// Generates the per-module API reference pages from
// the doc comments in the library source, extracted
// by tools/api-extract with the compiler's own
// parser. Generated files are build artifacts and
// are not committed; the Zig source is the single
// source of truth for every signature and
// description on these pages.

const here = dirname(fileURLToPath(import.meta.url));
const siteRoot = join(here, "..");
const repoRoot = join(siteRoot, "..", "..", "..");
const outDir = join(siteRoot, "src", "content", "docs", "reference", "api");

const extracted = extractModules(repoRoot);
const linkIndex = buildLinkIndex(extracted);
mkdirSync(outDir, { recursive: true });
let total = 0;
for (const page of extracted) {
  writeFileSync(
    join(outDir, `${page.id}.mdx`),
    renderModulePage(page, linkIndex),
  );
  total += page.entries.length;
  console.log(
    `generated reference/api/${page.id}.mdx (${page.entries.length} declarations)`,
  );
}
const missing = extracted.flatMap((page) => page.missing_docs);
if (missing.length > 0) {
  console.log(
    `warning: ${missing.length} exported declarations have no doc comment:`,
  );
  for (const name of missing) console.log(`  ${name}`);
}
console.log(
  `generated ${extracted.length} API module pages, ${total} declarations`,
);
