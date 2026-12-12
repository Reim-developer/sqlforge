<script setup lang="ts">
/**
 * A titled playground pane. The head carries the title
 * and an optional summary slot; the default slot is the
 * pane body.
 */
defineProps<{
  title: string;
  label: string;
  live?: boolean;
}>();
</script>

<template>
  <section
    class="pane"
    :aria-label="label"
    :aria-live="live ? 'polite' : undefined"
  >
    <div class="pane-head">
      <h3>{{ title }}</h3>
      <slot name="summary" />
    </div>
    <slot />
  </section>
</template>

<style scoped>
.pane {
  border: 1px solid var(--sl-color-gray-5, #d8d8d8);
  border-radius: 0.5rem;
  background: var(--sl-color-bg, #ffffff);
  overflow: hidden;
}
.pane-head {
  display: flex;
  align-items: baseline;
  gap: 0.75rem;
  padding: 0.6rem 0.9rem;
  border-bottom: 1px solid var(--sl-color-gray-6, #e8e8e8);
}
.pane-head h3 {
  margin: 0;
  font-size: 0.95rem;
  font-weight: 600;
}
</style>
