<script setup lang="ts">
import { SQLite, sql } from "@codemirror/lang-sql";
import { syntaxHighlighting } from "@codemirror/language";
import { StateEffect, StateField, type Extension } from "@codemirror/state";
import { Decoration, type DecorationSet, EditorView } from "@codemirror/view";
import { classHighlighter } from "@lezer/highlight";
import {
  DIALECTS,
  SqlforgeWasm,
  type AstNode,
  type DialectId,
  type RunResult,
} from "@sqlforge/wasm-bridge";
import { basicSetup } from "codemirror";
import { computed, onBeforeUnmount, onMounted, ref, watch } from "vue";
import AstTree from "@/AstTree.vue";
import { PRESETS } from "@/presets";

const props = defineProps<{
  wasmUrl: string;
}>();

const sqlText = ref<string>(PRESETS[0]?.sql ?? "");
const dialectId = ref<DialectId>(0);
const presetIndex = ref<number>(0);
const running = ref<boolean>(false);
const status = ref<string>("");
const result = ref<RunResult | null>(null);

const editorHost = ref<HTMLElement | null>(null);
const printHost = ref<HTMLElement | null>(null);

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

const editorTheme: Extension = EditorView.theme({
  "&": {
    fontSize: "0.95rem",
    border: "1px solid var(--sl-color-gray-5, #d8d8d8)",
    borderRadius: "0.5rem",
  },
  ".cm-content": {
    fontFamily: "ui-monospace, SFMono-Regular, Menlo, Consolas, monospace",
    padding: "0.75rem 0",
  },
  ".cm-gutters": {
    backgroundColor: "transparent",
    borderRight: "1px solid var(--sl-color-gray-6, #e8e8e8)",
    color: "var(--sl-color-gray-3, #8a8a8a)",
  },
  "&.cm-focused": { outline: "2px solid var(--sl-color-accent, #0b5cad)" },
});

function sharedExtensions(): Extension[] {
  return [
    sql({ dialect: SQLite }),
    syntaxHighlighting(classHighlighter),
    editorTheme,
    EditorView.lineWrapping,
  ];
}

onMounted(() => {
  if (editorHost.value === null || printHost.value === null) return;
  editor = new EditorView({
    parent: editorHost.value,
    doc: sqlText.value,
    extensions: [
      basicSetup,
      ...sharedExtensions(),
      diagnosticField,
      EditorView.updateListener.of((update) => {
        if (update.docChanged) {
          sqlText.value = update.state.doc.toString();
          result.value = null;
          status.value = "";
        }
      }),
    ],
  });
  printView = new EditorView({
    parent: printHost.value,
    doc: "",
    extensions: [
      ...sharedExtensions(),
      EditorView.editable.of(false),
      EditorView.contentAttributes.of({
        "aria-label": "Canonical printed SQL",
      }),
    ],
  });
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
  try {
    const client = await ensureWasm();
    result.value = client.run(sqlText.value, dialectId.value);
    status.value = result.value.ok
      ? `Parsed ${String(result.value.statements.length)} statement(s).`
      : `${String(result.value.diagnostic.line)}:${String(result.value.diagnostic.col)}: ${result.value.diagnostic.message} (${result.value.diagnostic.kind})`;
  } catch (err) {
    status.value = err instanceof Error ? err.message : "run failed";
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
  status.value = "";
  editor?.dispatch({
    changes: { from: 0, to: editor.state.doc.length, insert: preset.sql },
    effects: setDiagnostic.of(null),
  });
}

const statements = computed<readonly AstNode[]>(() =>
  result.value?.ok === true ? result.value.statements : [],
);
const printed = computed<string>(() =>
  result.value?.ok === true ? result.value.printed : "",
);
const roundTrip = computed<boolean | null>(() =>
  result.value?.ok === true ? result.value.roundTrip : null,
);

watch(printed, (text) => {
  if (printView === null) return;
  printView.dispatch({
    changes: { from: 0, to: printView.state.doc.length, insert: text },
  });
});
</script>

<template>
  <div class="playground">
    <div class="controls">
      <label>
        Dialect
        <select v-model="dialectId">
          <option
            v-for="dialect in DIALECTS"
            :key="dialect.id"
            :value="dialect.id"
          >
            {{ dialect.label }}
          </option>
        </select>
      </label>
      <label>
        Preset
        <select v-model="presetIndex" @change="applyPreset">
          <option
            v-for="(preset, index) in PRESETS"
            :key="preset.name"
            :value="index"
          >
            {{ preset.name }}
          </option>
        </select>
      </label>
      <button type="button" :disabled="running" @click="run">Run</button>
    </div>

    <div ref="editorHost" class="editor-host"></div>

    <p role="status">{{ status }}</p>

    <h2>
      Canonical print
      <span v-if="roundTrip !== null" :data-state="roundTrip ? 'ok' : 'failed'">
        round-trip: {{ roundTrip ? "ok" : "failed" }}
      </span>
    </h2>
    <div ref="printHost" class="editor-host"></div>

    <h2>AST</h2>
    <div>
      <AstTree
        v-for="(stmt, index) in statements"
        :key="index"
        :label="`statement ${String(index)}`"
        :value="stmt"
      />
    </div>
  </div>
</template>

<style scoped>
.controls {
  display: flex;
  gap: 1rem;
  align-items: end;
  margin-bottom: 0.75rem;
  font-family: Helvetica, Arial, sans-serif;
}
.editor-host {
  margin-bottom: 0.75rem;
}
.editor-host :deep(.cm-editor) {
  background: var(--sl-color-bg, #ffffff);
  color: var(--sl-color-text, #1a1a1a);
}
.editor-host :deep(.cm-diagnostic-span) {
  background: rgba(220, 60, 60, 0.3);
  border-bottom: 2px solid #b3261e;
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
span[data-state="ok"] {
  color: #1a7f37;
}
span[data-state="failed"] {
  color: #b3261e;
}
</style>
