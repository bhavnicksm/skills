# `/swarm`

> Always fan out a task across parallel subagents — research, adversarial review, or disjoint execution — with exclusive write ownership and verified synthesis.

## What it does

- **Always fans out when invoked:** partitions every request into 2+ parallel workers (even focused tasks split cleanly into distinct lenses like Explorer + Practitioner + Skeptic).
- **Runs three clean parallel patterns:** read-only discovery, disjoint-file execution slices, and adversarial review.
- **Enforces hard safety invariants:** exclusive file ownership per writer, no recursive spawning, secret/permission preservation, and sequential fallback only when a harness has no subagent tool.

## Install

```bash
npx skills add https://skills.minha.sh --skill swarm
```

Or symlink all drafts locally from this repo:

```bash
./scripts/link-skills.sh --drafts
```
