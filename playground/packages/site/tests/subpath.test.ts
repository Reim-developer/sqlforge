import { spawn, type ChildProcess } from "node:child_process";
import { execSync } from "node:child_process";
import {
  existsSync,
  mkdtempSync,
  readdirSync,
  readFileSync,
  symlinkSync,
} from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import { gunzipSync } from "node:zlib";
import { check, LinkState } from "linkinator";
import { SqlforgeWasm } from "@sqlforge/wasm-bridge";
import { afterAll, beforeAll, describe, expect, it } from "vitest";

// The site deploys to GitHub Pages under /sqlforge/. A
// hand-joined BASE_URL once produced /sqlforgeplayground/
// links and a sqlforgesqlforge.wasm fetch, both 404. This
// suite serves the built site under the subpath and
// asserts that navigation and the wasm asset resolve
// there, including a real parse through the deployed
// asset URL.

const here = dirname(fileURLToPath(import.meta.url));
const siteRoot = join(here, "..");
const dist = join(siteRoot, "dist");
const PORT = 4319;
const ORIGIN = `http://127.0.0.1:${String(PORT)}`;
const BASE = "/sqlforge";

let server: ChildProcess | null = null;

async function waitForServer(): Promise<void> {
  for (let attempt = 0; attempt < 60; attempt += 1) {
    try {
      const response = await fetch(`${ORIGIN}${BASE}/`);
      if (response.ok) return;
    } catch {
      // Server not up yet.
    }
    await new Promise((resolve) => setTimeout(resolve, 500));
  }
  throw new Error("static server did not start");
}

beforeAll(async () => {
  if (!existsSync(join(dist, "index.html"))) {
    execSync("npm run build", { cwd: siteRoot, stdio: "inherit" });
  }
  const staging = mkdtempSync(join(tmpdir(), "sqlforge-pages-"));
  symlinkSync(dist, join(staging, "sqlforge"), "dir");
  const serveBin = join(siteRoot, "node_modules", ".bin", "serve");
  server = spawn(serveBin, [staging, "-l", String(PORT), "--no-clipboard"], {
    stdio: "ignore",
  });
  await waitForServer();
});

afterAll(() => {
  server?.kill();
  server = null;
});

