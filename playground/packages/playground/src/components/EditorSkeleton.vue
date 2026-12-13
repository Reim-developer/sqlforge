<script setup lang="ts">
/**
 * Loading placeholder for a Monaco editor. It occupies
 * the exact box the editor will occupy: the same
 * gutter width, line height, and padding, between the
 * same height bounds. The queued document is shown
 * read-only as code, so the query is visible before
 * the editor chunk arrives; with no document yet, code
 * lines render as shimmer bars in the site palette.
 * Colors come from the site theme variables, so both
 * color schemes follow the data-theme mechanism.
 */
import { computed } from "vue";
import {
  EDITOR_LINE_HEIGHT,
  EDITOR_PADDING_BOTTOM,
  EDITOR_PADDING_TOP,
} from "@/editor/geometry";

const props = defineProps<{
  /** The queued document text, empty before it is known. */
  doc: string;
  /** Host height bounds in pixels, as for the editor. */
  minHeight: number;
  maxHeight: number;
  /** Final host height once known; caps the box early. */
  capHeight: number | null;
}>();

const lines = computed<readonly string[]>(() =>
  props.doc.length === 0 ? [] : props.doc.split("\n"),
);

// Shimmer rows fill the minimum height exactly: as
// many whole lines as fit between the padding bounds.
const barRows = computed<readonly number[]>(() => {
  const fit = Math.floor(
    (props.minHeight - EDITOR_PADDING_TOP - EDITOR_PADDING_BOTTOM) /
      EDITOR_LINE_HEIGHT,
  );
  const widths = [62, 45, 70, 38, 55, 48];
  return Array.from(
    { length: Math.max(1, fit) },
    (_, index) => widths[index % widths.length] ?? 50,
  );
});

const boxStyle = computed(() => ({
  minHeight: `${String(props.minHeight)}px`,
  maxHeight: `${String(props.capHeight ?? props.maxHeight)}px`,
  height: props.capHeight === null ? undefined : `${String(props.capHeight)}px`,
}));
</script>

<template>
  <div
    class="editor-skeleton"
    data-testid="editor-skeleton"
    aria-hidden="true"
    :style="boxStyle"
  >
    <template v-if="lines.length > 0">
      <div v-for="(line, index) in lines" :key="index" class="skeleton-row">
        <span class="skeleton-gutter">{{ index + 1 }}</span>
        <span class="skeleton-code">{{ line.length === 0 ? " " : line }}</span>
      </div>
    </template>
    <template v-else>
      <div v-for="(width, index) in barRows" :key="index" class="skeleton-row">
        <span class="skeleton-gutter skeleton-gutter-bar" />
        <span class="skeleton-bar" :style="{ width: `${String(width)}%` }" />
      </div>
    </template>
  </div>
</template>

<style scoped>
.editor-skeleton {
  position: relative;
  z-index: 1;
  box-sizing: border-box;
  margin: 0;
  overflow: hidden;
  padding: var(--editor-padding-top, 12px) 0 var(--editor-padding-bottom, 12px);
  background: var(--sl-color-bg, #ffffff);
  color: var(--sl-color-text, #16283f);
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
  font-size: var(--editor-font-size, 15px);
  line-height: var(--editor-line-height, 23px);
  user-select: none;
}
/* A faint sweep marks the surface as loading without
   hiding the queued query under it. */
.editor-skeleton::after {
  content: "";
  position: absolute;
  inset: 0;
  pointer-events: none;
  background: linear-gradient(
    100deg,
    transparent 30%,
    var(--sl-color-accent-low, rgba(3, 105, 161, 0.12)) 50%,
    transparent 70%
  );
  background-size: 200% 100%;
  opacity: 0.35;
  animation: skeleton-sweep 1.6s ease-in-out infinite;
}
.skeleton-row {
  display: flex;
  align-items: flex-start;
  margin: 0;
}
.skeleton-gutter {
  flex: 0 0 var(--editor-gutter-width, 37px);
  box-sizing: border-box;
  width: var(--editor-gutter-width, 37px);
  padding-right: calc(
    var(--editor-gutter-width, 37px) - var(--editor-line-number-width, 27px)
  );
  text-align: right;
  color: var(--sl-color-gray-4, #71869c);
}
.skeleton-code {
  flex: 1 1 auto;
  min-width: 0;
  white-space: pre-wrap;
  overflow-wrap: break-word;
}
.skeleton-gutter-bar {
  height: 0.62em;
  margin-top: 0.32em;
  border-radius: 0.2em;
  background: var(--sl-color-gray-6, #e8eff6);
  background-clip: content-box;
}
.skeleton-bar {
  height: 0.62em;
  margin-top: 0.32em;
  border-radius: 0.2em;
  background: linear-gradient(
    100deg,
    var(--sl-color-gray-6, #e8eff6) 30%,
    var(--sl-color-accent-low, rgba(3, 105, 161, 0.12)) 50%,
    var(--sl-color-gray-6, #e8eff6) 70%
  );
  background-size: 200% 100%;
  animation: skeleton-sweep 1.6s ease-in-out infinite;
}
@keyframes skeleton-sweep {
  from {
    background-position: 120% 0;
  }
  to {
    background-position: -80% 0;
  }
}
@media (prefers-reduced-motion: reduce) {
  .editor-skeleton::after,
  .skeleton-bar {
    animation: none;
  }
}
</style>
