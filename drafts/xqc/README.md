# `/xqc`

> Translates a rough, colloquial prompt into a precise actionable prompt with domain vocabulary, shows both versions, then executes — with built-in parallel swarm stages.

## Why this skill exists

Half the time you know what you want in your head, you just type it fast and colloquially (*"make the music dip while someone's talking"*). Hand that raw prompt straight to an agent and you usually hit one of two failure modes:

1. **Vague words yield generic output.** Loose phrasing leaves too much room open; the model guesses instead of mapping to the exact domain concept and expert method.
2. **Stalled in Q&A or slow serial work.** Either the agent blocks on clarifying questions instead of acting on the plainest assumption, or it grinds sequentially when research and execution slices could run in parallel.

`/xqc` runs a 5-stage pipeline in one turn: **Interpret → Reframe → Sharpen → Translate → Execute** (with built-in parallel read-only and execution swarms, and a `"just rewrite"` / `"don't run"` guard when you only want the prompt).

## What it does differently

- **Shows Rough → Translated before acting.** Every non-obvious domain term gets a brief inline plain meaning so you can see exactly how your intent was mapped.
- **Primary-source vocabulary, zero glossary shortcuts.** Uncertain domain terms are verified against docs, specs, or source — never invented jargon.
- **Built-in swarm.** Launches parallel read-only agents during Reframe/Sharpen (domain terms, expert methods/checks, optional skeptic) and fans out independent execution slices with exclusive outputs and no recursion.
- **Executes in the same turn.** No approval round-trip unless an action is destructive or irreversible; stops after Translate only if you say `"just rewrite"` or `"don't run"`.
- **Secret-safe by default.** Redacts keys, tokens, and passwords in both versions and in any lookup.

## Example

- **Rough** — `"make the music dip while someone's talking"`
- **Translated** — `"Apply sidechain ducking (lower the music gain whenever speech is present) so music dips under speech."`
- **Execute & check** — applies the ducking and confirms music gain drops when speech is active and recovers in the gaps.

## Status & Install

Currently in **`drafts/`** (dogfooding before promotion to `skills/`).

```bash
# Install directly from skills.minha.sh
npx skills add https://skills.minha.sh --skill xqc

# Or link locally alongside promoted skills
./scripts/link-skills.sh --drafts
```

### OpenCode slash command (`~/.config/opencode/commands/xqc.md`)

```markdown
---
description: Translate a rough prompt into a precise actionable one, show both, then execute. Explicit /xqc only.
---
```

Full agent instructions: [`SKILL.md`](./SKILL.md).
