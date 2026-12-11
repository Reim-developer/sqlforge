// Serves the built site under /sqlforge/, matching the
// GitHub Pages deployment shape, for the Playwright
// playground tests. The dist directory is symlinked into
// a staging root so the subpath is real, not simulated
// by rewrites.

import { spawn } from "node:child_process";
import { mkdtempSync, symlinkSync } from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const siteRoot = join(here, "..");
const staging = mkdtempSync(join(tmpdir(), "sqlforge-pages-"));
symlinkSync(join(siteRoot, "dist"), join(staging, "sqlforge"), "dir");

const serveBin = join(siteRoot, "node_modules", ".bin", "serve");
const child = spawn(serveBin, [staging, "-l", "4320", "--no-clipboard"], {
  stdio: "inherit",
});
child.on("exit", (code) => {
  process.exit(code ?? 0);
});
