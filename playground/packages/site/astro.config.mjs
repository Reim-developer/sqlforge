// @ts-check
import starlight from "@astrojs/starlight";
import vue from "@astrojs/vue";
import { defineConfig } from "astro/config";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const siteSrc = join(here, "src");
const playgroundSrc = join(here, "..", "playground", "src");

// The site deploys to GitHub Pages under the repository
// path; every internal URL is built from the configured
// base by Astro and Starlight, never by concatenating
// strings by hand. Source imports use the @/ alias
// uniformly; the alias resolves per package: files under
// packages/playground resolve @/ against that package's
// src, everything else against the site src. tsconfig
// paths mirror the same resolution per package.
export default defineConfig({
  site: "https://reim-developer.github.io",
  base: "/sqlforge",
  integrations: [
    starlight({
      title: "sqlforge",
      description:
        "sqlforge is a SQL parser library for Zig: a typed AST with a source span on every node, positioned diagnostics, canonical printing with a round-trip guarantee, and compile-time schema checking that mirrors SQLite prepare verdicts.",
      favicon: "/favicon.svg",
      customCss: ["@/styles/custom.css"],
      social: [
        {
          icon: "github",
          label: "GitHub",
          href: "https://github.com/Reim-developer/sqlforge",
        },
      ],
      head: [
        {
          tag: "meta",
          attrs: {
            property: "og:image",
            content: "https://reim-developer.github.io/sqlforge/og.png",
          },
        },
        {
          tag: "meta",
          attrs: {
            property: "og:image:alt",
            content: "sqlforge - SQL parser library for Zig",
          },
        },
        {
          tag: "meta",
          attrs: { name: "twitter:card", content: "summary_large_image" },
        },
        {
          tag: "meta",
          attrs: {
            name: "twitter:image",
            content: "https://reim-developer.github.io/sqlforge/og.png",
          },
        },
      ],
      expressiveCode: {
        themes: ["github-dark", "github-light"],
        styleOverrides: {
          borderRadius: "0.5rem",
          codeFontFamily:
            "ui-monospace, SFMono-Regular, Menlo, Consolas, monospace",
        },
      },
      sidebar: [
        { label: "Overview", link: "/" },
        {
          label: "Guide",
          items: [
            { label: "Supported grammar", slug: "guide/grammar" },
            { label: "Schema checking", slug: "guide/schema" },
            { label: "Benchmarking", slug: "guide/performance" },
            { label: "Testing", slug: "guide/testing" },
            { label: "Stability policy", slug: "guide/stability" },
          ],
        },
        {
          label: "Reference",
          items: [
            { label: "API reference", slug: "reference/api" },
            { label: "Diagnostics", slug: "reference/diagnostics" },
            {
              label: "Dialect differences",
              link: "/guide/grammar/#dialect-differences",
            },
            { label: "Examples", slug: "reference/examples" },
          ],
        },
        { label: "Playground", slug: "playground" },
      ],
    }),
    vue(),
  ],
  vite: {
    resolve: {
      alias: [
        {
          find: /^@\//,
          replacement: "",
          customResolver(source, importer) {
            const rest = source.startsWith("@/") ? source.slice(2) : source;
            const root =
              importer !== undefined &&
              importer.includes("/packages/playground/")
                ? playgroundSrc
                : siteSrc;
            return join(root, rest);
          },
        },
      ],
    },
  },
});
