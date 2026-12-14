/**
 * Parse diagnostic catalog: every diagnostic kind the
 * parser reports, its meaning, and a minimal input that
 * produces it in SQLite mode where one exists. Examples
 * are verified against the WebAssembly module by
 * scripts/verify-diagnostics.mjs.
 */

import type { DiagnosticKind } from "@/ast-types";

export interface DiagnosticEntry {
  readonly kind: DiagnosticKind;
  readonly meaning: string;
  readonly example?: string;
  readonly fix: string;
}

export const DIAGNOSTIC_CATALOG: readonly DiagnosticEntry[] = [
  {
    kind: "not_implemented",
    meaning:
      "Reserved kind; no shipped dialect emits it. Forms outside the selected dialect's grammar report unexpected_token or expected_statement.",
    fix: "Rewrite the construct in the grammar of the selected dialect.",
  },
  {
    kind: "unexpected_token",
    meaning: "A token does not fit the grammar at this position.",
    example: "SELECT * FORM t;",
    fix: "Correct the token at the reported position.",
  },
  {
    kind: "unexpected_eof",
    meaning: "The input ended where more input was required.",
    example: "CREATE",
    fix: "Complete the statement.",
  },
  {
    kind: "unterminated_string",
    meaning: "A string literal has no closing quote.",
    example: "SELECT 'abc;",
    fix: "Close the string literal.",
  },
  {
    kind: "unterminated_quoted_ident",
    meaning: "A quoted identifier has no closing quote.",
    example: 'SELECT "abc FROM t;',
    fix: "Close the quoted identifier.",
  },
  {
    kind: "unterminated_comment",
    meaning: "A block comment has no closing delimiter.",
    fix: "Close the block comment.",
  },
  {
    kind: "unterminated_dollar_string",
    meaning:
      "A dollar-quoted string has no closing tag (PostgreSQL lexical form).",
    fix: "Close the dollar-quoted string.",
  },
  {
    kind: "invalid_number",
    meaning: "A numeric literal is malformed.",
    example: "SELECT 1e+;",
    fix: "Write a well-formed numeric literal.",
  },
  {
    kind: "invalid_character",
    meaning: "A byte cannot start any token.",
    example: "SELECT \\;",
    fix: "Remove the invalid character.",
  },
  {
    kind: "invalid_escape",
    meaning:
      "An escape sequence in an E-string is malformed (PostgreSQL lexical form).",
    fix: "Correct the escape sequence.",
  },
  {
    kind: "invalid_blob",
    meaning: "A blob literal has an odd or invalid hex digit count.",
    example: "SELECT x'abc';",
    fix: "Use an even number of hex digits.",
  },
  {
    kind: "expected_expression",
    meaning: "An expression was required at this position.",
    example: "SELECT 1 + ;",
    fix: "Provide an expression.",
  },
  {
    kind: "expected_identifier",
    meaning: "An identifier was required at this position.",
    example: "CREATE TABLE (id INTEGER);",
    fix: "Provide an identifier.",
  },
  {
    kind: "expected_statement",
    meaning: "A statement was required at this position.",
    example: "EXPLAIN",
    fix: "Provide a statement.",
  },
  {
    kind: "too_deep",
    meaning: "Nesting exceeded the dialect depth limit.",
    fix: "Reduce nesting below the documented bound.",
  },
  {
    kind: "trailing_input",
    meaning:
      "Extra input follows a complete single statement (single-statement entry points).",
    fix: "Remove the trailing input or parse all statements.",
  },
  {
    kind: "invalid_parameter",
    meaning: "A parameter placeholder is malformed.",
    example: "SELECT ?99999999999999999999999;",
    fix: "Use a valid parameter placeholder.",
  },
  {
    kind: "empty_input",
    meaning: "The input contains no statement (single-statement entry points).",
    fix: "Provide a statement.",
  },
  {
    kind: "unsupported",
    meaning: "A construct is outside the supported grammar for the dialect.",
    fix: "Rewrite the construct in the selected dialect.",
  },
  {
    kind: "out_of_memory",
    meaning:
      "The playground result buffer could not grow (playground boundary only).",
    fix: "Reduce the input size.",
  },
];
