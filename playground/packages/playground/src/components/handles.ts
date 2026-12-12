/**
 * Exposed handles of the editor components, as plain
 * interfaces so callers hold a typed reference without
 * depending on the component instance type.
 */
import type { DialectId, Span } from "@sqlforge/wasm-bridge";

export interface EditorHostHandle {
  readonly host: HTMLElement | null;
}

export interface SqlEditorHandle {
  mount: (doc: string, dialectId: DialectId) => void;
  setDoc: (text: string) => void;
  setDialect: (dialectId: DialectId) => void;
  showDiagnostic: (span: Span | null) => void;
}
