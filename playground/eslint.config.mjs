import eslint from "@eslint/js";
import tseslint from "typescript-eslint";
import astro from "eslint-plugin-astro";
import vue from "eslint-plugin-vue";
import vueParser from "vue-eslint-parser";

export default tseslint.config(
  {
    ignores: [
      "**/dist/**",
      "**/node_modules/**",
      "**/.astro/**",
      "packages/site/public/**",
    ],
  },
  eslint.configs.recommended,
  ...tseslint.configs.strictTypeChecked,
  ...tseslint.configs.stylisticTypeChecked,
  ...astro.configs.recommended,
  ...vue.configs["flat/recommended"],
  {
    languageOptions: {
      parserOptions: {
        projectService: true,
        tsconfigRootDir: import.meta.dirname,
      },
    },
  },
  {
    // Source imports use the @/ alias uniformly; relative
    // sibling and parent imports are banned in package
    // src trees so the convention cannot regress.
    files: ["packages/*/src/**/*.{ts,astro,vue}"],
    rules: {
      "no-restricted-imports": [
        "error",
        {
          patterns: [
            {
              group: ["./*", "../*"],
              message: "Use the @/ alias for source imports.",
            },
          ],
        },
      ],
    },
  },
  {
    // Vue single-file components parse through the Vue
    // parser with the TypeScript parser for script blocks.
    files: ["**/*.vue"],
    languageOptions: {
      parser: vueParser,
      parserOptions: {
        parser: tseslint.parser,
        projectService: true,
        extraFileExtensions: [".vue"],
      },
    },
  },
  {
    // Astro frontmatter imports virtual modules
    // (astro:content) whose types only astro check
    // resolves; the type-checked unsafe rules would
    // report false positives there. astro check is the
    // type gate for .astro files; every other rule
    // still applies.
    files: ["**/*.astro"],
    rules: {
      "@typescript-eslint/no-unsafe-assignment": "off",
      "@typescript-eslint/no-unsafe-call": "off",
      "@typescript-eslint/no-unsafe-member-access": "off",
      "@typescript-eslint/no-unsafe-return": "off",
      "@typescript-eslint/no-unsafe-argument": "off",
    },
    languageOptions: {
      parserOptions: {
        parser: tseslint.parser,
        projectService: true,
        extraFileExtensions: [".astro"],
      },
    },
  },
  {
    // Plain Node tooling scripts and config files: no
    // type information is available, so the type-checked
    // rules do not apply; the recommended rules still do.
    files: ["**/*.mjs", "**/*.config.ts"],
    ...tseslint.configs.disableTypeChecked,
    languageOptions: {
      parserOptions: {
        projectService: false,
        project: false,
      },
      globals: {
        console: "readonly",
        process: "readonly",
      },
    },
  },
);
