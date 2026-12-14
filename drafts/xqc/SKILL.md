---
name: xqc
description: Only when explicitly invoked via the skill's slash template. Translates a rough, colloquial prompt into a precise actionable prompt, shows both versions, then executes.
---

# xqc

Invoke only when the user explicitly loads this skill through its slash template (the invocation need not literally read `/xqc`). Never auto-trigger. If the input is empty, use the most recent clear pending user request; if none exists, ask. Redact secrets (keys, tokens, passwords) in every version and in any lookup.

Rewrite-only guard: if the user says "just rewrite" or "don't run", work inline without subagents and stop after Translate — do not execute.

## Interpret

Internal, read-only. Infer the field (engineering, design, ops, writing, data, audio, etc.) from context. Recover the raw intent behind colloquial phrasing and note distinguishing signs that separate it from nearby readings. Ask only blocking questions; otherwise proceed on the plainest assumption.

## Reframe

Internal, read-only. Map the user's words to high-impact domain concepts, including useful neighboring fields and the limits where those concepts stop applying. Verify uncertain usage against primary sources (docs, specs, source) — no glossary shortcuts. Do not expand scope beyond the user's request.

Swarm (built-in, not a separate command): after Interpret, by default actually launch parallel read-only agents — one resolving domain terms (this stage) and one recovering expert methods, constraints, and checks (Sharpen) — and synthesize their findings before Translate. For complex tasks, maximize useful parallel coverage, including a skeptic that surfaces failure modes and weak assumptions; skip fan-out when a single pass clearly suffices. If subagents are unavailable, do the same read-only work inline and say so.

## Sharpen

Internal, read-only. Deepen rather than broaden: recover overlooked raw inputs and constraints, name the expert method, and state observable checks that prove success. Decide during execution which choices are empirical and need testing versus which are preferences to leave open.

## Translate

Produce the precise prompt before acting, shown in chat as:

- **Rough** — short, verbatim intent; redacted.
- **Translated** — actionable prompt with a brief inline plain meaning for each non-obvious term; redacted.

Missing required arguments become a clearly marked placeholder pending request; ask only when the gap cannot be safely assumed.

## Execute

Immediately do the authorized work in the same turn — no approval unless the action is destructive or irreversible. Test empirical choices during execution and leave preferences open. Verify, report the evidence, then stop.

Swarm (built-in, not a separate command): once the prompt is shown, fan out independent authorized execution slices to parallel agents. Give each slice exclusive outputs and serialize any conflicting writes. No recursion — workers do not spawn further agents. Verify slices independently, resolve conflicts with evidence, and merge into one concise result that notes any gaps. If parallel execution is unavailable, run the slices sequentially and say so. Preserve permissions and secrets: agents get only the access the task authorizes, must not widen it, and must not expose credentials. Swarm never overrides a rewrite-only stop.

Example — Rough: "make the music dip while someone's talking".

Translated: "Apply sidechain ducking (lower the music gain whenever speech is present) so music dips under speech."

Execute, then check: confirm music gain drops when speech is active and recovers in the gaps.
