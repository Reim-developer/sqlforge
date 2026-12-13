<script setup lang="ts">
/**
 * The positioned diagnostic of a failed parse: kind,
 * line and column, and the plain-text rendering of
 * the diagnostic against the source, as the library
 * renders it for the terminal.
 */
import type { Diagnostic } from "@sqlforge/wasm-bridge";

defineProps<{
  diagnostic: Diagnostic;
}>();
</script>

<template>
  <div class="diagnostic-state" data-testid="result-diagnostic">
    <p class="diagnostic-head">
      <span class="diagnostic-kind">{{ diagnostic.kind }}</span>
      <span class="diagnostic-pos">
        line {{ diagnostic.line }}, column {{ diagnostic.col }}
      </span>
    </p>
    <pre class="diagnostic-rendered">{{ diagnostic.rendered }}</pre>
  </div>
</template>

<style scoped>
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
  font-family: var(
    --sl-font-mono,
    "JetBrains Mono Variable",
    "JetBrains Mono",
    ui-monospace,
    SFMono-Regular,
    Menlo,
    Consolas,
    "Liberation Mono",
    monospace
  );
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
.diagnostic-rendered {
  margin: 0;
  /* The documentation theme frames pre elements in
     markdown content with a border and padding. The
     rendered diagnostic sits on the panel surface, so
     it takes no frame of its own; the padding is the
     spacing the panel already renders with. */
  border: none;
  padding: 0.75rem 1rem;
  overflow-x: auto;
  font-family: var(
    --sl-font-mono,
    "JetBrains Mono Variable",
    "JetBrains Mono",
    ui-monospace,
    SFMono-Regular,
    Menlo,
    Consolas,
    "Liberation Mono",
    monospace
  );
  font-size: 0.85rem;
  line-height: 1.45;
}
</style>
