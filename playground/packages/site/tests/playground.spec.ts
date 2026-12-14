import { expect, test } from "@playwright/test";

// The playground's three states, exercised in a real
// browser against the deployed subpath shape: initial
// (preset loaded, empty-state result), a successful run
// (AST tree primary, canonical print secondary,
// round-trip verdict), and a syntax error (positioned
// diagnostic with the span highlighted in the editor).

test.beforeEach(async ({ page }) => {
  await page.goto("playground/");
  await expect(page.getByTestId("sql-editor")).toBeVisible();
  // Monaco loads lazily; wait for the editor itself.
  await expect(
    page.getByTestId("sql-editor").locator(".monaco-editor"),
  ).toBeVisible();
  await expect(page.getByTestId("run-button")).toBeVisible();
});

test("initial state loads the valid preset and shows the empty result", async ({
  page,
}) => {
  const editor = page.getByTestId("sql-editor");
  await expect(editor).toContainText(
    "SELECT id, name FROM people WHERE age > 18 ORDER BY name;",
  );
  await expect(page.getByTestId("result-empty")).toBeVisible();
  await expect(page.getByTestId("result-empty")).toContainText("No result yet");
  await expect(page.getByTestId("ast-pane")).toHaveCount(0);
  await expect(page.getByTestId("print-pane")).toHaveCount(0);
  await page.screenshot({ path: "test-results/playground-initial.png" });
});

test("running the valid preset shows the AST first, then the canonical print", async ({
  page,
}) => {
  await page.getByTestId("run-button").click();

  const ast = page.getByTestId("ast-pane");
  await expect(ast).toBeVisible();
  await expect(ast).toContainText("statement 0");
  await expect(ast).toContainText("Statement");
  await expect(ast).toContainText("[0,");
  await expect(page.getByTestId("result-empty")).toHaveCount(0);

  const print = page.getByTestId("print-pane");
  await expect(print).toBeVisible();
  await expect(print).toContainText("SELECT");
  await expect(page.getByTestId("roundtrip-badge")).toContainText(
    "round-trip: ok",
  );

  // The result pane has no visible head row: the AST
  // states the outcome. The outcome stays announced
  // through the visually hidden live status.
  await expect(
    page.getByRole("heading", { name: "Result", exact: true }),
  ).toHaveCount(0);
  const status = page.getByTestId("result-status");
  await expect(status).toHaveText("1 statement(s) parsed");
  await expect(status).toHaveAttribute("aria-live", "polite");
  const statusBox = await status.boundingBox();
  expect(statusBox).not.toBeNull();
  if (statusBox !== null) {
    expect(statusBox.width).toBeLessThanOrEqual(1);
    expect(statusBox.height).toBeLessThanOrEqual(1);
  }

  // The AST block precedes the canonical print block.
  const astBox = await ast.boundingBox();
  const printBox = await print.boundingBox();
  expect(astBox).not.toBeNull();
  expect(printBox).not.toBeNull();
  if (astBox !== null && printBox !== null) {
    expect(astBox.y).toBeLessThan(printBox.y);
  }

  // The tree action buttons share one geometry: equal
  // height, one line of text each, same baseline.
  const expand = page.getByRole("button", { name: "Expand all" });
  const collapse = page.getByRole("button", { name: "Collapse all" });
  const expandBox = await expand.boundingBox();
  const collapseBox = await collapse.boundingBox();
  expect(expandBox).not.toBeNull();
  expect(collapseBox).not.toBeNull();
  if (expandBox !== null && collapseBox !== null) {
    expect(expandBox.height).toBe(collapseBox.height);
    expect(expandBox.y).toBe(collapseBox.y);
  }
  for (const button of [expand, collapse]) {
    const wrapped = await button.evaluate(
      (node) => node.scrollHeight > node.clientHeight + 1,
    );
    expect(wrapped).toBe(false);
  }

  // Internal height-accounting fields never reach the
  // public AST surface.
  await expect(ast).not.toContainText("qheight");
  await expect(ast).not.toContainText("wheight");
  await expect(ast).not.toContainText("side_height");

  await page.screenshot({
    path: "test-results/playground-valid.png",
    fullPage: true,
  });
});

