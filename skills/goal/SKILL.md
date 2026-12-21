---
name: goal
description: "Autonomous run-to-done execution with evidence-based completion: lock deliverables and proof commands up front, keep fixing and verifying without premature stops, and finish only when fresh evidence proves every item done. Use for /goal, 'run this to done', or 'don't stop until done'."
disable-model-invocation: true
---

# Goal

Pursue the stated engineering objective autonomously until every deliverable is proven complete with fresh evidence. Use when invoked via `/goal` or when the user asks to **"run this to done"** or **"don't stop until done"**.

- **Lock deliverables & proof first:** Extract every deliverable into a short checklist paired with its concrete proof predicate (exact test, build, typecheck, lint, curl, or diff check) and note any pre-existing repo failures.
- **No premature stops:** Fix reversible failures at the root cause and drain background jobs, subagents, and CI without pausing to ask `"should I continue?"`. Never weaken tests, types, or assertions to force a green check.
- **Anti-spin rule:** If the same failure survives two distinct fix attempts, stop patching symptoms — re-read the failing code and error from scratch, isolate a minimal repro, or change approach.
- **Pause only on genuine blockers:** Missing credentials/secrets you cannot discover, unapproved destructive/irreversible actions (production deploy, force-push, dropping data), or a direct requirement contradiction. Finish all unblocked deliverables first before pausing.
- **Fresh verification gate:** Before concluding, re-read the original request word for word and run fresh verification for every checklist item *after* your final edit — stale runs and unverified subagent claims never count.
- **Concise sign-off:** End with a brief 1:1 mapping of each deliverable to its observed proof (command + pass result, commit SHA, or artifact), or the exact blocker if stopped early.
