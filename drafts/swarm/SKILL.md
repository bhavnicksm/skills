---
name: swarm
description: Only when explicitly invoked. Maximize throughput by fanning out across N parallel subagents (2 to 10+ workers) with exclusive write ownership, compact structured returns, no recursion, and verified synthesis.
---

# swarm

When invoked, **always fan out** across as many independent parallel subagents as the work supports (2, 5, 10+, or one per item/module) to maximize throughput — never artificially cap at 2–3 workers.

## Core Rules

1. **Maximize useful parallelism:** Partition the work into the largest set of genuinely independent units (per file, per module, per item, per hypothesis, or per lens) and launch them together. If the harness caps simultaneous subagents, dispatch in waves until all units finish.
2. **Fresh, self-contained briefs:** Give each worker only its exact unit, file scope, acceptance check, and a tight output schema. Never dump unrelated parent history.
3. **Compact structured returns (protect parent context):** When running 10+ workers, require each worker to return a short, uniform summary (e.g., `status`, `changed files / findings`, `verification`, `gaps`) — not essays — so synthesis stays fast and accurate.
4. **Disjoint write ownership:** Every writing worker owns an exclusive set of files or a dedicated branch/worktree. Serialize shared-file edits (lockfiles, indexes, configs) in the parent after workers return.
5. **No recursion:** Workers do not spawn subagents.
6. **Preserve guards & secrets:** Respect explicit read-only/rewrite-only limits, keep permissions scoped, and never expose raw credentials.
7. **Harness fallback only:** Run partitioned units sequentially inline only if the harness has no subagent tool, and note that briefly.

## High-Throughput Swarm Modes

Pick the shape that fits the job (or combine them):

- **Map-Reduce / Batch (10+ independent tasks):** One worker per item — e.g., migrating 15 files, fixing 12 lint/type errors across packages, generating tests for every endpoint, or researching 10 libraries/repos in parallel.
- **Repo-Wide Sweep:** Fan out one worker per directory, service, or route to audit security, performance, dead code, API contracts, or docs across the whole codebase in one pass.
- **Multi-Hypothesis / Competitive:** Spawn N parallel workers to test competing root-cause theories, architectures, or implementations simultaneously; keep the verified winner and discard the rest.
- **Focused Multi-Lens:** For a single complex problem that doesn't split by file, fan out by distinct angles (codebase facts, domain best practices, adversarial skeptic / edge cases).

## Synthesize & Verify

1. Aggregate worker results into one clean table or unified diff; resolve conflicts with code, primary sources, or test output.
2. Apply any serialized shared-file updates in the parent, then run final end-to-end verification (tests, build, lint).
3. Report one concise summary with counts, concrete evidence, and any failed or remaining items.
