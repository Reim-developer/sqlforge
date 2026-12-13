// @ts-check
import starlight from "@astrojs/starlight";
import vue from "@astrojs/vue";
import { defineConfig } from "astro/config";
import { createHash } from "node:crypto";
import { existsSync, readFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const siteSrc = join(here, "src");
const playgroundSrc = join(here, "..", "playground", "src");

// Browsers cache favicons by URL far beyond the HTTP
// cache lifetime, so a replaced icon at an unchanged
// public path keeps rendering the old artwork in the
// tab title. The Starlight favicon option only accepts
// a public path, so the URL carries a content hash
// query: any artwork change produces a new URL and
// busts the favicon cache. The remaining icon sizes
// are imported in Head.astro, where the asset pipeline
// hashes their file names the same way.
const faviconVersion = createHash("sha256")
  .update(readFileSync(join(here, "public", "favicon-32x32.png")))
  .digest("hex")
  .slice(0, 8);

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
      favicon: `/favicon-32x32.png?v=${faviconVersion}`,
      // Header logo: a 128px rendering of the project
      // icon (assets/icon.png at the repository root is
      // the 512px master), sized for the header instead
      // of shipping the master to every page.
      logo: {
        src: "./src/assets/icon.png",
        alt: "sqlforge logo",
      },
      // JetBrains Mono (variable, weight axis only) is
      // self-hosted from the Fontsource package through
      // the build: no CDN, unicode-range subsets, and
      // font-display: swap from the package stylesheet.
      customCss: [
        "@fontsource-variable/jetbrains-mono/wght.css",
        "@/styles/custom.css",
      ],
      components: {
        Head: "./src/components/Head.astro",
      },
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
            '"JetBrains Mono Variable", "JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, Consolas, monospace',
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
            { label: "Command-line interface", slug: "guide/cli" },
          ],
        },
        {
          label: "Reference",
          items: [
            { label: "API overview", slug: "reference/api" },
            { label: "Diagnostics", slug: "reference/diagnostics" },
            {
              label: "Dialect differences",
              link: "/guide/grammar/#dialect-differences",
            },
            { label: "Examples", slug: "reference/examples" },
          ],
        },
        {
          // One generated page per public module, from
          // the doc comments in the library source. The
          // module list mirrors scripts/api-reference.mjs.
          label: "API",
          items: [
            { label: "sqlforge", slug: "reference/api/sqlforge" },
            { label: "ast", slug: "reference/api/ast" },
            { label: "walk", slug: "reference/api/ast-walk" },
            { label: "schema", slug: "reference/api/schema" },
            { label: "utils", slug: "reference/api/utils" },
            { label: "diag", slug: "reference/api/diag" },
            { label: "lex", slug: "reference/api/lex" },
            { label: "dialect", slug: "reference/api/dialect" },
            { label: "printer", slug: "reference/api/printer" },
            { label: "parser", slug: "reference/api/parser" },
            { label: "mem", slug: "reference/api/mem" },
            { label: "span", slug: "reference/api/span" },
            { label: "interner", slug: "reference/api/interner" },
            { label: "diagnostic", slug: "reference/api/diagnostic" },
          ],
        },
        { label: "Playground", slug: "playground" },
      ],
    }),
    vue(),
  ],
  vite: {
    build: {
      // The 16px favicon is small enough for Vite to
      // inline as a data URI in every page; emit it as
      // a content-hashed file like the other icons.
      assetsInlineLimit: (file) =>
        file.includes("favicon-16x16") ? false : undefined,
    },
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
            // Source imports omit the extension; the
            // playground package is consumed from source
            // so its editor worker, lazy chunks, and
            // styles build under the site base path.
            const base = join(root, rest);
            for (const candidate of [
              base,
              `${base}.ts`,
              `${base}.vue`,
              join(base, "index.ts"),
            ]) {
              if (existsSync(candidate)) return candidate;
            }
            return base;
          },
        },
      ],
    },
  },
});
