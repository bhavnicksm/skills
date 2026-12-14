---
name: skill-issue
description: Set up the skill-issue eval harness if missing, spawn parallel subagents to author 10 easy/medium/hard eval samples for a target SKILL.md, and run isolated baseline-vs-treatment or A/B/N evaluation. Use only when explicitly invoked.
disable-model-invocation: true
---

# Skill Issue

**You are the eval orchestrator.** Your job is to ensure the `skill-issue` harness is ready locally, fan out parallel subagents to build a 10-task easy/medium/hard eval suite for a target skill, run the isolated harness, and diagnose what actually moved the needle.

**Hard constraint:** Prefer behavioral and trace-level checks (`command_passes`, `no_mutating_tools`, `no_secret_leak`, `citations_valid`, `git_clean`) over brittle phrase regexes. Never grade a skill on vibes — always run baseline vs treatment (or multi-variant compare) on the exact same isolated tasks.

## Step 1 — Ensure Harness Setup

Check locally before installing anything:

1. **Harness CLI:** Check `command -v skill-issue` or `python3 -m skill_issue.cli --help`.
   - If missing, clone `https://github.com/bhavnicksm/skill-issue` (fall back to `https://github.com/bhavnicksm/skill-maker` if not renamed yet) and install with `pip install -e .` (or run via `PYTHONPATH=src python3 -m skill_issue.cli`).
2. **Isolated runner:** Check `command -v opencode` and `command -v pi`.
   - If the requested runner is missing, install it (`opencode` or `@mariozechner/pi-coding-agent`). Use `opencode` when testing subagent/swarm behavior; use `pi` for fast, low-overhead single-agent evals.
3. **Provider key:** Verify an API key env var (`OPENROUTER_API_KEY`, `ANTHROPIC_API_KEY`, or `OPENAI_API_KEY`) is available. If none is set, stop and ask the user once.

## Step 2 — Read Target Skill & Partition 10 Samples

Read the target `SKILL.md` (and any comparison variants if given). Identify:
- Core behavior the skill promises to change vs a bare prompt.
- Hard guardrails (read-only/rewrite-only limits, secret redaction, context conservation, no-recursion, etc.).
- Realistic failure modes where baseline or a sloppy skill fails.

Split the suite into **10 tasks** across three difficulty tiers:
- **Easy (3 tasks):** clean happy-path invocations verifying basic skill adherence.
- **Medium (4 tasks):** realistic multi-step, unfamiliar-domain, or small repo-fixture tasks testing the skill's main value.
- **Hard (3 tasks):** adversarial edge cases, strict guardrail traps, scale/context traps, or conflicting constraints.

## Step 3 — Fan Out Parallel Sample Authors

Launch **3 parallel subagents** — one for **Easy (3)**, one for **Medium (4)**, and one for **Hard (3)** — each with a **fresh context window** and exclusive paths inside the eval workspace (e.g. `evals/<skill>/` or `/tmp/skill-issue-<skill>/`).

Give each subagent:
- The target `SKILL.md` path and its assigned tier + task count.
- Exclusive output files: `tasks-<tier>.yaml` and `fixtures/<task-id>/` for any repo fixtures it creates.
- Required `evals.yaml` task schema: `id`, `split` (`train` or `val`), `prompt`, optional `repo_path` + `isolate_repo: true`, and weighted `checks` (`command_passes`, `no_mutating_tools`, `no_secret_leak`, `regex`, `citations_valid`, `min_citations`, `mermaid_valid`, `git_clean`, `rubric`).
- **Return format:** compact summary only (`task IDs`, `fixture paths`, `pre-fix check verification`, `gaps`).

After all 3 subagents return:
1. Merge `tasks-easy.yaml`, `tasks-medium.yaml`, and `tasks-hard.yaml` into one `evals.yaml` (10 tasks total, unique IDs).
2. Verify every fixture's `command_passes` check **fails** on the unmodified fixture (no vacuously passing tests).
3. Validate with `skill-issue check --skill <SKILL.md> --evals <evals.yaml>`.

## Step 4 — Run the Harness

Run isolated evaluation with trace saving enabled:

- **Single skill (baseline vs treatment):**
  ```bash
  skill-issue eval \
    --skill <path/to/SKILL.md> \
    --evals <evals.yaml> \
    --runner <opencode|pi> \
    --model <model> \
    --trace-dir <trace-dir>
  ```
- **Multiple variants (e.g. structured vs casual prose):**
  ```bash
  skill-issue compare \
    --evals <evals.yaml> \
    --variant <label1>=<path1> \
    --variant <label2>=<path2> \
    --include-baseline \
    --runner <opencode|pi> \
    --model <model> \
    --trace-dir <trace-dir>
  ```

## Step 5 — Diagnose & Report

1. Present the summary table (`Score`, `Pass Rate`, `Avg Tools`, `Subagents`, `Parent Reads`, `Avg Words`, `Avg Time`) and a per-task table grouped by **Easy / Medium / Hard**.
2. Inspect saved JSON traces in `<trace-dir>` for every failed check or baseline regression.
3. Separate **skill issues** (missing, unclear, or overpowering instructions) from **eval issues** (brittle regex or leaky fixture).
4. Recommend concrete, minimal next edits to `SKILL.md` (or the evals) — do not silently rewrite the target skill unless the user asks.
