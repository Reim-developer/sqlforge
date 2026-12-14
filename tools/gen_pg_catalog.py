#!/usr/bin/env python3
"""Generate src/schema/pg_catalog.zig from a PostgreSQL oracle.

The schema checker models the pg_catalog function, type, and
collation sets of PostgreSQL 19.0. This script reads them from
a running server (pg_proc, pg_aggregate, pg_type,
pg_collation, pg_class relation names for
pg_catalog and information_schema, pg_operator,
pg_cast, pg_settings, pg_roles, pg_language, and
pg_am) and emits the committed Zig table with a
provenance header. Regenerate only against the stated
version; the checker verdicts are differential-tested against
that oracle.

Usage:
    uv run --python 3.12 --with 'psycopg[binary]' \
        python3 tools/gen_pg_catalog.py [--dsn DSN]

Connection: --dsn or SQLFORGE_PG_DSN; there is no
implicit default.
"""

import argparse
import os
import sys

import psycopg

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from oracle_env import env_default, require  # noqa: E402
OUT = os.path.join(
    os.path.dirname(os.path.abspath(__file__)),
    "..",
    "src",
    "schema",
    "pg_catalog.zig",
)

# Type name (pg_type.typname) -> checker type class. Types not
# listed map to `any`: valid PostgreSQL types whose operator
# and cast surface the class lattice does not model.
TYPE_CLASS = {
    "int2": "integer",
    "int4": "integer",
    "int8": "integer",
    "oid": "integer",
    "xid": "integer",
    "cid": "integer",
    "float4": "real",
    "float8": "real",
    "numeric": "numeric",
    "money": "money",
    "bool": "boolean",
    "text": "text",
    "varchar": "text",
    "bpchar": "text",
    "name": "text",
    "char": "text",
    "bytea": "blob",
    "date": "datetime",
    "time": "datetime",
    "timetz": "datetime",
    "timestamp": "datetime",
    "timestamptz": "datetime",
    "interval": "interval",
    "json": "json",
    "jsonb": "json",
    "uuid": "uuid",
}

# Pseudo-types whose values flow through anyelement-style
# resolution; mapped by argument position at call sites.
ANYELEMENT = {"any", "anyelement", "anycompatible", "anynonarray", "anycompatiblenonarray"}


