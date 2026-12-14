<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Cost-Aware Delegation" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Cost-Aware Delegation

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Every agent delegation boundary — spawning a subagent, launching a child session, or running an autonomous loop — carries fixed overhead: context loading, repo rediscovery, tool latency, API cost, and merge/reconciliation work in the parent. Without explicit budgets, Parkinson's Law applies directly to agent turns: work expands to consume all available context and compute.

Cost-Aware Delegation treats turns, tokens, and coordination overhead as scarce engineering resources:
- **Estimate before spawning:** break down turns for read, implement, verify, and commit; shrink scope if the estimate is too large.
- **Front-load discovery:** passing 20 lines of exact file paths and constraints costs one prompt read; withholding them costs five rediscovery turns per worker.
- **Prefer direct delegation over chatty multi-agent teams:** each coordination round-trip burns turns without writing code.

## Concrete Pattern & Anti-Patterns

- **Do:** Cap each worker to one module/type + its tests, include exact paths and verification commands in the brief, and commit passing work early.
- **Don't:** Spawn vague open-ended subagents ("explore the repo and improve performance") with no file cap or stop condition.

## History & Lineage

Draws directly on C. Northcote Parkinson's *Parkinson's Law* (1955), Fred Brooks's analysis of communication overhead ($O(n^2)$ channels in *The Mythical Man-Month*, 1975), and recent empirical findings on agentic context inflation (ETH Zurich's *Evaluating AGENTS.md*, 2026; *SkillsBench*, 2026).

## References

- Frederick P. Brooks Jr., *The Mythical Man-Month* (Addison-Wesley, 1975)
- C. Northcote Parkinson, *Parkinson's Law* (*The Economist*, 1955)
- ETH Zurich, *Evaluating AGENTS.md* (arXiv:2602.11988, 2026)
