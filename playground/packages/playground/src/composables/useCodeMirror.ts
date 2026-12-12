/**
 * CodeMirror editor lifecycle, shared by the input
 * editor and the canonical-print editor: mount into a
 * host element, replace the document, reconfigure the
 * dialect compartment, dispatch effects, and destroy on
 * unmount. Extension sets stay with the owning
 * component; this composable owns only the view.
 */
import {
  Compartment,
  type Extension,
  type StateEffect,
} from "@codemirror/state";
import { EditorView } from "@codemirror/view";
import { onBeforeUnmount } from "vue";

export interface CodeMirrorHandle {
  /** The dialect compartment this editor reconfigures. */
  readonly compartment: Compartment;
  mount: (host: HTMLElement, doc: string, extensions: Extension[]) => void;
  /** Replace the whole document, optionally with effects. */
  setDoc: (text: string, effects?: readonly StateEffect<unknown>[]) => void;
  dispatchEffects: (effects: readonly StateEffect<unknown>[]) => void;
  reconfigureDialect: (extensions: Extension[]) => void;
  readonly docLength: number;
  destroy: () => void;
}

export function useCodeMirror(): CodeMirrorHandle {
  const compartment = new Compartment();
  let view: EditorView | null = null;

  function destroy(): void {
    view?.destroy();
    view = null;
  }

  onBeforeUnmount(destroy);

  return {
    compartment,
    mount(host, doc, extensions) {
      destroy();
      view = new EditorView({ parent: host, doc, extensions });
    },
    setDoc(text, effects = []) {
      if (view === null) return;
      view.dispatch({
        changes: { from: 0, to: view.state.doc.length, insert: text },
        effects: [...effects],
      });
    },
    dispatchEffects(effects) {
      view?.dispatch({ effects: [...effects] });
    },
    reconfigureDialect(extensions) {
      view?.dispatch({ effects: compartment.reconfigure(extensions) });
    },
    get docLength() {
      return view?.state.doc.length ?? 0;
    },
    destroy,
  };
}
