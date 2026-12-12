/**
 * Playground preset inputs. Each preset is a complete
 * editor state: SQL text and the dialect it runs in.
 */

import type { DialectId } from "@sqlforge/wasm-bridge";

export interface Preset {
  readonly name: string;
  readonly sql: string;
  readonly dialectId: DialectId;
}

const deepNesting = `SELECT ${"(".repeat(120)}1 + 2${")".repeat(120)};`;

export const PRESETS: readonly Preset[] = [
  {
    name: "Valid query",
    dialectId: 0,
    sql: "SELECT id, name FROM people WHERE age > 18 ORDER BY name;",
  },
  {
    name: "Syntax error",
    dialectId: 0,
    sql: "SELECT * FORM t;",
  },
  {
    name: "Deep nesting",
    dialectId: 0,
    sql: deepNesting,
  },
  {
    name: "PostgreSQL data-modifying CTE",
    dialectId: 1,
    sql: "WITH moved AS (DELETE FROM accounts WHERE balance = 0 RETURNING id) SELECT id FROM moved;",
  },
  {
    name: "PostgreSQL partitioning DDL",
    dialectId: 1,
    sql: "CREATE TABLE events (id BIGINT GENERATED ALWAYS AS IDENTITY, region TEXT NOT NULL) PARTITION BY LIST (region);\nCREATE TABLE events_eu PARTITION OF events FOR VALUES IN ('eu');",
  },
  {
    name: "DDL and query",
    dialectId: 0,
    sql: "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT NOT NULL);\nSELECT id, name FROM people WHERE id = 1;",
  },
];
