import { copyFileSync, existsSync, mkdirSync } from "node:fs";
import { execFileSync } from "node:child_process";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const repoRoot = join(here, "..", "..", "..", "..");
const built = join(repoRoot, "zig-out", "bin", "sqlforge-playground.wasm");
// The module lands in src/assets and is imported with
// Vite's ?url handling, so the emitted URL carries the
// configured base path. A public/ copy addressed by a
// hand-joined string broke under the GitHub Pages
// subpath.
const target = join(here, "..", "src", "assets", "sqlforge.wasm");

if (!existsSync(built)) {
  const zig =
    process.env.ZIG ??
    join(
      process.env.HOME ?? "",
      "workspace/zig-toolchain/zig-x86_64-linux-0.17.0/zig",
    );
  execFileSync(zig, ["build", "playground-wasm"], {
    cwd: repoRoot,
    stdio: "inherit",
  });
}
mkdirSync(dirname(target), { recursive: true });
copyFileSync(built, target);
console.log(`copied ${built} -> ${target}`);
