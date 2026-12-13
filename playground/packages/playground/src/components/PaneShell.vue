<script setup lang="ts">
/**
 * A playground pane. The head carries the title when
 * one is given; a pane without a title renders its
 * body directly. The default slot is the pane body.
 */
defineProps<{
  title?: string;
  label: string;
}>();
</script>

<template>
  <section class="pane" :aria-label="label">
    <div v-if="title !== undefined" class="pane-head">
      <h3>{{ title }}</h3>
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
  padding: 0.6rem 0.9rem;
  border-bottom: 1px solid var(--sl-color-gray-6, #e8e8e8);
}
.pane-head h3 {
  margin: 0;
  font-size: 0.95rem;
  font-weight: 600;
}
</style>
