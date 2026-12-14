---
name: principle-build-the-lever
description: Write small disposable scripts for repetitive edits, migrations, or checks instead of doing them by hand. Use when touching 5+ files, transforming structured data, or running bulk analyses.
---

# Build the Lever

For any non-trivial edit, migration, analysis, or check, **build the deterministic tool** (script, codemod, generator, or shared delegate skill) instead of doing it by hand.

- Do unit 1 by hand to learn the recipe, build the rerunnable tool, and verify by diffing against unit 1.
- A deterministic script beats fanning out subagents; when fanning out, put the shared contract in one read-only skill.
- Keep it minimal (smallest script that works) and commit it if the work outlives the session.
