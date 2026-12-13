import { defineConfig } from "@playwright/test";

// Browser tests for the playground and reference
// pages, served under
// the /sqlforge/ subpath exactly as GitHub Pages serves
// it. Run with `pnpm run test:browser` after a site
// build; the Vitest subpath gate stays the CI surface
// until the Pages workflow installs browsers.
export default defineConfig({
  testDir: "./tests",
  testMatch: ["playground.spec.ts", "site.spec.ts", "editor-loading.spec.ts"],
  timeout: 60_000,
  use: {
    baseURL: "http://127.0.0.1:4320/sqlforge/",
    viewport: { width: 1280, height: 900 },
  },
  webServer: {
    command: "node tests/serve-dist.mjs",
    url: "http://127.0.0.1:4320/sqlforge/",
    reuseExistingServer: false,
    timeout: 60_000,
  },
});
