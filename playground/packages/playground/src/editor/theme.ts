/**
 * Monaco themes for the playground editors. The palette
 * is the documentation site's ink navy and sky accent
 * (packages/site custom.css) in both color schemes, with
 * the faint selection band of the VS Code themes. The
 * site marks its scheme with a data-theme attribute on
 * the document element; the loader follows it.
 */
import type * as Monaco from "monaco-editor";

// The host page loads JetBrains Mono (the documentation
// site self-hosts it); the system stack remains as the
// fallback for other embeddings.
export const MONO_FONT =
  "'JetBrains Mono Variable', 'JetBrains Mono', ui-monospace, SFMono-Regular, Menlo, Consolas, 'Liberation Mono', monospace";

export const DARK_THEME = "sqlforge-dark";
export const LIGHT_THEME = "sqlforge-light";

/** The theme name for the document's current scheme. */
export function currentThemeName(): string {
  return document.documentElement.dataset.theme === "light"
    ? LIGHT_THEME
    : DARK_THEME;
}

const darkTheme: Monaco.editor.IStandaloneThemeData = {
  base: "vs-dark",
  inherit: true,
  rules: [
    { token: "keyword", foreground: "c4b5fd", fontStyle: "bold" },
    { token: "string", foreground: "6ee7b7" },
    { token: "number", foreground: "fcd34d" },
    { token: "comment", foreground: "9db0c4", fontStyle: "italic" },
    { token: "operator", foreground: "c3d0de" },
    { token: "delimiter", foreground: "9db0c4" },
    { token: "identifier", foreground: "e6edf5" },
    { token: "predefined", foreground: "7dd3fc" },
  ],
  colors: {
    "editor.background": "#0f1724",
    "editor.foreground": "#e6edf5",
    "editor.lineHighlightBackground": "#38bdf814",
    "editor.selectionBackground": "#38bdf840",
    "editor.inactiveSelectionBackground": "#38bdf826",
    "editor.selectionHighlightBackground": "#38bdf82e",
    "editor.wordHighlightBackground": "#38bdf82e",
    "editor.wordHighlightStrongBackground": "#38bdf84d",
    "editorCursor.foreground": "#7dd3fc",
    "editorLineNumber.foreground": "#62768d",
    "editorLineNumber.activeForeground": "#bae6fd",
    "editorGutter.background": "#0f1724",
    "editorIndentGuide.background1": "#223349",
    "editorIndentGuide.activeBackground1": "#2a3a4f",
    "editorBracketMatch.background": "#38bdf833",
    "editorBracketMatch.border": "#38bdf8",
    "editorWidget.background": "#0b1220",
    "editorWidget.border": "#223349",
    "editorSuggestWidget.background": "#0b1220",
    "editorSuggestWidget.border": "#223349",
    "editorSuggestWidget.foreground": "#e6edf5",
    "editorSuggestWidget.selectedBackground": "#0c2d42",
    "editorSuggestWidget.selectedForeground": "#e6edf5",
    "editorSuggestWidget.selectedIconForeground": "#7dd3fc",
    "editorSuggestWidget.highlightForeground": "#7dd3fc",
    "editorHoverWidget.background": "#0b1220",
    "editorHoverWidget.border": "#223349",
    "editor.findMatchBackground": "#38bdf866",
    "editor.findMatchHighlightBackground": "#38bdf833",
    "scrollbarSlider.background": "#2a3a4f99",
    "scrollbarSlider.hoverBackground": "#2a3a4fcc",
    "scrollbarSlider.activeBackground": "#38bdf899",
  },
};

const lightTheme: Monaco.editor.IStandaloneThemeData = {
  base: "vs",
  inherit: true,
  rules: [
    { token: "keyword", foreground: "6d28d9", fontStyle: "bold" },
    { token: "string", foreground: "047857" },
    { token: "number", foreground: "b45309" },
    { token: "comment", foreground: "71869c", fontStyle: "italic" },
    { token: "operator", foreground: "45596f" },
    { token: "delimiter", foreground: "71869c" },
    { token: "identifier", foreground: "16283f" },
    { token: "predefined", foreground: "0369a1" },
  ],
  colors: {
    "editor.background": "#fbfcfe",
    "editor.foreground": "#16283f",
    "editor.lineHighlightBackground": "#0369a10f",
    "editor.selectionBackground": "#7dd3fc66",
    "editor.inactiveSelectionBackground": "#7dd3fc40",
    "editor.selectionHighlightBackground": "#7dd3fc4d",
    "editor.wordHighlightBackground": "#7dd3fc4d",
    "editor.wordHighlightStrongBackground": "#7dd3fc80",
    "editorCursor.foreground": "#0369a1",
    "editorLineNumber.foreground": "#71869c",
    "editorLineNumber.activeForeground": "#0c4a6e",
    "editorGutter.background": "#fbfcfe",
    "editorIndentGuide.background1": "#d7e2ee",
    "editorIndentGuide.activeBackground1": "#c9d6e4",
    "editorBracketMatch.background": "#7dd3fc4d",
    "editorBracketMatch.border": "#0369a1",
    "editorWidget.background": "#ffffff",
    "editorWidget.border": "#d7e2ee",
    "editorSuggestWidget.background": "#ffffff",
    "editorSuggestWidget.border": "#d7e2ee",
    "editorSuggestWidget.foreground": "#16283f",
    "editorSuggestWidget.selectedBackground": "#e0f2fe",
    "editorSuggestWidget.selectedForeground": "#16283f",
    "editorSuggestWidget.selectedIconForeground": "#0369a1",
    "editorSuggestWidget.highlightForeground": "#0369a1",
    "editorHoverWidget.background": "#ffffff",
    "editorHoverWidget.border": "#d7e2ee",
    "editor.findMatchBackground": "#7dd3fc99",
    "editor.findMatchHighlightBackground": "#7dd3fc59",
    "scrollbarSlider.background": "#c9d6e499",
    "scrollbarSlider.hoverBackground": "#c9d6e4cc",
    "scrollbarSlider.activeBackground": "#0369a199",
  },
};

/** Register both themes and apply the current scheme. */
export function defineThemes(api: { editor: typeof Monaco.editor }): void {
  api.editor.defineTheme(DARK_THEME, darkTheme);
  api.editor.defineTheme(LIGHT_THEME, lightTheme);
  api.editor.setTheme(currentThemeName());
}