describe("deployed subpath", () => {
  it("contains no malformed base joins in built output", () => {
    const offenders: string[] = [];
    const walk = (dir: string): void => {
      for (const entry of readdirSync(dir, { withFileTypes: true })) {
        const path = join(dir, entry.name);
        if (entry.isDirectory()) walk(path);
        else if (/\.(html|js|css)$/.test(entry.name)) {
          const text = readFileSync(path, "utf8");
          if (
            /sqlforge(playground|guide|api|diagnostics|examples|stability|sqlforge\.wasm)/.test(
              text,
            )
          ) {
            offenders.push(path);
          }
        }
      }
    };
    walk(dist);
    expect(offenders).toEqual([]);
  });

  it("resolves every internal link under /sqlforge/", async () => {
    const result = await check({
      path: `${ORIGIN}${BASE}/`,
      recurse: true,
      linksToSkip: ["^https?://(?!127\\.0\\.0\\.1)", "^mailto:"],
    });
    const broken = result.links.filter(
      (link) => link.state === LinkState.BROKEN,
    );
    expect(
      broken.map((link) => `${link.url} (from ${link.parent ?? "?"})`),
    ).toEqual([]);
    expect(result.passed).toBe(true);
  });

  it("loads the wasm module through the deployed asset path and parses", async () => {
    const page = await fetch(`${ORIGIN}${BASE}/playground/`);
    expect(page.ok).toBe(true);
    const html = await page.text();
    expect(html).toContain("Playground");

    const assets = readdirSync(join(dist, "_astro")).filter((name) =>
      name.endsWith(".wasm"),
    );
    expect(assets.length).toBeGreaterThan(0);
    const [wasmName] = assets;
    if (wasmName === undefined) throw new Error("no wasm asset in dist");
    const wasmUrl = `${ORIGIN}${BASE}/_astro/${wasmName}`;

    const client = await SqlforgeWasm.load(wasmUrl);
    const result = client.run(
      "SELECT id, name FROM people WHERE age > 18 ORDER BY name;",
      0,
    );
    expect(result.ok).toBe(true);
    if (result.ok) {
      expect(result.statements.length).toBe(1);
      expect(result.roundTrip).toBe(true);
      expect(result.printed).toContain("SELECT");
    }

    const invalid = client.run("SELECT * FORM t", 0);
    expect(invalid.ok).toBe(false);
  });

  it("renders the playground result area with an empty state", async () => {
    const page = await fetch(`${ORIGIN}${BASE}/playground/`);
    expect(page.ok).toBe(true);
    const html = await page.text();
    // The AST is the primary result: before any run the
    // result area shows its empty state, and the canonical
    // print pane does not render as a blank box.
    expect(html).toContain('data-testid="result-empty"');
    expect(html).toContain("No result yet");
    expect(html).toContain('data-testid="run-button"');
    expect(html).toContain('data-testid="preset-select"');
    expect(html).not.toContain('data-testid="ast-pane"');
    expect(html).not.toContain('data-testid="print-pane"');
    expect(html).not.toContain("Canonical print");
  });

  it("serves SEO artifacts under the subpath", async () => {
    const home = await (await fetch(`${ORIGIN}${BASE}/`)).text();
    expect(home).toContain('name="description"');
    expect(home).toContain('property="og:title"');
    expect(home).toContain('rel="canonical"');

    const sitemap = await fetch(`${ORIGIN}${BASE}/sitemap-index.xml`);
    expect(sitemap.ok).toBe(true);

    const robots = await fetch(`${ORIGIN}${BASE}/robots.txt`);
    expect(robots.ok).toBe(true);

    const og = await fetch(`${ORIGIN}${BASE}/og.png`);
    expect(og.ok).toBe(true);
    expect(og.headers.get("content-type")).toContain("image/png");
  });

  it("versions every icon URL by content", async () => {
    // Browsers cache favicons by URL far beyond the HTTP
    // cache lifetime: an icon replaced at an unchanged
    // public path kept rendering the previous artwork
    // (white corners) in the tab title after the asset
    // itself was fixed. Every icon link must therefore
    // carry a content version, hashed file name or hash
    // query, so an artwork change is a new URL.
    const home = await (await fetch(`${ORIGIN}${BASE}/`)).text();
    const iconLinks = [...home.matchAll(/<link[^>]*rel="[^"]*icon"[^>]*>/g)]
      .map((match) => match[0])
      .filter((tag) => tag.includes(".png"));
    expect(iconLinks.length).toBeGreaterThanOrEqual(4);
    for (const tag of iconLinks) {
      expect(tag).toMatch(
        /href="\/sqlforge\/(?:_astro\/[^"]+\.[A-Za-z0-9_-]{8}\.png|favicon-32x32\.png\?v=[0-9a-f]{8})"/,
      );
    }
    const shortcut = iconLinks.find((tag) =>
      tag.includes('rel="shortcut icon"'),
    );
    expect(shortcut).toContain("favicon-32x32.png?v=");
  });

  it("renders highlighted code in guide pages", async () => {
    const api = await (await fetch(`${ORIGIN}${BASE}/reference/api/`)).text();
    expect(api).toContain("expressive-code");
    expect(api).toContain("/sqlforge/reference/api/ast/");
    expect(api).not.toContain("/sqlforge/api/generated/");
    const examples = await (
      await fetch(`${ORIGIN}${BASE}/reference/examples/`)
    ).text();
    expect(examples).toContain("expressive-code");
    const home = await (await fetch(`${ORIGIN}${BASE}/`)).text();
    expect(home).toContain("expressive-code");
  });

  it("renders generated API module pages with signatures", async () => {
    const root = await (
      await fetch(`${ORIGIN}${BASE}/reference/api/sqlforge/`)
    ).text();
    expect(root).toContain("pub fn parse(");
    expect(root).toContain("allocator: std.mem.Allocator,");
    expect(root).toContain("Parse all statements in");
    expect(root).toContain('data-testid="api-tools"');
    const schema = await (
      await fetch(`${ORIGIN}${BASE}/reference/api/schema/`)
    ).text();
    expect(schema).toContain("comptimeSchema");
    expect(schema).toContain("pub fn check(");
    const ast = await (
      await fetch(`${ORIGIN}${BASE}/reference/api/ast/`)
    ).text();
    expect(ast).toContain("pub const Expr = struct");
    // The former separate autodoc is gone: one reference.
    expect(root).not.toContain("/api/generated/");
    const generated = await fetch(`${ORIGIN}${BASE}/api/generated/`);
    expect(generated.ok).toBe(false);
  });

  it("indexes API entries in the search index", () => {
    const fragments = readdirSync(join(dist, "pagefind", "fragment"));
    const corpus = fragments
      .map((name) =>
        gunzipSync(
          readFileSync(join(dist, "pagefind", "fragment", name)),
        ).toString("utf8"),
      )
      .join("\n");
    expect(corpus).toContain("parseWithDiagnostic");
    expect(corpus).toContain("comptimeSchema");
    expect(corpus).toContain("walkNodes");
  });

  it("presents examples by use case with playground deep links", async () => {
    const examples = await (
      await fetch(`${ORIGIN}${BASE}/reference/examples/`)
    ).text();
    expect(examples).toContain("Parse a query and inspect the typed AST");
    expect(examples).toContain(
      "Check a query literal against a schema at compile time",
    );
    expect(examples).toContain("examples/parse_inspect.zig");
    const deepLinks = examples.match(/playground\/\?sql=/g) ?? [];
    const exampleCount = readdirSync(
      join(siteRoot, "..", "..", "..", "examples"),
    ).filter((name) => name.endsWith(".zig")).length;
    expect(deepLinks.length).toBe(exampleCount);
    expect(examples).toContain("dialect=postgres");
  });
});
