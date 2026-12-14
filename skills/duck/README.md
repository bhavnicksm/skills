<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.svg" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.svg" />
    <img alt="/duck" src="./banner-light.svg" width="100%" />
  </picture>
</p>

# `/duck`

> Active rubber-duck debugging and single-pathway code tracing — read-only, grounded in exact `file:line` citations and Mermaid diagrams.

## Why this skill exists

Ask a coding agent to debug a production issue or explain how a system works, and you usually get one of two failure modes:

1. **The premature patch.** The agent greps two files, guesses a root cause, and starts editing code before either of you actually understands the state transition that failed. Even if the test turns green, you now own a fix for a pathway you still cannot trace at 2am.
2. **The shotgun tour.** Ask *"how does X work?"* and the agent dumps a 200-line overview of 6 subsystems, hand-waves across the async queue or RPC boundary where the real complexity lives, and cites function names from memory.

`/duck` forces the opposite discipline: **one concrete execution path, read from real source, traced hop by hop, with zero edits until you say so.**

## What it does differently

- **Stays on one pathway.** Every branch not taken is noted in one line (`fork not taken: ...`) so the trace stays sharp instead of sprawling across the repo.
- **Zero invented citations.** Every hop and Mermaid node points to exact `path/to/file.ext:Lstart-Lend` lines directly read in the session.
- **Explicit boundary crossings.** Async queues, channels, IPC, HTTP calls, and DB queries are traced on both sides — never glossed over.
- **Read-only by default.** In bug mode, it ranks 1–3 concrete suspects, gives you the fastest falsifying check, and asks 1–2 sharp rubber-duck questions instead of rushing to patch.
- **Locks in your mental model.** In walkthrough mode, it ends with 1–2 concrete *"what if hop N fails?"* questions tied to exact lines so you actually retain the pathway.

## Example

```text
/duck Why are precompressed R2 assets failing to render on cdn.minha.sh/banners/skills?
```

```mermaid
flowchart LR
  A["GET /banners/skills (sites/cdn/src/index.js:L45-L58)"] --> B["ASSETS.list + pickRandom (index.js:L60-L72)"]
  B --> C["ASSETS.get(chosen) (index.js:L74)"]
  C --> D["new Response(obj.body, { headers }) (index.js:L96) — DIVERGENCE"]
```

Followed by hop-by-hop `In → Out` data shapes, invariants at each line range, ranked suspects, and one falsifying `curl -sI` check before touching a single line of code.

## When to use it

- **Prod incident or weird bug** where you want to reason through the real execution path before writing a fix.
- **Onboarding onto an unfamiliar subsystem** where you want to deeply understand one concrete request, query, or state transition instead of skimming a high-level summary.

## Status & Install

```bash
# Link locally
./scripts/link-skills.sh
```

Full agent instructions: [`SKILL.md`](./SKILL.md).
