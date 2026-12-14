# `/xqc`

> High-entropy prompt translator — decodes fast, stream-of-consciousness brain-dumps and refines them with sharp, domain-specific vocabulary before execution.

## Why this skill exists

Half the time you know *exactly* what you want in your head, you just type it at 140wpm as a messy brain-dump (*"make the table not lag when scrolling, keep numbers lined up, don't re-render everything, feels snappy"*). Hand that raw prompt straight to an agent and you get one of two failure modes:

1. **Average-of-the-internet slop.** Vague words (*"snappy"*, *"clean"*, *"fast"*) trigger generic boilerplate because the prompt never ruled out the bad implementations.
2. **Death by clarifying questions.** The agent stalls with a 9-bullet questionnaire instead of translating your intent into concrete engineering terms.

`/xqc` sits in front of execution: it **decodes your high-entropy input, swaps fuzzy words for the exact vocabulary of the domain, and hands you a sharp prompt you can tweak or run immediately.**

## What it does differently

- **Vocabulary that narrows the solution space.** Every upgraded term eliminates a concrete failure mode (`tabular-nums`, `zero-copy`, `idempotency key`, `composited transforms only`) — zero corporate thesaurus fluff.
- **Grounded in your repo.** When run inside a codebase, it checks your actual stack and files so the refined prompt names real symbols instead of generic placeholders.
- **Three tight blocks, no chatter.** A compact `raw → domain term` table, one copy-pasteable refined prompt, and at most 3 one-line assumptions you can flip before running.
- **Translate-first guardrail.** Never starts editing files until you approve the refined prompt (unless you explicitly say *"translate and run"*).

## Example

```text
/xqc make the skills table feel super crisp, numbers shouldn't jump around, zero lag if we have 500 rows, no flash when switching human/agent
```

Outputs:
- **Vocabulary Map:** `numbers shouldn't jump around` → `font-variant-numeric: tabular-nums`; `zero lag at 500 rows` → `DOM-filtered rows without full re-render / content-visibility: auto`; `no flash on toggle` → `CSS class toggle on <body> with SSR initial state`.
- **Refined Prompt:** one tight, copy-pasteable specification using exact CSS/DOM terms and verifiable acceptance criteria.
- **Assumptions to Flip:** 1–2 optional toggles (e.g. client-side filter vs URL query sync).

## Status & Install

Currently in **`drafts/`** (dogfooding before promotion to `skills/`).

```bash
# Install directly from skills.minha.sh
npx skills add https://skills.minha.sh --skill xqc

# Or link locally alongside promoted skills
./scripts/link-skills.sh --drafts
```

Full agent instructions: [`SKILL.md`](./SKILL.md).
