/**
 * Types for the playground WebAssembly boundary.
 *
 * The Zig entry module returns one JSON document per run.
 * The shapes below mirror that document exactly; values
 * crossing the boundary are validated by the guards in
 * wasm-client.ts before use.
 */

export interface Span {
  readonly start: number;
  readonly len: number;
}

export type AstValue =
  AstNode | AstVariant | readonly AstValue[] | string | number | boolean | null;

export interface AstNode {
  readonly kind: string;
  readonly span?: Span;
  readonly fields: Readonly<Record<string, AstValue>>;
}

export interface AstVariant {
  readonly kind: string;
  readonly value?: AstValue;
}

export interface Diagnostic {
  readonly kind: DiagnosticKind;
  readonly message: string;
  readonly span: Span;
  readonly line: number;
  readonly col: number;
  /** Plain-text rendering against the source: message, position, source line, caret label. */
  readonly rendered: string;
}

export const DIAGNOSTIC_KINDS = [
  "not_implemented",
  "unexpected_token",
  "unexpected_eof",
  "unterminated_string",
  "unterminated_quoted_ident",
  "unterminated_comment",
  "unterminated_dollar_string",
  "invalid_number",
  "invalid_character",
  "invalid_escape",
  "invalid_blob",
  "expected_expression",
  "expected_identifier",
  "expected_statement",
  "too_deep",
  "trailing_input",
  "invalid_parameter",
  "empty_input",
  "unsupported",
  "out_of_memory",
] as const;

export type DiagnosticKind = (typeof DIAGNOSTIC_KINDS)[number];

export interface RunSuccess {
  readonly ok: true;
  readonly printed: string;
  readonly roundTrip: boolean;
  readonly statements: readonly AstNode[];
}

export interface RunFailure {
  readonly ok: false;
  readonly diagnostic: Diagnostic;
}

export type RunResult = RunSuccess | RunFailure;

export const DIALECTS = [
  { id: 0, name: "sqlite", label: "SQLite" },
  { id: 1, name: "postgres", label: "PostgreSQL (partial)" },
  { id: 2, name: "mysql", label: "MySQL (partial)" },
] as const;

export type DialectId = (typeof DIALECTS)[number]["id"];
