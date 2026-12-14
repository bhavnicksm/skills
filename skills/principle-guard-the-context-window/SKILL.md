---
name: principle-guard-the-context-window
description: Keep large files, verbose logs, and broad searches out of main context via filtering or scoped subagents. Use when handling large outputs, long files, or fan-out exploration.
---

# Guard the Context Window

Context is finite and non-renewable within a session; every token must earn its place.

- Route verbose logs, screenshots, and large files to subagents; keep only crisp summaries in the main thread.
- Read selectively — skip files not needed for the current step.
- Keep always-used templates inline; cap files per phase and turn budgets.
