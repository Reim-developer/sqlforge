import { expect, test, type Page } from "@playwright/test";

// The editor loading state: while the Monaco chunk is
// held back, the skeleton occupies the editor box with
// the queued query and the status bar present; when the
// chunk lands, the editor mounts at identical height,
// so nothing on the page shifts.

/**
 * Hold the Monaco editor chunk until released. The
 * rest of the page, including the playground island,
 * loads normally, which is the wait a slow network
 * imposes on the lazy editor.
 */
async function holdEditorChunk(page: Page): Promise<() => void> {
  let release: () => void = () => undefined;
  const gate = new Promise<void>((resolve) => {
    release = resolve;
  });
  await page.route("**/_astro/editor.api.*.js", async (route) => {
    await gate;
    await route.continue();
  });
  return release;
}

async function hostHeight(page: Page): Promise<number> {
  const box = await page.getByTestId("sql-editor").boundingBox();
  if (box === null) throw new Error("sql-editor has no box");
  return box.height;
}

test("skeleton shows the queued query at final geometry until the editor mounts", async ({
  page,
}) => {
  const release = await holdEditorChunk(page);
  await page.goto("playground/");

  const editor = page.getByTestId("sql-editor");
  const skeleton = editor.getByTestId("editor-skeleton");
  await expect(skeleton).toBeVisible();
  await expect(skeleton).toContainText(
    "SELECT id, name FROM people WHERE age > 18 ORDER BY name;",
  );
  await expect(editor.locator(".monaco-editor")).toHaveCount(0);
  await expect(editor).toHaveAttribute("aria-busy", "true");
  await expect(page.getByTestId("editor-status")).toContainText("Ln 1, Col 1");

  const loadingHeight = await hostHeight(page);
  const statusTop = await page
    .getByTestId("editor-status")
    .evaluate((node) => node.getBoundingClientRect().top);

  release();

  await expect(editor.locator(".monaco-editor")).toBeVisible();
  await expect(skeleton).toHaveCount(0);
  await expect(editor).toHaveAttribute("aria-busy", "false");
  await expect(editor).toContainText(
    "SELECT id, name FROM people WHERE age > 18 ORDER BY name;",
  );
  await expect(page.getByTestId("editor-status")).toContainText("Ln 1, Col 1");

  // Zero layout shift across the swap.
  expect(await hostHeight(page)).toBe(loadingHeight);
  const mountedStatusTop = await page
    .getByTestId("editor-status")
    .evaluate((node) => node.getBoundingClientRect().top);
  expect(mountedStatusTop).toBe(statusTop);
});

test("a multi-line deep link sizes the skeleton to the mounted editor", async ({
  page,
}) => {
  const release = await holdEditorChunk(page);
  const sql = Array.from(
    { length: 10 },
    (_, index) => `SELECT ${String(index + 1)};`,
  ).join("\n");
  await page.goto(
    "playground/?sql=" + encodeURIComponent(sql) + "&dialect=postgres",
  );

  const editor = page.getByTestId("sql-editor");
  const skeleton = editor.getByTestId("editor-skeleton");
  await expect(skeleton).toBeVisible();
  await expect(skeleton).toContainText("SELECT 10;");
  await expect(page.getByTestId("editor-status")).toContainText("Ln 1, Col 1");

  // Ten lines at 23px plus 12px padding at each end.
  const loadingHeight = await hostHeight(page);
  expect(loadingHeight).toBe(254);

  release();

  await expect(editor.locator(".monaco-editor")).toBeVisible();
  await expect(skeleton).toHaveCount(0);
  await expect(editor).toContainText("SELECT 10;");
  expect(await hostHeight(page)).toBe(loadingHeight);
});

test("reduced motion disables the skeleton shimmer and fade", async ({
  page,
}) => {
  await page.emulateMedia({ reducedMotion: "reduce" });
  const release = await holdEditorChunk(page);
  await page.goto("playground/");

  const skeleton = page
    .getByTestId("sql-editor")
    .getByTestId("editor-skeleton");
  await expect(skeleton).toBeVisible();
  const motion = await skeleton.evaluate((node) => ({
    sweep: getComputedStyle(node, "::after").animationName,
    fade: getComputedStyle(node).transitionDuration,
  }));
  expect(motion.sweep).toBe("none");
  expect(motion.fade).toBe("0s");

  release();
  await expect(
    page.getByTestId("sql-editor").locator(".monaco-editor"),
  ).toBeVisible();
  await expect(skeleton).toHaveCount(0);
});
