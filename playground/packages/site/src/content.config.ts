import { docsLoader } from "@astrojs/starlight/loaders";
import { docsSchema } from "@astrojs/starlight/schema";
import { defineCollection } from "astro:content";

// The docs collection holds the Starlight pages. Guide
// and examples pages are generated into src/content/docs
// by scripts/sync-content.mjs from the repository
// documentation (docs/*.md) and the examples directory,
// which remain the single sources; the generated files
// are not committed.
export const collections = {
  docs: defineCollection({ loader: docsLoader(), schema: docsSchema() }),
};
