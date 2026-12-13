/**
 * Typed client for the sqlforge playground WebAssembly
 * module. The module is instantiated once; each run
 * validates the returned JSON document against the shapes
 * in ast-types.ts before the result reaches the page.
 */

import {
  DIAGNOSTIC_KINDS,
  type AstNode,
  type AstValue,
  type Diagnostic,
  type DiagnosticKind,
  type DialectId,
  type RunResult,
  type Span,
} from "@/ast-types";

interface WasmExports {
  readonly memory: WebAssembly.Memory;
  alloc(len: number): number;
  dealloc(ptr: number, len: number): void;
  run(sqlPtr: number, sqlLen: number, dialectId: number): void;
  resultPtr(): number;
  resultLen(): number;
}

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

function isSpan(value: unknown): value is Span {
  return (
    isRecord(value) &&
    typeof value.start === "number" &&
    typeof value.len === "number"
  );
}

function isAstValue(value: unknown): value is AstValue {
  if (value === null) return true;
  if (
    typeof value === "string" ||
    typeof value === "number" ||
    typeof value === "boolean"
  ) {
    return true;
  }
  if (Array.isArray(value)) {
    const items: readonly unknown[] = value;
    return items.every(isAstValue);
  }
  if (!isRecord(value) || typeof value.kind !== "string") return false;
  if ("fields" in value) {
    if (!isRecord(value.fields)) return false;
    if ("span" in value && !isSpan(value.span)) return false;
    return Object.values(value.fields).every(isAstValue);
  }
  if ("value" in value) return isAstValue(value.value);
  return true;
}

function isAstNode(value: unknown): value is AstNode {
  return (
    isRecord(value) &&
    typeof value.kind === "string" &&
    "fields" in value &&
    isAstValue(value)
  );
}

function isDiagnosticKind(value: unknown): value is DiagnosticKind {
  return (
    typeof value === "string" &&
    (DIAGNOSTIC_KINDS as readonly string[]).includes(value)
  );
}

function parseDiagnostic(value: unknown): Diagnostic {
  if (
    !isRecord(value) ||
    !isDiagnosticKind(value.kind) ||
    typeof value.message !== "string" ||
    !isSpan(value.span) ||
    typeof value.line !== "number" ||
    typeof value.col !== "number" ||
    typeof value.rendered !== "string"
  ) {
    throw new Error("malformed diagnostic from wasm module");
  }
  return {
    kind: value.kind,
    message: value.message,
    span: value.span,
    line: value.line,
    col: value.col,
    rendered: value.rendered,
  };
}

function parseRunResult(value: unknown): RunResult {
  if (!isRecord(value)) throw new Error("malformed result from wasm module");
  if (value.ok === false) {
    return { ok: false, diagnostic: parseDiagnostic(value.diagnostic) };
  }
  if (
    value.ok !== true ||
    typeof value.printed !== "string" ||
    typeof value.roundTrip !== "boolean" ||
    !Array.isArray(value.statements) ||
    !value.statements.every(isAstNode)
  ) {
    throw new Error("malformed success result from wasm module");
  }
  return {
    ok: true,
    printed: value.printed,
    roundTrip: value.roundTrip,
    statements: value.statements,
  };
}

export class SqlforgeWasm {
  readonly #exports: WasmExports;

  private constructor(exports: WasmExports) {
    this.#exports = exports;
  }

  static async load(url: string): Promise<SqlforgeWasm> {
    const response = await fetch(url);
    if (!response.ok)
      throw new Error(`failed to load wasm module: ${String(response.status)}`);
    return SqlforgeWasm.fromBytes(await response.arrayBuffer());
  }

  static async fromBytes(bytes: BufferSource): Promise<SqlforgeWasm> {
    const { instance } = await WebAssembly.instantiate(bytes, {});
    return new SqlforgeWasm(instance.exports as unknown as WasmExports);
  }

  run(sql: string, dialectId: DialectId): RunResult {
    const encoded = new TextEncoder().encode(sql);
    const ptr = this.#exports.alloc(encoded.length);
    if (ptr === 0) throw new Error("wasm allocation failed");
    try {
      new Uint8Array(this.#exports.memory.buffer, ptr, encoded.length).set(
        encoded,
      );
      this.#exports.run(ptr, encoded.length, dialectId);
    } finally {
      this.#exports.dealloc(ptr, encoded.length);
    }
    const out = new Uint8Array(
      this.#exports.memory.buffer,
      this.#exports.resultPtr(),
      this.#exports.resultLen(),
    );
    const text = new TextDecoder().decode(out);
    const parsed: unknown = JSON.parse(text);
    return parseRunResult(parsed);
  }
}
