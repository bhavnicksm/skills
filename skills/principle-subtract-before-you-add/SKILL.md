---
name: principle-subtract-before-you-add
description: Delete dead code, unused flags, and redundant layers before adding new code. Use when starting an addition, refactor, or rewrite.
---

# Subtract Before You Add

Sequence **removal before construction**: delete dead code, unused abstractions, stub references, and speculative validators first, then build on the simpler base.

- Cut before polishing; build only for observed usage and actual spec requirements (out-of-spec features drag extra validators behind them).
