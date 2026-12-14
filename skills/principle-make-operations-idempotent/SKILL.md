---
name: principle-make-operations-idempotent
description: Design commands, writes, and retries so re-running after a partial failure converges safely. Use when designing CLI commands, retries, locks, or lifecycle loops.
---

# Make Operations Idempotent

Every state-mutating command, lock, or loop must converge to the same end state whether run twice or resumed after a mid-run crash.

- Reconcile on startup: scan existing state, clean stale artifacts (by content, not order), and detect stale locks via PID.
- **Test:** What happens if this runs twice, or crashes at any line? If "it depends on leftover state", add reconciliation.
