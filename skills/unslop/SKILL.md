---
name: unslop
description: "Strip AI writing tells from prose, docs, READMEs, or posts while preserving meaning, facts, quotes, and the author's voice. Use for /unslop, 'unslop this', or editing text that sounds LLM-generated."
disable-model-invocation: true
---

# Unslop

Rewrite the provided prose (or target file) so it reads like a clear human wrote it. Use when invoked via `/unslop` or when the user says **"unslop this"**.

## Protect (Never Change)

- Direct quotes, numbers, dates, metrics, citations, URLs, and code identifiers.
- Causal claims, caveats, and the author's actual conclusions. Never invent facts to fill space left by cuts.
- Intentional voice and technical precision. Do not flatten personality into bland corporate copy.

## Cut These AI Tells

**Phrasing & vocabulary**
- **Puffed-up AI words:** `delve`, `leverage`, `utilize`, `underscore`, `foster`, `enhance`, `showcase`, `pivotal`, `crucial`, `vibrant`, `tapestry`, `testament`, `landscape`, `additionally`, `seamless`. Use the plain word (`use`, `is`, `has`).
- **Copula inflation:** replace `serves as`, `stands as`, `boasts`, `features` with `is` or `has`.
- **Abstract metaphor nouns:** cut `substrate`, `flywheel`, `ratchet`, `paradigm`, `north star`, `nexus`, `wedge`, `scaffolding`. Name the concrete thing.
- **Throat-clearing & chatbot fluff:** cut `It is important to note that`, `In today's fast-paced world`, `In order to` (`→ to`), praise openers, and `I hope this helps` / generic summary closers.
- **Vague attributions:** cut `experts believe` / `studies show` unless a real source is named in the text.

**Sentence & paragraph structure**
- **Trailing `-ing` tack-ons:** cut participle tails that add no fact (`"...highlighting its impact"`, `"...ensuring reliability"`).
- **Hollow contrasts & false ranges:** kill `"It's not just X — it's Y"` (state the point) and `"from X to Y"` unless X and Y sit on a real scale.
- **Forced rules of three & synonym cycling:** don't pad lists to three; use **one name per thing** and repeat it instead of rotating synonyms (`the platform` / `the tool` / `the solution`).
- **Interchangeable fluff:** cut any sentence that could sit unchanged in another project's docs. Say what it does (mechanism or number), not how it feels.
- **Clarity & cadence:** active voice, one idea per sentence, cut weak adverbs (use a stronger verb or give the number), and keep hedges to at most one (`may`).

**Formatting & punctuation**
- **No dashes:** no em dashes (`—`), en dashes (`–`), or hyphens used as dashes, and no parentheses in their place. Use a period or a comma. Reserve colons for lists or examples, never mid-sentence connectors.
- **Bold & heading noise:** no bold labels that restate their line (`**Performance:** Performance improved...`), no bolding every acronym, no decorative emojis, sentence-case headings.

## Pass & Output

1. Rewrite the text applying the rules above while keeping all protected facts intact.
2. Do one quick audit pass: verify no quotes, numbers, or citations were altered or dropped, and catch any lingering AI rhythm.
3. **Output:** if given a file path, edit it in place and give a 1-2 sentence summary; if given inline text, return only the cleaned text, with no preamble, no sign-off, and no meta-note about what you cut.
