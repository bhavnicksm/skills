---
name: bakeoff
description: Build 3-6 throwaway parallel prototypes side-by-side on one Paper or HTML canvas so the user can experience options firsthand before picking a direction.
disable-model-invocation: true
---

# Bakeoff

Generate **3–6 genuinely distinct throwaway prototypes in parallel** and present them side-by-side on a single canvas so the user can judge by feel rather than abstract prose.

- **Real divergence, not reskins:** Each option must commit to a meaningfully different layout, interaction model, aesthetic, or architecture — label every option clearly with its 1-line thesis.
- **Parallel fresh-context workers:** Spawn one parallel subagent per prototype (each with a fresh context window and an exclusive output file/frame; no recursion) so options don't bleed into each other.
- **One shared canvas:**
  - If Paper (`paper.design`) is available and requested, place all options side-by-side as labeled artboards on one canvas.
  - Otherwise, assemble all options into one self-contained HTML comparison page (grid or tabbed side-by-side canvas with live interactive frames) that opens cleanly with zero build step.
- **Throwaway by design:** Keep prototypes isolated from production code. Wait for the user to pick a winner (or hybrid) before touching real app files.
