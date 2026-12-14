---
name: swarm
description: Only when explicitly invoked or composed by another skill. Fan out complex research, adversarial review, or multi-file execution across parallel subagents with disjoint ownership, no recursion, and verified synthesis.
---

# swarm

Parallelize genuinely multi-part work across focused subagents, then synthesize into one concise, verified result.

## When to Fan Out (and When Not To)

- **Use `/swarm`** when there are 2+ independent read-only investigations, an adversarial review need (builder vs skeptic), or disjoint implementation slices across separate files/modules.
- **Skip fan-out** on simple, single-file, or tightly coupled tasks — do them directly inline and don't burn turns.
- **Respect upstream guards:** Never override a caller's rewrite-only stop, permission boundary, or secret-redaction rule.

## Rules

1. **Fresh, scoped briefs:** Give each worker a tight, self-contained prompt with its exact question or file scope and expected output format. Never dump unrelated context.
2. **Disjoint write ownership:** For execution slices, every worker owns an exclusive set of files. Serialize any shared or conflicting writes in the parent.
3. **No recursion:** Workers must not spawn further subagents.
4. **Preserve permissions & secrets:** Workers inherit only the access the task authorizes and must never expose or pass raw credentials.
5. **Graceful fallback:** If subagents are unavailable in the current harness, run the exact same passes sequentially inline and note that briefly.

## Patterns

- **Research / Discovery swarm (read-only):** Spawn 2–3 parallel readers — e.g., **Explorer** (codebase/primary-source facts), **Practitioner** (established methods, constraints, checks), and **Skeptic** (unknown unknowns, failure modes, weak assumptions).
- **Execution swarm (disjoint writes):** Partition independent deliverables with exclusive file ownership, run them in parallel, then run integration/verification checks in the parent.
- **Adversarial review swarm:** Run independent reviewers on the same diff/plan from distinct lenses (correctness/edge cases, security/invariants, simplicity) and resolve disagreements with evidence.

## Synthesize & Verify

1. Reconcile worker findings — resolve conflicts with primary sources, code citations, or test output rather than averaging opinions.
2. Run final end-to-end verification (tests, builds, lint) in the parent after merging slices.
3. Return one concise result with concrete evidence and any remaining gaps.
