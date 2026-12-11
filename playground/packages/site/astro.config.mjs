// @ts-check
import vue from "@astrojs/vue";
import { defineConfig } from "astro/config";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const siteSrc = join(here, "src");
const playgroundSrc = join(here, "..", "playground", "src");

// The site deploys to GitHub Pages under the repository
// path. Source imports use the @/ alias uniformly; the
// alias resolves per package: files under
// packages/playground resolve @/ against that package's
// src, everything else against the site src. tsconfig
// paths mirror the same resolution per package.
export default defineConfig({
  site: "https://reim-developer.github.io",
  base: "/sqlforge",
  integrations: [vue()],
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
