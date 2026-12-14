---
name: why
description: Uncover the design rationale, tradeoffs, and git history behind why code or an architecture is built the way it is.
disable-model-invocation: true
---

# Why

Answer **why** a piece of code, API, constraint, or workaround exists instead of just describing what it does.

- **Read-only & evidence-first:** Never edit files. Inspect the code, `git log` / `git blame` (with a pathspec), commit messages, PR descriptions, ADRs, comments, and tests before speculating.
- **Separate fact from inference:** Explicitly distinguish what is **verified in git/docs/code** (with commit SHAs and `file:line` citations) from what is **inferred** when history is missing or shallow.
- **Answer four questions crisply:**
  1. **What problem or constraint drove this?** (bug, scale limit, compatibility, external API quirk)
  2. **What alternatives were rejected or replaced?** (if visible in history)
  3. **What invariants still depend on it today?** (callers, tests, data)
  4. **Is it still load-bearing or safe to simplify?**
