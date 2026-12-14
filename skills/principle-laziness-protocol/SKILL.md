---
name: principle-laziness-protocol
description: Choose the smallest direct solution; do not add speculative layers, wrappers, or abstractions. Use when refactoring or tempted to add indirection.
---

# Laziness Protocol

Writing code is cheap for agents, which invites over-engineering. Borrow a human maintainer's fatigue: aim for the most result with the least code.

- Prefer deletion over addition; keep the diff minimal.
- Keep hierarchies flat — if tracing a question crosses >3 files or layers, flatten it instead of adding abstractions or factories.
- Consolidate repeated decisions into one source of truth; avoid threading new signals through layers when a direct path exists.
- **Prime directive:** if a human maintainer would find the code exhausting to trace or maintain, cut layers and keep it simple.
