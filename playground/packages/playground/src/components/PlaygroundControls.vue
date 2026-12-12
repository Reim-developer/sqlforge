<script setup lang="ts">
/**
 * Playground controls: dialect selector, preset
 * selector, and the run button. State lives in the
 * playground composable; this component is typed props
 * in, typed emits out.
 */
import { DIALECTS, type DialectId } from "@sqlforge/wasm-bridge";
import { computed } from "vue";
import SelectField, { type SelectOption } from "@/components/SelectField.vue";
import { PRESETS } from "@/presets";

defineProps<{
  dialectId: DialectId;
  presetIndex: number;
  running: boolean;
}>();

const emit = defineEmits<{
  "update:dialectId": [value: DialectId];
  "update:presetIndex": [value: number];
  run: [];
}>();

const dialectOptions = computed<readonly SelectOption<DialectId>[]>(() =>
  DIALECTS.map((dialect) => ({ value: dialect.id, label: dialect.label })),
);

const presetOptions = computed<readonly SelectOption<number>[]>(() => [
  { value: -1, label: "Linked example", disabled: true },
  ...PRESETS.map((preset, index) => ({ value: index, label: preset.name })),
]);
</script>

<template>
  <div class="controls">
    <SelectField
      id="playground-dialect"
      label="Dialect"
      testid="dialect-select"
      :model-value="dialectId"
      :options="dialectOptions"
      @update:model-value="emit('update:dialectId', $event)"
    />
    <SelectField
      id="playground-preset"
      label="Preset"
      testid="preset-select"
      :model-value="presetIndex"
      :options="presetOptions"
      @update:model-value="emit('update:presetIndex', $event)"
    />
    <button
      type="button"
      class="run-button"
      data-testid="run-button"
      :disabled="running"
      @click="emit('run')"
    >
      {{ running ? "Running…" : "Run" }}
    </button>
    <span class="run-hint">Ctrl / Cmd + Enter</span>
  </div>
</template>

<style scoped>
.controls {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem 1rem;
  align-items: end;
}
.run-button {
  font: inherit;
  font-size: 0.95rem;
  font-weight: 600;
  color: var(--sl-color-text-invert, #ffffff);
  background: var(--sl-color-accent, #0b5cad);
  border: 1px solid transparent;
  border-radius: 0.375rem;
  padding: 0.45rem 1.4rem;
  cursor: pointer;
}
.run-button:hover:not(:disabled) {
  background: var(--sl-color-accent-high, var(--sl-color-accent, #0b5cad));
}
.run-button:disabled {
  opacity: 0.6;
  cursor: wait;
}
.run-hint {
  font-size: 0.8rem;
  color: var(--sl-color-gray-3, #8a8a8a);
  padding-bottom: 0.55rem;
}
</style>