test("completion offers SQL keywords in a themed popup", async ({ page }) => {
  const editor = page.getByTestId("sql-editor");
  await editor.locator(".view-lines").click();
  await page.keyboard.press("Control+a");
  await page.keyboard.type("SEL");

  const popup = editor.locator(".suggest-widget.visible");
  await expect(popup).toBeVisible();
  await expect(popup).toContainText("SELECT");

  // The popup follows the site theme instead of the
  // Monaco default palette.
  const background = await popup.evaluate(
    (node) => getComputedStyle(node).backgroundColor,
  );
  expect(background).not.toBe("rgb(33, 33, 33)");
  expect(background).not.toBe("rgba(0, 0, 0, 0)");

  await page.screenshot({ path: "test-results/playground-completion.png" });
});

test("running the syntax-error preset shows the diagnostic and highlights the span", async ({
  page,
}) => {
  await page
    .getByTestId("preset-select")
    .selectOption({ label: "Syntax error" });
  const editor = page.getByTestId("sql-editor");
  await expect(editor).toContainText("SELECT * FORM t;");

  await page.getByTestId("run-button").click();

  const diagnostic = page.getByTestId("result-diagnostic");
  await expect(diagnostic).toBeVisible();
  await expect(diagnostic).toContainText("unexpected_token");
  await expect(diagnostic).toContainText("line 1, column 10");
  await expect(diagnostic).toContainText("^^^^");
  await expect(page.getByTestId("ast-pane")).toHaveCount(0);

  // No visible "Result / syntax error" head row above
  // the diagnostic panel; the outcome is announced
  // through the visually hidden live status instead.
  await expect(
    page.getByRole("heading", { name: "Result", exact: true }),
  ).toHaveCount(0);
  const status = page.getByTestId("result-status");
  await expect(status).toHaveText(
    "Syntax error: unexpected_token at line 1, column 10",
  );
  await expect(status).toHaveAttribute("aria-live", "polite");
  const statusBox = await status.boundingBox();
  expect(statusBox).not.toBeNull();
  if (statusBox !== null) {
    expect(statusBox.width).toBeLessThanOrEqual(1);
    expect(statusBox.height).toBeLessThanOrEqual(1);
  }

  // The rendered diagnostic sits on the panel surface:
  // no frame of its own. The documentation theme frames
  // pre elements in markdown content, and that border
  // must not leak into the result panel.
  const renderedBorder = await diagnostic
    .locator("pre.diagnostic-rendered")
    .evaluate((node) => {
      const style = getComputedStyle(node);
      return [
        style.borderTopWidth,
        style.borderRightWidth,
        style.borderBottomWidth,
        style.borderLeftWidth,
      ];
    });
  expect(renderedBorder).toEqual(["0px", "0px", "0px", "0px"]);

  const highlighted = editor.locator(".sqlforge-diagnostic-span");
  await expect(highlighted).toBeVisible();
  await expect(highlighted).toContainText("FORM");

  await page.screenshot({
    path: "test-results/playground-error.png",
    fullPage: true,
  });
});

test("the PostgreSQL preset selects the dialect and round-trips", async ({
  page,
}) => {
  const dialect = page.getByTestId("dialect-select");
  await expect(dialect.locator("option")).toHaveText([
    "SQLite",
    "PostgreSQL",
    "MySQL (partial)",
  ]);

  await page
    .getByTestId("preset-select")
    .selectOption({ label: "PostgreSQL data-modifying CTE" });
  await expect(dialect).toHaveValue("1");
  const editor = page.getByTestId("sql-editor");
  await expect(editor).toContainText("DELETE FROM accounts");

  await page.getByTestId("run-button").click();

  const ast = page.getByTestId("ast-pane");
  await expect(ast).toBeVisible();
  await expect(ast).toContainText("statement 0");
  const print = page.getByTestId("print-pane");
  await expect(print).toBeVisible();
  await expect(print).toContainText("WITH moved AS (DELETE FROM accounts");
  await expect(print).toContainText("RETURNING id");
  await expect(page.getByTestId("roundtrip-badge")).toContainText(
    "round-trip: ok",
  );

  await page.screenshot({
    path: "test-results/playground-postgres.png",
    fullPage: true,
  });
});

