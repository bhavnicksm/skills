# Drafts

Experimental skills being dogfooded locally before promotion into `skills/`.

Drafts live outside `skills/` so `npx skills add` and plugin manifests never install unfinished workflows automatically. To test drafts locally, run:

```bash
./scripts/link-skills.sh --drafts
```

## Active Drafts

- [`duck`](./duck/SKILL.md) — Rubber-duck debugging for a prod issue or bug, or a single-pathway trace walkthrough with Mermaid diagrams and exact `file:line` citations.

## Planned

- **Hygiene:** `unslop` (strip AI tells from prose), `deslop` (pre-commit code slop cleanup)
- **Perf engineering:** honest benchmarking, profiling, baseline-vs-treatment verification, deleting non-winners
- **Explanation & comprehension:** `how` (subsystem mental models), `why` (design rationale & history), and companion explanation workflows alongside `/duck`
