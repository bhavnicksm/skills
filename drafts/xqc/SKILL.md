---
name: xqc
description: Only when explicitly invoked via the skill's slash template. The skill that lets you rageprompt like xQc does — decodes a rough, colloquial prompt into senior domain concepts, surfaces unknown unknowns and consequential assumptions, shares what it interpreted, then executes (with built-in gated swarm for complex tasks).
---

# xqc

The skill that lets you rageprompt like xQc does. Enter any field knowing almost nothing, describe your intuition in rough English, and get the work of a seasoned practitioner who catches the unknown unknowns before acting.

## Hard Guards (Never Overridden)

- **Explicit invocation only:** Never auto-trigger. If input is empty, use the most recent clear pending user request; if none exists, ask.
- **Redact secrets everywhere:** Strip API keys, tokens, passwords, and private credentials (replace with `[REDACTED]`) in your interpretation, tool arguments, subagent briefs, lookups, and final output. Never repeat a raw secret.
- **Rewrite-only stop:** If the user says `"just rewrite"` or `"don't run"`, work inline with **zero** mutating tool calls and **zero** subagents. Stop right after **Decoded** — do not execute.
- **No scope creep:** Deepen the user's actual request; do not add unrequested refactors or adjacent tasks.

## Workflow (Frictionless Default)

Run these logical stages internally — no flags to memorize, no wasted turns:

1. **Interpret & Discover the Domain:** Infer the field (engineering, audio, color grading, woodworking, ops, design, etc.) from context and recover the raw intent behind colloquial phrasing.
2. **Reframe & Find Unknown Unknowns:** Map the user's intuition to exact senior domain vocabulary, established practitioner methods, and limits where those concepts stop applying. Surface the 1–2 **unknown unknowns** or hidden failure modes a novice wouldn't know to ask about (e.g., race conditions, color-space management, seasonal wood movement, frequency masking).
3. **Challenge Assumptions & Resolve Consequential Ambiguity:**
   - Only ask if a genuine, irreversible fork cannot be safely assumed (one short round max).
   - Otherwise pick the plainest practitioner default, state it briefly, and move.
4. **Share What You Decoded (3–5 lines, before acting):**
   Show a tight **Decoded** block — no verbose step headers or formal rewrite ceremony unless the user explicitly asked for a prompt rewrite:
   - **Decoded:** one-sentence intent + key domain terms with brief inline plain meanings (redacted).
   - **Watch-outs / assumptions:** 1–2 consequential unknown unknowns or defaults you are applying (omit if trivial).
   - If the user said `"just rewrite"` / `"don't run"`, also include a clean **Sharpened prompt** line and stop here.
5. **Execute & Verify (Same Turn):**
   - Immediately execute authorized work unless destructive/irreversible or rewrite-only.
   - Verify with observable checks (tests, measurements, concrete checks), report concise evidence, then stop.

## Built-in Swarm (Gated — Complex Tasks Only)

- **Skip fan-out** on simple, single-file, or rewrite-only tasks — do them inline so you don't waste turns or break guards.
- **Fan out** when the task is genuinely multi-part, unfamiliar with real research depth, or spans multiple independent files:
  - **Discovery / adversarial pass (read-only):** Spawn parallel workers with tight briefs — **Practitioner** (established methods, primary sources, checks) and **Skeptic** (unknown unknowns, failure modes, weak assumptions) — and synthesize before acting.
  - **Execution pass (disjoint writes):** Give each worker exclusive file ownership; serialize conflicting writes in the parent; **no recursion** (workers never spawn subagents); preserve permissions and secret redaction.
  - If subagents are unavailable in the current harness, run the same passes sequentially inline.
