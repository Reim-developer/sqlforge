import { readFileSync } from "node:fs";

const bytes = readFileSync(new URL("../zig-out/bin/sqlforge-playground.wasm", import.meta.url));
const { instance } = await WebAssembly.instantiate(bytes, {});
const ex = instance.exports;

function run(sql, dialectId = 0) {
  const encoded = new TextEncoder().encode(sql);
  const ptr = ex.alloc(encoded.length);
  new Uint8Array(ex.memory.buffer, ptr, encoded.length).set(encoded);
  ex.run(ptr, encoded.length, dialectId);
  ex.dealloc(ptr, encoded.length);
  const out = new Uint8Array(ex.memory.buffer, ex.resultPtr(), ex.resultLen());
  return JSON.parse(new TextDecoder().decode(out));
}

const valid = run("SELECT id, name FROM people WHERE age > 18 ORDER BY name");
console.log("valid ok:", valid.ok, "roundTrip:", valid.roundTrip);
console.log("printed:", valid.printed);
console.log("stmt kind:", valid.statements[0].kind, "body kind:", valid.statements[0].fields.kind.kind);

const invalid = run("SELECT * FORM t");
console.log("invalid ok:", invalid.ok, JSON.stringify(invalid.diagnostic));

const deep = run("SELECT " + "(".repeat(500) + "1" + ")".repeat(500));
console.log("deep ok:", deep.ok, "roundTrip:", deep.roundTrip);

const ddl = run("CREATE TABLE t (id INTEGER PRIMARY KEY, name TEXT); SELECT id FROM t;");
console.log("ddl ok:", ddl.ok, "stmts:", ddl.statements.length, "roundTrip:", ddl.roundTrip);

if (!valid.ok || !valid.roundTrip) process.exit(1);
if (invalid.ok || invalid.diagnostic.kind !== "unexpected_token") process.exit(1);
if (!deep.ok || !ddl.ok) process.exit(1);
console.log("ALL HEADLESS CHECKS PASSED");
