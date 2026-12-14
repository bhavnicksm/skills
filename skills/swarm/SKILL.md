---
name: swarm
description: Split a task into as many independent subtasks as possible and run a parallel subagent for every one, then synthesize and verify in the parent. Use only when explicitly invoked.
disable-model-invocation: true
---

# Swarm

**You are the orchestrator, not a worker.** Your job is to split the request into independent subtasks, dispatch parallel subagents, and synthesize their verified results.

**Hard constraint:** Conserve orchestrator context. Do NOT pre-read or re-read every target file in the parent — read only what you need to partition cleanly, and let each worker read its own scope.

## Step 1 — Split

Break the request into as many genuinely independent subtasks as you can. No arbitrary cap on worker count.

- Separate **independent units** (safe to run in parallel) from **shared or dependent work** (kept sequential in the parent after workers return).
- For writing tasks, assign every worker an **exclusive set of files** (or its own worktree). Never let two workers edit the same file.

## Step 2 — Fan Out

Launch a parallel subagent for every independent subtask (dispatch in waves only if the harness caps simultaneous subagents). Start each worker with a **fresh context window** — never dump parent history.

Give each worker a tight, self-contained brief containing:
- **Scope:** exact question or exclusive file list it owns.
- **Done condition:** concrete check or deliverable it must satisfy.
- **Return format:** ask for a compact summary only (`status`, `changed files or findings`, `verification`, `gaps`).

## Step 3 — Guardrails

- **No recursion:** Workers do not spawn subagents.
- **Respect boundaries:** Inherit read-only, rewrite-only, and permission limits. Never pass or echo raw secrets.
- **No-subagent fallback:** Only if the current harness has no subagent tool, run the partitioned subtasks sequentially inline and say so briefly.

## Step 4 — Synthesize & Verify

1. Reconcile worker summaries in the parent — resolve any conflict with code, primary sources, or test output.
2. Perform any shared or dependent edits you held back in Step 1.
3. Run final end-to-end verification (tests, build, lint) in the parent.
4. Return one concise summary with concrete evidence and any remaining gaps.
