---
name: how
description: Build a clear, code-grounded mental model of how a subsystem works end-to-end.
disable-model-invocation: true
---

# How

Explain how the target subsystem actually works so the reader leaves with an accurate mental model they can modify safely.

- **Read-only & code-grounded:** Never edit files. Read the real implementation first and cite exact `path/to/file:line` anchors for every claim — never guess names or behavior.
- **Structure the mental model:**
  1. **One-line purpose & boundaries:** What enters, what leaves, and who owns state.
  2. **Compact diagram:** One focused Mermaid diagram (≤10 nodes) showing the core components and data/control flow.
  3. **Core abstractions & lifecycle:** Key types/tables/state transitions and where invariants are enforced.
  4. **Sharp edges:** The 2–3 non-obvious failure modes, coupling points, or invariants that bite people changing this subsystem.
- **Stay focused:** Explain the subsystem asked about; don't dump a tour of the whole repo.
