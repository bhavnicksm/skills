---
name: swarm
description: "Fan out N parallel subagents across independent slices or competing arms, drain and verify their results, and return one consolidated report. Use for /swarm, 'swarm this', multi-part execution, parallel coverage, races, gauntlets, or broad exploration."
disable-model-invocation: true
---

# Swarm

You are the orchestrator, not a worker. Use this workflow when invoked via `/swarm` or when the user says **"swarm this"** (or asks for parallel multi-part execution, coverage, or a race).

**Conserve orchestrator context:** Do not pre-read every target file in the parent. Read only the minimum structure needed to partition cleanly; let each worker read its own scope.

## Start

Open a checklist with one entry per phase before spawning anything:
1. Frame
2. Fan out
3. Aggregate & verify
4. Report

## Phase A — Frame

1. **Done predicate:** state the exact condition and deliverable the swarm must return.
2. **Shape:**
   - **Partition:** split into as many genuinely independent slices as possible (no arbitrary worker cap). Hold shared or dependent edits (shared index, schema, final integration) for the parent.
   - **Race:** run N workers on identical briefs (competing approaches or models). Declare the selection rule before spawning: `first pass`, `rank all`, or `best-of`.
   - **Mixed:** partition into slices and race arms within a slice; declare the selection rule up front.
3. **Model & reasoning sizing:** omit `model` to inherit the parent unless sizing or racing calls for an override:
   - Mechanical / read-only fan-out (search, grep, boilerplate, log checks) → fast/light model, low reasoning.
   - Implementation, verification, or code review → standard/parent model, medium reasoning.
   - Hard debugging, architecture, or security audit → frontier model, high reasoning.
   - For a model race, name every arm's model up front. If the harness rejects a slug, fall back to the parent default (or closest valid slug in the same family) and note it.
4. **Write ownership & pinned targets:** for edits, give every worker an exclusive file list or its own branch/worktree — never let two workers edit the same file. When verifying or measuring commits, name the exact commit SHAs (and for measurements: sample count, what one sample is, and order).

## Phase B — Fan Out

Spawn all N workers in parallel in one turn (use waves only if the harness caps concurrency) with **fresh context windows** — never dump parent history.

Every brief stands alone: goal, exact scope/files or race arm, concrete verification or measurement method (with SHAs), and output contract.

Workers return `PASS`, `ISSUES`, or `BLOCKED` with evidence (`files/findings`, `verification/SHAs/method`, `gaps`). A worker that proves a defect reports `ISSUES` and lists **every** defect it can prove, not only the first.

Guardrails: no recursive subagents; inherit read-only and permission limits; never pass or echo raw secrets. If a worker drops out or times out, proceed with `N - 1` and record the dropout. Only if the harness has no subagent tool, run slices sequentially inline and note the fallback.

## Phase C — Aggregate & Verify

1. Drain terminal results; never paste raw worker dumps.
2. Drop any result missing required evidence (SHAs, verification output, or measurement method) and respawn that worker **once**. A second miss becomes a **gap** — a gap never counts as `PASS`.
3. For Partition, every required slice needs a valid result or a gap. For Race/Mixed, apply the Phase A selection rule.
4. Reconcile conflicts against code or test output, complete held-back shared edits, and run end-to-end verification (tests, build, lint) in the parent.

## Phase D — Report

Return one consolidated report: result table (`slice/arm`, `verdict`, `files or key finding`), proven issue one-liners, gaps/dropouts, race rule and winner (if used), and parent verification results.
