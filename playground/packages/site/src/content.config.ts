import { defineCollection, z } from "astro:content";
import { glob } from "astro/loaders";

// Guide pages render the repository documentation in
// ../docs directly; the markdown files are the single
// source and the site does not fork their content. The
// documents carry no frontmatter; the schema accepts the
// empty object.
const guides = defineCollection({
  loader: glob({ pattern: "*.md", base: "../../../docs" }),
  schema: z.object({}).passthrough(),
});

export const collections = { guides };
