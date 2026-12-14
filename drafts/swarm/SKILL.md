---
name: swarm
description: Only when explicitly invoked. Divide the task into as many independent subtasks as possible and run a parallel subagent for every independent subtask, then synthesize and verify in the parent.
---

# swarm

When invoked, act as the **orchestrator**:

1. **Split:** Break the request into as many genuinely independent subtasks as you can. Identify any shared or dependent work that must stay sequential in the parent. Conserve orchestrator context — do not pre-read or re-read every target file in the parent; let each worker read its own scope.
2. **Fan out:** Launch a parallel subagent for every independent subtask (in waves only if the harness caps simultaneous subagents). Give each subagent a fresh, self-contained brief with its exact scope, exclusive file ownership (if writing), and a compact return format.
3. **Guardrails:** Workers must not spawn further subagents, must respect read-only/permission boundaries, and must never expose raw secrets. If the harness has no subagent tool, run the split subtasks sequentially inline and say so.
4. **Synthesize & verify:** Merge worker outputs in the parent, handle any shared/dependent edits, run final verification (tests, build, checks), and return one concise summary with evidence and any remaining gaps.
