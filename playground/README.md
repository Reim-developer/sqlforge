# sqlforge documentation site and playground

This directory is a pnpm workspace holding the sqlforge
documentation site and the browser playground. The playground runs
the parser compiled to WebAssembly: the user writes SQL, selects a
dialect, and receives either the positioned diagnostic or the typed
AST with the canonical printed form and its round-trip verdict.

## Layout

| Path                        | Contents                                                                                                                                                                                       |
| --------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `packages/wasm-bridge/`     | Typed WebAssembly boundary: module loading, `run(sql, dialect)` returning the discriminated-union result, AST types, diagnostic catalog, Vitest boundary tests                                 |
| `packages/wasm-bridge/zig/` | Zig WebAssembly entry module and AST serializer                                                                                                                                                |
| `packages/playground/`      | Vue 3 playground component: Monaco editor (lazy-loaded, self-hosted worker), dialect selector, presets, AST tree pane, canonical-print pane with round-trip indicator, diagnostic highlighting |
| `packages/site/`            | Astro documentation site embedding the playground component                                                                                                                                    |
| `ci/`                       | GitHub Pages workflow, staged for landing                                                                                                                                                      |

Guide pages render the markdown in `../docs` directly; the site does
not fork documentation content. The API reference pages are generated
at build time from the doc comments in the library source, one page
per public module, published with the site under `reference/api/`.

## Build

Requirements: Zig 0.17.0, Node.js 24, pnpm 10.

```sh
zig build playground-wasm   # from the repository root
cd playground
pnpm install
pnpm -r build               # bridge, playground declarations, site
pnpm -r test                # Vitest boundary tests
pnpm -r typecheck
pnpm run lint
```

The site development server runs from `packages/site` with
`pnpm dev`. The site consumes the playground package from source
so the Monaco editor worker, its lazy chunks, and its styles are
bundled once, under the site base path; the playground build
emits the type declarations the site typecheck reads.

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
builds the WebAssembly module and the generated API reference, runs
the boundary tests, typecheck, and lint, builds the site, and
publishes it.
