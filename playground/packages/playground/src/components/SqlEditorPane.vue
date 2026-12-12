<script setup lang="ts">
/**
 * The SQL input pane: owns the input CodeMirror editor.
 * The parent mounts it after applying any deep link, so
 * the initial document and dialect are final; document
 * changes and run requests flow out as emits, and preset
 * or diagnostic updates flow in through the exposed
 * handle.
 */
import type { DialectId, Span } from "@sqlforge/wasm-bridge";
import { ref } from "vue";
import { useCodeMirror } from "@/composables/useCodeMirror";
import EditorHost from "@/components/EditorHost.vue";
import type { EditorHostHandle } from "@/components/handles";
import PaneShell from "@/components/PaneShell.vue";
import {
  inputExtensions,
  setDiagnosticEffect,
  sqlExtensions,
} from "@/editor/extensions";

const emit = defineEmits<{
  docChanged: [text: string];
  runRequest: [];
}>();

const hostComponent = ref<EditorHostHandle | null>(null);
const editor = useCodeMirror();

function mount(doc: string, dialectId: DialectId): void {
  const host = hostComponent.value?.host;
  if (host === null || host === undefined) return;
  editor.mount(
    host,
    doc,
    inputExtensions(editor.compartment, dialectId, {
      onDocChanged: (text) => {
        emit("docChanged", text);
      },
      onRunRequest: () => {
        emit("runRequest");
      },
    }),
  );
}

function setDoc(text: string): void {
  editor.setDoc(text, [setDiagnosticEffect.of(null)]);
}

function setDialect(dialectId: DialectId): void {
  editor.reconfigureDialect(sqlExtensions(dialectId));
}

function showDiagnostic(span: Span | null): void {
  if (span === null) {
    editor.dispatchEffects([setDiagnosticEffect.of(null)]);
    return;
  }
  const from = Math.min(span.start, editor.docLength);
  const to = Math.min(from + Math.max(span.len, 1), editor.docLength);
  editor.dispatchEffects([
    setDiagnosticEffect.of({ from, to: Math.max(to, from + 1) }),
  ]);
}

defineExpose({ mount, setDoc, setDialect, showDiagnostic });
</script>

<template>
  <PaneShell title="SQL" label="SQL input">
    <EditorHost ref="hostComponent" testid="sql-editor" />
  </PaneShell>
</template>
