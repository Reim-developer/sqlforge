<script setup lang="ts">
/**
 * The result pane: renders the playground phase. Empty
 * and failure states are messages, the diagnostic phase
 * is the DiagnosticView, and success shows the AST tree
 * first with the canonical print and its round-trip
 * verdict second. The print editor exists only in the
 * success state and follows the printed form.
 */
import type { AstNode, Diagnostic, DialectId } from "@sqlforge/wasm-bridge";
import { computed, nextTick, ref, watch } from "vue";
import { useMonaco } from "@/composables/useMonaco";
import type { PlaygroundPhase } from "@/composables/usePlayground";
import AstTree from "@/components/AstTree.vue";
import DiagnosticView from "@/components/DiagnosticView.vue";
import EditorHost from "@/components/EditorHost.vue";
import type { EditorHostHandle } from "@/components/handles";
import PaneShell from "@/components/PaneShell.vue";

const props = defineProps<{
  phase: PlaygroundPhase;
  stale: boolean;
  failure: string | null;
  diagnostic: Diagnostic | null;
  statements: readonly AstNode[];
  printed: string | null;
  roundTrip: boolean | null;
  dialectId: DialectId;
}>();

// The pane carries no visible head: the diagnostic
// panel and the AST already state the outcome. The
// status line keeps that outcome announced to screen
// readers through the live region below.
const statusText = computed<string>(() => {
  switch (props.phase) {
    case "success":
      return `${String(props.statements.length)} statement(s) parsed`;
    case "diagnostic":
      return props.diagnostic === null
        ? "Syntax error"
        : `Syntax error: ${props.diagnostic.kind} at line ${String(props.diagnostic.line)}, column ${String(props.diagnostic.col)}`;
    case "failure":
      return "The parser module could not run";
    case "empty":
      return props.stale
        ? "The input changed since the last run"
        : "No result yet";
  }
});

const astHost = ref<HTMLElement | null>(null);
const printHostComponent = ref<EditorHostHandle | null>(null);
const PRINT_MIN_HEIGHT = 64;
const PRINT_MAX_HEIGHT = 416;
const printHeight = ref<number | null>(null);
const printEditor = useMonaco({
  readOnly: true,
  ariaLabel: "Canonical printed SQL",
  minHeight: PRINT_MIN_HEIGHT,
  maxHeight: PRINT_MAX_HEIGHT,
  onSize: (height) => {
    printHeight.value = height;
  },
});
const { ready: printReady, queuedDoc: printDoc } = printEditor;
let printMounted = false;

function setAllDetails(open: boolean): void {
  astHost.value?.querySelectorAll("details").forEach((node) => {
    node.open = open;
  });
}

watch(
  () => props.dialectId,
  (id) => {
    if (printMounted) printEditor.setDialect(id);
  },
);

watch(
  () => props.printed,
  async (printed) => {
    if (printed === null) {
      printEditor.destroy();
      printMounted = false;
      printHeight.value = null;
      return;
    }
    await nextTick();
    const host = printHostComponent.value?.host;
    if (host === null || host === undefined) return;
    if (!printMounted) {
      printEditor.mount(host, "", props.dialectId);
      printMounted = true;
    }
    // Display form: the canonical text without its
    // trailing newline, which would render as a stray
    // empty second line.
    printEditor.setDoc(printed.trimEnd());
  },
);
</script>

<template>
  <PaneShell label="Result">
    <p
      class="visually-hidden"
      role="status"
      aria-live="polite"
      data-testid="result-status"
    >
      {{ statusText }}
    </p>

    <div
      v-if="phase === 'empty'"
      class="empty-state"
      data-testid="result-empty"
    >
      <p v-if="stale">
        The input changed since the last run. Run again to refresh the result.
      </p>
      <p v-else>
        No result yet. Write SQL and press Run: a successful parse shows the AST
        here, and a syntax error shows the positioned diagnostic.
      </p>
    </div>

    <div
      v-else-if="phase === 'failure'"
      class="failure-state"
      data-testid="result-failure"
    >
      <p>The parser module could not run: {{ failure }}</p>
    </div>

    <DiagnosticView
      v-else-if="phase === 'diagnostic' && diagnostic !== null"
      :diagnostic="diagnostic"
    />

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
        <EditorHost
          ref="printHostComponent"
          class="print-host"
          testid="print-pane"
          :doc="printDoc"
          :ready="printReady"
          :height="printHeight"
          :min-height="PRINT_MIN_HEIGHT"
          :max-height="PRINT_MAX_HEIGHT"
        />
      </div>
    </template>
  </PaneShell>
</template>

<style scoped>
.visually-hidden {
  position: absolute;
  width: 1px;
  height: 1px;
  margin: -1px;
  padding: 0;
  overflow: hidden;
  clip-path: inset(50%);
  white-space: nowrap;
  border: 0;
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
