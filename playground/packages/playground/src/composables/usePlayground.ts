/**
 * Playground state machine: SQL text, dialect, preset,
 * and the run result with its phase (empty, failure,
 * diagnostic, success). The editor components own their
 * CodeMirror views; this composable owns the state and
 * calls the hooks when the editor document must change
 * (preset selection) so the two stay in step.
 */
import {
  SqlforgeWasm,
  type AstNode,
  type Diagnostic,
  type DialectId,
  type RunResult,
} from "@sqlforge/wasm-bridge";
import { computed, ref, watch, type ComputedRef, type Ref } from "vue";
import { PRESETS } from "@/presets";

export type PlaygroundPhase = "empty" | "failure" | "diagnostic" | "success";

export interface PlaygroundHooks {
  /** A preset was selected; replace the editor document. */
  readonly onPresetSql: (sql: string) => void;
}

export interface Playground {
  readonly sqlText: Ref<string>;
  readonly dialectId: Ref<DialectId>;
  readonly presetIndex: Ref<number>;
  readonly running: Ref<boolean>;
  readonly result: Ref<RunResult | null>;
  readonly failure: Ref<string | null>;
  readonly stale: Ref<boolean>;
  readonly phase: ComputedRef<PlaygroundPhase>;
  readonly statements: ComputedRef<readonly AstNode[]>;
  readonly printed: ComputedRef<string | null>;
  readonly roundTrip: ComputedRef<boolean | null>;
  readonly diagnostic: ComputedRef<Diagnostic | null>;
  readonly diagnosticExcerpt: ComputedRef<string>;
  readonly run: () => Promise<void>;
  readonly onDocChanged: (text: string) => void;
  readonly applyDeepLink: (search: string) => void;
  readonly warmWasm: () => void;
}

export function usePlayground(
  wasmUrl: string,
  hooks: PlaygroundHooks,
): Playground {
  const sqlText = ref<string>(PRESETS[0]?.sql ?? "");
  const dialectId = ref<DialectId>(0);
  const presetIndex = ref<number>(0);
  const running = ref<boolean>(false);
  const result = ref<RunResult | null>(null);
  const failure = ref<string | null>(null);
  const stale = ref<boolean>(false);

  let wasm: SqlforgeWasm | null = null;

  async function ensureWasm(): Promise<SqlforgeWasm> {
    wasm ??= await SqlforgeWasm.load(wasmUrl);
    return wasm;
  }

  function warmWasm(): void {
    // Warm the module so the first run is immediate; a
    // load failure surfaces on the run that needs it.
    void ensureWasm().catch(() => null);
  }

  async function run(): Promise<void> {
    running.value = true;
    failure.value = null;
    try {
      const client = await ensureWasm();
      result.value = client.run(sqlText.value, dialectId.value);
      stale.value = false;
    } catch (err) {
      failure.value =
        err instanceof Error ? err.message : "The parser module failed to run.";
      result.value = null;
    } finally {
      running.value = false;
    }
  }

  function onDocChanged(text: string): void {
    sqlText.value = text;
    if (result.value !== null) {
      result.value = null;
      stale.value = true;
    }
    failure.value = null;
  }

  function applyPreset(): void {
    const preset = PRESETS[presetIndex.value];
    if (preset === undefined) return;
    dialectId.value = preset.dialectId;
    result.value = null;
    failure.value = null;
    stale.value = false;
    hooks.onPresetSql(preset.sql);
  }

  // v-model on a native select updates on the same change
  // event a @change handler would read, so the handler can
  // observe the previous index. Watching the bound value
  // applies the preset the user actually selected.
  watch(presetIndex, () => {
    applyPreset();
  });

  watch(dialectId, () => {
    if (result.value !== null) {
      result.value = null;
      stale.value = true;
    }
  });

  // Deep links from the examples page carry the SQL and
  // dialect in the query string:
  // ?sql=<url-encoded SQL>&dialect=sqlite|postgres
  // The linked SQL replaces the default preset; running it
  // is still an explicit action.
  function applyDeepLink(search: string): void {
    const params = new URLSearchParams(search);
    const sql = params.get("sql");
    if (sql === null || sql.length === 0) return;
    sqlText.value = sql;
    dialectId.value = params.get("dialect") === "postgres" ? 1 : 0;
    presetIndex.value = -1;
  }

  const phase = computed<PlaygroundPhase>(() => {
    if (failure.value !== null) return "failure";
    if (result.value === null) return "empty";
    return result.value.ok ? "success" : "diagnostic";
  });

  const statements = computed<readonly AstNode[]>(() =>
    result.value?.ok === true ? result.value.statements : [],
  );
  const printed = computed<string | null>(() =>
    result.value?.ok === true ? result.value.printed : null,
  );
  const roundTrip = computed<boolean | null>(() =>
    result.value?.ok === true ? result.value.roundTrip : null,
  );
  const diagnostic = computed<Diagnostic | null>(() =>
    result.value?.ok === false ? result.value.diagnostic : null,
  );
  const diagnosticExcerpt = computed<string>(() => {
    const current = diagnostic.value;
    if (current === null) return "";
    return sqlText.value.slice(
      current.span.start,
      current.span.start + current.span.len,
    );
  });

  return {
    sqlText,
    dialectId,
    presetIndex,
    running,
    result,
    failure,
    stale,
    phase,
    statements,
    printed,
    roundTrip,
    diagnostic,
    diagnosticExcerpt,
    run,
    onDocChanged,
    applyDeepLink,
    warmWasm,
  };
}
