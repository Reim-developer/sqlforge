<script setup lang="ts">
import type { AstNode, AstValue, AstVariant } from "@sqlforge/wasm-bridge";
import { computed } from "vue";

const props = withDefaults(
  defineProps<{
    label: string;
    value: AstValue;
    depth?: number;
  }>(),
  { depth: 0 },
);

type ScalarKind = "string" | "number" | "boolean" | "null";

type Shape =
  | { readonly kind: "node"; readonly node: AstNode }
  | { readonly kind: "array"; readonly items: readonly AstValue[] }
  | {
      readonly kind: "variant";
      readonly name: string;
      readonly payload: AstValue | undefined;
    }
  | {
      readonly kind: "scalar";
      readonly text: string;
      readonly scalarKind: ScalarKind;
    };

function scalarShape(value: string | number | boolean | null): Shape {
  if (value === null) {
    return { kind: "scalar", text: "null", scalarKind: "null" };
  }
  if (typeof value === "string") {
    return {
      kind: "scalar",
      text: JSON.stringify(value),
      scalarKind: "string",
    };
  }
  if (typeof value === "boolean") {
    return { kind: "scalar", text: String(value), scalarKind: "boolean" };
  }
  return { kind: "scalar", text: String(value), scalarKind: "number" };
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
    return scalarShape(value);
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
  return scalarShape(null);
});

// The first levels render open so the tree reads as a
// result at a glance; deeper structure stays folded
// until expanded.
const initiallyOpen = computed<boolean>(() => props.depth <= 2);

const spanLabel = computed<string>(() => {
  if (shape.value.kind !== "node") return "";
  const span = shape.value.node.span;
  return span === undefined
    ? ""
    : `[${String(span.start)}, ${String(span.start + span.len)})`;
});
</script>

<template>
  <details v-if="shape.kind === 'node'" class="tree-node" open>
    <summary>
      <span class="field-label">{{ label }}</span>
      <span class="node-kind">{{ shape.node.kind }}</span>
      <span v-if="spanLabel !== ''" class="span-badge">{{ spanLabel }}</span>
    </summary>
    <ul>
      <li v-for="(fieldValue, field) in shape.node.fields" :key="field">
        <AstTree :label="field" :value="fieldValue" :depth="depth + 1" />
      </li>
    </ul>
  </details>
  <details
    v-else-if="shape.kind === 'array' && shape.items.length > 0"
    class="tree-node"
    :open="initiallyOpen"
  >
    <summary>
      <span class="field-label">{{ label }}</span>
      <span class="count-badge">{{ shape.items.length }}</span>
    </summary>
    <ul>
      <li v-for="(item, index) in shape.items" :key="index">
        <AstTree
          :label="`[${String(index)}]`"
          :value="item"
          :depth="depth + 1"
        />
      </li>
    </ul>
  </details>
  <details
    v-else-if="shape.kind === 'variant'"
    class="tree-node"
    :open="initiallyOpen"
  >
    <summary>
      <span class="field-label">{{ label }}</span>
      <span class="variant-name">{{ shape.name }}</span>
    </summary>
    <ul v-if="shape.payload !== undefined">
      <li>
        <AstTree label="value" :value="shape.payload" :depth="depth + 1" />
      </li>
    </ul>
  </details>
  <span v-else-if="shape.kind === 'array'" class="scalar-row">
    <span class="field-label">{{ label }}</span>
    <span class="equals">=</span>
    <span class="scalar scalar-null">[]</span>
  </span>
  <span v-else class="scalar-row">
    <span class="field-label">{{ label }}</span>
    <span class="equals">=</span>
    <span :class="`scalar scalar-${shape.scalarKind}`">{{ shape.text }}</span>
  </span>
</template>

<style scoped>
.tree-node,
.scalar-row {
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
  font-size: 0.875rem;
  line-height: 1.55;
}
summary {
  cursor: pointer;
  display: flex;
  align-items: baseline;
  gap: 0.45rem;
  padding: 0.1rem 0.25rem;
  border-radius: 0.25rem;
}
summary:hover {
  background: var(--sl-color-gray-6, rgba(127, 127, 127, 0.12));
}
summary::marker {
  color: var(--sl-color-gray-3, #8a8a8a);
}
ul {
  margin: 0.1rem 0 0.1rem 0.55rem;
  padding: 0 0 0 0.9rem;
  list-style: none;
  border-left: 1px solid var(--sl-color-gray-5, #d8d8d8);
}
li {
  margin: 0.1rem 0;
}
.field-label {
  color: var(--sl-color-gray-2, #5a5a5a);
}
.node-kind {
  color: var(--sl-color-accent-high, var(--sl-color-accent, #0b5cad));
  font-weight: 600;
}
.variant-name {
  color: var(--sl-color-purple, #8250df);
  font-weight: 600;
}
.span-badge,
.count-badge {
  font-size: 0.72rem;
  color: var(--sl-color-gray-3, #8a8a8a);
  background: var(--sl-color-gray-6, rgba(127, 127, 127, 0.14));
  border-radius: 0.5rem;
  padding: 0.05rem 0.4rem;
  white-space: nowrap;
}
.scalar-row {
  display: inline-flex;
  align-items: baseline;
  gap: 0.45rem;
  padding: 0.1rem 0.25rem;
}
.equals {
  color: var(--sl-color-gray-3, #8a8a8a);
}
.scalar-string {
  color: var(--sl-color-green, #1a7f37);
}
.scalar-number {
  color: var(--sl-color-orange, #bc4c00);
}
.scalar-boolean,
.scalar-null {
  color: var(--sl-color-purple, #8250df);
}
</style>
