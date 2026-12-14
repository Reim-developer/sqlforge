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
    name: "PostgreSQL function and type DDL",
    dialectId: 1,
    sql: "CREATE TYPE mood AS ENUM ('sad', 'ok', 'happy');\nCREATE FUNCTION bump(amount INT, step INT DEFAULT 1) RETURNS INT LANGUAGE plpgsql AS $$ BEGIN RETURN amount + step; END $$ IMMUTABLE STRICT;\nCREATE TABLE notes (id INT PRIMARY KEY, feeling mood);",
  },
  {
    name: "PostgreSQL index and alter DDL",
    dialectId: 1,
    sql: "CREATE TABLE accounts (id INT PRIMARY KEY, owner TEXT NOT NULL);\nCREATE UNIQUE INDEX CONCURRENTLY accounts_owner_idx ON accounts (owner) NULLS NOT DISTINCT WITH (fillfactor = 70);\nALTER TABLE accounts ADD COLUMN balance NUMERIC NOT NULL DEFAULT 0;",
  },
  {
    name: "PostgreSQL MERGE and privileges",
    dialectId: 1,
    sql: "CREATE TABLE accounts (id INT PRIMARY KEY, balance NUMERIC NOT NULL);\nCREATE TABLE staging (id INT, balance NUMERIC);\nMERGE INTO accounts USING staging ON accounts.id = staging.id WHEN MATCHED THEN UPDATE SET balance = staging.balance WHEN NOT MATCHED THEN INSERT (id, balance) VALUES (staging.id, staging.balance) RETURNING merge_action(), old.balance, new.balance;\nGRANT SELECT (id, balance) ON accounts TO PUBLIC;",
  },
  {
    name: "PostgreSQL recursive SEARCH and CYCLE",
    dialectId: 1,
    sql: "WITH RECURSIVE walk(n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM walk WHERE n < 5) SEARCH DEPTH FIRST BY n SET seq CYCLE n SET cyc USING path SELECT n, seq, cyc, path FROM walk ORDER BY n USING >;",
  },
  {
    name: "PostgreSQL SQL/JSON",
    dialectId: 1,
    sql: "SELECT JSON_OBJECT('id': id, 'tags' VALUE tags ABSENT ON NULL RETURNING jsonb) FROM accounts;\nSELECT JSON_SERIALIZE(meta RETURNING bytea), JSON_SCALAR(id) FROM accounts;\nSELECT jt.a FROM accounts, JSON_TABLE(accounts.meta, '$' COLUMNS (a int)) jt;",
  },
  {
    name: "MySQL core forms (partial)",
    dialectId: 2,
    sql: "SELECT SQL_CALC_FOUND_ROWS id, name FROM people ORDER BY name LIMIT 5, 10;\nINSERT INTO people (id, name) VALUES (1, 'Ada') ON DUPLICATE KEY UPDATE name = VALUES(name);",
  },
  {
    name: "DDL and query",
    dialectId: 0,
    sql: "CREATE TABLE people (id INTEGER PRIMARY KEY, name TEXT NOT NULL);\nSELECT id, name FROM people WHERE id = 1;",
  },
];
