---
name: xqc
description: "Decode a rough, colloquial rageprompt into exact senior domain terminology, surface hidden pitfalls and unknown unknowns, show both Rough and Translated versions, then execute and verify (with parallel subagents on multi-part work). Use for /xqc or 'xqc this'."
disable-model-invocation: true
---

# xqc

Translate the user's rough, colloquial prompt into a precise, self-contained senior specification — showing both versions — then execute and verify in the same turn. Use when invoked via `/xqc` or when the user says **"xqc this"**.

**Hard rule — redact secrets everywhere:** Before echoing or acting, replace any raw secret, API key, token, or password with `[REDACTED]` in **both** `Rough` and `Translated` (and never pass raw secrets into lookups or logs).

## Phase A — Decode & Translate

Before touching code, unpack the rough prompt into:
1. **Intent (What / Where / How):** separate the real goal from nearby misreadings.
2. **Exact domain vocabulary:** replace vague words with the real senior term (e.g., *backpressure*, *exponential backoff with jitter*, *debouncing*), giving a short inline plain meaning for each non-obvious term. Never invent fake jargon — verify uncertain terms against code or primary docs.
3. **Unknown unknowns & pitfalls:** surface the 2–4 non-obvious failure modes, edge cases, or boundary limits a novice prompt misses (e.g., race conditions, partial failures, or silent data loss).

Show this tight block first:
- **Rough:** the user's original prompt (with any secrets replaced by `[REDACTED]`).
- **Translated:** the sharp, self-contained senior prompt with inline term meanings and concrete done/verification criteria.
- **Pitfalls:** 2–4 terse bullets on hidden edge cases or constraints to watch.

## Phase B — Rewrite-Only Guard

If the user says `"just rewrite"`, `"don't run"`, or `"translate only"`, **stop immediately after Phase A** — zero file edits, zero shell commands, zero subagents.

## Phase C — Execute & Verify

Otherwise, proceed immediately on the plainest assumption without stalling in Q&A (pause only for genuinely destructive/irreversible actions or unresolvable contradictions):
- **Single-unit work:** execute directly inline.
- **Multi-part / multi-file work:** fan out parallel subagents with **fresh context windows** and **exclusive file ownership** (no recursive subagents); hold shared/integration edits for the parent.
- **Verify before finishing:** run concrete checks (tests, build, lint, or observable output) against the translated criteria and report the verified result concisely.
