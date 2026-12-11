/**
 * Playground page controller: editor state, dialect
 * selection, run dispatch, and result rendering. Errors
 * highlight the diagnostic span through a backdrop layer
 * aligned with the editor text.
 */

import { DIALECTS, type DialectId, type RunResult } from "./ast-types";
import { PRESETS } from "./presets";
import { renderStatements } from "./render-ast";
import { SqlforgeWasm } from "./wasm-client";

function element<T extends HTMLElement>(id: string, ctor: new () => T): T {
  const found = document.getElementById(id);
  if (!(found instanceof ctor)) throw new Error(`missing element #${id}`);
  return found;
}

const editor = element("editor", HTMLTextAreaElement);
const backdrop = element("backdrop", HTMLPreElement);
const dialectSelect = element("dialect", HTMLSelectElement);
const presetSelect = element("preset", HTMLSelectElement);
const runButton = element("run", HTMLButtonElement);
const status = element("status", HTMLParagraphElement);
const astPane = element("ast-pane", HTMLDivElement);
const printedPane = element("printed-pane", HTMLPreElement);
const roundTripBadge = element("roundtrip", HTMLSpanElement);

for (const dialect of DIALECTS) {
  const option = document.createElement("option");
  option.value = String(dialect.id);
  option.textContent = dialect.label;
  dialectSelect.append(option);
}

PRESETS.forEach((preset, index) => {
  const option = document.createElement("option");
  option.value = String(index);
  option.textContent = preset.name;
  presetSelect.append(option);
});

function selectedDialect(): DialectId {
  const id = Number(dialectSelect.value);
  const found = DIALECTS.find((d) => d.id === id);
  return found === undefined ? 0 : found.id;
}

function clearHighlight(): void {
  backdrop.textContent = "";
}

function highlightSpan(start: number, len: number): void {
  const text = editor.value;
  const before = text.slice(0, start);
  const marked = text.slice(start, start + Math.max(len, 1));
  const after = text.slice(start + Math.max(len, 1));
  backdrop.textContent = "";
  backdrop.append(document.createTextNode(before));
  const mark = document.createElement("mark");
  mark.textContent = marked;
  backdrop.append(mark, document.createTextNode(after));
}

function syncBackdropScroll(): void {
  backdrop.scrollTop = editor.scrollTop;
  backdrop.scrollLeft = editor.scrollLeft;
}

function showResult(result: RunResult): void {
  astPane.textContent = "";
  if (result.ok) {
    clearHighlight();
    status.textContent = `Parsed ${String(result.statements.length)} statement(s).`;
    astPane.append(renderStatements(result.statements));
    printedPane.textContent = result.printed;
    roundTripBadge.textContent = result.roundTrip
      ? "round-trip: ok"
      : "round-trip: failed";
    roundTripBadge.dataset.state = result.roundTrip ? "ok" : "failed";
  } else {
    const diag = result.diagnostic;
    status.textContent = `${String(diag.line)}:${String(diag.col)}: ${diag.message} (${diag.kind})`;
    highlightSpan(diag.span.start, diag.span.len);
    printedPane.textContent = "";
    roundTripBadge.textContent = "";
    delete roundTripBadge.dataset.state;
  }
}

let wasm: SqlforgeWasm | null = null;

async function ensureWasm(): Promise<SqlforgeWasm> {
  if (wasm !== null) return wasm;
  const base = import.meta.env.BASE_URL;
  wasm = await SqlforgeWasm.load(`${base}sqlforge.wasm`);
  return wasm;
}

async function run(): Promise<void> {
  runButton.disabled = true;
  try {
    const client = await ensureWasm();
    showResult(client.run(editor.value, selectedDialect()));
  } catch (err) {
    status.textContent = err instanceof Error ? err.message : "run failed";
  } finally {
    runButton.disabled = false;
  }
}

runButton.addEventListener("click", () => {
  void run();
});

presetSelect.addEventListener("change", () => {
  const preset = PRESETS[Number(presetSelect.value)];
  if (preset === undefined) return;
  editor.value = preset.sql;
  dialectSelect.value = String(preset.dialectId);
  clearHighlight();
});

editor.addEventListener("scroll", syncBackdropScroll);
editor.addEventListener("input", clearHighlight);

const first = PRESETS[0];
if (first !== undefined) editor.value = first.sql;
