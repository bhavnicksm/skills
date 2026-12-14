# Outcome-Oriented Execution

During planned rewrites and migrations with explicit phase boundaries, optimize for the **verifiable end state** instead of preserving smooth intermediate states with throwaway compatibility code.

- Scoped, reversible intermediate breakage is acceptable when declared up front.
- Keep high-signal checks on touched areas during migration, and require full static + runtime verification at completion.
