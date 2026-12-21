---
name: compare
description: "Build 3-6 genuinely divergent throwaway prototypes in parallel and present them side-by-side on one Paper or self-contained HTML canvas so the user can experience options firsthand before picking a winner or hybrid. Use for /compare, 'compare options', or comparing UI/interaction/design directions."
disable-model-invocation: true
---

# Compare

Generate **3–6 genuinely distinct throwaway prototypes in parallel** and present them side-by-side on one shared canvas so the user can judge by feel rather than abstract prose. Use when invoked via `/compare` or when the user asks to **"compare options"** side-by-side.

**Core rule:** Real divergence, not reskins. Prototypes stay completely isolated from production code until the user picks a winner (or a hybrid graft).

## Phase A — Frame the Divergence

Before spawning any worker:
1. **Lock the shared contract:** state the user goal, realistic sample data (no empty lorem-ipsum shells), target viewports, and non-negotiable constraints every option must honor.
2. **Define 3–6 orthogonal theses:** each option must commit to a meaningfully different layout, interaction model, information hierarchy, or aesthetic — never color-swapped copies of the same layout. Give each option a short label and 1-line thesis.
3. **Isolate outputs:** assign every option an exclusive throwaway target (its own Paper artboard or `/tmp/compare-<slug>/option-<n>.html`). Never edit production app files during a comparison.

## Phase B — Parallel Fan-Out

Spawn one subagent per option in parallel in one turn with **fresh context windows** (options must never see each other so they do not converge; no recursive subagents). Optionally vary model families across arms for stronger divergence (fall back to parent default if a slug is rejected).

Each worker brief stands alone: the shared contract, its assigned thesis, its exclusive output target, and a 2-line trade-off note (what it optimizes for and what it sacrifices).

If a worker fails or times out, proceed with `N - 1` (minimum 2 valid options) and note the dropout. If the harness has no subagent tool, build each option sequentially from scratch without reusing prior markup/CSS and note the fallback.

## Phase C — Shared Canvas & Sanity Check

Assemble all valid options onto **one shared canvas**:
- **Paper (`paper.design`):** if available and requested, arrange all options side-by-side as clearly labeled artboards (`Option A — <thesis>`, …) on one canvas.
- **Self-contained HTML (default):** bundle all options into one zero-build HTML comparison page with labeled side-by-side grid + fullscreen/tab switcher, isolating each option's CSS/JS (e.g. `srcdoc` iframes) so styles never collide.
- **Render check:** verify every option actually renders cleanly with no blank frame, broken layout, or runtime error before presenting.

## Phase D — Present & Hold the Gate

Share the canvas (Paper link or HTML preview/attachment) with a compact comparison table (`Option`, `Thesis`, `Best for`, `Trade-off`) and any dropouts.

**Stop at the throwaway gate:** wait for the user to pick a winner — or name specific pieces from losing options to **graft** cleanly into a chosen base — before touching production code.
