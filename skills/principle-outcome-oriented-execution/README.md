<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Outcome-Oriented Execution" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Outcome-Oriented Execution

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

During a planned rewrite or multi-phase migration on an isolated branch, trying to keep every single intermediate commit 100% backward-compatible with both the old and new architecture often spawns throwaway adapter layers that bloat the diff and accidentally survive into production.

Outcome-Oriented Execution separates **planned migrations** from **incremental tweaks**:
- Define explicit phase boundaries and declare up front where temporary intermediate breakage is acceptable (on a feature branch, never on shared `main`).
- Converge directly on the clean target architecture.
- Keep high-signal checks running on touched modules mid-migration, and enforce full static + runtime verification before declaring the migration complete.

## Concrete Pattern & Anti-Patterns

- **Do:** On an isolated migration branch, replace the core abstraction cleanly across phases and gate merge on full end-to-end verification.
- **Don't:** Build elaborate dual-write bridges for a 2-hour branch-local refactor where nobody is deploying intermediate commits.

## History & Lineage

Balances Kent Beck's *Make the change easy, then make the easy change* with pragmatic monorepo migration practices (distinguishing live-production Strangler Fig migrations, which truly need smooth intermediate states, from branch-scoped architectural rewrites, which do not).

## References

- Martin Fowler, *Strangler Fig Application* (2004) — when transitional stability *is* vs. *isn't* required
- Kent Beck, *Tidy First?* (O'Reilly, 2023)
