---
name: game
description: Turn any topic, concept, or system into a playable self-contained interactive learning game.
disable-model-invocation: true
---

# Game

Turn the user's topic or concept into a **playable, self-contained HTML learning game** where winning requires genuinely understanding the underlying mechanics (inspired by Game-Anything).

- **Mechanics = the concept:** Never build a boring multiple-choice quiz. Map the core rules, tradeoffs, or failure modes of the topic directly onto interactive controls, live state, and immediate visual feedback.
- **Progressive levels:** Structure 3–5 short rounds that escalate from intuitive basics to an "aha" edge case, showing *why* a move succeeded or failed right on the board.
- **Zero-dependency playable artifact:** Build a single self-contained HTML/CSS/JS file (no build step, clean responsive layout, keyboard + mouse support, instant reset) and verify it loads and plays cleanly without console errors.
- **Iterate fast:** For multi-part games (engine, levels, visuals), spawn parallel subagents (fresh context window, exclusive files) or keep it clean in one file and present it ready to play.
