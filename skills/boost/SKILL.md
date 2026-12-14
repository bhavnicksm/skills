---
name: boost
description: Iterative multi-agent deep reasoning for hard bugs, race conditions, algorithms, and tightly coupled refactors — implement, challenge with a fresh breaker subagent, fix, and verify.
disable-model-invocation: true
---

# boost

Solve a hard, tightly coupled engineering problem (race condition, subtle bug, algorithm, or tricky refactor) through iterative build → adversarial challenge → verify rounds instead of a single pass.

- **Route the task:** Decide whether the task needs implementation or read-only root-cause analysis; pass the verbatim prompt and key context to workers.
- **Round 1 (Build / Investigate):** Spawn a fresh-context subagent to explore, implement a candidate fix (or trace root cause), and run real tests and edge-case checks.
- **Round 2+ (Adversarial Challenge):** Spawn a separate fresh-context challenger subagent to independently re-read the requirements, try to break or falsify Round 1's solution (concurrency, boundary inputs, regressions), fix any flaws, and re-run tests.
- **Independent parent sign-off:** Spot-check the diff and test output against every requirement in the prompt before reporting; if any gap or failure remains, run another challenge round.
- **Fallback:** If no subagent tool is available, run the same build → adversarial self-break → re-verify loop sequentially.
