---
name: cook
description: "Run an autonomous multi-round visual, UI, 3D, or game polish loop with persistent cook/ state, fixed-shot side-by-side reference captures, objective checks, fresh-context median critics, and a hold gate before final export or deploy. Use for /cook, 'cook this', or 'let it cook'."
disable-model-invocation: true
---

# Cook

Run an iterative visual, UI, 3D, game, or motion polish loop until the artifact meets a real numeric bar — not the builder's own optimism. Use when invoked via `/cook`, **"cook this"**, or **"let it cook"**.

## Persistent State & Resume (`cook/`)

Keep all run state on disk so the loop survives context resets without restarting:
- `cook/BRIEF.md` — target, references, numeric bar per dimension, hard rules, round/time cap, deliverable, and publish permissions (written once).
- `cook/SHOTS.md` — fixed viewports/cameras/frames (one per reference) and what to match in each.
- `cook/ROUNDS.md` — append-only ledger per round (focus, measured checks, critic scores + median, calibration offset, user feedback, decisions).
- `cook/refs/`, `cook/stills/rNN/`, `cook/compare/rNN/` — numbered references, per-round captures, and side-by-side composites (`reference | current`).

**Resume rule:** If `cook/BRIEF.md` exists and is not shipped, read `BRIEF.md`, `SHOTS.md`, and the last 2 `ROUNDS.md` entries; if the bar or round/time cap is already met, resume at Phase C (await approval) instead of starting another round — otherwise continue the next round immediately without re-asking intake questions or rebuilding what already works. If `cook/` holds a shipped run, archive it to `cook-archive/<date>/` before starting fresh.

## Phase A — Intake Once & Capture Harness

1. **One intake, then autonomy:** Ask every open question in **one** message, each with an explicit default so the user can reply `"defaults"` (skip anything already answered; if nothing is open, start immediately). After writing `cook/BRIEF.md`, do not stall asking questions — decide, log in `cook/ROUNDS.md`, and keep moving.
2. **Study references & lock the bar:** Inspect every reference at full size before editing. Set a numeric target per dimension (e.g., layout/composition, lighting/color, typography/materials, detail density, motion/responsiveness). Whenever the user estimates a lower score than the critics, record the gap as a **calibration offset** and apply it to all subsequent scores.
3. **Visual slop ban (unless the brief/reference explicitly asks for it):** Never add eyebrow labels, monospace uppercase filler, random serif fonts, purple gradients, beige washes, `01`/`02`/`03` step counters, glowing orbs, shockwave rings, decorative particles, or em dashes; match the reference palette without washing out or oversaturating.
4. **Build the capture harness before Round 1:** Automate fixed-shot captures (`cook/SHOTS.md`), side-by-side composites (`reference | current`), and objective measurements (contrast/color diff, console/runtime errors, frame time, layout overflow). Keep **measured** numbers strictly separate from **eyeballed** critic scores — never fabricate or claim an unrun check.

## Phase B — Autonomous Round Loop

Each round:
1. **Pick focus:** Open user feedback beats everything; otherwise attack the **weakest dimension in the weakest shot** in depth. Fan out independent fixes across parallel subagents with exclusive file ownership (no recursive subagents).
2. **Capture & measure:** Re-run the exact same shot presets, generate side-by-side composites, and run objective checks.
3. **Fresh-context critics decide progress:** Spawn **2+ parallel critic subagents** with **fresh context windows** (seeing *only* the side-by-side images and rubric — never builder rationale or prior scores; vary model families when available) to score every dimension and list the top concrete defects. Use the **calibrated median** — your own self-grade is logged only, never decisive and never a reason to stop early.
4. **Plateau & regression guard:** If a round regresses a previously passing shot, revert the regressing change and re-capture stills before logging or sharing. If **2 consecutive rounds** fail to move the weakest score, stop micro-tweaking surface values and rethink the structural approach (layout, lighting model, shader/asset pipeline).
5. **Log & share non-blocking:** Append the round to `cook/ROUNDS.md` and send the user the stills + a short note (what changed, measured checks, calibrated scores, next focus) **without pausing** to wait for a reply.

## Phase C — Stop Check & Ship Gate

- **Stop condition:** Stop only when **every dimension in every shot** meets the calibrated critic median bar, or when the explicit round/time cap is reached (if capped early, report plainly which shots/dimensions remain below bar).
- **Ship gate:** Never start an expensive final render/export, deploy, or public publish until the user approves the stills in chat (and never copy third-party reference assets 1:1 or leak secrets/tokens).
