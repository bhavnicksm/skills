# Foundational Thinking

Get **data structures and core types right first** so downstream logic becomes obvious — late schema changes are rewrites, early ones are one-line diffs.

- DRY the data model, not every line of code (three similar statements beat a premature abstraction).
- **Concurrency:** before sharing state across actors, ask what happens on concurrent writes; if not "nothing", isolate.
- **Sequence:** subtract dead weight → lay shared scaffold (CI, types, tests) → build features.
