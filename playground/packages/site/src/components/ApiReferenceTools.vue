<script setup lang="ts">
/**
 * Filter and copy tools for a generated API reference
 * page. The page content is complete without JavaScript;
 * this island only enhances it: typing filters the
 * declaration entries in place, and each entry heading
 * gains a copy-signature button. One island per page,
 * however many declarations the page lists.
 */
import { onMounted, ref, watch } from "vue";

interface EntryBlock {
  readonly name: string;
  readonly nodes: HTMLElement[];
  readonly group: HTMLElement | null;
}

const query = ref<string>("");
const visible = ref<number>(0);
const total = ref<number>(0);
let entries: EntryBlock[] = [];

function collectEntries(): EntryBlock[] {
  const content = globalThis.document.querySelector(".sl-markdown-content");
  if (content === null) return [];
  const blocks: EntryBlock[] = [];
  let group: HTMLElement | null = null;
  let current: EntryBlock | null = null;
  // Starlight wraps headings in .sl-heading-wrapper
  // elements; the wrapper is the entry's first node and
  // the heading inside it carries the name and anchor.
  for (const child of content.children) {
    if (!(child instanceof HTMLElement)) continue;
    const heading = child.querySelector(":scope > h2, :scope > h3");
    if (heading instanceof HTMLElement && heading.tagName === "H2") {
      group = child;
      current = null;
    } else if (heading instanceof HTMLElement && heading.tagName === "H3") {
      current = {
        name: heading.textContent.trim().toLowerCase(),
        nodes: [child],
        group,
      };
      blocks.push(current);
      if (!heading.classList.contains("api-module")) {
        addCopyButton(heading);
      }
    } else if (current !== null) {
      current.nodes.push(child);
    }
  }
  return blocks;
}

function addCopyButton(heading: HTMLElement): void {
  if (heading.querySelector(".api-copy") !== null) return;
  const button = globalThis.document.createElement("button");
  button.type = "button";
  button.className = "api-copy";
  button.textContent = "Copy";
  button.addEventListener("click", () => {
    let node = (heading.parentElement ?? heading).nextElementSibling;
    while (
      node !== null &&
      node.querySelector(":scope > h2, :scope > h3") === null
    ) {
      const code = node.querySelector("code");
      if (code !== null) {
        void globalThis.navigator.clipboard
          .writeText(code.textContent)
          .then(() => {
            button.textContent = "Copied";
            globalThis.setTimeout(() => {
              button.textContent = "Copy";
            }, 1600);
          })
          .catch(() => {
            button.textContent = "Copy failed";
          });
        return;
      }
      node = node.nextElementSibling;
    }
  });
  heading.appendChild(button);
}

function applyFilter(): void {
  const needle = query.value.trim().toLowerCase();
  let shown = 0;
  const groupVisible = new Map<HTMLElement, boolean>();
  for (const entry of entries) {
    const match = needle.length === 0 || entry.name.includes(needle);
    for (const node of entry.nodes) {
      node.style.display = match ? "" : "none";
    }
    if (match) shown += 1;
    if (entry.group !== null) {
      groupVisible.set(
        entry.group,
        (groupVisible.get(entry.group) ?? false) || match,
      );
    }
  }
  for (const [group, anyVisible] of groupVisible) {
    group.style.display = anyVisible ? "" : "none";
  }
  visible.value = shown;
}

watch(query, applyFilter);

onMounted(() => {
  entries = collectEntries();
  total.value = entries.length;
  visible.value = entries.length;
});
</script>

<template>
  <div class="api-tools" data-testid="api-tools">
    <label for="api-filter">Filter</label>
    <input
      id="api-filter"
      v-model="query"
      type="search"
      placeholder="Declaration name, for example parse"
      data-testid="api-filter"
    />
    <span class="api-count" aria-live="polite" data-testid="api-count">
      {{ visible }} of {{ total }}
    </span>
  </div>
</template>
