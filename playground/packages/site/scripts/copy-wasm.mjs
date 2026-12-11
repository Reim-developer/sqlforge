import { copyFileSync, existsSync, mkdirSync } from "node:fs";
import { execFileSync } from "node:child_process";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const repoRoot = join(here, "..", "..", "..", "..");
const built = join(repoRoot, "zig-out", "bin", "sqlforge-playground.wasm");
const target = join(here, "..", "public", "sqlforge.wasm");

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