test("the PostgreSQL partitioning preset round-trips", async ({ page }) => {
  await page
    .getByTestId("preset-select")
    .selectOption({ label: "PostgreSQL partitioning DDL" });
  await expect(page.getByTestId("dialect-select")).toHaveValue("1");

  await page.getByTestId("run-button").click();

  await expect(page.getByTestId("ast-pane")).toBeVisible();
  const print = page.getByTestId("print-pane");
  await expect(print).toContainText("PARTITION BY LIST (region)");
  await expect(print).toContainText("PARTITION OF events");
  await expect(page.getByTestId("roundtrip-badge")).toContainText(
    "round-trip: ok",
  );
});

test("editor and AST tree use JetBrains Mono", async ({ page }) => {
  const loaded = await page.evaluate(async () => {
    await document.fonts.load('400 16px "JetBrains Mono Variable"');
    return document.fonts.check('16px "JetBrains Mono Variable"');
  });
  expect(loaded).toBe(true);

  const editorFamily = await page
    .locator(".view-lines")
    .first()
    .evaluate((el) => getComputedStyle(el).fontFamily);
  expect(editorFamily).toContain("JetBrains Mono Variable");

  await page.getByTestId("run-button").click();
  await expect(page.getByTestId("ast-pane")).toBeVisible();
  const treeFamily = await page
    .locator(".tree-node")
    .first()
    .evaluate((el) => getComputedStyle(el).fontFamily);
  expect(treeFamily).toContain("JetBrains Mono Variable");
  await page.screenshot({ path: "test-results/playground-jetbrains.png" });
});

test("status bar tracks cursor and selection, aligned with the text", async ({
  page,
}) => {
  const status = page.getByTestId("editor-status");
  await expect(status).toContainText("Ln 1, Col 1");

  const editor = page.getByTestId("sql-editor");
  await editor.locator(".view-lines").click();
  await page.keyboard.press("Control+a");
  // The valid preset is 57 characters on one line.
  await expect(status).toContainText("Ln 1, Col 58 (57 selected)");

  // Regression: the selection band must sit exactly on
  // the text line, not offset by the documentation
  // theme's flow-spacing margins.
  const geometry = await editor.evaluate((host) => {
    const selected = host.querySelector(".selected-text");
    const line = host.querySelector(".view-line");
    if (selected === null || line === null) return null;
    const band = selected.getBoundingClientRect();
    const text = line.getBoundingClientRect();
    return {
      bandTop: band.top,
      bandHeight: band.height,
      textTop: text.top,
      textHeight: text.height,
      bandColor: getComputedStyle(selected).backgroundColor,
    };
  });
  expect(geometry).not.toBeNull();
  if (geometry !== null) {
    expect(Math.abs(geometry.bandTop - geometry.textTop)).toBeLessThan(1);
    expect(Math.abs(geometry.bandHeight - geometry.textHeight)).toBeLessThan(1);
    // Faint selection, as in VS Code: translucent, never
    // an opaque block.
    expect(geometry.bandColor).toMatch(/^rgba\(/);
  }

  await page.keyboard.press("End");
  await expect(status).toContainText("Ln 1, Col 58");
  await expect(status).not.toContainText("selected");
  await page.keyboard.press("ArrowLeft");
  await expect(status).toContainText("Ln 1, Col 57");

  await page.screenshot({ path: "test-results/playground-selection.png" });
});

test("typing replaces the document and Mod+Enter runs it", async ({ page }) => {
  const editor = page.getByTestId("sql-editor");
  await editor.locator(".view-lines").click();
  await page.keyboard.press("Control+a");
  await page.keyboard.type("SELECT 42;");
  await page.keyboard.press("Control+Enter");
  await expect(page.getByTestId("ast-pane")).toBeVisible();
  await expect(page.getByTestId("print-pane")).toContainText("SELECT 42");
  await expect(page.getByTestId("roundtrip-badge")).toContainText(
    "round-trip: ok",
  );
});

test("deep link loads SQL and dialect into the editor", async ({ page }) => {
  await page.goto(
    "playground/?sql=" +
      encodeURIComponent("SELECT 1;\nSELECT 2;") +
      "&dialect=postgres",
  );
  const editor = page.getByTestId("sql-editor");
  await expect(editor.locator(".monaco-editor")).toBeVisible();
  await expect(editor).toContainText("SELECT 2;");
  await expect(page.getByTestId("dialect-select")).toHaveValue("1");
  await expect(page.getByTestId("editor-status")).toContainText("Ln 1, Col 1");
});
