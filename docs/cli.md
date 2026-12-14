# sqlforge command-line interface

The `sqlforge` binary exposes library operations for
shell use. Build it with:

```sh
zig build cli
```

The binary is written to `zig-out/bin/sqlforge`. The
CLI is an optional build step: library consumers do
not build it and do not fetch its argument-parsing
dependency (zig-clap).

## Versioning and platforms

The CLI carries its own version, reported by
`sqlforge --version`:

```sh
$ sqlforge --version
sqlforge 0.1.0
```

The CLI version, the library version, and the JSON
document schema version (`version` in the output
document) evolve independently: a change to one does
not imply a change to the others. While the CLI major
version is 0, a minor CLI release may change the
surface documented here; see
[stability.md](stability.md).

CLI 0.1.0 is the first CLI release. It supports
SQLite only: SQLite is the first stabilized CLI
surface. `--type postgres` (and any other dialect
name) fails with an unsupported diagnostic document
and exit 1, as specified under `ast` below. This is
a restriction of the CLI surface only; the library
fully supports PostgreSQL 19.0 at the parse and
prepare-stage verdict boundary (see
[grammar.md](grammar.md)). A later CLI release may
add further dialects to the CLI surface.

Release binaries are published for
`x86_64-linux-musl`, `aarch64-linux-musl`,
`x86_64-macos`, `aarch64-macos`, and
`x86_64-windows-gnu`. The Linux binaries are
statically linked (musl). The macOS and Windows
binaries link system libraries, as those platforms
require. CI additionally builds and tests the CLI
natively on Linux, macOS, and Windows and
cross-compiles it for the GNU Linux targets; those
workflow artifacts are build outputs, not releases.

## ast

```sh
sqlforge ast --type sqlite [--format json|text] [file]
```

Parses SQL from `file`, or from stdin when no file is
given, and writes the AST as one JSON document to
stdout. The dialect is explicit and required, as in
the library API; there is no default.

```sh
echo "SELECT id, name FROM people WHERE age > 18;" | sqlforge ast --type sqlite
sqlforge ast --type sqlite query.sql
```

A successful parse writes a document of the form:

```json
{"version":1,"dialect":"sqlite","ok":true,"statements":[{"kind":"Statement","span":{"start":0,"len":42},"fields":{...}}]}
```

`version` is the JSON schema version
(`sqlforge.json.schema_version`). Each statement is a
node object: `kind` is the AST type name, `span` is
the byte offset and length in the source, and
`fields` holds the remaining fields in declaration
order. Tagged unions serialize as
`{"kind":<variant>,"value":<payload>}` (the `value`
member is omitted for void payloads), collections as
arrays, names as `{"kind":"Name","span":...,
"fields":{"text":<identifier>}}`. Parser
height-accounting fields are omitted; they are not
grammar structure.

A failed parse writes a diagnostic document to
stdout and exits 1:

```sh
$ echo "SELECT * FORM people;" | sqlforge ast --type sqlite
{"version":1,"dialect":"sqlite","ok":false,"diagnostic":{"kind":"unexpected_token","message":"unexpected identifier, expected ';' or end of input","span":{"start":9,"len":4},"line":1,"col":10}}
```

One stream carries one document either way, so
consumers parse stdout unconditionally and branch on
`ok` and the exit code.

With `--format text`, a successful parse writes the
canonical print to stdout, and a failed parse writes
the rendered diagnostic to stderr and exits 1:

```sh
$ echo "SELECT * FORM people;" | sqlforge ast --type sqlite --format text
error: unexpected identifier, expected ';' or end of input
  --> 1:10
   |
1  | SELECT * FORM people;
   |          ^^^^ expected ';' or end of input
```

The default format is `json`; the JSON document
contract above is unchanged by the text format. Any
`--format` value other than `json` or `text` is a
usage error and exits 2.

Any `--type` value other than `sqlite` fails the
same way, with an `unsupported` diagnostic naming
the supported surface:

```sh
$ echo "SELECT 1;" | sqlforge ast --type postgres
{"version":1,"dialect":"postgres","ok":false,"diagnostic":{"kind":"unsupported","message":"unsupported dialect 'postgres': this CLI release supports sqlite only","span":{"start":0,"len":0},"line":1,"col":1}}
```

## Exit codes

| Code | Meaning |
| --- | --- |
| 0 | Success; the AST document is on stdout. |
| 1 | The input does not parse, or `--type` names an unsupported dialect; the diagnostic document is on stdout in JSON format, the rendered diagnostic on stderr in text format. |
| 2 | Usage error (missing `--type`, unknown flag, invalid `--format`, unreadable file); message and usage on stderr. |

`sqlforge --help`, `sqlforge ast --help`, and
`sqlforge --version` print help and version
information and exit 0.
