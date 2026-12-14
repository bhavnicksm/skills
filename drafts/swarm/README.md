# `/swarm`

> Maximize throughput by fanning out across N parallel subagents (2 to 10+ workers) with exclusive write ownership, compact structured returns, and verified synthesis.

## What it does

- **Scales to 10+ parallel tasks:** fans out one worker per file, module, item, hypothesis, or lens (and dispatches in waves if the harness caps concurrency).
- **Supports high-throughput modes:** Map-Reduce / batch work, repo-wide sweeps, multi-hypothesis races, and focused multi-lens analysis.
- **Protects parent context & safety:** enforces compact structured worker returns, exclusive write ownership (with shared-file edits serialized in the parent), no recursive spawning, and secret/permission boundaries.

## Install

```bash
npx skills add https://skills.minha.sh --skill swarm
```

Or symlink all drafts locally from this repo:

```bash
./scripts/link-skills.sh --drafts
```
