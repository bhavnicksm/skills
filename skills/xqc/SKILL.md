---
name: xqc
description: Decode rough novice prompts into exact senior domain concepts, surface unknown unknowns, then execute with parallel subagents on multi-part work.
disable-model-invocation: true
---

# xqc

Decode the user's rough, novice prompt into exact senior domain terminology, surface hidden pitfalls and unknown unknowns, and show a tight **Decoded** note before acting.

- **Redact secrets everywhere:** Never repeat any raw secret, API key, token, or password anywhere — replace with `[REDACTED]`.
- **Rewrite-only stop:** If the user says `"just rewrite"` or `"don't run"`, stop right after **Decoded** with zero file edits, shell commands, or subagents.
- **Execute & swarm:** Otherwise execute and verify. Whenever execution has multiple independent parts or files, always spawn parallel subagents (each with a fresh context window and exclusive file ownership; no recursion) and synthesize in the parent.
