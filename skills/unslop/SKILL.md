---
name: unslop
description: Strip AI writing tells from prose while preserving the author's meaning, facts, and voice.
disable-model-invocation: true
---

# Unslop

Rewrite the provided prose so it reads like a sharp human wrote it, without inventing facts or losing meaning.

- **Kill AI tells:** Remove throat-clearing ("It's worth noting", "In today's landscape"), puffed-up verbs ("delve", "leverage", "underscore", "foster", "seamless", "tapestry"), hollow contrast templates ("It's not just X — it's Y"), forced rules of three, and gratuitous em-dashes.
- **Keep it concrete:** Replace vague abstractions with the specific noun, number, or mechanism already in the text. Cut redundant summaries and sign-offs.
- **Match the author's voice:** Keep technical terms, intentional tone, and structure intact; don't flatten personality into generic corporate copy.
- **Output:** Return the cleaned text directly (or edit the target file if asked), plus a 2–3 bullet list of the main patterns stripped only if helpful.
