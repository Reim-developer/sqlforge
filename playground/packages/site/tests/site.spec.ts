import { readdirSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

import { expect, test } from "@playwright/test";

// The reference surfaces of the site, exercised in a real
// browser against the deployed subpath shape: generated
// API module pages with signatures and the filter island,
// examples presented by use case with playground deep
// links, the theme toggle, and site search finding an
// API entry.

test.use({ colorScheme: "dark" });

test("API module page renders signatures and filters declarations", async ({
  page,
}) => {
  await page.goto("reference/api/sqlforge/");
  await expect(
    page.getByRole("heading", { name: "sqlforge", level: 1 }),
  ).toBeVisible();
  await expect(page.locator("h3#parse")).toBeVisible();
  // Long signatures break one parameter per line.
  await expect(page.locator(".sl-markdown-content")).toContainText(
    "pub fn parse( allocator: std.mem.Allocator,",
  );
  await expect(page.locator(".sl-markdown-content")).toContainText(
    "Parse all statements in",
  );

  const filter = page.getByTestId("api-filter");
  await expect(filter).toBeVisible();
  await expect(page.getByTestId("api-count")).toHaveText(/^\d+ of \d+$/);
  await filter.fill("parseWithDiagnostic");
  await expect(page.getByTestId("api-count")).toContainText("1 of");
  await expect(page.locator("h3#parsewithdiagnostic")).toBeVisible();
  await expect(page.locator("h3#parsed")).toBeHidden();

  // Headings are the declaration name alone: no repeated
  // kind word, no redundant declaration label, and module
  // entries carry no copy button.
  const errorsHeading = page.locator("h3#errors-module");
  await expect(errorsHeading).toHaveText("errors");
  await expect(errorsHeading.locator(".api-copy")).toHaveCount(0);
  await expect(page.locator(".sl-markdown-content")).not.toContainText(
    "Declarations:",
  );

  // Each entry heading carries a copy button.
  await expect(
    page.locator("h3", { hasText: "parseWithDiagnostic" }).locator(".api-copy"),
  ).toBeVisible();
  await page.screenshot({ path: "test-results/site-api-dark.png" });
  await filter.fill("");
  await page.locator("h3#parse").scrollIntoViewIfNeeded();
  await page.screenshot({ path: "test-results/site-api-entry-dark.png" });
});

test("API module page shows fields, methods, and related links", async ({
  page,
}) => {
  await page.goto("reference/api/ast/");
  // Display names are the bare declaration name: the page
  // title, the sidebar, entry headings, and method
  // headings carry no qualified path prefix. Anchors keep
  // their established form.
  await expect(
    page.getByRole("heading", { name: "ast", level: 1 }),
  ).toBeVisible();
  await expect(page.locator("h3#expr")).toHaveText(/^Expr/);
  await expect(page.locator(".sl-markdown-content")).toContainText(
    "pub const Expr = struct",
  );
  await expect(page.locator("h4#spanslice")).toHaveText("slice");
  const qualifiedHeadings = await page.evaluate(() =>
    [
      ...document.querySelectorAll(
        ".sl-markdown-content h2, .sl-markdown-content h3, .sl-markdown-content h4",
      ),
    ]
      .map((heading) => heading.textContent.trim())
      .filter((text) => text.includes(".") || text.includes("/")),
  );
  expect(qualifiedHeadings).toEqual([]);
  const sidebar = page.locator(".sidebar-content");
  await expect(
    sidebar.getByRole("link", { name: "ast", exact: true }),
  ).toBeVisible();
  await expect(sidebar).not.toContainText("sqlforge.ast");
  const related = page.locator(
    'a[href="/sqlforge/reference/api/ast/#statement"]',
  );
  await expect(related.first()).toBeVisible();
});

test("examples are presented by use case with playground deep links", async ({
  page,
}) => {
  await page.goto("reference/examples/");
  await expect(
    page.getByRole("heading", {
      name: "Parse a query and inspect the typed AST",
      level: 2,
    }),
  ).toBeVisible();
  await expect(
    page.getByRole("heading", {
      name: "Check a query literal against a schema at compile time",
      level: 2,
    }),
  ).toBeVisible();
  // File names are source references, not headings.
  await expect(
    page.getByRole("heading", { name: "parse_inspect.zig", level: 2 }),
  ).toHaveCount(0);
  const links = page.getByRole("link", {
    name: "Open this SQL in the playground",
  });
  // One deep link per example program: the count is
  // derived from the examples directory, never hardcoded.
  const examplesDir = join(
    dirname(fileURLToPath(import.meta.url)),
    "..",
    "..",
    "..",
    "..",
    "examples",
  );
  const exampleCount = readdirSync(examplesDir).filter((name) =>
    name.endsWith(".zig"),
  ).length;
  await expect(links).toHaveCount(exampleCount);
  await page.screenshot({
    path: "test-results/site-examples-dark.png",
    fullPage: false,
  });

  // The deep link loads the example SQL and dialect.
  // Select the parse example by its SQL: example order
  // on the page is presentation, not contract.
  await page
    .locator('a[href*="next_age"]')
    .first()
    .click();
  await expect(page.getByTestId("sql-editor")).toContainText(
    "SELECT id, name, age + 1 AS next_age FROM people",
  );
  await expect(page.getByTestId("dialect-select")).toHaveValue("0");
  await page.getByTestId("run-button").click();
  await expect(page.getByTestId("ast-pane")).toBeVisible();
});

test("theme toggle switches the color scheme", async ({ page }) => {
  await page.goto("reference/api/schema/");
  const root = page.locator("html");
  await expect(root).toHaveAttribute("data-theme", "dark");
  await page
    .locator("starlight-theme-select select")
    .first()
    .selectOption("light");
  await expect(root).toHaveAttribute("data-theme", "light");
  const background = await page.evaluate(
    () => getComputedStyle(document.body).backgroundColor,
  );
  expect(background).toBe("rgb(251, 252, 254)");
  await page.screenshot({ path: "test-results/site-api-light.png" });
  await page.goto("reference/examples/");
  await page.screenshot({ path: "test-results/site-examples-light.png" });
});

test("site search finds an API entry", async ({ page }) => {
  await page.goto("");
  await page.locator("[data-open-modal]").first().click();
  const input = page.locator("#starlight__search input").first();
  await expect(input).toBeVisible();
  await input.fill("comptimeSchema");
  const result = page.locator(
    '#starlight__search a[href*="/reference/api/schema/"]',
  );
  await expect(result.first()).toBeVisible({ timeout: 15_000 });
});

test("API module pages have no horizontal scrollbar", async ({ page }) => {
  const paths = [
    "reference/api/sqlforge/",
    "reference/api/ast/",
    "reference/api/schema/",
    "reference/api/printer/",
    "reference/api/dialect/",
  ];
  for (const path of paths) {
    await page.goto(path);
    const offenders = await page.evaluate(() => {
      const bad: string[] = [];
      const root = document.documentElement;
      if (root.scrollWidth > root.clientWidth + 1) {
        bad.push(
          `document ${String(root.scrollWidth)}>${String(root.clientWidth)}`,
        );
      }
      for (const el of document.querySelectorAll(
        ".sl-markdown-content table, .sl-markdown-content pre",
      )) {
        if (el.clientWidth > 0 && el.scrollWidth > el.clientWidth + 1) {
          bad.push(
            `${el.tagName.toLowerCase()} ${String(el.scrollWidth)}>${String(el.clientWidth)}`,
          );
        }
      }
      return bad;
    });
    expect(offenders, path).toEqual([]);
  }

  // The same holds at a phone width, where long
  // signatures and index rows must wrap.
  await page.setViewportSize({ width: 390, height: 844 });
  for (const path of ["reference/api/sqlforge/", "reference/api/ast/"]) {
    await page.goto(path);
    const overflow = await page.evaluate(() => {
      const root = document.documentElement;
      return root.scrollWidth - root.clientWidth;
    });
    expect(overflow, path).toBeLessThanOrEqual(1);
  }

  await page.setViewportSize({ width: 1280, height: 900 });
  await page.goto("reference/api/sqlforge/");
  await page.locator("h3#errors-module").scrollIntoViewIfNeeded();
  await page.screenshot({ path: "test-results/site-api-module-polish.png" });
});

test("index kind badges never break mid-word", async ({ page }) => {
  await page.goto("reference/api/ast/");
  const badges = page.locator(".api-kind-badge");
  await expect(badges.first()).toBeVisible();
  // Full kind name is the accessible label and title;
  // the visible label is the compact badge text.
  const fn = page.locator('.api-kind-badge[data-kind="function"]').first();
  await expect(fn).toHaveText("fn");
  await expect(fn).toHaveAttribute("aria-label", "function");
  await expect(fn).toHaveAttribute("title", "function");
  const check = async () =>
    page.evaluate(() => {
      const bad: string[] = [];
      for (const el of document.querySelectorAll(".api-kind-badge")) {
        const style = getComputedStyle(el);
        if (style.whiteSpace !== "nowrap") bad.push("badge wraps");
        if (el.scrollWidth > el.clientWidth + 1) {
          bad.push(`badge ${String(el.scrollWidth)}>${String(el.clientWidth)}`);
        }
        // One line tall: a mid-word break would double it.
        const line = parseFloat(style.lineHeight);
        if (el.getBoundingClientRect().height > line * 1.6) {
          bad.push("badge two lines");
        }
      }
      const root = document.documentElement;
      if (root.scrollWidth > root.clientWidth + 1) bad.push("page scrolls");
      return bad;
    });
  expect(await check()).toEqual([]);
  await page.setViewportSize({ width: 390, height: 844 });
  await page.reload();
  expect(await check()).toEqual([]);
  await page.setViewportSize({ width: 1280, height: 900 });
  await page.reload();
  await page.locator("h2#index").scrollIntoViewIfNeeded();
  await page.screenshot({ path: "test-results/site-api-index-badges.png" });
});

test("index rows stack on narrow viewports without breaking names", async ({
  page,
}) => {
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto("reference/api/utils/");
  await page.locator("h2#index").scrollIntoViewIfNeeded();

  const check = () =>
    page.evaluate(() => {
      const bad: string[] = [];
      const table = document.querySelector("table:has(.api-kind-badge)");
      if (table === null) return ["index table missing"];
      // A name or header label on one line produces one
      // text rect; a mid-word break produces several.
      const lineCount = (el: Element) => {
        const walker = document.createTreeWalker(el, NodeFilter.SHOW_TEXT);
        const text = walker.nextNode();
        if (text === null) return 0;
        const range = document.createRange();
        range.selectNodeContents(text);
        return range.getClientRects().length;
      };
      for (const th of table.querySelectorAll("th")) {
        const rect = th.getBoundingClientRect();
        if (rect.width === 0) continue;
        if (lineCount(th) !== 1) {
          bad.push(`header ${th.textContent.trim()} wraps`);
        }
      }
      for (const link of table.querySelectorAll("td:first-child a")) {
        if (lineCount(link) !== 1) {
          bad.push(`declaration ${link.textContent.trim()} breaks`);
        }
      }
      const root = document.documentElement;
      if (root.scrollWidth > root.clientWidth + 1) bad.push("page scrolls");
      if (table.scrollWidth > table.clientWidth + 1) {
        bad.push("table scrolls");
      }
      return bad;
    });
  expect(await check()).toEqual([]);
  // Declaration and kind share the first line; the
  // summary spans the row below them.
  const stacked = await page.evaluate(() => {
    const row = document.querySelector("table:has(.api-kind-badge) tbody tr");
    if (row === null) return false;
    const cells = [...row.querySelectorAll("td")].map((td) =>
      td.getBoundingClientRect(),
    );
    const [declaration, kind, summary] = cells;
    if (
      declaration === undefined ||
      kind === undefined ||
      summary === undefined
    ) {
      return false;
    }
    const overlap =
      Math.min(declaration.bottom, kind.bottom) -
      Math.max(declaration.top, kind.top);
    return (
      overlap > 0 &&
      summary.top >= Math.min(declaration.bottom, kind.bottom) - 1 &&
      summary.width > declaration.width
    );
  });
  expect(stacked).toBe(true);
  await page.screenshot({
    path: "test-results/site-api-index-narrow-390.png",
  });

  // The wide layout keeps its three columns on one row.
  await page.setViewportSize({ width: 1280, height: 900 });
  await page.reload();
  const wide = await page.evaluate(() => {
    const headers = [
      ...document.querySelectorAll("table:has(.api-kind-badge) th"),
    ].map((th) => th.getBoundingClientRect());
    return (
      headers.length === 3 &&
      headers.every((rect) => rect.width > 0) &&
      Math.max(...headers.map((rect) => rect.top)) -
        Math.min(...headers.map((rect) => rect.top)) <=
        1
    );
  });
  expect(wide).toBe(true);
  expect(await check()).toEqual([]);
});

test("code surfaces use JetBrains Mono, preloaded and self-hosted", async ({
  page,
}) => {
  await page.goto("reference/api/sqlforge/");

  // The latin subset is preloaded from the deployed
  // subpath; no font is fetched from a CDN.
  const preload = page.locator('link[rel="preload"][as="font"]');
  await expect(preload).toHaveCount(1);
  const href = await preload.getAttribute("href");
  expect(href).toMatch(/^\/sqlforge\/_astro\/jetbrains-mono-latin-.*\.woff2$/);

  // The font actually loads and is the computed family
  // for code blocks, inline code, and API headings.
  const loaded = await page.evaluate(async () => {
    await document.fonts.load('400 16px "JetBrains Mono Variable"');
    await document.fonts.load('700 16px "JetBrains Mono Variable"');
    return document.fonts.check('16px "JetBrains Mono Variable"');
  });
  expect(loaded).toBe(true);

  for (const selector of [
    ".expressive-code pre code",
    ".sl-markdown-content p code",
    ".sl-markdown-content h3",
  ]) {
    const family = await page
      .locator(selector)
      .first()
      .evaluate((el) => getComputedStyle(el).fontFamily);
    expect(family, selector).toContain("JetBrains Mono Variable");
  }
  await page.screenshot({ path: "test-results/site-api-jetbrains.png" });
});

test("long signatures break at parameter boundaries, aligned", async ({
  page,
}) => {
  const check = async () => {
    await page.goto("reference/api/printer/");
    const heading = page.locator("h3#printdelimitedlist");
    await heading.scrollIntoViewIfNeeded();
    return page.evaluate(() => {
      const heading = document.querySelector("h3#printdelimitedlist");
      let node = heading?.closest(".sl-heading-wrapper")?.nextElementSibling;
      let code: Element | null = null;
      while (node !== null && node !== undefined && code === null) {
        code = node.querySelector("pre code");
        node = node.nextElementSibling;
      }
      if (code === null) return ["signature block missing"];
      const bad: string[] = [];
      const lines = [...code.querySelectorAll(".ec-line")];
      const texts = lines.map((line) => line.textContent);
      // Head, one line per parameter, closing line.
      if (texts[0] !== "pub fn printDelimitedList(") {
        bad.push(`head: ${String(texts[0])}`);
      }
      const params = texts.slice(1, -1);
      if (params.length !== 6) bad.push(`params: ${String(params.length)}`);
      for (const param of params) {
        if (!param.startsWith("    ") || !param.endsWith(",")) {
          bad.push(`param line: ${param}`);
        }
      }
      if (texts[texts.length - 1] !== ") Writer.Error!void") {
        bad.push(`tail: ${texts[texts.length - 1] ?? ""}`);
      }
      // Parameter lines share one left edge, indented
      // from the head line.
      const lefts = lines.map((line) => {
        // Left edge of the first non-space character.
        const walker = document.createTreeWalker(line, NodeFilter.SHOW_TEXT);
        let textNode = walker.nextNode();
        while (textNode !== null) {
          const text = textNode.textContent ?? "";
          const index = text.search(/\S/);
          if (index !== -1) {
            const range = document.createRange();
            range.setStart(textNode, index);
            range.setEnd(textNode, index + 1);
            return range.getBoundingClientRect().left;
          }
          textNode = walker.nextNode();
        }
        return line.getBoundingClientRect().left;
      });
      const paramLefts = lefts.slice(1, -1);
      const spread = Math.max(...paramLefts) - Math.min(...paramLefts);
      if (spread > 1) bad.push(`param indent spread ${String(spread)}`);
      if ((paramLefts[0] ?? 0) <= (lefts[0] ?? 0)) {
        bad.push("params not indented from head");
      }
      const root = document.documentElement;
      if (root.scrollWidth > root.clientWidth + 1) bad.push("page scrolls");
      return bad;
    });
  };
  expect(await check()).toEqual([]);
  await page.setViewportSize({ width: 390, height: 844 });
  expect(await check()).toEqual([]);
});

test("copy button copies the one-line signature", async ({ page, context }) => {
  await context.grantPermissions(["clipboard-read", "clipboard-write"]);
  await page.goto("reference/api/printer/");
  const heading = page.locator("h3#printdelimitedlist");
  await heading.scrollIntoViewIfNeeded();
  await heading.locator(".api-copy").click();
  await expect(heading.locator(".api-copy")).toHaveText("Copied");
  const copied = await page.evaluate(() =>
    globalThis.navigator.clipboard.readText(),
  );
  expect(copied).toBe(
    "pub fn printDelimitedList(w: *Writer, ctx: Ctx, open: []const u8, " +
      "close: u8, items: anytype, comptime printFn: anytype) " +
      "Writer.Error!void",
  );
});
