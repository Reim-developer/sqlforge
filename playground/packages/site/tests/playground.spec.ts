import { expect, test } from "@playwright/test";

// The playground's three states, exercised in a real
// browser against the deployed subpath shape: initial
// (preset loaded, empty-state result), a successful run
// (AST tree primary, canonical print secondary,
// round-trip verdict), and a syntax error (positioned
// diagnostic with the span highlighted in the editor).

test.beforeEach(async ({ page }) => {
  await page.goto("/playground/");
  await expect(page.getByTestId("sql-editor")).toBeVisible();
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

  // The AST block precedes the canonical print block.
  const astBox = await ast.boundingBox();
  const printBox = await print.boundingBox();
  expect(astBox).not.toBeNull();
  expect(printBox).not.toBeNull();
  if (astBox !== null && printBox !== null) {
    expect(astBox.y).toBeLessThan(printBox.y);
  }

  await page.screenshot({ path: "test-results/playground-valid.png" });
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
  await expect(page.getByTestId("ast-pane")).toHaveCount(0);

  const highlighted = editor.locator(".cm-diagnostic-span");
  await expect(highlighted).toBeVisible();
  await expect(highlighted).toContainText("FORM");

  await page.screenshot({ path: "test-results/playground-error.png" });
});
