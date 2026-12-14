# `/swarm`

> Parallelize complex research, adversarial review, or disjoint multi-file execution across scoped subagents with single-writer ownership and verified synthesis.

## What it does

- **Decides whether fan-out is actually worth it:** skips subagents on simple single-file tasks so you don't burn turns or latency.
- **Runs three clean parallel patterns:** read-only discovery (Explorer + Practitioner + Skeptic), disjoint-file execution slices, and adversarial review.
- **Enforces hard safety invariants:** exclusive file ownership per writer, no recursive spawning, secret/permission preservation, and automatic sequential fallback when a harness has no subagent tool.

## Install

```bash
npx skills add https://skills.minha.sh --skill swarm
```

Or symlink all drafts locally from this repo:

```bash
./scripts/link-skills.sh --drafts
```
