/**
 * CodeMirror theme for the playground editors. Editor
 * chrome follows the Starlight theme variables so the
 * editor, its autocomplete popup, and the surrounding
 * page share one palette in both color schemes.
 */
import type { Extension } from "@codemirror/state";
import { EditorView } from "@codemirror/view";

// The host page loads JetBrains Mono (the documentation
// site self-hosts it); the system stack remains as the
// fallback for other embeddings.
export const MONO_FONT =
  "'JetBrains Mono Variable', 'JetBrains Mono', ui-monospace, SFMono-Regular, Menlo, Consolas, 'Liberation Mono', monospace";

export function makeEditorTheme(contentMinHeight: string): Extension {
  return EditorView.theme({
    "&": {
      fontSize: "0.95rem",
      backgroundColor: "var(--sl-color-bg, #ffffff)",
      color: "var(--sl-color-text, #1a1a1a)",
    },
    ".cm-content": {
      fontFamily: MONO_FONT,
      padding: "0.75rem 0",
      minHeight: contentMinHeight,
    },
    ".cm-scroller": {
      maxHeight: "26rem",
      overflow: "auto",
      lineHeight: "1.5",
    },
    ".cm-gutters": {
      backgroundColor: "transparent",
      borderRight: "1px solid var(--sl-color-gray-6, #e8e8e8)",
      color: "var(--sl-color-gray-3, #8a8a8a)",
    },
    ".cm-activeLine": {
      backgroundColor:
        "color-mix(in srgb, var(--sl-color-accent-low, rgba(11, 92, 173, 0.16)) 45%, transparent)",
    },
    ".cm-activeLineGutter": {
      backgroundColor:
        "color-mix(in srgb, var(--sl-color-accent-low, rgba(11, 92, 173, 0.16)) 45%, transparent)",
    },
    ".cm-selectionBackground, &.cm-focused .cm-selectionBackground": {
      backgroundColor: "var(--sl-color-accent-low, rgba(11, 92, 173, 0.3))",
    },
    "&.cm-focused": {
      outline: "2px solid var(--sl-color-accent, #0b5cad)",
      outlineOffset: "-2px",
    },
    ".cm-tooltip": {
      backgroundColor: "var(--sl-color-bg-nav, var(--sl-color-bg, #ffffff))",
      color: "var(--sl-color-text, #1a1a1a)",
      border: "1px solid var(--sl-color-gray-5, #d8d8d8)",
      borderRadius: "0.375rem",
      boxShadow: "0 4px 16px rgba(0, 0, 0, 0.25)",
    },
    ".cm-tooltip.cm-tooltip-autocomplete > ul": {
      fontFamily: MONO_FONT,
      fontSize: "0.875rem",
      maxHeight: "16rem",
      minWidth: "15rem",
    },
    ".cm-tooltip-autocomplete ul li": {
      padding: "0.3rem 0.55rem",
    },
    ".cm-tooltip-autocomplete ul li[aria-selected]": {
      backgroundColor: "var(--sl-color-accent, #0b5cad)",
      color: "var(--sl-color-text-invert, #ffffff)",
    },
    ".cm-completionDetail": {
      color: "var(--sl-color-gray-3, #8a8a8a)",
      fontStyle: "normal",
    },
    ".cm-completionMatchedText": {
      textDecoration: "underline",
      fontWeight: "600",
    },
  });
}
