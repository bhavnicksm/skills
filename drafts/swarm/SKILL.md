---
name: swarm
description: Only when explicitly invoked. Always fan out the task across parallel subagents (research, adversarial review, or disjoint execution) with exclusive write ownership, no recursion, and verified synthesis.
---

# swarm

When invoked, **always fan out** across parallel subagents — do not collapse back into a single-agent pass unless the current harness has no subagent tool.

## Rules

1. **Always partition & fan out:** Split the task into 2+ genuinely useful parallel workers right away. Even on a focused problem, split by distinct lenses (e.g., **Explorer** + **Practitioner** + **Skeptic**, or **Builder** + **Adversarial Reviewer**).
2. **Fresh, scoped briefs:** Give each worker a tight, self-contained prompt with its exact question or file scope and expected output format. Never dump unrelated context.
3. **Disjoint write ownership:** For execution slices, every worker owns an exclusive set of files. Serialize any shared or conflicting writes in the parent.
4. **No recursion:** Workers must not spawn further subagents.
5. **Preserve guards & secrets:** Never override an explicit rewrite-only/read-only constraint, widen authorized permissions, or expose raw credentials in briefs or outputs.
6. **Harness fallback only:** Only run the partitioned passes sequentially inline if subagents are genuinely unavailable in the current harness, and say so explicitly.

## Patterns

- **Research / Discovery swarm (read-only):** Spawn 2–3 parallel readers — **Explorer** (codebase/primary-source facts), **Practitioner** (established methods, constraints, checks), and **Skeptic** (unknown unknowns, failure modes, weak assumptions).
- **Execution swarm (disjoint writes):** Partition independent deliverables with exclusive file ownership, run them in parallel, then run integration/verification checks in the parent.
- **Adversarial review swarm:** Run independent reviewers on the same diff/plan from distinct lenses (correctness/edge cases, security/invariants, simplicity) and resolve disagreements with evidence.

## Synthesize & Verify

1. Reconcile worker findings — resolve conflicts with primary sources, code citations, or test output rather than averaging opinions.
2. Run final end-to-end verification (tests, builds, lint) in the parent after merging slices.
3. Return one concise result with concrete evidence and any remaining gaps.
