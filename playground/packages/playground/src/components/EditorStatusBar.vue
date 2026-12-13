<script setup lang="ts">
/**
 * Editor status bar: cursor line and column at the
 * bottom right of the editor pane, with the selection
 * length while text is selected, as in VS Code.
 */
import type { CursorStatus } from "@/composables/useMonaco";

defineProps<{
  status: CursorStatus;
}>();
</script>

<template>
  <div class="status-bar" data-testid="editor-status">
    <span>Ln {{ status.line }}, Col {{ status.column }}</span>
    <span v-if="status.selectedChars > 0">
      ({{ status.selectedChars }} selected)
    </span>
  </div>
</template>

<style scoped>
.status-bar {
  display: flex;
  justify-content: flex-end;
  gap: 0.35rem;
  padding: 0.3rem 0.9rem;
  border-top: 1px solid var(--sl-color-gray-6, #e8e8e8);
  color: var(--sl-color-gray-3, #8a8a8a);
  font-family: var(
    --sl-font-mono,
    "JetBrains Mono Variable",
    "JetBrains Mono",
    ui-monospace,
    SFMono-Regular,
    Menlo,
    Consolas,
    monospace
  );
  font-size: 0.8rem;
  line-height: 1.4;
  user-select: none;
}
</style>
