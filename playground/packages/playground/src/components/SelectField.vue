<script setup lang="ts" generic="T extends string | number">
/**
 * A labeled native select over typed options. The value
 * type is generic so dialect ids and preset indices keep
 * their types through v-model.
 */
export interface SelectOption<T extends string | number> {
  readonly value: T;
  readonly label: string;
  readonly disabled?: boolean;
}

const props = defineProps<{
  id: string;
  label: string;
  testid: string;
  modelValue: T;
  options: readonly SelectOption<T>[];
}>();

const emit = defineEmits<{
  "update:modelValue": [value: T];
}>();

function onChange(event: Event): void {
  const select = event.target as HTMLSelectElement;
  // The option value round-trips through the DOM as a
  // string; recover the typed value from the option list
  // by index instead of parsing it back.
  const option = props.options[select.selectedIndex];
  if (option !== undefined) emit("update:modelValue", option.value);
}
</script>

<template>
  <div class="control">
    <label :for="id">{{ label }}</label>
    <select
      :id="id"
      :value="modelValue"
      :data-testid="testid"
      @change="onChange"
    >
      <option
        v-for="option in options"
        :key="String(option.value)"
        :value="option.value"
        :disabled="option.disabled"
      >
        {{ option.label }}
      </option>
    </select>
  </div>
</template>

<style scoped>
.control label {
  display: block;
  margin-bottom: 0.3rem;
  font-size: 0.8rem;
  font-weight: 600;
  letter-spacing: 0.02em;
  color: var(--sl-color-gray-2, #5a5a5a);
}
.control select {
  font: inherit;
  font-size: 0.95rem;
  color: var(--sl-color-text, #1a1a1a);
  background: var(--sl-color-bg, #ffffff);
  border: 1px solid var(--sl-color-gray-5, #d8d8d8);
  border-radius: 0.375rem;
  padding: 0.45rem 0.6rem;
}
</style>
