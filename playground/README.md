# sqlforge documentation site and playground

This directory holds the sqlforge documentation site (Astro) and the
browser playground. The playground runs the parser compiled to
WebAssembly: the user writes SQL, selects a dialect, and receives
either the positioned diagnostic or the typed AST with the canonical
printed form and its round-trip verdict.

## Layout

| Path | Contents |
| --- | --- |
| `wasm/` | Zig WebAssembly entry module and AST serializer |
| `src/pages/` | Site pages: overview, guides, API, diagnostics, dialects, examples, stability, playground |
| `src/scripts/` | Playground TypeScript: WASM client, AST rendering, presets, diagnostic catalog |
| `tests/` | Vitest tests for the WebAssembly boundary |
| `ci/` | GitHub Pages workflow, staged for landing |

Guide pages render the markdown in `../docs` directly; the site does
not fork documentation content.

## Build

Requirements: Zig 0.17.0, Node.js 24.

```sh
zig build playground-wasm   # from the repository root
cd playground
npm ci
npm run build               # copies the wasm module, builds the site
npm test                    # Vitest boundary tests
npm run typecheck
npm run lint
```

`npm run dev` serves the site locally for development.

## WebAssembly boundary

The Zig entry module exports `alloc`, `dealloc`, `run`, `resultPtr`,
and `resultLen`. The host writes SQL text into allocated memory,
calls `run` with a dialect id, and reads one JSON document: either a
success object (serialized statements, canonical print, round-trip
verdict) or a failure object carrying the positioned diagnostic. The
TypeScript client validates the document against discriminated-union
types before use; no untyped value crosses into the page logic.

The ecosystem bridge zjb (zig-javascript-bridge) was evaluated first:
neither its current master (Zig 0.17.1) nor its previous release
(Zig 0.16) compiles under the pinned Zig 0.17.0
(`access of union field 'pointer' while field 'fn' is active` in
zjb's type reflection). The boundary therefore uses the minimal
export surface above, typed on the TypeScript side. Revisit zjb when
the repository moves to Zig 0.17.1 or later.

## Deployment

The site deploys to GitHub Pages from `ci/pages.yml`. The workflow
builds the WebAssembly module, runs the boundary tests, typecheck,
and lint, builds the site, and publishes it.
