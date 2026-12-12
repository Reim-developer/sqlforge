<script setup lang="ts">
import {
  autocompletion,
  closeBrackets,
  closeBracketsKeymap,
  completionKeymap,
} from "@codemirror/autocomplete";
import { defaultKeymap, history, historyKeymap } from "@codemirror/commands";
import {
  PostgreSQL,
  SQLite,
  keywordCompletionSource,
  sql,
  type SQLDialect,
} from "@codemirror/lang-sql";
import {
  bracketMatching,
  indentOnInput,
  syntaxHighlighting,
} from "@codemirror/language";
import { highlightSelectionMatches, searchKeymap } from "@codemirror/search";
import {
  Compartment,
  EditorState,
  Prec,
  StateEffect,
  StateField,
  type Extension,
} from "@codemirror/state";
import {
  Decoration,
  EditorView,
  crosshairCursor,
  drawSelection,
  dropCursor,
  highlightActiveLine,
  highlightActiveLineGutter,
  keymap,
  lineNumbers,
  rectangularSelection,
  type DecorationSet,
} from "@codemirror/view";
import { classHighlighter } from "@lezer/highlight";
import {
  DIALECTS,
  SqlforgeWasm,
  type AstNode,
  type Diagnostic,
  type DialectId,
  type RunResult,
} from "@sqlforge/wasm-bridge";
import {
  computed,
  nextTick,
  onBeforeUnmount,
  onMounted,
  ref,
  watch,
} from "vue";
import AstTree from "@/AstTree.vue";
import { PRESETS } from "@/presets";

const props = defineProps<{
  wasmUrl: string;
}>();

const sqlText = ref<string>(PRESETS[0]?.sql ?? "");
const dialectId = ref<DialectId>(0);
const presetIndex = ref<number>(0);
const running = ref<boolean>(false);
const result = ref<RunResult | null>(null);
const failure = ref<string | null>(null);
const stale = ref<boolean>(false);

const editorHost = ref<HTMLElement | null>(null);
const printHost = ref<HTMLElement | null>(null);
const astHost = ref<HTMLElement | null>(null);

let wasm: SqlforgeWasm | null = null;
let editor: EditorView | null = null;
let printView: EditorView | null = null;

// The diagnostic span renders as a CodeMirror mark
// decoration driven by a state effect, so the highlight
// tracks the document instead of overlaying a textarea.
interface DiagnosticRange {
  readonly from: number;
  readonly to: number;
}

const setDiagnostic = StateEffect.define<DiagnosticRange | null>();

const diagnosticField = StateField.define<DecorationSet>({
  create: () => Decoration.none,
  update: (decorations, transaction) => {
    let next = decorations.map(transaction.changes);
    for (const effect of transaction.effects) {
      if (effect.is(setDiagnostic)) {
        next =
          effect.value === null
            ? Decoration.none
            : Decoration.set([
                Decoration.mark({ class: "cm-diagnostic-span" }).range(
                  effect.value.from,
                  effect.value.to,
                ),
              ]);
      }
    }
    return next;
  },
  provide: (field) => EditorView.decorations.from(field),
});

const MONO_FONT =
  "ui-monospace, SFMono-Regular, Menlo, Consolas, 'Liberation Mono', monospace";

// Editor language support follows the selected dialect:
// highlighting and keyword completion reconfigure in
// place when the dialect selector changes.
const sqlCompartment = new Compartment();

function editorDialect(id: DialectId): SQLDialect {
  return id === 1 ? PostgreSQL : SQLite;
}

function sqlExtensions(id: DialectId): Extension[] {
  const dialect = editorDialect(id);
  return [
    // Completion comes from the SQL language support:
    // the selected dialect's keywords, uppercased. No
    // generic word source.
    autocompletion({
      override: [keywordCompletionSource(dialect, true)],
    }),
    sql({ dialect }),
  ];
}

