import { Buffer } from "node:buffer";
import { mkdirSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import sharp from "sharp";

// Renders the Open Graph card (1200x630 PNG) from an SVG
// source at build time; the PNG is a build artifact.
const here = dirname(fileURLToPath(import.meta.url));
const target = join(here, "..", "public", "og.png");

const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="630" viewBox="0 0 1200 630">
  <rect width="1200" height="630" fill="#0b5cad"/>
  <rect x="80" y="80" width="1040" height="470" rx="16" fill="#ffffff"/>
  <text x="140" y="240" font-family="ui-monospace, Menlo, Consolas, monospace" font-size="96" font-weight="bold" fill="#0b5cad">sqlforge</text>
  <text x="140" y="330" font-family="Helvetica, Arial, sans-serif" font-size="40" fill="#1a1a1a">SQL parser library for Zig</text>
  <text x="140" y="400" font-family="Helvetica, Arial, sans-serif" font-size="32" fill="#5a5a5a">Typed AST - positioned diagnostics - compile-time schema checking</text>
</svg>`;

mkdirSync(dirname(target), { recursive: true });
await sharp(Buffer.from(svg)).png().toFile(target);
console.log(`wrote ${target}`);
