# Security policy

This document specifies which sqlforge versions receive
security fixes, how to report a vulnerability, and what
counts as one.

## Supported versions

| Version | Supported |
| --- | --- |
| 0.2.x | Yes |
| < 0.2.0 | No |

While the major version is 0, only the latest minor
release line receives security fixes. A fix is released
as a patch release on that line; older lines are not
patched. The versioning promises are specified in
[docs/stability.md](docs/stability.md).

## Reporting a vulnerability

Report privately, through either route:

1. GitHub private vulnerability reporting for this
   repository: open the repository's Security tab and
   choose "Report a vulnerability". This is the primary
   route.
2. Email to contact.kaxtr@gmail.com, if the first route
   is unavailable.

Do not open a public issue for a suspected
vulnerability.

sqlforge is a parser, so the reproduction input is the
report. Include:

- The exact SQL text that triggers the failure.
- The dialect selected (`.sqlite` or `.postgres`) and
  the entry point called, if known.
- The sqlforge version and the Zig version.
- The observed behavior: crash, hang, incorrect
  verdict, or diagnostic output, with a stack trace or
  error text where one exists.

A minimal input is preferred; a large input that
reproduces reliably is accepted as-is.

## Scope

The following count as vulnerabilities:

- A crash, panic, or memory-unsafe behavior on any
  input, including malformed or hostile SQL. Malformed
  input must produce a positioned diagnostic, never a
  panic.
- A hang or resource exhaustion out of proportion to
  the input size, such as super-polynomial behavior on
  a small statement.
- An incorrect accept verdict from schema checking
  where the reference engine rejects the statement at
  prepare time, when the incorrect verdict could let
  invalid SQL reach execution. Verdict correctness is
  specified in [docs/schema.md](docs/schema.md).

The following do not count:

- Constructs outside the implemented surface that fail
  with a positioned not-implemented diagnostic, as
  inventoried for PostgreSQL in
  `tools/pg_known_gaps.txt`.
- Constructs the schema checker reports as unchecked,
  as inventoried in [docs/schema.md](docs/schema.md).
  Unchecked is a reported outcome, not a silent pass;
  a construct that is silently passed without an
  unchecked report does count, under the verdict rule
  above.
- Incorrect verdicts with no security consequence,
  such as a valid statement rejected with a diagnostic.
  These are correctness bugs: report them as public
  issues.
- Vulnerabilities in the documentation site or the
  playground beyond the parser itself, unless they
  expose visitor data.

## Response

sqlforge is maintained by one person. Reports are
acknowledged when read; no fixed response time is
promised. A confirmed vulnerability is fixed with a
regression test that fails before the fix and passes
after it, released as a patch release on the supported
line, and described in [CHANGELOG.md](CHANGELOG.md).
Reporters are credited in the changelog entry unless
they ask not to be.
