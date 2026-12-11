import { cpSync, existsSync, mkdirSync } from "node:fs";
import { execFileSync } from "node:child_process";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const repoRoot = join(here, "..", "..", "..", "..");
const built = join(repoRoot, "zig-out", "docs");
const target = join(here, "..", "public", "api", "generated");

if (!existsSync(join(built, "index.html"))) {
  const zig =
    process.env.ZIG ??
    join(
      process.env.HOME ?? "",
      "workspace/zig-toolchain/zig-x86_64-linux-0.17.0/zig",
    );
  execFileSync(zig, ["build", "docs"], { cwd: repoRoot, stdio: "inherit" });
}
mkdirSync(target, { recursive: true });
cpSync(built, target, { recursive: true });
console.log(`copied ${built} -> ${target}`);
