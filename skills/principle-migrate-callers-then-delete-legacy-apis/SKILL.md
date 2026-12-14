---
name: principle-migrate-callers-then-delete-legacy-apis
description: Migrate every caller to the new API and delete the old path in the same effort — no dual-path shims. Use when replacing an internal API while old callers still exist.
---

# Migrate Callers Then Delete Legacy APIs

When replacing an internal API (no external backward-compatibility contract), inventory callers, migrate them, and **delete the old API in the same wave**.

- Do not keep legacy paths or compatibility adapters alive just because internal callers still exist.
- Update tests to the new contract and delete tests that only pin old internals.
