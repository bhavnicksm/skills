---
name: principle-separate-before-serializing-shared-state
description: Isolate concurrent workers into separate files, branches, or worktrees before introducing locks or coordination. Use when concurrent actors write to files, branches, or shared state.
---

# Separate Before Serializing Shared State

Instructions don't prevent race conditions. When concurrent actors touch mutable state:

1. **Default — eliminate sharing:** give each actor its own owned file, key, branch, or directory and merge only at read/report time.
2. **Only if one shared writer is a real invariant:** serialize structurally (lockfile, single-writer actor, sequential phase, or atomic CAS). Treat "add a lock" as a smell to check first.
