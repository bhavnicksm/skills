---
name: principle-cost-aware-delegation
description: Match model, context, and turn budget to subtask complexity; keep work inline when delegation overhead outweighs savings. Use when scoping subagents, turns, or delegation budgets.
---

# Cost-Aware Delegation

Budget every delegation before spawning: turns, files, and coordination overhead are finite.

- Estimate turns per phase (read, implement, verify, commit); if over budget, cut scope first.
- Front-load analysis in the prompt (1 read beats 5 rediscovery turns).
- Hard-cap scope (e.g., one module/type + tests per worker) and prefer direct task delegation over multi-agent chat.
- Commit passing work before the budget runs dry.
