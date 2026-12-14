# Sequence Verifiable Units

Break multi-step work into small units that each end in a **verifiable state**, and never advance until the current unit is green.

- **Execution:** rebase on clean trunk, make one change, run its check, then move on — never batch edits and verify once at the end.
- **Delivery:** order commits/PRs so the stack proves itself (failing test → fix, subtraction → reshape, baseline → optimization).
