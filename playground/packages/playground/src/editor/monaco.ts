/**
 * Lazy Monaco Editor loader. Monaco is the editor core
 * of VS Code; only the standalone API, the editing
 * contributions the playground uses, and the sql and
 * pgsql language definitions are imported, never the
 * full editor bundle with every language. The import is
 * dynamic so the editor chunk loads with the playground
 * page instead of blocking its first paint, and the
 * editor worker is bundled from the monaco-editor
 * package through Vite worker imports: self-hosted, no
 * CDN.
 */
import type * as Monaco from "monaco-editor";
import { registerKeywordCompletion } from "@/editor/completion";
import { currentThemeName, defineThemes } from "@/editor/theme";

export type MonacoApi = Pick<
  typeof Monaco,
  "editor" | "languages" | "KeyCode" | "KeyMod" | "Range"
>;

let loading: Promise<MonacoApi> | null = null;

async function load(): Promise<MonacoApi> {
  const [api, workerModule] = await Promise.all([
    import("monaco-editor/editor/editor.api"),
    import("monaco-editor/editor/editor.worker?worker"),
    // Editing contributions, matching the surface the
    // playground exposes: completion, find, bracket
    // matching, commenting, multiple cursors and column
    // selection, occurrence highlighting, clipboard and
    // context menu, drag and drop, and go-to-line.
    import("monaco-editor/features/codeEditor/register"),
    import("monaco-editor/features/codicon/register"),
    import("monaco-editor/features/anchorSelect/register"),
    import("monaco-editor/features/bracketMatching/register"),
    import("monaco-editor/features/caretOperations/register"),
    import("monaco-editor/features/clipboard/register"),
    import("monaco-editor/features/comment/register"),
    import("monaco-editor/features/contextmenu/register"),
    import("monaco-editor/features/cursorUndo/register"),
    import("monaco-editor/features/dnd/register"),
    import("monaco-editor/features/find/register"),
    import("monaco-editor/features/gotoLine/register"),
    import("monaco-editor/features/indentation/register"),
    import("monaco-editor/features/lineSelection/register"),
    import("monaco-editor/features/linesOperations/register"),
    import("monaco-editor/features/multicursor/register"),
    import("monaco-editor/features/smartSelect/register"),
    import("monaco-editor/features/snippet/register"),
    import("monaco-editor/features/tokenization/register"),
    import("monaco-editor/features/wordHighlighter/register"),
    import("monaco-editor/features/wordOperations/register"),
    import("monaco-editor/features/wordPartOperations/register"),
    import("monaco-editor/editor/contrib/suggest/browser/suggestController"),
    import("monaco-editor/languages/definitions/sql/register"),
    import("monaco-editor/languages/definitions/pgsql/register"),
  ]);

  const EditorWorker = workerModule.default;
  globalThis.MonacoEnvironment = {
    getWorker: () => new EditorWorker(),
  };

  defineThemes(api);
  registerKeywordCompletion(api);

  // The site theme toggle flips data-theme on the
  // document element; both editors follow it.
  const observer = new MutationObserver(() => {
    api.editor.setTheme(currentThemeName());
  });
  observer.observe(document.documentElement, {
    attributes: true,
    attributeFilter: ["data-theme"],
  });

  return api;
}

/** Load Monaco once; concurrent callers share the chunk. */
export function loadMonaco(): Promise<MonacoApi> {
  loading ??= load();
  return loading;
}
