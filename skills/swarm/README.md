<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.svg" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.svg" />
    <img alt="/swarm" src="./banner-light.svg" width="100%" />
  </picture>
</p>

# `/swarm`

> Divide a task into as many independent subtasks as possible and run a parallel subagent for every one, then synthesize and verify in the parent.

## What it does

- **Splits aggressively:** the orchestrator breaks the work into as many genuinely independent subtasks as it can, with no arbitrary cap.
- **Fans out cleanly:** launches a fresh, scoped subagent for every independent subtask with exclusive file ownership and compact returns.
- **Synthesizes & verifies:** handles shared/dependent edits in the parent, runs end-to-end checks, and returns one concise result.

## Install

```bash
npx skills add https://skills.minha.sh --skill swarm
```

Or symlink all skills locally from this repo:

```bash
./scripts/link-skills.sh
```