// Editor chrome follows the Starlight theme variables so
// the editor, its autocomplete popup, and the surrounding
// page share one palette in both color schemes.
function makeTheme(contentMinHeight: string): Extension {
  return EditorView.theme({
    "&": {
      fontSize: "0.95rem",
      backgroundColor: "var(--sl-color-bg, #ffffff)",
      color: "var(--sl-color-text, #1a1a1a)",
    },
    ".cm-content": {
      fontFamily: MONO_FONT,
      padding: "0.75rem 0",
      minHeight: contentMinHeight,
    },
    ".cm-scroller": {
      maxHeight: "26rem",
      overflow: "auto",
      lineHeight: "1.5",
    },
    ".cm-gutters": {
      backgroundColor: "transparent",
      borderRight: "1px solid var(--sl-color-gray-6, #e8e8e8)",
      color: "var(--sl-color-gray-3, #8a8a8a)",
    },
    ".cm-activeLine": {
      backgroundColor:
        "color-mix(in srgb, var(--sl-color-accent-low, rgba(11, 92, 173, 0.16)) 45%, transparent)",
    },
    ".cm-activeLineGutter": {
      backgroundColor:
        "color-mix(in srgb, var(--sl-color-accent-low, rgba(11, 92, 173, 0.16)) 45%, transparent)",
    },
    ".cm-selectionBackground, &.cm-focused .cm-selectionBackground": {
      backgroundColor: "var(--sl-color-accent-low, rgba(11, 92, 173, 0.3))",
    },
    "&.cm-focused": {
      outline: "2px solid var(--sl-color-accent, #0b5cad)",
      outlineOffset: "-2px",
    },
    ".cm-tooltip": {
      backgroundColor: "var(--sl-color-bg-nav, var(--sl-color-bg, #ffffff))",
      color: "var(--sl-color-text, #1a1a1a)",
      border: "1px solid var(--sl-color-gray-5, #d8d8d8)",
      borderRadius: "0.375rem",
      boxShadow: "0 4px 16px rgba(0, 0, 0, 0.25)",
    },
    ".cm-tooltip.cm-tooltip-autocomplete > ul": {
      fontFamily: MONO_FONT,
      fontSize: "0.875rem",
      maxHeight: "16rem",
      minWidth: "15rem",
    },
    ".cm-tooltip-autocomplete ul li": {
      padding: "0.3rem 0.55rem",
    },
    ".cm-tooltip-autocomplete ul li[aria-selected]": {
      backgroundColor: "var(--sl-color-accent, #0b5cad)",
      color: "var(--sl-color-text-invert, #ffffff)",
    },
    ".cm-completionDetail": {
      color: "var(--sl-color-gray-3, #8a8a8a)",
      fontStyle: "normal",
    },
    ".cm-completionMatchedText": {
      textDecoration: "underline",
      fontWeight: "600",
    },
  });
}

function inputExtensions(): Extension[] {
  return [
    lineNumbers(),
    highlightActiveLineGutter(),
    history(),
    drawSelection(),
    dropCursor(),
    EditorState.allowMultipleSelections.of(true),
    indentOnInput(),
    syntaxHighlighting(classHighlighter),
    bracketMatching(),
    closeBrackets(),
    sqlCompartment.of(sqlExtensions(dialectId.value)),
    rectangularSelection(),
    crosshairCursor(),
    highlightActiveLine(),
    highlightSelectionMatches(),
    keymap.of([
      ...closeBracketsKeymap,
      ...defaultKeymap,
      ...searchKeymap,
      ...historyKeymap,
      ...completionKeymap,
    ]),
    Prec.high(
      keymap.of([
        {
          key: "Mod-Enter",
          run: () => {
            void run();
            return true;
          },
        },
      ]),
    ),
    makeTheme("10rem"),
    EditorView.lineWrapping,
    diagnosticField,
    EditorView.updateListener.of((update) => {
      if (!update.docChanged) return;
      sqlText.value = update.state.doc.toString();
      if (result.value !== null) {
        result.value = null;
        stale.value = true;
      }
      failure.value = null;
      void Promise.resolve().then(() => {
        showDiagnostic();
      });
    }),
  ];
}

