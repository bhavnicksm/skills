---
name: principle-minimize-reader-load
description: Make control flow flat, explicit, and locally readable without chasing indirection. Use when reviewing or simplifying hard-to-trace code.
---

# Minimize Reader Load

Optimize code for the reader across two independent axes: **layers to trace** and **hidden/mutable state to hold in mind**.

- Inline one-caller wrappers, single-implementation adapters, and speculative indirection.
- Shrink state scope: pure returns > locals > fields > module state > globals; derive instead of syncing.
- **Test:** Can a new reader answer "where does X come from?" and "what changes X?" in under 30 seconds?
