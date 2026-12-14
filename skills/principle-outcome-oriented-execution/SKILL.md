---
name: principle-outcome-oriented-execution
description: Drive planned rewrites and migrations all the way to the target end state instead of stopping at phase boundaries. Use when executing a multi-phase migration or rewrite.
---

# Outcome-Oriented Execution

During planned rewrites and migrations with explicit phase boundaries, optimize for the **verifiable end state** instead of preserving smooth intermediate states with throwaway compatibility code.

- Scoped, reversible intermediate breakage is acceptable when declared up front.
- Keep high-signal checks on touched areas during migration, and require full static + runtime verification at completion.
