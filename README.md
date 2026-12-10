# sqlforge

SQL parsing and schema-checked query validation for Zig.

sqlforge parses SQL into a typed abstract syntax tree and validates
queries against a schema derived from DDL at compile time. A query
that references an unknown table or column, or that compares
incompatible types, fails to compile instead of failing at runtime.

## Status

Early development. The parser is the current focus; the schema
validation layer builds on it.

## License

Licensed under the Apache License, Version 2.0. See `LICENSE` for
the license text and `NOTICE` for attribution requirements.
