<script setup lang="ts">
/**
 * Host element for a Monaco editor. The owning
 * component mounts its editor into the exposed element;
 * the composable reports the content height between
 * its bounds and this host takes that height. While
 * the editor chunk loads, the skeleton occupies the
 * same box with the queued document, and the editor
 * surface stays transparent underneath it, so no
 * unstyled editor base ever shows. Once the editor is
 * created and laid out, the skeleton fades out over
 * the editor fading in, at identical geometry.
 */
import { computed, onBeforeUnmount, ref, watch } from "vue";
import EditorSkeleton from "@/components/EditorSkeleton.vue";
import {
  EDITOR_FONT_SIZE,
  EDITOR_GUTTER_WIDTH,
  EDITOR_LINE_HEIGHT,
  EDITOR_LINE_NUMBER_WIDTH,
  EDITOR_PADDING_BOTTOM,
  EDITOR_PADDING_TOP,
} from "@/editor/geometry";

const props = defineProps<{
  testid: string;
  /** The queued document, shown by the skeleton. */
  doc: string;
  /** The editor is created and laid out. */
  ready: boolean;
  /** Content height in pixels, null before it is known. */
  height: number | null;
  /** Host height bounds in pixels, as for the editor. */
  minHeight: number;
  maxHeight: number;
}>();

const host = ref<HTMLElement | null>(null);

// The skeleton stays through the crossfade, then
// leaves the tree; a remount brings it back.
const showSkeleton = ref(true);
let fadeTimer: ReturnType<typeof globalThis.setTimeout> | null = null;

watch(
  () => props.ready,
  (ready) => {
    if (fadeTimer !== null) {
      globalThis.clearTimeout(fadeTimer);
      fadeTimer = null;
    }
    if (ready) {
      fadeTimer = globalThis.setTimeout(() => {
        showSkeleton.value = false;
        fadeTimer = null;
      }, 220);
    } else {
      showSkeleton.value = true;
    }
  },
);

onBeforeUnmount(() => {
  if (fadeTimer !== null) globalThis.clearTimeout(fadeTimer);
});

// Geometry reaches the skeleton as CSS variables, so
// the placeholder and the editor share one definition.
const hostStyle = computed(() => ({
  height: props.height === null ? undefined : `${String(props.height)}px`,
  "--editor-font-size": `${String(EDITOR_FONT_SIZE)}px`,
  "--editor-line-height": `${String(EDITOR_LINE_HEIGHT)}px`,
  "--editor-padding-top": `${String(EDITOR_PADDING_TOP)}px`,
  "--editor-padding-bottom": `${String(EDITOR_PADDING_BOTTOM)}px`,
  "--editor-gutter-width": `${String(EDITOR_GUTTER_WIDTH)}px`,
  "--editor-line-number-width": `${String(EDITOR_LINE_NUMBER_WIDTH)}px`,
}));

defineExpose({ host });
</script>

<template>
  <div
    ref="host"
    class="editor-host"
    :class="{ 'is-ready': ready }"
    :data-testid="testid"
    :aria-busy="!ready"
    :style="hostStyle"
  >
    <EditorSkeleton
      v-if="showSkeleton"
      :class="{ 'is-fading': ready }"
      :doc="doc"
      :min-height="minHeight"
      :max-height="maxHeight"
      :cap-height="height"
    />
  </div>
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
/* The skeleton sizes the host in flow while loading;
   during the crossfade it overlays the editor at the
   same box, then leaves. */
.editor-host :deep(.editor-skeleton) {
  transition: opacity 180ms ease-out;
}
.editor-host :deep(.editor-skeleton.is-fading) {
  position: absolute;
  inset: 0;
  opacity: 0;
  pointer-events: none;
}
/* The editor fills the host under the skeleton.
   Opacity, never display: none, hides it before the
   first layout, so Monaco still measures real
   geometry and the fade reveals a finished surface. */
.editor-host :deep(.monaco-editor) {
  position: absolute;
  inset: 0;
  opacity: 0;
  transition: opacity 180ms ease-out;
}
.editor-host.is-ready :deep(.monaco-editor) {
  opacity: 1;
}
@media (prefers-reduced-motion: reduce) {
  .editor-host :deep(.editor-skeleton),
  .editor-host :deep(.monaco-editor) {
    transition: none;
  }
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
