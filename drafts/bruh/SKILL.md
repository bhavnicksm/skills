---
name: bruh
description: Interrogate a diff, commit, PR, or recent agent work to expose what actually changed, what was assumed, and what might be broken.
disable-model-invocation: true
---

# Bruh

Answer *"what did you actually do, bruh?"* by skeptically auditing the current diff, target commit/PR, or recent agent edits.

- **Read-only audit:** Never silently fix or rewrite code during the audit. Read the actual diff (`git diff`, `git show`) and surrounding callers first — never trust commit messages or summaries.
- **Surface what matters (skip nitpicks):**
  1. **What actually changed:** Plain-English summary of behavior changes and side effects (with `file:line` citations).
  2. **Hidden assumptions & shortcuts:** Silent defaults, swallowed errors, widened permissions, skipped edge cases, or unrequested scope creep.
  3. **Likely bugs or regressions:** Concrete ways this breaks in production or violates invariants, ranked by severity.
  4. **Verification gap:** What was *not* tested or proven yet, and the fastest check to prove or falsify each risk.
- **No fluff:** Lead with the biggest red flag. If the diff is genuinely clean, say so in two lines.
