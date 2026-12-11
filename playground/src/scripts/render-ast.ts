/**
 * Rendering of serialized AST values as a collapsible
 * tree. Nodes render as disclosure elements labelled with
 * the node kind and span; fields render as labelled rows.
 */

import type { AstNode, AstValue, AstVariant, Span } from "./ast-types";

function spanLabel(span: Span): string {
  return `[${String(span.start)}, ${String(span.start + span.len)})`;
}

function isNode(value: AstValue): value is AstNode {
  return (
    typeof value === "object" &&
    value !== null &&
    !Array.isArray(value) &&
    "fields" in value
  );
}

function isVariant(value: AstValue): value is AstVariant {
  return (
    typeof value === "object" &&
    value !== null &&
    !Array.isArray(value) &&
    !("fields" in value)
  );
}

function scalarText(value: string | number | boolean | null): string {
  if (value === null) return "null";
  if (typeof value === "string") return JSON.stringify(value);
  return String(value);
}

function renderValue(value: AstValue, label: string): HTMLElement {
  if (isNode(value)) return renderNode(value, label);
  if (Array.isArray(value)) {
    const items: readonly AstValue[] = value;
    const details = document.createElement("details");
    const summary = document.createElement("summary");
    summary.textContent = `${label} (${String(items.length)})`;
    details.append(summary);
    const list = document.createElement("ul");
    items.forEach((item, index) => {
      const li = document.createElement("li");
      li.append(renderValue(item, `[${String(index)}]`));
      list.append(li);
    });
    details.append(list);
    return details;
  }
  if (isVariant(value)) {
    // Tagged-union variant: kind plus optional payload.
    const details = document.createElement("details");
    const summary = document.createElement("summary");
    summary.textContent = `${label}: ${value.kind}`;
    details.append(summary);
    if (value.value !== undefined) {
      const list = document.createElement("ul");
      const li = document.createElement("li");
      li.append(renderValue(value.value, "value"));
      list.append(li);
      details.append(list);
    }
    return details;
  }
  const span = document.createElement("span");
  if (value === null || typeof value !== "object") {
    span.textContent = `${label} = ${scalarText(value)}`;
  } else if (isVariant(value)) {
    span.textContent = `${label}: ${value.kind}`;
  } else {
    span.textContent = label;
  }
  return span;
}

function renderNode(node: AstNode, label: string): HTMLElement {
  const details = document.createElement("details");
  details.open = true;
  const summary = document.createElement("summary");
  const spanText = node.span === undefined ? "" : ` ${spanLabel(node.span)}`;
  summary.textContent = `${label}: ${node.kind}${spanText}`;
  details.append(summary);
  const list = document.createElement("ul");
  for (const [field, value] of Object.entries(node.fields)) {
    const li = document.createElement("li");
    li.append(renderValue(value, field));
    list.append(li);
  }
  details.append(list);
  return details;
}

export function renderStatements(statements: readonly AstNode[]): HTMLElement {
  const container = document.createElement("div");
  statements.forEach((stmt, index) => {
    container.append(renderNode(stmt, `statement ${String(index)}`));
  });
  return container;
}
