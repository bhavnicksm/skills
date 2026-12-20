---
name: deslop
description: "Audit the current git diff or target files and remove AI-generated code slop while preserving exact behavior and passing tests. Use for /deslop, 'deslop this', cleaning up vibe-coded diffs, or stripping redundant wrappers, comments, defensive guards, and junk tests before a PR."
disable-model-invocation: true
---

# Deslop

Remove AI-generated code slop from the touched scope while preserving exact behavior, public contracts, and clarity. Use when invoked via `/deslop` or when the user says **"deslop this"**.

**Core rule:** Clarity beats brevity. Never over-golf code (no nested ternaries or clever one-liners), never refactor outside scope, and never weaken tests or types to justify a cut.

## Phase A — Scope & Baseline

1. **Lock scope** (first match wins):
   - Explicit files, directories, or symbols named by the user.
   - Branch diff against its base (the PR's base branch, else the branch it was cut from, else the repo's default branch) plus uncommitted changes (`git diff HEAD`).
   - If scope is empty, stop and ask what to audit. Never touch unrelated files.
2. **Capture baseline:** Run the relevant tests, typecheck, and linter on the touched scope *before* editing. Note any pre-existing failures so you never confuse them with regressions.

## Phase B — Audit (CUT vs KEEP)

Inspect every hunk in scope against these boundaries — if a cut is ambiguous, **keep it**:

- **Comments & docstrings:**
  - **CUT:** obvious narration (`// increment count`), step-number narration (`// Step 1: ...`), vague filler (`// handle gracefully`), edit-history (`// fixed in PR`), restated types, commented-out dead code, and decorative divider banners.
  - **KEEP:** `why` comments explaining non-obvious invariants, workarounds, bug/RFC links, ordering/concurrency constraints, and public API docs matching repo style.
- **Control flow & defensive guards:**
  - **CUT:** redundant null/type checks already guaranteed by types or callers, broad `try/catch` that swallows errors or logs-and-rethrows unchanged, silent fallbacks hiding bugs (`?? ''`, `return null` on unexpected failure), dead branches for impossible states, trivial ceremony (`if (x) return true; else return false;`, `const res = fn(); return res;`), and deep nesting removable via early returns.
  - **KEEP:** validation at trust boundaries (user input, HTTP/IPC, filesystem, env, CLI args) and error handling that adds context or genuinely recovers.
- **Abstractions & dead code:**
  - **CUT:** single-caller pass-through wrappers/factories, unused helpers/imports/variables, speculative config flags with one value, gratuitous defensive copies (`[...arr]` / `{ ...obj }` when nothing mutates), leftover debug logs (`console.log`, `print`, `dbg!`), and redundant re-exports.
  - **KEEP:** abstractions isolating a real boundary, clarifying a non-obvious domain concept, or serving multiple callers.
- **Types & suppressions:**
  - **CUT:** `as any`, `@ts-ignore`, `# type: ignore`, or lint disables papering over fixable types; idioms that clash with neighboring code in the same repo.
  - **KEEP:** narrow, documented suppressions required by third-party type bugs or runtime FFI boundaries.
- **Slop tests:**
  - **CUT:** mock-echo tests (asserting only that a mock returns what the test stubbed), tautologies, and source-grep tests (`readFileSync(...).includes(...)`) that verify text instead of behavior.
  - **KEEP:** regression tests, boundary/error-path tests, and integration checks.

## Phase C — Edit & Verify

1. Apply minimal, surgical edits matching surrounding repo conventions.
2. Re-run the exact baseline checks (tests, typecheck, lint) on the touched scope.
3. **Revert on regression:** if any previously-passing check fails after a cut, revert that specific cut immediately and note why it was kept.
4. **Stop after one clean pass** — do not keep churning for subjective style preferences.

## Phase D — Report

Return a short 1–3 sentence summary: what was cut, anything reverted/kept, and the verification result.
