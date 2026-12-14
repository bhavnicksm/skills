<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.svg" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.svg" />
    <img alt="/xqc" src="./banner-light.svg" width="100%" />
  </picture>
</p>

# `/xqc`

> The skill that lets you rageprompt like xQc does — translates a rough, colloquial prompt into a precise, self-contained actionable prompt with domain vocabulary, shows both versions, then executes.

## Why this skill exists

Half the time you know what you want in your head, you just type it fast, messy, and colloquially (*"make the music dip while someone's talking"* or *"this webhook keeps double charging people when stripe retries omg fix it"*). Hand that raw rageprompt straight to an agent and you usually hit one of two failure modes:

1. **Vague words yield generic output.** Loose phrasing leaves too much room open; the model guesses instead of mapping to the exact domain concept, boundary limits, and expert method.
2. **Stalled in Q&A or slow serial work.** Either the agent blocks on clarifying questions instead of acting on the plainest assumption, or it grinds sequentially when research and execution slices could run in parallel.

`/xqc` merges **Interpret → Reframe → Sharpen → Translate → Execute** into a single detailed pipeline in one turn (with complexity-triaged parallel read-only and execution swarms, plus a `"just rewrite"` / `"don't run"` guard when you only want the translated prompt).

## What it does differently

- **Rageprompt in, senior spec out.** Decomposes rough intent into **What / Where / How**, separates nearby misreadings, and produces a self-contained prompt with inline plain meanings for every non-obvious domain term.
- **Primary-source vocabulary, zero glossary shortcuts.** Uncertain domain terms and boundary limits are verified against docs, specs, or source — never invented jargon.
- **Complexity-triaged built-in swarm.** Simple tasks run inline; standard tasks fan out **Terminologist + Practitioner** read-only agents; complex tasks add a **Skeptic** to attack weak assumptions. Independent execution slices run in parallel with exclusive outputs and no recursion.
- **Executes & proves it works in the same turn.** No approval round-trip unless an action is destructive or irreversible; verifies against observable checks and reports evidence.
- **Secret-safe by default.** Redacts keys, tokens, and passwords in both versions and in any lookup.

## Examples

- **Rough** — `"make the music dip while someone's talking"`
- **Translated** — `"Apply sidechain ducking (dynamically lower the music track's gain whenever speech is detected on the voice bus) with fast attack and smooth release so music dips cleanly under speech and recovers in the pauses."`
- **Execute & check** — configures the sidechain compressor and confirms music gain drops during speech and returns to unity in speech gaps.

## Status & Install

```bash
# Install directly from skills.minha.sh
npx skills add https://skills.minha.sh --skill xqc

# Or link locally alongside promoted skills
./scripts/link-skills.sh --drafts
```

### OpenCode slash command (`~/.config/opencode/commands/xqc.md`)

```markdown
---
description: Rageprompt like xQc — translate a rough prompt into a precise actionable one, show both, then execute. Explicit /xqc only.
---
```

Full agent instructions: [`SKILL.md`](./SKILL.md).
