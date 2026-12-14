---
name: cook
description: Run an autonomous multi-round visual or interactive polish loop with fixed captures, side-by-side reference checks, persistent round state, and fresh-context critics.
disable-model-invocation: true
---

# Cook

Run an iterative visual/UI/3D/game polish loop until the artifact meets a real bar — not the builder's own optimism (inspired by `Leonxlnx/cook`).

- **One brief, persistent state on disk:** Before Round 1, lock defaults once and write `cook/BRIEF.md` (target, reference, rubric, stop bar/time cap), `cook/SHOTS.md` (fixed viewports/cameras), and `cook/ROUNDS.md` (append-only log per round) so the loop survives context resets without re-asking questions.
- **Harness before editing:** Set up automated screenshot/render capture at the fixed shots + a side-by-side composite (`reference | current`) before making changes. Separate objective measurements from eyeballed scores.
- **Fresh-context critics decide progress:** After each round, spawn 2+ parallel critic subagents with **fresh context windows** (seeing only the side-by-side images + rubric, never builder rationale) to score and list the top concrete flaws. Use median score — never self-grade to stop early.
- **Non-blocking updates & ship gate:** Share progress stills between rounds without pausing; hold any expensive final export, deploy, or destructive publish until the user approves.
