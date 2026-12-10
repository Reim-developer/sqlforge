#!/usr/bin/env python3
"""Seeded grammar-based SQL generator (sqlsmith-style).

Produces structurally plausible SQL statements: mostly
valid, with deliberate corruptions at a controlled rate.
Every statement carries a tag set naming the PostgreSQL
constructs it uses (empty for SQLite-core SQL), so the
differential harness can classify "sqlforge accepts,
SQLite rejects" verdicts by construction instead of by
regex.

Usage as a library:
    from gen_sql import Generator
    gen = Generator(seed=1)
    sql, tags = gen.statement()

Usage as a program (prints statements separated by --#):
    python3 tools/gen_sql.py --seed 1 --count 1000

The generator is deterministic per seed. Name resolution
is intentionally loose: verdict comparison only needs
parse-level agreement, and both oracles treat unknown
names as semantic (accepted) outcomes.
"""

import argparse
import random
import sys

TABLES = {
    "t": ["a", "b", "c", "d"],
    "u": ["x", "y"],
    "people": ["id", "name", "age", "salary"],
    "posts": ["id", "author_id", "title", "body"],
    "kv": ["k", "v"],
}
ALL_COLUMNS = sorted({c for cols in TABLES.values() for c in cols})
ALIASES = ["p", "q", "r", "s1", "sub", "w"]

SCALAR_FUNCS = [
    ("abs", 1), ("length", 1), ("lower", 1), ("upper", 1),
    ("hex", 1), ("typeof", 1), ("round", 1), ("round", 2),
    ("substr", 2), ("substr", 3), ("instr", 2), ("replace", 3),
    ("trim", 1), ("ltrim", 1), ("rtrim", 1), ("coalesce", 2),
    ("coalesce", 3), ("ifnull", 2), ("nullif", 2), ("max", 2),
    ("min", 2), ("printf", 2), ("date", 1), ("time", 1),
    ("datetime", 1), ("julianday", 1), ("strftime", 2),
    ("randomblob", 1), ("unicode", 1), ("char", 2),
    ("json_extract", 2), ("glob", 2), ("likelihood", 2),
    ("unlikely", 1), ("likely", 1), ("zeroblob", 1),
    ("quote", 1), ("sign", 1), ("soundex", 1),
]
AGG_FUNCS = [
    ("count", 1), ("sum", 1), ("avg", 1), ("total", 1),
    ("min", 1), ("max", 1), ("group_concat", 1),
    ("group_concat", 2), ("string_agg", 2),
]
WINDOW_FUNCS = [
    ("row_number", 0), ("rank", 0), ("dense_rank", 0),
    ("lag", 1), ("lead", 1), ("lag", 2), ("ntile", 1),
    ("first_value", 1), ("last_value", 1), ("nth_value", 2),
]
UNKNOWN_FUNCS = ["my_fn", "compute_x", "transform", "f"]
COLLATIONS = ["BINARY", "NOCASE", "RTRIM", "en_US", "C"]
TYPE_NAMES = [
    "INTEGER", "INT", "BIGINT", "SMALLINT", "TEXT", "VARCHAR(10)",
    "CHAR(3)", "REAL", "DOUBLE PRECISION", "FLOAT", "BLOB",
    "NUMERIC(10,2)", "DECIMAL", "BOOLEAN", "DATE", "DATETIME",
    "TIMESTAMP", "CLOB", "UNSIGNED BIG INT", "INT2", "INT8",
    "MEDIUMINT", "VARYING CHARACTER(20)", "NATIVE CHARACTER(5)",
    "MONEY", "UUID", "JSONB", "CUSTOMTYPE", "DOUBLE",
]
STRING_LITERALS = [
    "'abc'", "'x'", "'hello world'", "''", "'it''s'", "'a%b_c'",
    "'2020-01-01'", "'2024-12-31 23:59:59'", "'true'", "'0'",
    "'caf\\u00e9'", "'\\u4e2d\\u6587'", "'line\\nbreak'",
]
OPERATORS = [
    "+", "-", "*", "/", "%", "||", "=", "<>", "!=", "<", "<=",
    ">", ">=", "&", "|", "<<", ">>", "AND", "OR", "IS",
    "IS NOT", "IS DISTINCT FROM", "IS NOT DISTINCT FROM",
]
PG_OPERATORS = ["^", "~", "~*", "!~", "!~*", "@>", "<@", "?", "?|", "?&"]
KEYWORDS_POOL = [
    "SELECT", "FROM", "WHERE", "AND", "OR", "NOT", "NULL",
    "AS", "ON", "JOIN", "LEFT", "GROUP", "BY", "ORDER",
    "LIMIT", "IN", "EXISTS", "CASE", "WHEN", "THEN", "END",
]


