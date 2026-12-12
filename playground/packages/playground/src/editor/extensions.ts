/**
 * CodeMirror extension sets for the two playground
 * editors. Pure builders: dialect language support, the
 * input editor (completion, keymaps, diagnostic span
 * highlight), and the read-only canonical-print editor.
 * Each editor owns a dialect compartment so a dialect
 * change reconfigures language support in place.
 */
import {
  autocompletion,
  closeBrackets,
  closeBracketsKeymap,
  completionKeymap,
} from "@codemirror/autocomplete";
import { defaultKeymap, history, historyKeymap } from "@codemirror/commands";
import {
  PostgreSQL,
  SQLite,
  keywordCompletionSource,
  sql,
  type SQLDialect,
} from "@codemirror/lang-sql";
import {
  bracketMatching,
  indentOnInput,
  syntaxHighlighting,
} from "@codemirror/language";
import { highlightSelectionMatches, searchKeymap } from "@codemirror/search";
import {
  Compartment,
  EditorState,
  Prec,
  StateEffect,
  StateField,
  type Extension,
} from "@codemirror/state";
import {
  Decoration,
  EditorView,
  crosshairCursor,
  drawSelection,
  dropCursor,
  highlightActiveLine,
  highlightActiveLineGutter,
  keymap,
  lineNumbers,
  rectangularSelection,
  type DecorationSet,
} from "@codemirror/view";
import { classHighlighter } from "@lezer/highlight";
import type { DialectId } from "@sqlforge/wasm-bridge";
import { makeEditorTheme } from "@/editor/theme";

// The diagnostic span renders as a CodeMirror mark
// decoration driven by a state effect, so the highlight
// tracks the document instead of overlaying a textarea.
export interface DiagnosticRange {
  readonly from: number;
  readonly to: number;
}

export const setDiagnosticEffect = StateEffect.define<DiagnosticRange | null>();

const diagnosticField = StateField.define<DecorationSet>({
  create: () => Decoration.none,
  update: (decorations, transaction) => {
    let next = decorations.map(transaction.changes);
    for (const effect of transaction.effects) {
      if (effect.is(setDiagnosticEffect)) {
        next =
          effect.value === null
            ? Decoration.none
            : Decoration.set([
                Decoration.mark({ class: "cm-diagnostic-span" }).range(
                  effect.value.from,
                  effect.value.to,
                ),
              ]);
      }
    }
    return next;
  },
  provide: (field) => EditorView.decorations.from(field),
});

// Editor language support follows the selected dialect:
// highlighting and keyword completion reconfigure in
// place when the dialect selector changes.
function editorDialect(id: DialectId): SQLDialect {
  return id === 1 ? PostgreSQL : SQLite;
}

export function sqlExtensions(id: DialectId): Extension[] {
  const dialect = editorDialect(id);
  return [
    // Completion comes from the SQL language support:
    // the selected dialect's keywords, uppercased. No
    // generic word source.
    autocompletion({
      override: [keywordCompletionSource(dialect, true)],
    }),
    sql({ dialect }),
  ];
}

export interface InputEditorCallbacks {
  readonly onDocChanged: (text: string) => void;
  readonly onRunRequest: () => void;
}

export function inputExtensions(
  compartment: Compartment,
  dialectId: DialectId,
  callbacks: InputEditorCallbacks,
): Extension[] {
  return [
    lineNumbers(),
    highlightActiveLineGutter(),
    history(),
    drawSelection(),
    dropCursor(),
    EditorState.allowMultipleSelections.of(true),
    indentOnInput(),
    syntaxHighlighting(classHighlighter),
    bracketMatching(),
    closeBrackets(),
    compartment.of(sqlExtensions(dialectId)),
    rectangularSelection(),
    crosshairCursor(),
    highlightActiveLine(),
    highlightSelectionMatches(),
    keymap.of([
      ...closeBracketsKeymap,
      ...defaultKeymap,
      ...searchKeymap,
      ...historyKeymap,
      ...completionKeymap,
    ]),
    Prec.high(
      keymap.of([
        {
          key: "Mod-Enter",
          run: () => {
            callbacks.onRunRequest();
            return true;
          },
        },
      ]),
    ),
    makeEditorTheme("10rem"),
    EditorView.lineWrapping,
    diagnosticField,
    EditorView.updateListener.of((update) => {
      if (!update.docChanged) return;
      callbacks.onDocChanged(update.state.doc.toString());
    }),
  ];
}

export function printExtensions(
  compartment: Compartment,
  dialectId: DialectId,
): Extension[] {
  return [
    lineNumbers(),
    syntaxHighlighting(classHighlighter),
    compartment.of(sqlExtensions(dialectId)),
    makeEditorTheme("4rem"),
    EditorView.lineWrapping,
    EditorState.readOnly.of(true),
    EditorView.editable.of(false),
    EditorView.contentAttributes.of({
      "aria-label": "Canonical printed SQL",
    }),
  ];
}
