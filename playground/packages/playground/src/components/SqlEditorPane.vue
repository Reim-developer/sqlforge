<script setup lang="ts">
/**
 * The SQL input pane: owns the input Monaco editor and
 * its status bar. The parent mounts it after applying
 * any deep link, so the initial document and dialect
 * are final; document changes and run requests flow out
 * as emits, and preset or diagnostic updates flow in
 * through the exposed handle.
 */
import type { DialectId, Span } from "@sqlforge/wasm-bridge";
import { ref } from "vue";
import { useMonaco, type CursorStatus } from "@/composables/useMonaco";
import EditorHost from "@/components/EditorHost.vue";
import EditorStatusBar from "@/components/EditorStatusBar.vue";
import type { EditorHostHandle } from "@/components/handles";
import PaneShell from "@/components/PaneShell.vue";

const emit = defineEmits<{
  docChanged: [text: string];
  runRequest: [];
}>();

const hostComponent = ref<EditorHostHandle | null>(null);
const cursor = ref<CursorStatus>({ line: 1, column: 1, selectedChars: 0 });
const MIN_HEIGHT = 160;
const MAX_HEIGHT = 416;
const surfaceHeight = ref<number | null>(null);
const editor = useMonaco({
  readOnly: false,
  ariaLabel: "SQL input",
  minHeight: MIN_HEIGHT,
  maxHeight: MAX_HEIGHT,
  onSize: (height) => {
    surfaceHeight.value = height;
  },
  onDocChanged: (text) => {
    emit("docChanged", text);
  },
  onRunRequest: () => {
    emit("runRequest");
  },
  onCursorChanged: (status) => {
    cursor.value = status;
  },
});

const { ready, queuedDoc } = editor;

function mount(doc: string, dialectId: DialectId): void {
  const host = hostComponent.value?.host;
  if (host === null || host === undefined) return;
  editor.mount(host, doc, dialectId);
}

function setDoc(text: string): void {
  editor.setDoc(text);
  editor.showDiagnostic(null);
}

function setDialect(dialectId: DialectId): void {
  editor.setDialect(dialectId);
}

function showDiagnostic(span: Span | null): void {
  editor.showDiagnostic(span);
}

defineExpose({ mount, setDoc, setDialect, showDiagnostic });
</script>

<template>
  <PaneShell title="SQL" label="SQL input">
    <EditorHost
      ref="hostComponent"
      testid="sql-editor"
      :doc="queuedDoc"
      :ready="ready"
      :height="surfaceHeight"
      :min-height="MIN_HEIGHT"
      :max-height="MAX_HEIGHT"
    />
    <EditorStatusBar :status="cursor" />
  </PaneShell>
</template>
