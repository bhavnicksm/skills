---
name: xqc
description: Only when explicitly invoked via the skill's slash template. The skill that lets you rageprompt like xQc does — translates a rough, colloquial prompt into a precise, self-contained actionable prompt, shows both versions, then executes.
---

# xqc

The skill that lets you rageprompt like xQc does. Type fast, vent, wave your hands at the problem — `/xqc` decodes the real intent, maps it to primary-source domain vocabulary, sharpens it into a self-contained spec, shows you **Rough → Translated**, and executes in the same turn.

## Step 0 — Guards & Complexity Triage

Enforce these rules before doing anything else:

- **Explicit invocation only.** Run only when the user explicitly loads this skill through its slash template (the invocation need not literally read `/xqc`). Never auto-trigger.
- **Empty input recovery.** If the input is empty, operate on the most recent clear pending user request in the conversation; if none exists, ask what they want translated.
- **Secret redaction.** Redact secrets (API keys, tokens, passwords, private URLs, credentials) in **Rough**, **Translated**, subagent prompts, and any external lookup.
- **Rewrite-only guard.** If the user says `"just rewrite"`, `"don't run"`, or `"prompt only"`, work inline without subagents and **stop after Step 4 (Translate)** — never execute. Swarm never overrides a rewrite-only stop.

Assess complexity to size the internal read-only research pass:

| Complexity | Signals | Read-only research pass |
|---|---|---|
| **Simple** | 1 clear domain concept, single file or single step | Inline single pass — skip swarm fan-out |
| **Standard** | Colloquial/ambiguous phrasing, multiple constraints, or unfamiliar domain | 2 parallel read-only agents (**Terminologist** + **Practitioner**) |
| **Complex** | Cross-domain, architectural, high-stakes, or subtle failure modes | 3 parallel read-only agents (**Terminologist** + **Practitioner** + **Skeptic**) |

## Step 1 — Interpret (Internal, Read-Only)

Decode the rageprompt before touching terminology or tools:

1. **Infer the field** from context (systems engineering, frontend/UI, infra/ops, audio, data/ML, technical writing, design, etc.).
2. **Decompose the raw intent** along three axes:
   - **What** — the concrete symptom, annoyance, or desired outcome behind the colloquial phrasing.
   - **Where** — the exact system, repo, file, component, or workflow boundary affected.
   - **How (Done state)** — what observable behavior proves the problem is actually solved.
3. **Separate nearby readings.** Note the distinguishing signs that separate the user's actual intent from adjacent misinterpretations (e.g., *sidechain ducking* vs *static volume lowering*; *idempotency key* vs *client debounce*).
4. **Blocking-question bar.** Do **not** stall on minor ambiguity — proceed on the plainest assumption and state it. Ask only when a gap is genuinely blocking and cannot be safely assumed; if you must ask, group related questions into **one round** with concrete options (recommended option first) so the user isn't dragged into back-and-forth.

## Step 2 — Reframe (Internal, Read-Only + Built-in Swarm)

Map the user's rough words onto high-impact domain concepts:

- **Exact concepts, not buzzwords.** Name the canonical concept from the target field (and useful neighboring fields when they unlock a cleaner method).
- **State boundary limits.** Note where a concept stops applying so the translation doesn't over-promise or misapply an abstraction.
- **Primary-source verification.** Verify uncertain terms, flags, APIs, or specs against primary sources (official docs, RFCs/specs, or local source code) — no glossary shortcuts and no invented jargon.
- **Strict scope discipline.** Never expand scope beyond what the user asked for. Translate the request sharper, not bigger.

### Built-in Read-Only Swarm (not a separate command)

After Step 1, launch parallel read-only agents according to the Step 0 triage table and synthesize their findings before Step 4:

- **Terminologist** — resolves exact domain terms, primary-source definitions, neighboring-field equivalents, and boundary limits where each term stops applying.
- **Practitioner** — recovers overlooked raw inputs, invariants, constraints, the expert method, and observable verification checks (feeds Step 3).
- **Skeptic** *(Complex tasks)* — attacks the draft interpretation, surfacing failure modes, weak assumptions, edge cases, and ways a naive translation could misfire.

If subagents are unavailable, run these read-only passes inline and explicitly say so.

## Step 3 — Sharpen (Internal, Read-Only)

Deepen rather than broaden. Turn the reframed intent into a **self-contained specification** that a senior practitioner could execute cold without extra context:

- **Recover overlooked inputs & constraints** — environment, compatibility, invariants, latency/memory budgets, existing conventions, and explicit non-goals.
- **Name the expert method** — the concrete technique, algorithm, protocol, or workflow a domain expert uses (not vague advice).
- **Define observable checks (`prove-it-works`)** — concrete static and runtime/behavioral checks that prove success (e.g., tests, measurements, audio/visual verification, diff inspection). "It runs" is not verification.
- **Split empirical choices from preferences** — mark choices that must be tested/measured during execution vs subjective preferences to leave open rather than silently hard-coding.

## Step 4 — Translate (Show Before Acting)

Always display the translation in chat **before** executing, formatted concisely as:

- **Rough** — short, verbatim intent; secrets redacted.
- **Translated** — self-contained, actionable prompt with a brief inline plain meaning in parentheses for every non-obvious domain term; secrets redacted.

If a required argument is missing and cannot be safely assumed, render it as a clearly marked `[placeholder]` and ask only for that gap.

If the **rewrite-only guard** triggered (`"just rewrite"` / `"don't run"`), **stop here**.

## Step 5 — Execute (Same Turn + Built-in Execution Swarm)

Immediately execute the authorized work in the same turn — **no approval round-trip** unless an action is destructive or irreversible.

### Decompose & Delegate (Built-in Execution Swarm)

For multi-part tasks, decompose into discrete, verifiable slices:

- **Dependency check first.** Before parallelizing, ask: *"Does slice A's output become slice B's input?"* Slices sharing type-level contracts, schemas, or files run sequentially; independent slices fan out in parallel.
- **Exclusive outputs.** Give each parallel worker exclusive files/outputs and serialize any conflicting writes.
- **No recursion.** Workers never spawn further agents.
- **Preserve permissions & secrets.** Workers receive only the access the task authorizes, must never widen it, and must never expose credentials.
- **Fallback.** If parallel execution is unavailable, run slices sequentially and say so.

### Verify & Synthesize

- Test empirical choices during execution; leave genuine preferences open.
- Verify each slice independently against the observable checks from Step 3.
- Resolve any conflicting findings with direct evidence (logs, measurements, source lines).
- Merge into one concise final result reporting the verification evidence and explicitly noting any remaining gaps, then stop.

## Examples

### Audio / Non-code
- **Rough** — `"make the music dip while someone's talking"`
- **Translated** — `"Apply sidechain ducking (dynamically lower the music track's gain whenever speech is detected on the voice bus) with fast attack and smooth release so music dips cleanly under speech and recovers in the pauses."`
- **Execute & check** — configure the compressor sidechain on the music bus keyed to speech; verify music gain drops during active speech and returns to unity in speech gaps without pumping.

### Engineering / Code
- **Rough** — `"this webhook keeps double charging people when stripe retries omg fix it"`
- **Translated** — `"Make the Stripe webhook handler idempotent (safe to replay without duplicate side effects) by persisting each Stripe event.id under a unique constraint inside the same database transaction as the charge record, returning 200 on duplicate deliveries without re-running fulfillment."`
- **Execute & check** — add the unique `stripe_event_id` guard in the handler transaction; replay the same signed webhook payload twice in tests and verify exactly one charge record is written and both requests return 200.
