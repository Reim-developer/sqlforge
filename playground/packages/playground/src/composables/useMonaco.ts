/**
 * Monaco editor lifecycle, shared by the input editor
 * and the canonical-print editor: mount into a host
 * element, replace the document, switch the dialect
 * language, highlight a diagnostic span, and dispose on
 * unmount. Monaco loads lazily, so calls made before it
 * arrives are queued and applied in order once the
 * editor exists; the owning component never waits. The
 * queued document and the ready flag drive the loading
 * skeleton the host shows in the editor's box.
 */
import type * as Monaco from "monaco-editor";
import type { DialectId, Span } from "@sqlforge/wasm-bridge";
import { onBeforeUnmount, ref, type Ref } from "vue";
import { languageId } from "@/editor/completion";
import {
  EDITOR_FONT_SIZE,
  EDITOR_LINE_HEIGHT,
  EDITOR_PADDING_BOTTOM,
  EDITOR_PADDING_TOP,
} from "@/editor/geometry";
import { loadMonaco, type MonacoApi } from "@/editor/monaco";
import { MONO_FONT, currentThemeName } from "@/editor/theme";

/** Cursor position and selection size for the status bar. */
export interface CursorStatus {
  readonly line: number;
  readonly column: number;
  readonly selectedChars: number;
}

export interface MonacoOptions {
  readonly readOnly: boolean;
  readonly ariaLabel: string;
  /** Host height bounds in pixels; content sizes between. */
  readonly minHeight: number;
  readonly maxHeight: number;
  /** Content height between the bounds, in pixels. */
  readonly onSize: (height: number) => void;
  readonly onDocChanged?: (text: string) => void;
  readonly onRunRequest?: () => void;
  readonly onCursorChanged?: (status: CursorStatus) => void;
}

export interface MonacoHandle {
  /** Created and laid out; the skeleton may fade. */
  readonly ready: Readonly<Ref<boolean>>;
  /** Latest document, queued or live, for the skeleton. */
  readonly queuedDoc: Readonly<Ref<string>>;
  mount: (host: HTMLElement, doc: string, dialectId: DialectId) => void;
  /** Replace the whole document, keeping the undo stack. */
  setDoc: (text: string) => void;
  setDialect: (dialectId: DialectId) => void;
  showDiagnostic: (span: Span | null) => void;
  destroy: () => void;
}

