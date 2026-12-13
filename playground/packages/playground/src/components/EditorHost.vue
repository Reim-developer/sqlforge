<script setup lang="ts">
/**
 * Host element for a Monaco editor. The owning
 * component mounts its editor into the exposed element;
 * the composable sizes the host to the content between
 * its height bounds.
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
.editor-host {
  position: relative;
  background: var(--sl-color-bg, #ffffff);
}
.editor-host:focus-within {
  outline: 2px solid var(--sl-color-accent, #0b5cad);
  outline-offset: -2px;
}
/* The documentation theme adds flow-spacing margins to
   block elements in markdown content. Monaco positions
   its layers absolutely and accounts every pixel, so a
   margin on a layer shifts the text off the selection
   band; reset margins inside the editor. */
.editor-host :deep(.monaco-editor),
.editor-host :deep(.monaco-editor *) {
  margin: 0;
}
.editor-host :deep(.sqlforge-diagnostic-span) {
  background: var(--sl-color-red-low, rgba(220, 60, 60, 0.3));
  border-bottom: 2px solid var(--sl-color-red, #b3261e);
}
</style>
