# Drafts

Experimental skills being dogfooded locally before promotion into `skills/`.

Drafts live outside `skills/` so `npx skills add` and plugin manifests never install unfinished workflows automatically. To test drafts locally, run:

```bash
./scripts/link-skills.sh --drafts
```

## Active Drafts

- [`duck`](./duck/SKILL.md) — Rubber-duck debugging for a prod issue or bug, or a single-pathway trace walkthrough with Mermaid diagrams and exact `file:line` citations.
- [`xqc`](./xqc/SKILL.md) — The skill that lets you rageprompt like xQc does: decodes rough intuition into senior domain concepts, surfaces unknown unknowns, shares what it decoded, then executes.
- [`swarm`](./swarm/SKILL.md) — Parallelize complex research, adversarial review, or disjoint multi-file execution across scoped subagents with single-writer ownership and verified synthesis.

## Planned

- **Hygiene:** `unslop` (strip AI tells from prose), `deslop` (pre-commit code slop cleanup)
- **Perf engineering:** `/10x` (or `/10xit` — Tobi's 10x optimization loop: honest benchmarking, profiling, baseline-vs-treatment verification, deleting non-winners until hitting a real 10x win)
- **Explanation & comprehension:** `how` (subsystem mental models), `why` (design rationale & history), `/game` (turn any topic or concept into a playable interactive learning game, inspired by [HKUDS/Game-Anything](https://github.com/HKUDS/Game-Anything)), and companion explanation workflows alongside `/duck`
- **Prompt & agent meta-workflows:** `/bruh` ("what did you do bruh?" — diff/session interrogation of what an agent or commit actually changed, assumed, or broke), `/bakeoff` (spin up parallel throwaway prototypes side-by-side — e.g. on a Paper canvas or standalone HTML canvas — to experience options firsthand before committing), `/cook` (long-running autonomous visual/UI/3D/game polish loop with reference targets, side-by-side comparisons, zero-context calibrated critics, and persistent round state, inspired by [Leonxlnx/cook](https://github.com/Leonxlnx/cook))