export function useMonaco(options: MonacoOptions): MonacoHandle {
  let api: MonacoApi | null = null;
  let editor: Monaco.editor.IStandaloneCodeEditor | null = null;
  let decorations: Monaco.editor.IEditorDecorationsCollection | null = null;
  let destroyed = false;
  const ready = ref(false);
  const queuedDoc = ref("");
  // Latest queued state, applied when the editor mounts.
  let pendingDoc: string | null = null;
  let pendingDialect: DialectId | null = null;
  let pendingDiagnostic: Span | null = null;
  let diagnosticQueued = false;

  function applyDoc(text: string): void {
    queuedDoc.value = text;
    if (api === null || editor === null) {
      pendingDoc = text;
      return;
    }
    const model = editor.getModel();
    if (model === null || model.getValue() === text) return;
    if (options.readOnly) {
      model.setValue(text);
      return;
    }
    // An edit over the full range keeps the replacement
    // on the undo stack, as a preset change should be.
    editor.pushUndoStop();
    editor.executeEdits("playground", [
      { range: model.getFullModelRange(), text },
    ]);
    editor.pushUndoStop();
    editor.setPosition({ lineNumber: 1, column: 1 });
  }

  function applyDialect(dialectId: DialectId): void {
    if (api === null || editor === null) {
      pendingDialect = dialectId;
      return;
    }
    const model = editor.getModel();
    if (model !== null) {
      api.editor.setModelLanguage(model, languageId(dialectId));
    }
  }

  function applyDiagnostic(span: Span | null): void {
    if (api === null || editor === null || decorations === null) {
      pendingDiagnostic = span;
      diagnosticQueued = true;
      return;
    }
    if (span === null) {
      decorations.clear();
      return;
    }
    const model = editor.getModel();
    if (model === null) return;
    const length = model.getValueLength();
    const from = Math.min(span.start, length);
    const to = Math.min(
      Math.max(from + Math.max(span.len, 1), from + 1),
      length,
    );
    const start = model.getPositionAt(from);
    const end = model.getPositionAt(Math.max(to, from));
    decorations.set([
      {
        range: new api.Range(
          start.lineNumber,
          start.column,
          end.lineNumber,
          end.column,
        ),
        options: {
          inlineClassName: "sqlforge-diagnostic-span",
          hoverMessage: { value: "Diagnostic span" },
        },
      },
    ]);
  }

  function sizeHost(): void {
    if (editor === null) return;
    const content = editor.getContentHeight();
    const height = Math.min(
      Math.max(content, options.minHeight),
      options.maxHeight,
    );
    options.onSize(height);
  }

  async function create(
    element: HTMLElement,
    doc: string,
    dialectId: DialectId,
  ): Promise<void> {
    const loaded = await loadMonaco();
    if (destroyed) return;
    api = loaded;
    editor = loaded.editor.create(element, {
      value: pendingDoc ?? doc,
      language: languageId(pendingDialect ?? dialectId),
      theme: currentThemeName(),
      fontFamily: MONO_FONT,
      fontSize: EDITOR_FONT_SIZE,
      lineHeight: EDITOR_LINE_HEIGHT,
      readOnly: options.readOnly,
      domReadOnly: options.readOnly,
      ariaLabel: options.ariaLabel,
      automaticLayout: true,
      wordWrap: "on",
      minimap: { enabled: false },
      folding: false,
      glyphMargin: false,
      lineNumbersMinChars: 3,
      scrollBeyondLastLine: false,
      renderLineHighlight: "all",
      selectionHighlight: true,
      occurrencesHighlight: "singleFile",
      bracketPairColorization: { enabled: false },
      guides: { indentation: true, bracketPairs: false },
      autoClosingBrackets: "languageDefined",
      autoIndent: "advanced",
      tabSize: 2,
      quickSuggestions: { other: true, comments: false, strings: false },
      suggestOnTriggerCharacters: true,
      wordBasedSuggestions: "off",
      snippetSuggestions: "none",
      suggest: { showKeywords: true, preview: false },
      padding: { top: EDITOR_PADDING_TOP, bottom: EDITOR_PADDING_BOTTOM },
      scrollbar: { alwaysConsumeMouseWheel: false },
    });
    decorations = editor.createDecorationsCollection();

    editor.onDidContentSizeChange(sizeHost);
    sizeHost();

    if (options.onDocChanged !== undefined) {
      const onDocChanged = options.onDocChanged;
      editor.onDidChangeModelContent(() => {
        onDocChanged(editor?.getValue() ?? "");
      });
    }
    if (options.onRunRequest !== undefined) {
      const onRunRequest = options.onRunRequest;
      editor.addCommand(
        loaded.KeyMod.CtrlCmd | loaded.KeyCode.Enter,
        onRunRequest,
      );
    }
    if (options.onCursorChanged !== undefined) {
      const onCursorChanged = options.onCursorChanged;
      editor.onDidChangeCursorSelection((event) => {
        const model = editor?.getModel();
        const selectedChars =
          model === null || model === undefined
            ? 0
            : model.getValueLengthInRange(event.selection);
        onCursorChanged({
          line: event.selection.positionLineNumber,
          column: event.selection.positionColumn,
          selectedChars,
        });
      });
    }

    pendingDoc = null;
    pendingDialect = null;
    if (diagnosticQueued) {
      diagnosticQueued = false;
      applyDiagnostic(pendingDiagnostic);
      pendingDiagnostic = null;
    }

    // Reveal only after the first layout at the final
    // height: the host keeps the editor transparent
    // under the skeleton until ready flips, so the
    // unstyled editor base never shows.
    editor.layout();
    globalThis.requestAnimationFrame(() => {
      if (!destroyed) ready.value = true;
    });
  }

  function destroy(): void {
    destroyed = true;
    ready.value = false;
    editor?.dispose();
    editor = null;
    decorations = null;
  }

  onBeforeUnmount(destroy);

  return {
    ready,
    queuedDoc,
    mount(element, doc, dialectId) {
      destroyed = false;
      ready.value = false;
      queuedDoc.value = pendingDoc ?? doc;
      void create(element, doc, dialectId);
    },
    setDoc: applyDoc,
    setDialect: applyDialect,
    showDiagnostic: applyDiagnostic,
    destroy,
  };
}
