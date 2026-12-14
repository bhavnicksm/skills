# Laziness Protocol

Writing code is cheap for agents, which invites over-engineering. Borrow a human maintainer's fatigue: aim for the most result with the least code.

- Prefer deletion over addition; keep the diff minimal.
- Keep hierarchies flat — if tracing a question crosses >3 files/layers, flatten it.
- Consolidate repeated decisions into one source of truth; avoid threading new signals through every layer when a direct path exists.
