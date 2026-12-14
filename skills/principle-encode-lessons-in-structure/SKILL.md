---
name: principle-encode-lessons-in-structure
description: Turn recurring mistakes into types, linters, tests, or schema checks instead of prose reminders. Use when writing the same instruction twice or fixing a recurring bug.
---

# Encode Lessons in Structure

When you write the same instruction twice or see a recurring correction, **encode it in a mechanism** instead of adding more prose.

- Pick the strongest rung available: unrepresentable type → CI lint/banned API → canonical helper → runtime check → prominent prose with failure example (only if judgment is required).
- Delete the text instruction once the structural guard exists — the instruction was the symptom.
- Close the loop: capture the correction, route it to the right layer, and apply or track it now.
