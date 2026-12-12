<script setup lang="ts">
/**
 * The sqlforge playground: SQL input with dialect-aware
 * completion, and the parse result as AST, canonical
 * print, or positioned diagnostic. Composition only:
 * state lives in usePlayground, the editors in their
 * panes, and the controls and result rendering in their
 * components.
 */
import { onMounted, ref, watch } from "vue";
import PlaygroundControls from "@/components/PlaygroundControls.vue";
import ResultPane from "@/components/ResultPane.vue";
import SqlEditorPane from "@/components/SqlEditorPane.vue";
import type { SqlEditorHandle } from "@/components/handles";
import { usePlayground } from "@/composables/usePlayground";

const props = defineProps<{
  wasmUrl: string;
}>();

const editorPane = ref<SqlEditorHandle | null>(null);

const playground = usePlayground(props.wasmUrl, {
  onPresetSql: (sql) => editorPane.value?.setDoc(sql),
});
const {
  sqlText,
  dialectId,
  presetIndex,
  running,
  result,
  failure,
  stale,
  phase,
  statements,
  printed,
  roundTrip,
  diagnostic,
  diagnosticExcerpt,
} = playground;

// The editor dialect follows the selector; the result
// pane reconfigures its print editor from the same prop.
watch(dialectId, (id) => {
  editorPane.value?.setDialect(id);
});

// The diagnostic span highlight follows the result: set
// on a failed run, cleared when the result clears.
watch(result, () => {
  editorPane.value?.showDiagnostic(diagnostic.value?.span ?? null);
});

onMounted(() => {
  playground.applyDeepLink(globalThis.location.search);
  editorPane.value?.mount(sqlText.value, dialectId.value);
  playground.warmWasm();
});
</script>

<template>
  <div class="playground">
    <PlaygroundControls
      v-model:dialect-id="dialectId"
      v-model:preset-index="presetIndex"
      :running="running"
      @run="playground.run"
    />
    <SqlEditorPane
      ref="editorPane"
      @doc-changed="playground.onDocChanged"
      @run-request="playground.run"
    />
    <ResultPane
      :phase="phase"
      :stale="stale"
      :failure="failure"
      :diagnostic="diagnostic"
      :diagnostic-excerpt="diagnosticExcerpt"
      :statements="statements"
      :printed="printed"
      :round-trip="roundTrip"
      :dialect-id="dialectId"
    />
  </div>
</template>

<style scoped>
.playground {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}
</style>
