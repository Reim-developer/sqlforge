/**
 * Tests for the playground WebAssembly boundary. The
 * built module (zig build playground-wasm) is exercised
 * through the same typed client the page uses; results
 * are the discriminated-union shapes from ast-types.ts.
 */

import { readFileSync } from "node:fs";
import { beforeAll, describe, expect, it } from "vitest";
import { DIAGNOSTIC_CATALOG } from "@/diagnostic-catalog";
import { SqlforgeWasm } from "@/wasm-client";

let wasm: SqlforgeWasm;

beforeAll(async () => {
  const bytes = readFileSync(
    new URL(
      "../../../../zig-out/bin/sqlforge-playground.wasm",
      import.meta.url,
    ),
  );
  wasm = await SqlforgeWasm.fromBytes(bytes);
});

describe("wasm boundary", () => {
  it("parses a valid query into an AST with canonical print and round-trip", () => {
    const result = wasm.run(
      "SELECT id, name FROM people WHERE age > 18 ORDER BY name;",
      0,
    );
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    expect(result.roundTrip).toBe(true);
    expect(result.printed).toContain("SELECT id, name FROM people");
    expect(result.statements).toHaveLength(1);
    expect(result.statements[0]?.kind).toBe("Statement");
    expect(result.statements[0]?.fields.kind).toMatchObject({
      kind: "query",
    });
  });

  it("omits parser height-accounting fields from the AST", () => {
    const result = wasm.run(
      "SELECT id FROM (SELECT id FROM people WHERE age > 18) AS sub;",
      0,
    );
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    const serialized = JSON.stringify(result.statements);
    expect(serialized).not.toContain('"qheight"');
    expect(serialized).not.toContain('"wheight"');
    expect(serialized).not.toContain('"side_height"');
    expect(serialized).not.toContain('"depth"');
  });

  it("reports a positioned diagnostic for invalid input", () => {
    const result = wasm.run("SELECT * FORM t;", 0);
    expect(result.ok).toBe(false);
    if (result.ok) return;
    expect(result.diagnostic.kind).toBe("unexpected_token");
    expect(result.diagnostic.span).toEqual({ start: 9, len: 4 });
    expect(result.diagnostic.line).toBe(1);
    expect(result.diagnostic.col).toBe(10);
    expect(result.diagnostic.rendered).toBe(
      "error: unexpected identifier, expected ';' or end of input\n" +
        "  --> 1:10\n" +
        "   |\n" +
        "1  | SELECT * FORM t;\n" +
        "   |          ^^^^ expected ';' or end of input\n",
    );
  });

  it("accepts deep nesting within the documented bounds", () => {
    const sql = `SELECT ${"(".repeat(500)}1${")".repeat(500)};`;
    const result = wasm.run(sql, 0);
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    expect(result.roundTrip).toBe(true);
  });

  it("parses DDL followed by a query as two statements", () => {
    const result = wasm.run(
      "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT NOT NULL); SELECT id FROM people;",
      0,
    );
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    expect(result.statements).toHaveLength(2);
    expect(result.roundTrip).toBe(true);
  });

  it("parses a PostgreSQL data-modifying CTE with round-trip", () => {
    const result = wasm.run(
      "WITH moved AS (DELETE FROM accounts WHERE balance = 0 RETURNING id) SELECT id FROM moved;",
      1,
    );
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    expect(result.roundTrip).toBe(true);
    expect(result.printed).toContain("DELETE FROM accounts");
    expect(result.printed).toContain("RETURNING id");
    expect(result.statements).toHaveLength(1);
    expect(JSON.stringify(result.statements)).toContain("delete");
  });

  it("parses PostgreSQL partitioning and identity DDL with round-trip", () => {
    const result = wasm.run(
      "CREATE TABLE events (id BIGINT GENERATED ALWAYS AS IDENTITY, region TEXT NOT NULL) PARTITION BY LIST (region); CREATE TABLE events_eu PARTITION OF events FOR VALUES IN ('eu');",
      1,
    );
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    expect(result.roundTrip).toBe(true);
    expect(result.statements).toHaveLength(2);
    expect(result.printed).toContain("PARTITION BY LIST (region)");
    expect(result.printed).toContain("PARTITION OF events");
  });

  it("parses a PostgreSQL publication with round-trip", () => {
    const result = wasm.run("CREATE PUBLICATION p FOR TABLE t;", 1);
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    expect(result.roundTrip).toBe(true);
    expect(result.printed).toContain("CREATE PUBLICATION p FOR TABLE t");
  });

  it("rejects the PostgreSQL form in SQLite mode", () => {
    const result = wasm.run("SELECT a::text FROM t;", 0);
    expect(result.ok).toBe(false);
    const pg = wasm.run("SELECT a::text FROM t;", 1);
    expect(pg.ok).toBe(true);
    if (!pg.ok) return;
    expect(pg.roundTrip).toBe(true);
  });
});

describe("diagnostic catalog", () => {
  for (const entry of DIAGNOSTIC_CATALOG) {
    if (entry.example === undefined) continue;
    const example = entry.example;
    it(`example for ${entry.kind} produces that kind`, () => {
      const result = wasm.run(example, 0);
      expect(result.ok).toBe(false);
      if (result.ok) return;
      expect(result.diagnostic.kind).toBe(entry.kind);
    });
  }
});