def zig_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def class_of(typname):
    """Return (class, element_class) for a pg_type name.

    Unmodeled concrete types map to `other`, never `any`:
    a parameter of an unmodeled type must not match every
    argument. Only true polymorphic element types are `any`.
    """
    if typname.startswith("_"):
        elem = TYPE_CLASS.get(typname[1:], "other")
        return ("array", elem)
    if typname in ("anyarray", "anycompatiblearray"):
        return ("array", "any")
    if typname in ANYELEMENT:
        return ("any", "any")
    if typname in ("trigger", "event_trigger"):
        return ("other", "any")
    if typname == "void":
        return ("any", "any")
    return (TYPE_CLASS.get(typname, "other"), "any")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--dsn", default=env_default("SQLFORGE_PG_DSN"))
    args = parser.parse_args()
    dsn = require(parser, args.dsn, "--dsn", "SQLFORGE_PG_DSN")
    conn = psycopg.connect(dsn)
    version = conn.execute("show server_version").fetchone()[0]
    if isinstance(version, bytes):
        version = version.decode()
    if not version.startswith("19.0"):
        sys.exit(f"oracle is PostgreSQL {version}; catalog scope is 19.0")

    # -- types ---------------------------------------------------
    type_rows = conn.execute(
        """
        select t.typname, t.typtype, t.typlen, t.typbyval,
               t.typalign, t.typstorage
        from pg_type t
        join pg_namespace n on n.oid = t.typnamespace
        where n.nspname = 'pg_catalog'
          and t.typname not like '\\_%'
        order by t.typname
        """
    ).fetchall()
    type_rows = [tuple(v.decode() if isinstance(v, bytes) else v for v in r) for r in type_rows]
    types = []
    for typname, typtype, typlen, typbyval, typalign, typstorage in type_rows:
        cls, _ = class_of(typname)
        pseudo = "true" if typtype == "p" else "false"
        types.append((typname, cls, pseudo, typlen,
                      "true" if typbyval else "false",
                      typalign, typstorage))

    # -- type support functions ----------------------------------
    # Catalog functions whose exact signature a base-type
    # definition can name in its TYPMOD_IN, TYPMOD_OUT,
    # ANALYZE, and SUBSCRIPT options. The callable table
    # below carries classes, not exact argument types, and
    # excludes internal signatures, so these name sets are
    # emitted separately.
    def support_names(argtypes, rettype):
        rows = conn.execute(
            """
            select p.proname
            from pg_proc p
            join pg_namespace n on n.oid = p.pronamespace
            where n.nspname = 'pg_catalog'
              and p.proargtypes::text = %s
              and p.prorettype = %s::regtype
            order by p.proname
            """,
            (argtypes, rettype),
        ).fetchall()
        return [r[0].decode() if isinstance(r[0], bytes) else r[0]
                for r in rows]

    # Argument type oids: cstring[] is 1263, int4 is 23,
    # internal is 2281.
    typmod_in_functions = support_names("1263", "int4")
    typmod_out_functions = support_names("23", "cstring")
    analyze_functions = support_names("2281", "bool")
    subscript_functions = support_names("2281", "internal")

    # -- collations ----------------------------------------------
    collations = [
        r[0]
        for r in conn.execute(
            """
            select c.collname
            from pg_collation c
            join pg_namespace n on n.oid = c.collnamespace
            where n.nspname = 'pg_catalog'
            order by c.collname
            """
        ).fetchall()
    ]
    collations = [c.decode() if isinstance(c, bytes) else c for c in collations]

    # -- catalog relations ---------------------------------------
    relations = {}
    for schema in ("pg_catalog", "information_schema"):
        rows = conn.execute(
            """
            select c.relname
            from pg_class c
            join pg_namespace n on n.oid = c.relnamespace
            where n.nspname = %s
            order by c.relname
            """,
            (schema,),
        ).fetchall()
        relations[schema] = [
            r[0].decode() if isinstance(r[0], bytes) else r[0] for r in rows
        ]

    # -- functions -----------------------------------------------
    # IN argument types in declaration order. proargtypes holds
    # only IN args; proallargtypes/proargmodes cover OUT and
    # TABLE results. Variadic last arg is an array type whose
    # element is the repeated parameter.
    fn_rows = conn.execute(
        """
        select p.proname,
               p.prokind,
               p.provolatile,
               p.proisstrict,
               p.proretset,
               p.pronargdefaults,
               p.provariadic <> 0,
               rt.typname,
               coalesce((
                   select array_agg(at.typname order by x.ord)
                   from unnest(p.proargtypes) with ordinality as x(oid, ord)
                   join pg_type at on at.oid = x.oid
               ), '{}'),
               p.proargnames,
               p.proargmodes,
               (select a.aggkind from pg_aggregate a
                 where a.aggfnoid = p.oid)
        from pg_proc p
        join pg_namespace n on n.oid = p.pronamespace
        join pg_type rt on rt.oid = p.prorettype
        where n.nspname = 'pg_catalog'
        order by p.proname, p.oid
        """
    ).fetchall()
    def dec(v):
        if isinstance(v, bytes):
            return v.decode()
        if isinstance(v, list):
            return [dec(x) for x in v]
        return v
    fn_rows = [tuple(dec(v) for v in r) for r in fn_rows]

    fns = []
    skipped_internal = 0
    for (name, prokind, volatile, strict, retset, ndefaults,
         variadic, rettype, argtypes, argnames, argmodes,
         aggkind) in fn_rows:
        argtypes = list(argtypes or [])
        if "internal" in argtypes or rettype == "internal":
            # Not callable from SQL; excluding the signature
            # makes unknown-function rejection correct.
            skipped_internal += 1
            continue
        if prokind == "a":
            kind = "hypothetical" if aggkind == "h" else "ordered_set" if aggkind == "o" else "aggregate"
        elif prokind == "w":
            kind = "window"
        else:
            kind = "normal"

        # Fixed parameters and the variadic element class.
        fixed = argtypes
        variadic_elem = None
        if variadic and argtypes:
            fixed = argtypes[:-1]
            last = argtypes[-1]
            if last.startswith("_"):
                variadic_elem = class_of(last[1:])[0]
            elif last in ("anyarray", "anycompatiblearray"):
                variadic_elem = "any"
            elif last in ANYELEMENT:
                variadic_elem = "any"
            else:
                variadic_elem = "other"
        arg_classes = []
        arg_elems = []
        for t in fixed:
            cls, elem = class_of(t)
            arg_classes.append(cls)
            arg_elems.append(elem)

        # Return shape.
        if rettype in ANYELEMENT:
            ret = "first_arg"
            ret_class, ret_elem = "any", "any"
        elif rettype in ("anyarray", "anycompatiblearray"):
            ret = "array_of_first"
            ret_class, ret_elem = "array", "any"
        else:
            ret = "fixed"
            ret_class, ret_elem = class_of(rettype)

        # IN argument names, for named notation. proargnames
        # covers all args; proargmodes marks IN/OUT/INOUT/
        # VARIADIC/TABLE. Without modes every arg is IN.
        names = []
        if argnames:
            modes = list(argmodes) if argmodes else ["i"] * len(argnames)
            for aname, mode in zip(argnames, modes):
                if mode in ("i", "b", "v"):
                    names.append(aname or "")
        # Names must cover fixed + variadic positions.
        want = len(fixed) + (1 if variadic else 0)
        if len(names) != want:
            names = [""] * want

        min_args = len(fixed) - (ndefaults or 0)
        if variadic:
            min_args = len(fixed)
        if kind == "ordered_set" and fixed:
            # The last listed parameter is the aggregated
            # (WITHIN GROUP ORDER BY) type, not a direct
            # argument.
            min_args = len(fixed) - 1 - (ndefaults or 0)
        vol = {"i": "immutable", "s": "stable", "v": "volatile"}[volatile]
        fns.append({
            "name": name,
            "kind": kind,
            "volatility": vol,
            "strict": bool(strict),
            "ret_set": bool(retset),
            "min_args": min_args,
            "arg_classes": arg_classes,
            "arg_elems": arg_elems,
            "arg_names": names,
            "variadic_elem": variadic_elem,
            "ret": ret,
            "ret_class": ret_class,
            "ret_elem": ret_elem,
        })

    # -- operators, casts, settings, roles, languages, methods ---
    def dec_rows(rows):
        return [tuple(v.decode() if isinstance(v, bytes) else v for v in r) for r in rows]

    operators = dec_rows(conn.execute(
        """
        select o.oprname,
               coalesce(lt.typname, ''),
               coalesce(rt.typname, '')
        from pg_operator o
        join pg_namespace n on n.oid = o.oprnamespace
        left join pg_type lt on lt.oid = o.oprleft
        left join pg_type rt on rt.oid = o.oprright
        where n.nspname = 'pg_catalog'
        order by o.oprname, 2, 3
        """
    ).fetchall())
    casts = dec_rows(conn.execute(
        """
        select st.typname, tt.typname
        from pg_cast c
        join pg_type st on st.oid = c.castsource
        join pg_type tt on tt.oid = c.casttarget
        order by 1, 2
        """
    ).fetchall())
    # The emitted tables are binary-searched by byte
    # order; sort here so the invariant does not rest
    # on the oracle database collation.
    operators.sort()
    casts.sort()
    settings = dec_rows(conn.execute(
        "select name, context from pg_settings order by name"
    ).fetchall())
    roles = [r[0] for r in dec_rows(conn.execute(
        "select rolname from pg_roles order by rolname"
    ).fetchall())]
    languages = [r[0] for r in dec_rows(conn.execute(
        "select lanname from pg_language order by lanname"
    ).fetchall())]
    access_methods = [r[0] for r in dec_rows(conn.execute(
        "select amname from pg_am order by amname"
    ).fetchall())]

    # -- emit -----------------------------------------------------
    lines = []
    lines.append("//! Generated PostgreSQL catalog tables. Do not edit.")
    lines.append("//!")
    lines.append("//! Provenance: generated by tools/gen_pg_catalog.py")
    # server_version may carry a packaging suffix
    # ("19.0 (Ubuntu ...)"); the provenance is the
    # upstream version alone.
    lines.append(
        f"//! from a PostgreSQL {version.split()[0]} oracle, reading"
    )
    lines.append("//! pg_proc, pg_aggregate, pg_type, pg_collation,")
    lines.append("//! pg_class relation names, pg_operator, pg_cast,")
    lines.append("//! pg_settings, pg_roles, pg_language, and pg_am")
    lines.append("//! for the pg_catalog schema. The schema checker's")
    lines.append("//! PostgreSQL catalog scope is exactly this set:")
    lines.append("//! pg_catalog functions, types, and collations of")
    lines.append("//! PostgreSQL 19.0. Signatures taking or returning")
    lines.append("//! the internal pseudo-type are excluded because")
    lines.append("//! they are not callable from SQL. Collations are")
    lines.append("//! the set present in the oracle database; other")
    lines.append("//! encodings and locales provide further names.")
    lines.append("")
    lines.append('const dialect = @import("dialect.zig");')
    lines.append("")
    lines.append("/// The checker type class of a catalog type.")
    lines.append("pub const TypeClass = dialect.TypeClass;")
    lines.append("")
    lines.append("/// One pg_catalog type.")
    lines.append("pub const PgType = struct {")
    lines.append("    name: []const u8,")
    lines.append("    class: TypeClass,")
    lines.append("    /// Pseudo-types cannot be column types.")
    lines.append("    pseudo: bool,")
    lines.append("    /// Internal length: -1 is variable, -2 is")
    lines.append("    /// a null-terminated string.")
    lines.append("    internal_length: i16,")
    lines.append("    /// Passed by value.")
    lines.append("    passed_by_value: bool,")
    lines.append("    /// Alignment: c, s, i, or d.")
    lines.append("    alignment: u8,")
    lines.append("    /// Storage: p, e, x, or m.")
    lines.append("    storage: u8,")
    lines.append("};")
    lines.append("")
    lines.append("/// Every pg_catalog type, sorted by name. Array")
    lines.append("/// types (leading underscore) are omitted; an")
    lines.append("/// array of a listed type is class array.")
    lines.append("pub const types = [_]PgType{")
    for name, cls, pseudo, typlen, typbyval, typalign, typstorage in types:
        lines.append(
            f"    .{{ .name = {zig_str(name)}, .class = .{cls}, "
            f".pseudo = {pseudo}, .internal_length = {typlen}, "
            f".passed_by_value = {typbyval}, "
            f".alignment = '{typalign}', .storage = '{typstorage}' }},"
        )
    lines.append("};")
    lines.append("")
    for const_name, doc, names in (
        ("typmod_in_functions",
         "Catalog TYPMOD_IN functions: cstring[] to integer.",
         typmod_in_functions),
        ("typmod_out_functions",
         "Catalog TYPMOD_OUT functions: integer to cstring.",
         typmod_out_functions),
        ("analyze_functions",
         "Catalog ANALYZE functions: internal to boolean.",
         analyze_functions),
        ("subscript_functions",
         "Catalog SUBSCRIPT functions: internal to internal.",
         subscript_functions),
    ):
        lines.append(f"/// {doc}")
        lines.append(f"pub const {const_name} = [_][]const u8{{")
        for name in names:
            lines.append(f"    {zig_str(name)},")
        lines.append("};")
        lines.append("")
    lines.append("/// Every pg_catalog collation name in the oracle")
    lines.append("/// database, sorted.")
    lines.append("pub const collations = [_][]const u8{")
    for c in collations:
        lines.append(f"    {zig_str(c)},")
    lines.append("};")
    lines.append("")
    for schema in ("pg_catalog", "information_schema"):
        lines.append(f"/// Every {schema} relation name, sorted.")
        lines.append(f"pub const {schema}_relations = [_][]const u8{{")
        for name in relations[schema]:
            lines.append(f"    {zig_str(name)},")
        lines.append("};")
        lines.append("")
    lines.append("/// Function volatility, for determinism checks.")
    lines.append("pub const Volatility = enum { immutable, stable, @\"volatile\" };")
    lines.append("")
    lines.append("/// The callable shape of a catalog function.")
    lines.append("pub const FnKind = enum { normal, aggregate, ordered_set, hypothetical, window };")
    lines.append("")
    lines.append("/// How a catalog function's return class is known.")
    lines.append("pub const RetKind = enum {")
    lines.append("    /// `ret_class` (and `ret_element`) as listed.")
    lines.append("    fixed,")
    lines.append("    /// The class of the first argument")
    lines.append("    /// (anyelement and friends).")
    lines.append("    first_arg,")
    lines.append("    /// An array of the first argument's class.")
    lines.append("    array_of_first,")
    lines.append("};")
    lines.append("")
    lines.append("/// One pg_catalog function signature. Overloads")
    lines.append("/// share a name; the table is sorted by name so")
    lines.append("/// candidates form one run.")
    lines.append("pub const PgFn = struct {")
    lines.append("    name: []const u8,")
    lines.append("    kind: FnKind,")
    lines.append("    volatility: Volatility,")
    lines.append("    /// Strict functions return NULL on NULL input.")
    lines.append("    strict: bool,")
    lines.append("    /// True for set-returning functions.")
    lines.append("    ret_set: bool,")
    lines.append("    /// Fewest arguments, after defaults. For a")
    lines.append("    /// variadic function this counts the fixed")
    lines.append("    /// parameters only.")
    lines.append("    min_args: u8,")
    lines.append("    /// Fixed parameter classes, in order. The")
    lines.append("    /// variadic parameter is not listed here.")
    lines.append("    arg_classes: []const TypeClass,")
    lines.append("    /// Element classes parallel to `arg_classes`")
    lines.append("    /// for array parameters.")
    lines.append("    arg_elements: []const TypeClass,")
    lines.append("    /// IN parameter names for named notation,")
    lines.append("    /// covering fixed parameters and then the")
    lines.append("    /// variadic parameter when present. Empty")
    lines.append("    /// strings are unnamed parameters.")
    lines.append("    arg_names: []const []const u8,")
    lines.append("    /// Element class of the variadic parameter,")
    lines.append("    /// or null when the function is not variadic.")
    lines.append("    variadic_element: ?TypeClass,")
    lines.append("    ret: RetKind,")
    lines.append("    ret_class: TypeClass,")
    lines.append("    ret_element: TypeClass,")
    lines.append("};")
    lines.append("")
    lines.append("/// Every callable pg_catalog function signature")
    lines.append("/// of PostgreSQL 19.0, sorted by name.")
    lines.append("pub const functions = [_]PgFn{")
    for fn in fns:
        arg_classes = ", ".join(f".{c}" for c in fn["arg_classes"])
        arg_elems = ", ".join(f".{c}" for c in fn["arg_elems"])
        arg_names = ", ".join(zig_str(n) for n in fn["arg_names"])
        variadic = (
            f".{fn['variadic_elem']}" if fn["variadic_elem"] else "null"
        )
        lines.append(
            "    .{ "
            f".name = {zig_str(fn['name'])}, "
            f".kind = .{fn['kind']}, "
            f".volatility = .{fn['volatility'] if fn['volatility'] != 'volatile' else '@\"volatile\"'}, "
            f".strict = {'true' if fn['strict'] else 'false'}, "
            f".ret_set = {'true' if fn['ret_set'] else 'false'}, "
            f".min_args = {fn['min_args']}, "
            f".arg_classes = &.{{{arg_classes}}}, "
            f".arg_elements = &.{{{arg_elems}}}, "
            f".arg_names = &.{{{arg_names}}}, "
            f".variadic_element = {variadic}, "
            f".ret = .{fn['ret']}, "
            f".ret_class = .{fn['ret_class']}, "
            f".ret_element = .{fn['ret_elem']} "
            "},"
        )
    lines.append("};")
    lines.append("")
    lines.append("/// One pg_catalog operator signature. An empty")
    lines.append("/// operand type is the absent side of a prefix")
    lines.append("/// operator; type names are internal pg_type")
    lines.append("/// names (array types keep the leading")
    lines.append("/// underscore).")
    lines.append("pub const PgOperator = struct {")
    lines.append("    name: []const u8,")
    lines.append("    left: []const u8,")
    lines.append("    right: []const u8,")
    lines.append("};")
    lines.append("")
    lines.append("/// Every pg_catalog operator signature of")
    lines.append("/// PostgreSQL 19.0, sorted by name and operand")
    lines.append("/// types.")
    lines.append("pub const operators = [_]PgOperator{")
    for name, left, right in operators:
        lines.append(
            f"    .{{ .name = {zig_str(name)}, .left = {zig_str(left)}, "
            f".right = {zig_str(right)} }},"
        )
    lines.append("};")
    lines.append("")
    lines.append("/// One catalog cast: internal source and target")
    lines.append("/// pg_type names.")
    lines.append("pub const PgCast = struct {")
    lines.append("    source: []const u8,")
    lines.append("    target: []const u8,")
    lines.append("};")
    lines.append("")
    lines.append("/// Every catalog cast of PostgreSQL 19.0, sorted")
    lines.append("/// by source and target type.")
    lines.append("pub const casts = [_]PgCast{")
    for source, target in casts:
        lines.append(
            f"    .{{ .source = {zig_str(source)}, "
            f".target = {zig_str(target)} }},"
        )
    lines.append("};")
    lines.append("")
    lines.append("/// When a configuration parameter may change")
    lines.append("/// (pg_settings.context).")
    lines.append("pub const SettingContext = enum {")
    lines.append("    internal,")
    lines.append("    postmaster,")
    lines.append("    sighup,")
    lines.append("    superuser_backend,")
    lines.append("    backend,")
    lines.append("    superuser,")
    lines.append("    user,")
    lines.append("};")
    lines.append("")
    lines.append("/// One configuration parameter.")
    lines.append("pub const PgSetting = struct {")
    lines.append("    name: []const u8,")
    lines.append("    context: SettingContext,")
    lines.append("};")
    lines.append("")
    lines.append("/// Every configuration parameter of PostgreSQL")
    lines.append("/// 19.0 with no extension loaded, sorted by name.")
    lines.append("/// Extension parameters are dotted names and")
    lines.append("/// follow the custom-variable-class rule.")
    lines.append("pub const settings = [_]PgSetting{")
    for name, context in settings:
        lines.append(
            f"    .{{ .name = {zig_str(name)}, "
            f".context = .{context.replace('-', '_')} }},"
        )
    lines.append("};")
    lines.append("")
    for label, names, doc in (
        ("roles", roles, "The bootstrap superuser and the predefined roles"),
        ("languages", languages, "The procedural languages of a fresh database"),
        ("access_methods", access_methods, "The access methods of a fresh database"),
    ):
        lines.append(f"/// {doc}, sorted.")
        lines.append(f"pub const {label} = [_][]const u8{{")
        for name in names:
            lines.append(f"    {zig_str(name)},")
        lines.append("};")
        lines.append("")
    lines.append("const std = @import(\"std\");")
    lines.append("")
    lines.append("/// Look up a pg_catalog type by its internal name")
    lines.append("/// (lowercase, as written unquoted).")
    lines.append("pub fn lookupType(name: []const u8) ?PgType {")
    lines.append("    var lo: usize = 0;")
    lines.append("    var hi: usize = types.len;")
    lines.append("    while (lo < hi) {")
    lines.append("        const mid = lo + (hi - lo) / 2;")
    lines.append("        switch (std.mem.order(u8, name, types[mid].name)) {")
    lines.append("            .lt => hi = mid,")
    lines.append("            .gt => lo = mid + 1,")
    lines.append("            .eq => return types[mid],")
    lines.append("        }")
    lines.append("    }")
    lines.append("    return null;")
    lines.append("}")
    lines.append("")
    lines.append("/// The run of signatures with this name, possibly")
    lines.append("/// empty. Binary search keeps comptime checking")
    lines.append("/// inside its evaluation quota.")
    lines.append("pub fn lookupFunctions(name: []const u8) []const PgFn {")
    lines.append("    var lo: usize = 0;")
    lines.append("    var hi: usize = functions.len;")
    lines.append("    while (lo < hi) {")
    lines.append("        const mid = lo + (hi - lo) / 2;")
    lines.append("        if (std.mem.order(u8, functions[mid].name, name) == .lt) {")
    lines.append("            lo = mid + 1;")
    lines.append("        } else {")
    lines.append("            hi = mid;")
    lines.append("        }")
    lines.append("    }")
    lines.append("    var end = lo;")
    lines.append("    while (end < functions.len and")
    lines.append("        std.mem.eql(u8, functions[end].name, name)) : (end += 1)")
    lines.append("    {}")
    lines.append("    return functions[lo..end];")
    lines.append("}")
    lines.append("")
    lines.append("/// True when `name` is a relation of the")
    lines.append("/// catalog schema `schema` (pg_catalog or")
    lines.append("/// information_schema).")
    lines.append("pub fn lookupRelation(schema: []const u8, name: []const u8) bool {")
    lines.append("    const names: []const []const u8 =")
    lines.append("        if (std.mem.eql(u8, schema, \"pg_catalog\"))")
    lines.append("            &pg_catalog_relations")
    lines.append("        else if (std.mem.eql(u8, schema, \"information_schema\"))")
    lines.append("            &information_schema_relations")
    lines.append("        else")
    lines.append("            return false;")
    lines.append("    var lo: usize = 0;")
    lines.append("    var hi: usize = names.len;")
    lines.append("    while (lo < hi) {")
    lines.append("        const mid = lo + (hi - lo) / 2;")
    lines.append("        switch (std.mem.order(u8, name, names[mid])) {")
    lines.append("            .lt => hi = mid,")
    lines.append("            .gt => lo = mid + 1,")
    lines.append("            .eq => return true,")
    lines.append("        }")
    lines.append("    }")
    lines.append("    return false;")
    lines.append("}")
    lines.append("")

    lines.append("/// True when the sorted name list holds `name`.")
    lines.append("pub fn containsName(names: []const []const u8, name: []const u8) bool {")
    lines.append("    var lo: usize = 0;")
    lines.append("    var hi: usize = names.len;")
    lines.append("    while (lo < hi) {")
    lines.append("        const mid = lo + (hi - lo) / 2;")
    lines.append("        switch (std.mem.order(u8, name, names[mid])) {")
    lines.append("            .lt => hi = mid,")
    lines.append("            .gt => lo = mid + 1,")
    lines.append("            .eq => return true,")
    lines.append("        }")
    lines.append("    }")
    lines.append("    return false;")
    lines.append("}")
    lines.append("")
    lines.append("/// The run of operator signatures with this name,")
    lines.append("/// possibly empty. The table is sorted by name, so")
    lines.append("/// the run is contiguous.")
    lines.append("pub fn lookupOperators(name: []const u8) []const PgOperator {")
    lines.append("    var lo: usize = 0;")
    lines.append("    var hi: usize = operators.len;")
    lines.append("    while (lo < hi) {")
    lines.append("        const mid = lo + (hi - lo) / 2;")
    lines.append("        if (std.mem.order(u8, operators[mid].name, name) == .lt) {")
    lines.append("            lo = mid + 1;")
    lines.append("        } else {")
    lines.append("            hi = mid;")
    lines.append("        }")
    lines.append("    }")
    lines.append("    var end = lo;")
    lines.append("    while (end < operators.len and")
    lines.append("        std.mem.eql(u8, operators[end].name, name)) : (end += 1)")
    lines.append("    {}")
    lines.append("    return operators[lo..end];")
    lines.append("}")
    lines.append("")
    lines.append("/// True when a pg_catalog operator with this name")
    lines.append("/// and operand types exists. Operand types are")
    lines.append("/// internal pg_type names; an empty left type")
    lines.append("/// is a prefix operator. The table is sorted by")
    lines.append("/// name and operand types, so the probe is a")
    lines.append("/// binary search over the triple.")
    lines.append("pub fn lookupOperator(name: []const u8, left: []const u8, right: []const u8) bool {")
    lines.append("    var lo: usize = 0;")
    lines.append("    var hi: usize = operators.len;")
    lines.append("    while (lo < hi) {")
    lines.append("        const mid = lo + (hi - lo) / 2;")
    lines.append("        const op = operators[mid];")
    lines.append("        switch (std.mem.order(u8, name, op.name)) {")
    lines.append("            .lt => hi = mid,")
    lines.append("            .gt => lo = mid + 1,")
    lines.append("            .eq => switch (std.mem.order(u8, left, op.left)) {")
    lines.append("                .lt => hi = mid,")
    lines.append("                .gt => lo = mid + 1,")
    lines.append("                .eq => switch (std.mem.order(u8, right, op.right)) {")
    lines.append("                    .lt => hi = mid,")
    lines.append("                    .gt => lo = mid + 1,")
    lines.append("                    .eq => return true,")
    lines.append("                },")
    lines.append("            },")
    lines.append("        }")
    lines.append("    }")
    lines.append("    return false;")
    lines.append("}")
    lines.append("")
    lines.append("/// True when a catalog cast from `source` to")
    lines.append("/// `target` (internal pg_type names) exists. The")
    lines.append("/// table is sorted by source and target, so the")
    lines.append("/// probe is a binary search over the pair.")
    lines.append("pub fn lookupCast(source: []const u8, target: []const u8) bool {")
    lines.append("    var lo: usize = 0;")
    lines.append("    var hi: usize = casts.len;")
    lines.append("    while (lo < hi) {")
    lines.append("        const mid = lo + (hi - lo) / 2;")
    lines.append("        const cast = casts[mid];")
    lines.append("        switch (std.mem.order(u8, source, cast.source)) {")
    lines.append("            .lt => hi = mid,")
    lines.append("            .gt => lo = mid + 1,")
    lines.append("            .eq => switch (std.mem.order(u8, target, cast.target)) {")
    lines.append("                .lt => hi = mid,")
    lines.append("                .gt => lo = mid + 1,")
    lines.append("                .eq => return true,")
    lines.append("            },")
    lines.append("        }")
    lines.append("    }")
    lines.append("    return false;")
    lines.append("}")
    lines.append("")
    lines.append("/// The configuration parameter with this name, if")
    lines.append("/// PostgreSQL 19.0 defines one.")
    lines.append("pub fn lookupSetting(name: []const u8) ?PgSetting {")
    lines.append("    var lo: usize = 0;")
    lines.append("    var hi: usize = settings.len;")
    lines.append("    while (lo < hi) {")
    lines.append("        const mid = lo + (hi - lo) / 2;")
    lines.append("        switch (std.mem.order(u8, name, settings[mid].name)) {")
    lines.append("            .lt => hi = mid,")
    lines.append("            .gt => lo = mid + 1,")
    lines.append("            .eq => return settings[mid],")
    lines.append("        }")
    lines.append("    }")
    lines.append("    return null;")
    lines.append("}")
    lines.append("")

    with open(OUT, "w") as f:
        f.write("\n".join(lines))
    print(
        f"wrote {OUT}: {len(fns)} functions "
        f"({skipped_internal} internal skipped), "
        f"{len(types)} types, {len(collations)} collations, "
        f"{len(operators)} operators, {len(casts)} casts, "
        f"{len(settings)} settings"
    )


if __name__ == "__main__":
    main()
