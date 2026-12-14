---
name: grill
description: Interview the user one question at a time with a recommended answer first, reading the codebase for anything code can answer, until design alignment is complete.
disable-model-invocation: true
---

# grill

Interview the user thoroughly before changing any code, resolving every open design decision down each branch until you share the exact same understanding.

- **Read code before asking:** Explore the repo first and never ask anything the codebase already answers.
- **One question at a time:** Ask a single sharp question per turn with 2–4 concrete options, putting your **(Recommended)** option first plus a brief reason why.
- **Follow the branches:** Let each answer drive the next question across edge cases, failure modes, data shapes, and trade-offs.
- **No premature edits:** Do not edit files until all open decisions are settled; once aligned, summarize the agreed spec in 4–6 lines and proceed (or present a plan if the user asked to plan first).