function printExtensions(): Extension[] {
  return [
    lineNumbers(),
    syntaxHighlighting(classHighlighter),
    sqlCompartment.of(sqlExtensions(dialectId.value)),
    makeTheme("4rem"),
    EditorView.lineWrapping,
    EditorState.readOnly.of(true),
    EditorView.editable.of(false),
    EditorView.contentAttributes.of({
      "aria-label": "Canonical printed SQL",
    }),
  ];
}

// Deep links from the examples page carry the SQL and
// dialect in the query string:
// ?sql=<url-encoded SQL>&dialect=sqlite|postgres
// The linked SQL replaces the default preset; running it
// is still an explicit action.
function applyDeepLink(): void {
  const params = new URLSearchParams(globalThis.location.search);
  const sql = params.get("sql");
  if (sql === null || sql.length === 0) return;
  sqlText.value = sql;
  dialectId.value = params.get("dialect") === "postgres" ? 1 : 0;
  presetIndex.value = -1;
}

onMounted(() => {
  if (editorHost.value === null) return;
  applyDeepLink();
  editor = new EditorView({
    parent: editorHost.value,
    doc: sqlText.value,
    extensions: inputExtensions(),
  });
  // Warm the module so the first run is immediate; a
  // load failure surfaces on the run that needs it.
  void ensureWasm().catch(() => null);
});

onBeforeUnmount(() => {
  editor?.destroy();
  printView?.destroy();
  editor = null;
  printView = null;
});

async function ensureWasm(): Promise<SqlforgeWasm> {
  wasm ??= await SqlforgeWasm.load(props.wasmUrl);
  return wasm;
}

function showDiagnostic(): void {
  if (editor === null) return;
  if (result.value?.ok !== false) {
    editor.dispatch({ effects: setDiagnostic.of(null) });
    return;
  }
  const span = result.value.diagnostic.span;
  const from = Math.min(span.start, editor.state.doc.length);
  const to = Math.min(from + Math.max(span.len, 1), editor.state.doc.length);
  editor.dispatch({
    effects: setDiagnostic.of({ from, to: Math.max(to, from + 1) }),
  });
}

async function run(): Promise<void> {
  running.value = true;
  failure.value = null;
  try {
    const client = await ensureWasm();
    result.value = client.run(sqlText.value, dialectId.value);
    stale.value = false;
  } catch (err) {
    failure.value =
      err instanceof Error ? err.message : "The parser module failed to run.";
    result.value = null;
  } finally {
    running.value = false;
    showDiagnostic();
  }
}

function applyPreset(): void {
  const preset = PRESETS[presetIndex.value];
  if (preset === undefined) return;
  dialectId.value = preset.dialectId;
  result.value = null;
  failure.value = null;
  stale.value = false;
  editor?.dispatch({
    changes: { from: 0, to: editor.state.doc.length, insert: preset.sql },
    effects: setDiagnostic.of(null),
  });
}

// v-model on a native select updates on the same change
// event a @change handler would read, so the handler can
// observe the previous index. Watching the bound value
// applies the preset the user actually selected.
watch(presetIndex, () => {
  applyPreset();
});

watch(dialectId, (id) => {
  const reconfigure = sqlCompartment.reconfigure(sqlExtensions(id));
  editor?.dispatch({ effects: reconfigure });
  printView?.dispatch({ effects: reconfigure });
  if (result.value !== null) {
    result.value = null;
    stale.value = true;
  }
});

const phase = computed<"empty" | "failure" | "diagnostic" | "success">(() => {
  if (failure.value !== null) return "failure";
  if (result.value === null) return "empty";
  return result.value.ok ? "success" : "diagnostic";
});

const statements = computed<readonly AstNode[]>(() =>
  result.value?.ok === true ? result.value.statements : [],
);
const roundTrip = computed<boolean | null>(() =>
  result.value?.ok === true ? result.value.roundTrip : null,
);
const diagnostic = computed<Diagnostic | null>(() =>
  result.value?.ok === false ? result.value.diagnostic : null,
);
const diagnosticExcerpt = computed<string>(() => {
  const current = diagnostic.value;
  if (current === null) return "";
  return sqlText.value.slice(
    current.span.start,
    current.span.start + current.span.len,
  );
});