class Generator:
    def __init__(self, seed: int, corrupt_rate: float = 0.04):
        self.rng = random.Random(seed)
        self.corrupt_rate = corrupt_rate
        self.counter = 0

    # -- helpers -------------------------------------------------

    def choice(self, seq):
        return self.rng.choice(seq)

    def chance(self, p: float) -> bool:
        return self.rng.random() < p

    def weighted(self, pairs):
        total = sum(w for _, w in pairs)
        r = self.rng.random() * total
        for item, w in pairs:
            r -= w
            if r <= 0:
                return item
        return pairs[-1][0]

    def maybe(self, p: float, text: str) -> str:
        return text if self.chance(p) else ""

    def table_name(self) -> str:
        return self.choice(list(TABLES))

    def column_ref(self):
        tags = set()
        col = self.choice(ALL_COLUMNS + ["zzz", "col1", "n"])
        r = self.rng.random()
        if r < 0.35:
            return f"{self.table_name()}.{col}", tags
        if r < 0.45:
            return f"{self.choice(ALIASES)}.{col}", tags
        if r < 0.5:
            return f'"{col}"', tags
        if r < 0.53:
            return f"[{col}]", tags
        if r < 0.56:
            return f"`{col}`", tags
        return col, tags

    def literal(self):
        r = self.rng.random()
        if r < 0.22:
            return str(self.rng.randint(-1000, 1000)), set()
        if r < 0.3:
            return self.choice(
                ["0", "1", "-1", "42", "0x1F", "0Xff", "9223372036854775807"]
            ), set()
        if r < 0.4:
            lit = self.choice(
                ["1.5", "0.25", "3.14159", "1e3", "2.5E-2", ".5", "5.", "1_000"]
            )
            return lit, ({"pg_numeric_underscore"} if "_" in lit else set())
        if r < 0.62:
            return self.choice(STRING_LITERALS), set()
        if r < 0.68:
            return self.choice(["NULL", "TRUE", "FALSE", "true", "false"]), set()
        if r < 0.73:
            return self.choice(
                ["X'00FF'", "x'deadbeef'", "X''", "X'0a0B'"]
            ), set()
        if r < 0.78:
            return self.choice(
                ["CURRENT_DATE", "CURRENT_TIME", "CURRENT_TIMESTAMP"]
            ), set()
        if r < 0.83:
            return self.choice(["?", "?1", "?42", ":name", "@p1", "$v"]), set()
        if r < 0.88:
            return self.choice(["E'a\\nb'", "E'\\t'", "E'x\\\\y'"]), {"pg_e_string"}
        if r < 0.92:
            return self.choice(["$$body$$", "$tag$x$tag$"]), {"pg_dollar_quote"}
        if r < 0.95:
            return self.choice(["B'0101'", "b'11'"]), {"pg_bit_string"}
        if r < 0.98:
            return self.choice(
                ["DATE '2020-01-01'", "TIMESTAMP '2020-01-01 10:00:00'", "TIME '10:00'"]
            ), {"pg_typed_literal"}
        return str(self.rng.randint(0, 10**6)), set()

    # -- expressions ---------------------------------------------

    def expr(self, depth: int = 0):
        if depth > 4 or self.chance(0.3):
            return self.leaf_expr()
        kind = self.weighted([
            ("binary", 26), ("unary", 6), ("func", 16),
            ("case", 6), ("cast", 6), ("paren", 8),
            ("in", 6), ("between", 4), ("like", 5),
            ("isnull", 4), ("exists", 3), ("scalar_subq", 3),
            ("collate", 2), ("agg", 6), ("window", 4),
            ("extract", 2), ("quantified", 2), ("array", 1),
            ("special_func", 3),
        ])
        fn = getattr(self, "expr_" + kind)
        return fn(depth)

    def leaf_expr(self):
        if self.chance(0.55):
            return self.column_ref()
        return self.literal()

    def expr_binary(self, depth):
        left, lt = self.expr(depth + 1)
        right, rt = self.expr(depth + 1)
        tags = lt | rt
        if self.chance(0.08):
            op = self.choice(PG_OPERATORS)
            tags.add("pg_operator")
        else:
            op = self.choice(OPERATORS)
        return f"{left} {op} {right}", tags

    def expr_unary(self, depth):
        e, tags = self.expr(depth + 1)
        return f"{self.choice(['-', '+', '~', 'NOT '])}{e}", tags

    def expr_paren(self, depth):
        e, tags = self.expr(depth + 1)
        return f"({e})", tags

    def func_args(self, n, depth):
        parts, tags = [], set()
        for _ in range(n):
            a, t = self.expr(depth + 1)
            parts.append(a)
            tags |= t
        return ", ".join(parts), tags

    def expr_func(self, depth):
        if self.chance(0.12):
            name = self.choice(UNKNOWN_FUNCS)
            n = self.rng.randint(0, 3)
        else:
            name, n = self.choice(SCALAR_FUNCS)
        args, tags = self.func_args(n, depth)
        if name == "count" and self.chance(0.1):
            return "count(*)", tags
        return f"{name}({args})", tags

    def expr_agg(self, depth):
        name, n = self.choice(AGG_FUNCS)
        tags = set()
        if name == "string_agg":
            tags.add("pg_string_agg")
        if name == "count" and self.chance(0.25):
            return "count(*)", tags
        distinct = "DISTINCT " if self.chance(0.2) else ""
        args, at = self.func_args(n, depth)
        tags |= at
        out = f"{name}({distinct}{args})"
        if self.chance(0.08):
            ob, ot = self.order_by(depth)
            tags |= ot
            out += f" WITHIN GROUP (ORDER BY {ob})"
            tags.add("pg_within_group")
        if self.chance(0.15):
            cond, ct = self.expr(depth + 1)
            tags |= ct
            out += f" FILTER (WHERE {cond})"
        return out, tags

    def expr_window(self, depth):
        tags = set()
        if self.chance(0.5):
            name, n = self.choice(WINDOW_FUNCS)
            args, at = self.func_args(n, depth)
            tags |= at
            call = f"{name}({args})"
        else:
            call, tags = self.expr_agg(depth)
        parts = []
        if self.chance(0.5):
            cols = ", ".join(self.column_ref()[0] for _ in range(self.rng.randint(1, 2)))
            parts.append(f"PARTITION BY {cols}")
        if self.chance(0.6):
            ob, ot = self.order_by(depth)
            tags |= ot
            parts.append(f"ORDER BY {ob}")
        if self.chance(0.3):
            unit = self.choice(["ROWS", "RANGE", "GROUPS"])
            bound = self.choice([
                "UNBOUNDED PRECEDING", "1 PRECEDING", "CURRENT ROW",
                "2 FOLLOWING", "UNBOUNDED FOLLOWING",
            ])
            if self.chance(0.5):
                parts.append(f"{unit} BETWEEN {bound} AND CURRENT ROW")
            else:
                parts.append(f"{unit} {bound}")
            if self.chance(0.2):
                parts.append(
                    "EXCLUDE " + self.choice(
                        ["CURRENT ROW", "GROUP", "TIES", "NO OTHERS"]
                    )
                )
        return f"{call} OVER ({' '.join(parts)})", tags

    def expr_case(self, depth):
        tags = set()
        parts = ["CASE"]
        if self.chance(0.4):
            base, bt = self.expr(depth + 1)
            tags |= bt
            parts.append(base)
        for _ in range(self.rng.randint(1, 3)):
            cond, ct = self.expr(depth + 1)
            val, vt = self.expr(depth + 1)
            tags |= ct | vt
            parts.append(f"WHEN {cond} THEN {val}")
        if self.chance(0.6):
            els, et = self.expr(depth + 1)
            tags |= et
            parts.append(f"ELSE {els}")
        parts.append("END")
        return " ".join(parts), tags

    def expr_cast(self, depth):
        e, tags = self.expr(depth + 1)
        ty = self.choice(TYPE_NAMES)
        if self.chance(0.25):
            tags.add("pg_cast_operator")
            return f"{e}::{ty}", tags
        return f"CAST({e} AS {ty})", tags

    def expr_in(self, depth):
        e, tags = self.expr(depth + 1)
        neg = "NOT " if self.chance(0.2) else ""
        if self.chance(0.4):
            q, qt = self.query(depth + 1)
            tags |= qt
            return f"{e} {neg}IN ({q})", tags
        items, it = self.func_args(self.rng.randint(1, 4), depth)
        tags |= it
        if self.chance(0.15):
            # Row-value IN.
            e2, et = self.expr(depth + 1)
            tags |= et
            return f"({e}, {e2}) {neg}IN (({items}), ({items}))", tags
        return f"{e} {neg}IN ({items})", tags

    def expr_between(self, depth):
        e, tags = self.expr(depth + 1)
        lo, lt = self.expr(depth + 1)
        hi, ht = self.expr(depth + 1)
        neg = "NOT " if self.chance(0.2) else ""
        return f"{e} {neg}BETWEEN {lo} AND {hi}", tags | lt | ht

    def expr_like(self, depth):
        e, tags = self.expr(depth + 1)
        pat, pt = self.expr(depth + 1)
        tags |= pt
        op = self.choice(["LIKE", "GLOB", "REGEXP", "MATCH", "ILIKE", "SIMILAR TO"])
        if op in ("ILIKE", "SIMILAR TO"):
            tags.add("pg_like_variant")
        neg = "NOT " if self.chance(0.15) else ""
        out = f"{e} {neg}{op} {pat}"
        if op == "LIKE" and self.chance(0.25):
            out += " ESCAPE '\\'"
        return out, tags

    def expr_isnull(self, depth):
        e, tags = self.expr(depth + 1)
        form = self.choice([
            "IS NULL", "IS NOT NULL", "ISNULL", "NOTNULL",
            "NOT NULL", "IS TRUE", "IS NOT TRUE", "IS FALSE",
            "IS NOT FALSE", "IS UNKNOWN",
        ])
        if form == "IS UNKNOWN":
            tags.add("pg_is_unknown")
        return f"{e} {form}", tags

    def expr_exists(self, depth):
        q, tags = self.query(depth + 1)
        return f"EXISTS ({q})", tags

    def expr_scalar_subq(self, depth):
        q, tags = self.query(depth + 1)
        return f"({q})", tags

    def expr_collate(self, depth):
        e, tags = self.expr(depth + 1)
        return f"{e} COLLATE {self.choice(COLLATIONS)}", tags

    def expr_extract(self, depth):
        e, tags = self.expr(depth + 1)
        field = self.choice(["YEAR", "MONTH", "DAY", "HOUR", "EPOCH", "DOW"])
        tags.add("pg_extract")
        return f"EXTRACT({field} FROM {e})", tags

    def expr_quantified(self, depth):
        e, tags = self.expr(depth + 1)
        q, qt = self.query(depth + 1)
        tags |= qt | {"pg_quantified"}
        op = self.choice(["=", "<>", "<", ">", "<=", ">="])
        quant = self.choice(["ANY", "ALL", "SOME"])
        return f"{e} {op} {quant} ({q})", tags

    def expr_array(self, depth):
        items, tags = self.func_args(self.rng.randint(1, 3), depth)
        tags.add("pg_array")
        if self.chance(0.3):
            e, et = self.expr(depth + 1)
            tags |= et
            return f"{e}[1]", tags
        return f"ARRAY[{items}]", tags

    def expr_special_func(self, depth):
        kind = self.choice(["substring", "trim", "position", "overlay"])
        e, tags = self.expr(depth + 1)
        tags.add("pg_special_func")
        if kind == "substring":
            return f"SUBSTRING({e} FROM 1 FOR 3)", tags
        if kind == "trim":
            mode = self.choice(["BOTH", "LEADING", "TRAILING"])
            return f"TRIM({mode} 'x' FROM {e})", tags
        if kind == "position":
            return f"POSITION('x' IN {e})", tags
        return f"OVERLAY({e} PLACING 'y' FROM 1 FOR 2)", tags

    # -- query pieces --------------------------------------------

    def select_item(self, depth):
        r = self.rng.random()
        if r < 0.08:
            return "*", set()
        if r < 0.13:
            return f"{self.table_name()}.*", set()
        e, tags = self.expr(depth)
        if self.chance(0.3):
            alias = self.choice(["v1", "val", "result", "x1", "total"])
            if self.chance(0.5):
                e += f" AS {alias}"
            else:
                e += f" {alias}"
        return e, tags

    def order_by(self, depth):
        parts, tags = [], set()
        for _ in range(self.rng.randint(1, 3)):
            if self.chance(0.15):
                item = str(self.rng.randint(1, 3))
            else:
                item, t = self.expr(depth + 1)
                tags |= t
            if self.chance(0.4):
                item += " " + self.choice(["ASC", "DESC"])
            if self.chance(0.2):
                item += " NULLS " + self.choice(["FIRST", "LAST"])
            parts.append(item)
        return ", ".join(parts), tags

    def table_primary(self, depth):
        r = self.rng.random()
        tags = set()
        if r < 0.55:
            out = self.table_name()
            if self.chance(0.1):
                out += " INDEXED BY idx1"
            elif self.chance(0.06):
                out += " NOT INDEXED"
        elif r < 0.75 and depth < 3:
            q, tags = self.query(depth + 1)
            out = f"({q})"
        elif r < 0.85:
            rows = []
            for _ in range(self.rng.randint(1, 3)):
                vals, vt = self.func_args(self.rng.randint(1, 3), depth)
                tags |= vt
                rows.append(f"({vals})")
            out = f"(VALUES {', '.join(rows)})"
        else:
            out = self.table_name()
        if self.chance(0.45):
            alias = self.choice(ALIASES)
            if self.chance(0.12):
                cols = ", ".join(
                    self.choice(ALL_COLUMNS) for _ in range(self.rng.randint(1, 2))
                )
                out += f" AS {alias} ({cols})"
                tags.add("pg_alias_columns")
            elif self.chance(0.5):
                out += f" AS {alias}"
            else:
                out += f" {alias}"
        return out, tags

    def from_clause(self, depth):
        out, tags = self.table_primary(depth)
        while self.chance(0.35):
            kind = self.choice([
                "JOIN", "INNER JOIN", "CROSS JOIN", "LEFT JOIN",
                "LEFT OUTER JOIN", "RIGHT JOIN", "FULL JOIN",
                "FULL OUTER JOIN", "NATURAL JOIN",
                "NATURAL LEFT JOIN", ",", "LATERAL JOIN",
            ])
            right, rt = self.table_primary(depth)
            tags |= rt
            if kind == ",":
                out += f", {right}"
                continue
            if kind == "LATERAL JOIN":
                tags.add("pg_lateral")
                kind = "JOIN LATERAL"
                # LATERAL precedes the right operand; rebuild.
                out += f" JOIN LATERAL {right}"
                if self.chance(0.7):
                    cond, ct = self.expr(depth + 1)
                    tags |= ct
                    out += f" ON {cond}"
                continue
            out += f" {kind} {right}"
            if "NATURAL" not in kind and kind != "CROSS JOIN":
                if self.chance(0.65):
                    cond, ct = self.expr(depth + 1)
                    tags |= ct
                    out += f" ON {cond}"
                elif self.chance(0.5):
                    cols = ", ".join(
                        self.choice(ALL_COLUMNS)
                        for _ in range(self.rng.randint(1, 2))
                    )
                    out += f" USING ({cols})"
        return out, tags

    def select_core(self, depth):
        tags = set()
        if self.chance(0.06):
            # VALUES as a query.
            rows = []
            for _ in range(self.rng.randint(1, 3)):
                vals, vt = self.func_args(self.rng.randint(1, 3), depth)
                tags |= vt
                rows.append(f"({vals})")
            return f"VALUES {', '.join(rows)}", tags
        if self.chance(0.03):
            tags.add("pg_table_command")
            return f"TABLE {self.table_name()}", tags
        parts = ["SELECT"]
        if self.chance(0.18):
            if self.chance(0.15):
                cols = ", ".join(
                    self.column_ref()[0] for _ in range(self.rng.randint(1, 2))
                )
                parts.append(f"DISTINCT ON ({cols})")
                tags.add("pg_distinct_on")
            else:
                parts.append("DISTINCT")
        elif self.chance(0.05):
            parts.append("ALL")
        items = []
        for _ in range(self.rng.randint(1, 4)):
            item, it = self.select_item(depth)
            items.append(item)
            tags |= it
        parts.append(", ".join(items))
        if self.chance(0.85):
            from_sql, ft = self.from_clause(depth)
            tags |= ft
            parts.append(f"FROM {from_sql}")
        if self.chance(0.5):
            cond, ct = self.expr(depth)
            tags |= ct
            parts.append(f"WHERE {cond}")
        if self.chance(0.25):
            if self.chance(0.1):
                gb = self.choice([
                    "ROLLUP (a, b)", "CUBE (a)", "GROUPING SETS ((a), (b))",
                ])
                tags.add("pg_grouping_sets")
            else:
                gb = ", ".join(
                    self.column_ref()[0] if self.chance(0.7) else str(self.rng.randint(1, 2))
                    for _ in range(self.rng.randint(1, 2))
                )
            parts.append(f"GROUP BY {gb}")
            if self.chance(0.4):
                cond, ct = self.expr(depth)
                tags |= ct
                parts.append(f"HAVING {cond}")
        if self.chance(0.12):
            parts.append("WINDOW w AS (PARTITION BY a ORDER BY b)")
        return " ".join(parts), tags

    def query(self, depth: int = 0, insert_source: bool = False):
        tags = set()
        prefix = ""
        if depth < 2 and self.chance(0.18):
            recursive = self.chance(0.25)
            ctes = []
            for i in range(self.rng.randint(1, 2)):
                name = f"cte{i}"
                cols = ""
                if self.chance(0.3):
                    cols = f" ({', '.join(self.choice(ALL_COLUMNS) for _ in range(2))})"
                mat = ""
                if self.chance(0.15):
                    mat = self.choice(["MATERIALIZED ", "NOT MATERIALIZED "])
                    tags.add("pg_materialized")
                if recursive and i == 0:
                    body = (
                        f"SELECT 1 AS n UNION ALL SELECT n + 1 FROM {name} WHERE n < 5"
                    )
                else:
                    body, bt = self.select_core(depth + 1)
                    tags |= bt
                ctes.append(f"{name}{cols} AS {mat}({body})")
            prefix = f"WITH {'RECURSIVE ' if recursive else ''}{', '.join(ctes)} "
        body, bt = self.select_core(depth)
        tags |= bt
        body_is_values = body.startswith("VALUES")
        values_operand = False
        set_ops = 0
        out = prefix + body
        while self.chance(0.16):
            set_ops += 1
            op = self.choice(["UNION", "UNION ALL", "INTERSECT", "EXCEPT", "UNION DISTINCT"])
            if op == "UNION DISTINCT":
                tags.add("pg_union_distinct")
            right, rt = self.select_core(depth + 1)
            tags |= rt
            if right.startswith("VALUES"):
                values_operand = True
            if self.chance(0.15):
                tags.add("pg_paren_set_operand")
                out = f"({out}) {op} ({right})"
            else:
                out = f"{out} {op} {right}"
        if self.chance(0.35) and not (
            insert_source and body_is_values and set_ops == 0
        ):
            ob, ot = self.order_by(depth)
            tags |= ot
            out += f" ORDER BY {ob}"
            if (body_is_values and set_ops == 0) or values_operand:
                tags.add("pg_values_order")
        if self.chance(0.3) and not (
            insert_source and body_is_values and set_ops == 0
        ):
            if (body_is_values and set_ops == 0) or values_operand:
                tags.add("pg_values_order")
            if self.chance(0.1):
                out += " LIMIT ALL"
                tags.add("pg_limit_all")
            else:
                out += f" LIMIT {self.rng.randint(1, 100)}"
            if self.chance(0.4):
                out += f" OFFSET {self.rng.randint(0, 50)}"
        return out, tags

    # -- DML ------------------------------------------------------

    def returning(self, depth):
        if not self.chance(0.3):
            return "", set()
        items = []
        tags = set()
        for _ in range(self.rng.randint(1, 3)):
            item, it = self.select_item(depth)
            items.append(item)
            tags |= it
        return f" RETURNING {', '.join(items)}", tags

    def insert_stmt(self):
        tags = set()
        table = self.table_name()
        cols = TABLES[table]
        verb = "INSERT"
        if self.chance(0.12):
            verb = "REPLACE"
        elif self.chance(0.25):
            verb = "INSERT OR " + self.choice(
                ["REPLACE", "IGNORE", "ABORT", "FAIL", "ROLLBACK"]
            )
        parts = [f"{verb} INTO {table}"]
        use_cols = self.chance(0.6)
        target_cols = cols
        if use_cols:
            target_cols = self.rng.sample(cols, self.rng.randint(1, len(cols)))
            parts.append(f"({', '.join(target_cols)})")
        r = self.rng.random()
        if r < 0.55:
            rows = []
            for _ in range(self.rng.randint(1, 3)):
                vals, vt = self.func_args(len(target_cols), 1)
                tags |= vt
                rows.append(f"({vals})")
            parts.append(f"VALUES {', '.join(rows)}")
        elif r < 0.65:
            parts.append("DEFAULT VALUES")
        else:
            q, qt = self.query(1, insert_source=True)
            tags |= qt
            parts.append(q)
        if verb == "INSERT" and self.chance(0.25):
            conflict_cols = ", ".join(
                self.rng.sample(cols, self.rng.randint(1, 2))
            )
            if self.chance(0.4):
                parts.append(f"ON CONFLICT ({conflict_cols}) DO NOTHING")
            else:
                sets = []
                for c in self.rng.sample(cols, self.rng.randint(1, 2)):
                    val, vt = self.expr(1)
                    tags |= vt
                    if self.chance(0.3):
                        val = f"excluded.{c}"
                    sets.append(f"{c} = {val}")
                parts.append(
                    f"ON CONFLICT ({conflict_cols}) DO UPDATE SET {', '.join(sets)}"
                )
                if self.chance(0.3):
                    cond, ct = self.expr(1)
                    tags |= ct
                    parts.append(f"WHERE {cond}")
        ret, rt = self.returning(1)
        tags |= rt
        return " ".join(parts) + ret, tags

    def update_stmt(self):
        tags = set()
        table = self.table_name()
        cols = TABLES[table]
        verb = "UPDATE"
        if self.chance(0.2):
            verb = "UPDATE OR " + self.choice(
                ["REPLACE", "IGNORE", "ABORT", "FAIL", "ROLLBACK"]
            )
        parts = [f"{verb} {table}"]
        if self.chance(0.15):
            parts.append(f"AS {self.choice(ALIASES)}")
        sets = []
        for c in self.rng.sample(cols, self.rng.randint(1, len(cols))):
            val, vt = self.expr(1)
            tags |= vt
            sets.append(f"{c} = {val}")
        parts.append(f"SET {', '.join(sets)}")
        if self.chance(0.15):
            from_sql, ft = self.from_clause(1)
            tags |= ft
            parts.append(f"FROM {from_sql}")
        if self.chance(0.6):
            cond, ct = self.expr(1)
            tags |= ct
            parts.append(f"WHERE {cond}")
        ret, rt = self.returning(1)
        tags |= rt
        return " ".join(parts) + ret, tags

    def delete_stmt(self):
        tags = set()
        table = self.table_name()
        parts = [f"DELETE FROM {table}"]
        if self.chance(0.12):
            parts.append(f"AS {self.choice(ALIASES)}")
        if self.chance(0.6):
            cond, ct = self.expr(1)
            tags |= ct
            parts.append(f"WHERE {cond}")
        ret, rt = self.returning(1)
        tags |= rt
        return " ".join(parts) + ret, tags

    # -- DDL ------------------------------------------------------

    def column_def(self, name):
        tags = set()
        parts = [name]
        if self.chance(0.85):
            parts.append(self.choice(TYPE_NAMES))
        while self.chance(0.35):
            kind = self.choice([
                "pk", "notnull", "unique", "check", "default",
                "references", "collate", "generated", "null",
            ])
            if kind == "pk":
                c = "PRIMARY KEY"
                if self.chance(0.3):
                    c += " " + self.choice(["ASC", "DESC"])
                if self.chance(0.2):
                    c += " ON CONFLICT " + self.choice(
                        ["REPLACE", "IGNORE", "ABORT", "FAIL", "ROLLBACK"]
                    )
                if self.chance(0.2):
                    c += " AUTOINCREMENT"
                parts.append(c)
            elif kind == "notnull":
                parts.append("NOT NULL")
            elif kind == "null":
                parts.append("NULL")
            elif kind == "unique":
                parts.append("UNIQUE")
            elif kind == "check":
                e, et = self.expr(1)
                tags |= et
                parts.append(f"CHECK ({e})")
            elif kind == "default":
                r = self.rng.random()
                if r < 0.4:
                    lit, lt = self.literal()
                    tags |= lt
                    parts.append(f"DEFAULT {lit}")
                elif r < 0.6:
                    parts.append("DEFAULT " + self.choice(
                        ["CURRENT_DATE", "CURRENT_TIME", "CURRENT_TIMESTAMP", "TRUE"]
                    ))
                else:
                    e, et = self.expr(1)
                    tags |= et
                    parts.append(f"DEFAULT ({e})")
            elif kind == "references":
                target = self.table_name()
                tcols = ", ".join(
                    self.rng.sample(TABLES[target], self.rng.randint(1, 2))
                )
                c = f"REFERENCES {target} ({tcols})"
                if self.chance(0.4):
                    c += " ON " + self.choice(["DELETE", "UPDATE"]) + " " + self.choice(
                        ["CASCADE", "SET NULL", "SET DEFAULT", "RESTRICT", "NO ACTION"]
                    )
                if self.chance(0.15):
                    c += " MATCH " + self.choice(["FULL", "PARTIAL", "SIMPLE"])
                parts.append(c)
            elif kind == "collate":
                parts.append(f"COLLATE {self.choice(COLLATIONS)}")
            elif kind == "generated":
                e, et = self.expr(1)
                tags |= et
                form = self.choice(["always", "short", "identity"])
                if form == "always":
                    parts.append(
                        f"GENERATED ALWAYS AS ({e}) " + self.choice(["STORED", "VIRTUAL", ""])
                    )
                elif form == "short":
                    parts.append(f"AS ({e}) " + self.choice(["STORED", "VIRTUAL", ""]))
                else:
                    tags.add("pg_identity")
                    parts.append(
                        "GENERATED " + self.choice(["ALWAYS", "BY DEFAULT"]) + " AS IDENTITY"
                    )
        return " ".join(p for p in parts if p), tags

    def create_table_stmt(self):
        tags = set()
        self.counter += 1
        name = f"gen_t{self.counter % 50}"
        temp = "TEMP " if self.chance(0.1) else ""
        ine = "IF NOT EXISTS " if self.chance(0.3) else ""
        if self.chance(0.12):
            q, qt = self.query(1, insert_source=True)
            tags |= qt
            cols = ""
            if self.chance(0.3):
                cols = f" ({', '.join(self.choice(ALL_COLUMNS) for _ in range(2))})"
                tags.add("pg_ctas_columns")
            return f"CREATE {temp}TABLE {ine}{name}{cols} AS {q}", tags
        items = []
        col_names = self.rng.sample(
            ["c1", "c2", "c3", "c4", "id", "val", "txt", "n"],
            self.rng.randint(1, 5),
        )
        for cn in col_names:
            cd, ct = self.column_def(cn)
            items.append(cd)
            tags |= ct
        if self.chance(0.3):
            kind = self.choice(["pk", "unique", "check", "fk"])
            prefix = ""
            if self.chance(0.3):
                prefix = f"CONSTRAINT c_{self.rng.randint(1, 9)} "
            if kind == "pk":
                items.append(f"{prefix}PRIMARY KEY ({', '.join(self.rng.sample(col_names, 1))})")
            elif kind == "unique":
                items.append(f"{prefix}UNIQUE ({', '.join(self.rng.sample(col_names, 1))})")
            elif kind == "check":
                e, et = self.expr(1)
                tags |= et
                items.append(f"{prefix}CHECK ({e})")
            else:
                target = self.table_name()
                items.append(
                    f"{prefix}FOREIGN KEY ({col_names[0]}) REFERENCES {target} ({TABLES[target][0]})"
                )
        options = []
        if self.chance(0.12):
            options.append("WITHOUT ROWID")
        if self.chance(0.12):
            options.append("STRICT")
        if self.chance(0.06):
            options.append("ON COMMIT " + self.choice(["DROP", "DELETE ROWS", "PRESERVE ROWS"]))
            tags.add("pg_on_commit")
        suffix = (" " + ", ".join(options)) if options else ""
        return f"CREATE {temp}TABLE {ine}{name} ({', '.join(items)}){suffix}", tags

    def create_index_stmt(self):
        tags = set()
        table = self.table_name()
        cols = []
        for _ in range(self.rng.randint(1, 3)):
            if self.chance(0.2):
                e, et = self.expr(1)
                tags |= et
                cols.append(f"({e})")
            else:
                c = self.choice(TABLES[table])
                if self.chance(0.2):
                    c += f" COLLATE {self.choice(COLLATIONS)}"
                if self.chance(0.25):
                    c += " " + self.choice(["ASC", "DESC"])
                if self.chance(0.1):
                    c += " NULLS " + self.choice(["FIRST", "LAST"])
                    tags.add("pg_index_nulls")
                cols.append(c)
        unique = "UNIQUE " if self.chance(0.25) else ""
        ine = "IF NOT EXISTS " if self.chance(0.3) else ""
        out = f"CREATE {unique}INDEX {ine}idx_{self.rng.randint(1, 999)} ON {table} ({', '.join(cols)})"
        if self.chance(0.25):
            cond, ct = self.expr(1)
            tags |= ct
            out += f" WHERE {cond}"
        return out, tags

    def create_view_stmt(self):
        q, tags = self.query(1)
        cols = ""
        if self.chance(0.2):
            cols = f" ({', '.join(self.choice(ALL_COLUMNS) for _ in range(2))})"
        ine = "IF NOT EXISTS " if self.chance(0.2) else ""
        return f"CREATE VIEW {ine}v_{self.rng.randint(1, 99)}{cols} AS {q}", tags

    def create_trigger_stmt(self):
        tags = set()
        table = self.table_name()
        timing = self.choice(["BEFORE", "AFTER", "INSTEAD OF", ""])
        event = self.choice(["INSERT", "DELETE", "UPDATE"])
        if event == "UPDATE" and self.chance(0.3):
            event += f" OF {self.choice(TABLES[table])}"
        parts = [f"CREATE TRIGGER trg_{self.rng.randint(1, 99)}"]
        if timing:
            parts.append(timing)
        parts.append(f"{event} ON {table}")
        if self.chance(0.3):
            parts.append("FOR EACH ROW")
        if self.chance(0.3):
            cond, ct = self.expr(1)
            tags |= ct
            parts.append(f"WHEN {cond}")
        body_stmt, bt = self.weighted_stmt(depth=2, kinds=["insert", "update", "delete", "select"])
        tags |= bt
        parts.append(f"BEGIN {body_stmt}; END")
        return " ".join(parts), tags

    def drop_stmt(self):
        tags = set()
        kind = self.choice(["TABLE", "INDEX", "VIEW", "TRIGGER"])
        ie = "IF EXISTS " if self.chance(0.4) else ""
        name_list = [self.table_name() for _ in range(self.rng.randint(1, 2))]
        if len(name_list) > 1:
            tags.add("pg_drop_multi")
        names = ", ".join(name_list)
        out = f"DROP {kind} {ie}{names}"
        if self.chance(0.1):
            out += " " + self.choice(["CASCADE", "RESTRICT"])
            tags.add("pg_drop_behavior")
        return out, tags

    def alter_stmt(self):
        tags = set()
        table = self.table_name()
        kind = self.choice(["rename_table", "rename_col", "add_col", "drop_col"])
        if kind == "rename_table":
            return f"ALTER TABLE {table} RENAME TO {table}_r{self.rng.randint(1, 99)}", tags
        if kind == "rename_col":
            col = self.choice(TABLES[table])
            if self.chance(0.5):
                return f"ALTER TABLE {table} RENAME COLUMN {col} TO {col}_r", tags
            return f"ALTER TABLE {table} RENAME {col} TO {col}_r", tags
        if kind == "add_col":
            cd, ct = self.column_def("newcol")
            tags |= ct
            return f"ALTER TABLE {table} ADD COLUMN {cd}", tags
        col = self.choice(TABLES[table])
        return f"ALTER TABLE {table} DROP COLUMN {col}", tags

    def txn_stmt(self):
        kind = self.choice([
            "begin", "commit", "rollback", "savepoint", "release",
            "rollback_to", "pragma", "vacuum", "analyze", "reindex",
        ])
        if kind == "begin":
            mode = self.choice(["", " DEFERRED", " IMMEDIATE", " EXCLUSIVE"])
            return f"BEGIN{mode}", set()
        if kind == "commit":
            return self.choice(["COMMIT", "END", "COMMIT TRANSACTION"]), set()
        if kind == "rollback":
            return "ROLLBACK", set()
        if kind == "savepoint":
            return f"SAVEPOINT sp{self.rng.randint(1, 9)}", set()
        if kind == "release":
            return f"RELEASE sp{self.rng.randint(1, 9)}", set()
        if kind == "rollback_to":
            return f"ROLLBACK TO sp{self.rng.randint(1, 9)}", set()
        if kind == "pragma":
            name = self.choice(["foreign_keys", "journal_mode", "user_version", "table_info"])
            if self.chance(0.5):
                return f"PRAGMA {name} = {self.choice(['ON', 'OFF', 'WAL', '1'])}", set()
            return f"PRAGMA {name}({self.table_name()})", set()
        if kind == "vacuum":
            return "VACUUM", set()
        if kind == "analyze":
            return f"ANALYZE {self.table_name()}", set()
        return f"REINDEX {self.table_name()}", set()

    # -- top level --------------------------------------------------

    def weighted_stmt(self, depth=0, kinds=None):
        table = [
            ("select", 50), ("insert", 12), ("update", 8),
            ("delete", 6), ("create_table", 6), ("create_index", 3),
            ("create_view", 2), ("create_trigger", 2), ("drop", 2),
            ("alter", 3), ("txn", 4), ("explain", 2),
        ]
        if kinds:
            table = [(k, w) for k, w in table if k in kinds]
        kind = self.weighted(table)
        if kind == "select":
            return self.query(depth)
        if kind == "insert":
            return self.insert_stmt()
        if kind == "update":
            return self.update_stmt()
        if kind == "delete":
            return self.delete_stmt()
        if kind == "create_table":
            return self.create_table_stmt()
        if kind == "create_index":
            return self.create_index_stmt()
        if kind == "create_view":
            return self.create_view_stmt()
        if kind == "create_trigger":
            return self.create_trigger_stmt()
        if kind == "drop":
            return self.drop_stmt()
        if kind == "alter":
            return self.alter_stmt()
        if kind == "txn":
            return self.txn_stmt()
        inner, tags = self.weighted_stmt(depth + 1, kinds=["select", "insert", "update", "delete"])
        qp = "QUERY PLAN " if self.chance(0.3) else ""
        return f"EXPLAIN {qp}{inner}", tags

    def corrupt(self, sql: str) -> str:
        tokens = sql.split(" ")
        if len(tokens) < 3:
            return sql
        op = self.choice([
            "delete", "duplicate", "swap", "truncate",
            "insert_token", "replace_op", "drop_paren",
        ])
        i = self.rng.randrange(len(tokens))
        if op == "delete":
            tokens.pop(i)
        elif op == "duplicate":
            tokens.insert(i, tokens[i])
        elif op == "swap" and i + 1 < len(tokens):
            tokens[i], tokens[i + 1] = tokens[i + 1], tokens[i]
        elif op == "truncate":
            tokens = tokens[: max(1, i)]
        elif op == "insert_token":
            tokens.insert(i, self.choice(KEYWORDS_POOL + ["(", ")", ",", "*", "'x'"]))
        elif op == "replace_op":
            tokens[i] = self.choice(["=", "<>", "||", "+", "AND", "OR", "IS"])
        elif op == "drop_paren":
            joined = " ".join(tokens)
            if ")" in joined:
                idx = joined.rindex(")")
                joined = joined[:idx] + joined[idx + 1 :]
                return joined
            return sql
        return " ".join(tokens)

    def statement(self):
        sql, tags = self.weighted_stmt()
        if self.chance(self.corrupt_rate):
            sql = self.corrupt(sql)
            tags = set(tags) | {"corrupted"}
        return sql, tags


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--seed", type=int, default=1)
    parser.add_argument("--count", type=int, default=1000)
    parser.add_argument("--corrupt-rate", type=float, default=0.04)
    args = parser.parse_args()
    gen = Generator(args.seed, args.corrupt_rate)
    out = sys.stdout
    for _ in range(args.count):
        sql, _tags = gen.statement()
        out.write("--#\n")
        out.write(sql + "\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
