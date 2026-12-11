<script setup lang="ts">
import {
  DIALECTS,
  SqlforgeWasm,
  type AstNode,
  type DialectId,
  type RunResult,
} from "@sqlforge/wasm-bridge";
import { computed, ref } from "vue";
import AstTree from "@/AstTree.vue";
import { PRESETS } from "@/presets";

const props = defineProps<{
  wasmUrl: string;
}>();

const sql = ref<string>(PRESETS[0]?.sql ?? "");
const dialectId = ref<DialectId>(0);
const presetIndex = ref<number>(0);
const running = ref<boolean>(false);
const status = ref<string>("");
const result = ref<RunResult | null>(null);

let wasm: SqlforgeWasm | null = null;

async function ensureWasm(): Promise<SqlforgeWasm> {
  wasm ??= await SqlforgeWasm.load(props.wasmUrl);
  return wasm;
}

async function run(): Promise<void> {
  running.value = true;
  try {
    const client = await ensureWasm();
    result.value = client.run(sql.value, dialectId.value);
    status.value = result.value.ok
      ? `Parsed ${String(result.value.statements.length)} statement(s).`
      : `${String(result.value.diagnostic.line)}:${String(result.value.diagnostic.col)}: ${result.value.diagnostic.message} (${result.value.diagnostic.kind})`;
  } catch (err) {
    status.value = err instanceof Error ? err.message : "run failed";
    result.value = null;
  } finally {
    running.value = false;
  }
}

function applyPreset(): void {
  const preset = PRESETS[presetIndex.value];
  if (preset === undefined) return;
  sql.value = preset.sql;
  dialectId.value = preset.dialectId;
  result.value = null;
  status.value = "";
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

const highlight = computed<{
  before: string;
  marked: string;
  after: string;
} | null>(() => {
  if (result.value?.ok !== false) return null;
  const span = result.value.diagnostic.span;
  const len = Math.max(span.len, 1);
  return {
    before: sql.value.slice(0, span.start),
    marked: sql.value.slice(span.start, span.start + len),
    after: sql.value.slice(span.start + len),
  };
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

    <div class="editor-wrap">
      <pre
        aria-hidden="true"
      ><template v-if="highlight">{{ highlight.before }}<mark>{{ highlight.marked }}</mark>{{ highlight.after }}</template></pre>
      <textarea
        v-model="sql"
        rows="8"
        spellcheck="false"
        @input="result = null"
      ></textarea>
    </div>

    <p role="status">{{ status }}</p>

    <h2>
      Canonical print
      <span v-if="roundTrip !== null" :data-state="roundTrip ? 'ok' : 'failed'">
        round-trip: {{ roundTrip ? "ok" : "failed" }}
      </span>
    </h2>
    <pre>{{ printed }}</pre>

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
.editor-wrap {
  position: relative;
}
.editor-wrap textarea,
.editor-wrap pre {
  font-family: "SFMono-Regular", Consolas, monospace;
  font-size: 0.95rem;
  line-height: 1.45;
  padding: 0.75rem;
  margin: 0;
  white-space: pre-wrap;
  word-wrap: break-word;
}
.editor-wrap textarea {
  position: relative;
  width: 100%;
  box-sizing: border-box;
  background: transparent;
  color: inherit;
}
.editor-wrap pre {
  position: absolute;
  inset: 0;
  overflow: hidden;
  color: transparent;
  pointer-events: none;
}
.editor-wrap mark {
  background: rgba(220, 60, 60, 0.35);
  color: transparent;
}
span[data-state="ok"] {
  color: #1a7f37;
}
span[data-state="failed"] {
  color: #b3261e;
}
</style>
