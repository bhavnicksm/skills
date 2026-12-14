---
name: deslop
description: Clean up AI-generated code slop in the current diff or target files without changing intended behavior.
disable-model-invocation: true
---

# Deslop

Audit the current git diff (or specified files) and remove unnecessary AI-generated code slop while preserving exact behavior.

- **Target scope only:** Inspect `git diff` / staged changes (or the user's target files). Never refactor unrelated code outside scope.
- **Cut code slop:** Remove redundant comments that narrate the obvious, dead/unused helpers, speculative abstractions with one caller, defensive `try/catch` blocks that swallow errors or handle impossible states, unnecessary type casts (`as any`), and gratuitous wrapper layers.
- **Preserve invariants:** Do not change public APIs, error semantics, or edge-case handling that tests or callers depend on.
- **Verify before finishing:** Run the project's existing tests, typecheck, and linter on the touched scope, then report a terse list of what was removed and the verification result.
