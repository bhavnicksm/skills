---
name: principle-fix-root-causes
description: Trace failures to their underlying mechanism and fix the cause, never silence symptoms or retry blindly. Use when debugging a bug, crash, flaky test, or post-restart failure.
---

# Fix Root Causes

Trace every bug to its root cause and fix it there — never silence crashes with defensive nil checks or symptom workarounds.

- Reproduce first; ask "why" until you hit the cause; instrument instead of guessing.
- Grep for the same pattern and fix all instances, not just the reported one.
- **Post-restart bugs:** suspect stale persistent state (caches, configs, lockfiles) before code.
