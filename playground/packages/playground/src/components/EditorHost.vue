<script setup lang="ts">
/**
 * Host element for a CodeMirror editor, with the token
 * colors both editors share. The owning component mounts
 * its editor into the exposed element.
 */
import { ref } from "vue";

defineProps<{
  testid: string;
}>();

const host = ref<HTMLElement | null>(null);

defineExpose({ host });
</script>

<template>
  <div ref="host" class="editor-host" :data-testid="testid" />
</template>

<style scoped>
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
</style>
