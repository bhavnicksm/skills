---
name: principle-boundary-discipline
description: Validate, narrow types, and handle errors only at system boundaries; keep core logic pure. Use when wiring validation, error handling, CLI/API adapters, or framework edges.
---

# Boundary Discipline

Validate, narrow types, and handle errors **only at system boundaries** (CLI, config, network, external APIs). Trust typed internal data unconditionally — no redundant nil checks deep in call chains.

- Keep business logic in pure functions (structured input → typed output) with zero framework coupling.
- **Test:** Is data crossing a boundary right now? If not, skip re-validating. Can the shell just call a pure function? Extract it.