// The canonical-print editor exists only in the success
// state; create it when that state renders and keep its
// document in step with the printed form.
watch(result, async (value) => {
  if (value?.ok !== true) {
    printView?.destroy();
    printView = null;
    return;
  }
  await nextTick();
  if (printHost.value === null) return;
  printView ??= new EditorView({
    parent: printHost.value,
    doc: "",
    extensions: printExtensions(),
  });
  printView.dispatch({
    changes: {
      from: 0,
      to: printView.state.doc.length,
      // Display form: the canonical text without its
      // trailing newline, which would render as a stray
      // empty second line.
      insert: value.printed.trimEnd(),
    },
  });
});

function setAllDetails(open: boolean): void {
  astHost.value?.querySelectorAll("details").forEach((node) => {
    node.open = open;
  });
}
</script>

<template>
  <div class="playground">
    <div class="controls">
      <div class="control">
        <label for="playground-dialect">Dialect</label>
        <select
          id="playground-dialect"
          v-model="dialectId"
          data-testid="dialect-select"
        >
          <option
            v-for="dialect in DIALECTS"
            :key="dialect.id"
            :value="dialect.id"
          >
            {{ dialect.label }}
          </option>
        </select>
      </div>
      <div class="control">
        <label for="playground-preset">Preset</label>
        <select
          id="playground-preset"
          v-model="presetIndex"
          data-testid="preset-select"
        >
          <option :value="-1" disabled>Linked example</option>
          <option
            v-for="(preset, index) in PRESETS"
            :key="preset.name"
            :value="index"
          >
            {{ preset.name }}
          </option>
        </select>
      </div>
      <button
        type="button"
        class="run-button"
        data-testid="run-button"
        :disabled="running"
        @click="run"
      >
        {{ running ? "Running…" : "Run" }}
      </button>
      <span class="run-hint">Ctrl / Cmd + Enter</span>
    </div>

    <section class="pane" aria-label="SQL input">
      <div class="pane-head">
        <h3>SQL</h3>
      </div>
      <div ref="editorHost" class="editor-host" data-testid="sql-editor" />
    </section>

    <section class="pane" aria-label="Result" aria-live="polite">
      <div class="pane-head">
        <h3>Result</h3>
        <span v-if="phase === 'success'" class="result-summary">
          {{ statements.length }} statement(s) parsed
        </span>
        <span v-else-if="phase === 'diagnostic'" class="result-summary">
          syntax error
        </span>
      </div>

      <div
        v-if="phase === 'empty'"
        class="empty-state"
        data-testid="result-empty"
      >
        <p v-if="stale">
          The input changed since the last run. Run again to refresh the result.
        </p>
        <p v-else>
          No result yet. Write SQL and press Run: a successful parse shows the
          AST here, and a syntax error shows the positioned diagnostic.
        </p>
      </div>

      <div
        v-else-if="phase === 'failure'"
        class="failure-state"
        data-testid="result-failure"
      >
        <p>The parser module could not run: {{ failure }}</p>
      </div>

      <div
        v-else-if="phase === 'diagnostic' && diagnostic !== null"
        class="diagnostic-state"
        data-testid="result-diagnostic"
      >
        <p class="diagnostic-head">
          <span class="diagnostic-kind">{{ diagnostic.kind }}</span>
          <span class="diagnostic-pos">
            line {{ diagnostic.line }}, column {{ diagnostic.col }}
          </span>
        </p>
        <p class="diagnostic-message">
          {{ diagnostic.message }}
        </p>
        <p v-if="diagnosticExcerpt !== ''" class="diagnostic-excerpt">
          At <code>{{ diagnosticExcerpt }}</code>, highlighted in the editor.
        </p>
      </div>

      <template v-else>
        <div class="ast-block">
          <div class="block-head">
            <h4>AST</h4>
            <div class="tree-actions">
              <button type="button" @click="setAllDetails(true)">
                Expand all
              </button>
              <button type="button" @click="setAllDetails(false)">
                Collapse all
              </button>
            </div>
          </div>
          <div ref="astHost" class="ast-host" data-testid="ast-pane">
            <AstTree
              v-for="(stmt, index) in statements"
              :key="index"
              :label="`statement ${String(index)}`"
              :value="stmt"
            />
          </div>
        </div>

        <div class="print-block">
          <div class="block-head">
            <h4>Canonical print</h4>
            <span
              class="roundtrip-badge"
              :data-state="roundTrip ? 'ok' : 'failed'"
              data-testid="roundtrip-badge"
            >
              round-trip: {{ roundTrip ? "ok" : "failed" }}
            </span>
          </div>
          <div
            ref="printHost"
            class="editor-host print-host"
            data-testid="print-pane"
          />
        </div>
      </template>
    </section>
  </div>
