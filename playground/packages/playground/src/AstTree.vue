<script setup lang="ts">
import type { AstNode, AstValue, AstVariant } from "@sqlforge/wasm-bridge";
import { computed } from "vue";

const props = defineProps<{
  label: string;
  value: AstValue;
}>();

type Shape =
  | { readonly kind: "node"; readonly node: AstNode }
  | { readonly kind: "array"; readonly items: readonly AstValue[] }
  | {
      readonly kind: "variant";
      readonly name: string;
      readonly payload: AstValue | undefined;
    }
  | { readonly kind: "scalar"; readonly text: string };

function scalarText(value: string | number | boolean | null): string {
  if (value === null) return "null";
  if (typeof value === "string") return JSON.stringify(value);
  return String(value);
}

function isNodeValue(value: AstValue): value is AstNode {
  return (
    typeof value === "object" &&
    value !== null &&
    !Array.isArray(value) &&
    "fields" in value
  );
}

function isVariantValue(value: AstValue): value is AstVariant {
  return (
    typeof value === "object" &&
    value !== null &&
    !Array.isArray(value) &&
    !("fields" in value)
  );
}

const shape = computed<Shape>(() => {
  const value = props.value;
  if (value === null || typeof value !== "object") {
    return { kind: "scalar", text: scalarText(value) };
  }
  if (Array.isArray(value)) {
    const items: readonly AstValue[] = value;
    return { kind: "array", items };
  }
  if (isNodeValue(value)) {
    return { kind: "node", node: value };
  }
  if (isVariantValue(value)) {
    return { kind: "variant", name: value.kind, payload: value.value };
  }
  return { kind: "scalar", text: scalarText(null) };
});

const spanLabel = computed<string>(() => {
  if (shape.value.kind !== "node") return "";
  const span = shape.value.node.span;
  return span === undefined
    ? ""
    : ` [${String(span.start)}, ${String(span.start + span.len)})`;
});
</script>

<template>
  <details v-if="shape.kind === 'node'" open>
    <summary>{{ label }}: {{ shape.node.kind }}{{ spanLabel }}</summary>
    <ul>
      <li v-for="(fieldValue, field) in shape.node.fields" :key="field">
        <AstTree :label="field" :value="fieldValue" />
      </li>
    </ul>
  </details>
  <details v-else-if="shape.kind === 'array'">
    <summary>{{ label }} ({{ shape.items.length }})</summary>
    <ul>
      <li v-for="(item, index) in shape.items" :key="index">
        <AstTree :label="`[${String(index)}]`" :value="item" />
      </li>
    </ul>
  </details>
  <details v-else-if="shape.kind === 'variant'">
    <summary>{{ label }}: {{ shape.name }}</summary>
    <ul v-if="shape.payload !== undefined">
      <li>
        <AstTree label="value" :value="shape.payload" />
      </li>
    </ul>
  </details>
  <span v-else>{{ label }} = {{ shape.text }}</span>
</template>

<style scoped>
ul {
  margin: 0.15rem 0 0.15rem 1.1rem;
  padding: 0;
  list-style: none;
}
summary {
  cursor: pointer;
  font-family: "SFMono-Regular", Consolas, monospace;
  font-size: 0.9rem;
}
</style>
