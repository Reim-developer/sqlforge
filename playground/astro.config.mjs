// @ts-check
import { defineConfig } from "astro/config";

// The site deploys to GitHub Pages under the repository
// path. The base is applied to every generated URL.
export default defineConfig({
  site: "https://reim-developer.github.io",
  base: "/sqlforge",
});