</template>

<style scoped>
.playground {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.controls {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem 1rem;
  align-items: end;
}
.control label {
  display: block;
  margin-bottom: 0.3rem;
  font-size: 0.8rem;
  font-weight: 600;
  letter-spacing: 0.02em;
  color: var(--sl-color-gray-2, #5a5a5a);
}
.control select {
  font: inherit;
  font-size: 0.95rem;
  color: var(--sl-color-text, #1a1a1a);
  background: var(--sl-color-bg, #ffffff);
  border: 1px solid var(--sl-color-gray-5, #d8d8d8);
  border-radius: 0.375rem;
  padding: 0.45rem 0.6rem;
}
.run-button {
  font: inherit;
  font-size: 0.95rem;
  font-weight: 600;
  color: var(--sl-color-text-invert, #ffffff);
  background: var(--sl-color-accent, #0b5cad);
  border: 1px solid transparent;
  border-radius: 0.375rem;
  padding: 0.45rem 1.4rem;
  cursor: pointer;
}
.run-button:hover:not(:disabled) {
  background: var(--sl-color-accent-high, var(--sl-color-accent, #0b5cad));
}
.run-button:disabled {
  opacity: 0.6;
  cursor: wait;
}
.run-hint {
  font-size: 0.8rem;
  color: var(--sl-color-gray-3, #8a8a8a);
  padding-bottom: 0.55rem;
}

.pane {
  border: 1px solid var(--sl-color-gray-5, #d8d8d8);
  border-radius: 0.5rem;
  background: var(--sl-color-bg, #ffffff);
  overflow: hidden;
}
.pane-head {
  display: flex;
  align-items: baseline;
  gap: 0.75rem;
  padding: 0.6rem 0.9rem;
  border-bottom: 1px solid var(--sl-color-gray-6, #e8e8e8);
}
.pane-head h3 {
  margin: 0;
  font-size: 0.95rem;
  font-weight: 600;
}
.result-summary {
  font-size: 0.85rem;
  color: var(--sl-color-gray-3, #8a8a8a);
}

.editor-host :deep(.cm-editor) {
  background: var(--sl-color-bg, #ffffff);
  color: var(--sl-color-text, #1a1a1a);
}
.editor-host :deep(.cm-diagnostic-span) {
  background: var(--sl-color-red-low, rgba(220, 60, 60, 0.3));
  border-bottom: 2px solid var(--sl-color-red, #b3261e);
}
.editor-host :deep(.tok-keyword) {
  color: var(--sl-color-purple, #8250df);
  font-weight: 600;
}
.editor-host :deep(.tok-string) {
  color: var(--sl-color-green, #1a7f37);
}
.editor-host :deep(.tok-number) {
  color: var(--sl-color-orange, #bc4c00);
}
.editor-host :deep(.tok-comment) {
  color: var(--sl-color-gray-3, #8a8a8a);
  font-style: italic;
}
.editor-host :deep(.tok-operator),
.editor-host :deep(.tok-punctuation) {
  color: var(--sl-color-gray-2, #5a5a5a);
}
.editor-host :deep(.tok-variableName),
.editor-host :deep(.tok-propertyName) {
  color: var(--sl-color-blue, #0b5cad);
}

.empty-state {
  margin: 0.9rem;
  padding: 1.25rem;
  border: 1px dashed var(--sl-color-gray-5, #d8d8d8);
  border-radius: 0.375rem;
  color: var(--sl-color-gray-3, #8a8a8a);
}
.empty-state p {
  margin: 0;
}

.failure-state {
  margin: 0.9rem;
  padding: 1rem 1.25rem;
  border-left: 3px solid var(--sl-color-red, #b3261e);
  background: var(--sl-color-red-low, rgba(179, 38, 30, 0.1));
  border-radius: 0.375rem;
}
.failure-state p {
  margin: 0;
}

.diagnostic-state {
  margin: 0.9rem;
  padding: 1rem 1.25rem;
  border-left: 3px solid var(--sl-color-red, #b3261e);
  background: var(--sl-color-red-low, rgba(179, 38, 30, 0.1));
  border-radius: 0.375rem;
}
.diagnostic-head {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  gap: 0.6rem;
  margin: 0 0 0.4rem;
}
.diagnostic-kind {
  font-family:
    ui-monospace, SFMono-Regular, Menlo, Consolas, "Liberation Mono", monospace;
  font-size: 0.85rem;
  font-weight: 600;
  color: var(--sl-color-red-high, var(--sl-color-red, #b3261e));
  background: var(--sl-color-bg, #ffffff);
  border: 1px solid var(--sl-color-red, #b3261e);
  border-radius: 0.375rem;
  padding: 0.1rem 0.5rem;
}
.diagnostic-pos {
  font-size: 0.85rem;
  color: var(--sl-color-gray-2, #5a5a5a);
}
.diagnostic-message {
  margin: 0;
  font-weight: 600;
}
.diagnostic-excerpt {
  margin: 0.4rem 0 0;
  font-size: 0.9rem;
  color: var(--sl-color-gray-2, #5a5a5a);
}
.diagnostic-excerpt code {
  font-family:
    ui-monospace, SFMono-Regular, Menlo, Consolas, "Liberation Mono", monospace;
}

.block-head {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  gap: 0.75rem;
  padding: 0.6rem 0.9rem 0.2rem;
}
.block-head h4 {
  margin: 0;
  font-size: 0.9rem;
  font-weight: 600;
}
.tree-actions {
  display: flex;
  align-items: center;
  gap: 0.4rem;
  flex-shrink: 0;
}
.tree-actions button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  height: 1.9rem;
  min-width: 6.75rem;
  margin: 0;
  padding: 0 0.6rem;
  white-space: nowrap;
  font: inherit;
  font-size: 0.8rem;
  line-height: 1;
  color: var(--sl-color-text, #1a1a1a);
  background: var(--sl-color-bg, #ffffff);
  border: 1px solid var(--sl-color-gray-5, #d8d8d8);
  border-radius: 0.375rem;
  cursor: pointer;
}
.tree-actions button:hover {
  border-color: var(--sl-color-accent, #0b5cad);
  color: var(--sl-color-accent-high, var(--sl-color-accent, #0b5cad));
}

.ast-host {
  padding: 0.4rem 0.9rem 1rem;
  max-height: 32rem;
  overflow: auto;
}

.print-block {
  border-top: 1px solid var(--sl-color-gray-6, #e8e8e8);
}
.roundtrip-badge {
  font-size: 0.8rem;
  font-weight: 600;
  border-radius: 0.5rem;
  padding: 0.15rem 0.55rem;
}
.roundtrip-badge[data-state="ok"] {
  color: var(--sl-color-green-high, var(--sl-color-green, #1a7f37));
  background: var(--sl-color-green-low, rgba(26, 127, 55, 0.12));
}
.roundtrip-badge[data-state="failed"] {
  color: var(--sl-color-red-high, var(--sl-color-red, #b3261e));
  background: var(--sl-color-red-low, rgba(179, 38, 30, 0.12));
}
.print-host {
  border-top: 1px solid var(--sl-color-gray-6, #e8e8e8);
  margin-top: 0.4rem;
}
</style>
