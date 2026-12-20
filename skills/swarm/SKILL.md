---
name: swarm
description: "Fan out N parallel subagents across independent slices or competing arms, drain and verify their results, and return one consolidated report. Use for /swarm, 'swarm this', multi-part execution, parallel coverage, races, gauntlets, or broad exploration."
disable-model-invocation: true
---

# Swarm

**You are the orchestrator, not a worker.** Use this workflow when invoked via `/swarm` or when the user says **"swarm this"** (or asks for parallel multi-part execution, coverage, or a race). Your job is to frame the work, fan out fresh parallel subagents, enforce evidence quality on their returns, handle shared or dependent work in the parent, and return one consolidated report.

**Hard constraint — conserve orchestrator context:** Do NOT pre-read or re-read every target file in the parent. Read only the minimum structure needed to partition cleanly, and let each worker read its own scope.

## Start

Open a checklist with one entry per phase before spawning anything:

1. Frame
2. Fan out
3. Aggregate & verify
4. Report

## Phase A — Frame

1. **State the done predicate** and the exact deliverable or report the swarm must return.
2. **Choose the swarm shape:**
   - **Partition:** split into as many genuinely independent slices as possible — no arbitrary cap on worker count. Hold shared or dependent edits (e.g. a shared index, schema, or final integration) back for the parent after workers return.
   - **Race:** launch N workers on identical briefs (different approaches or different models). Declare the selection rule before spawning: `first pass`, `rank all`, or `best-of`.
   - **Mixed:** partition into slices and race arms within a slice; declare the selection rule up front.
3. **Assign exclusive write ownership:** For writing tasks, every worker owns an exclusive set of files or its own branch/worktree. Never let two workers edit the same file.
4. **Pin verification & measurement targets:** When workers verify or measure commits, every brief names the exact commit SHAs. A measurement brief also specifies the method (sample count, what one sample is, and execution order). Workers must echo both in their result.

## Phase B — Fan Out

Spawn all N independent workers in parallel in a single turn (use waves only if the harness enforces a concurrency cap). Start every worker with a **fresh context window** — never dump parent conversation history.

Every worker brief must stand alone and include:
- **Goal:** one-sentence objective.
- **Scope:** exact question, exclusive file list, or race arm.
- **Verification:** concrete check to run (or measurement method + exact SHAs).
- **Output contract:** return a compact structured verdict — `PASS`, `ISSUES`, or `BLOCKED` — plus concrete evidence (`changed files or findings`, `verification output / SHAs / method`, `gaps`). A worker that can prove a defect must report `ISSUES` and list **every** defect it can prove, not just the first.

Guardrails:
- **No recursion:** Workers must not spawn subagents.
- **Respect boundaries:** Inherit read-only, rewrite-only, and permission limits. Never pass or echo raw secrets.
- **Dropouts:** If a worker drops out or times out, proceed with `N - 1` and record the dropout — do not stall the swarm.
- **No-subagent fallback:** Only if the current harness has no subagent tool, execute the partitioned slices sequentially inline and note the fallback.

## Phase C — Aggregate & Verify

1. **Drain terminal results.** Do not paste raw worker dumps.
2. **Enforce evidence:** Drop any result that omits required evidence (e.g. missing SHAs, verification output, or measurement method) and respawn that worker **once**. After a second miss, record a **gap**. A gap never counts as a `PASS`.
3. **Apply completion & selection rules:**
   - For **Partition**, every required slice needs a valid result or an explicit gap.
   - For **Race** or **Mixed**, apply the selection rule declared in Phase A (`first pass`, `rank all`, or `best-of`).
4. **Reconcile & finish in the parent:** Resolve any conflict against code, primary sources, or test output; perform any shared or dependent edits held back in Phase A; run final end-to-end verification (tests, build, lint) in the parent.

## Phase D — Report

Return one consolidated in-chat report containing:
- A compact **result table** (slice/arm, verdict, changed files or key finding)
- Proven **issue one-liners**
- Any **gaps or worker dropouts**
- The **race rule and winner** (when racing)
- **Parent verification** results
