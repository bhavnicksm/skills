---
name: principle-prove-it-works
description: Verify with fresh command output, tests, or live checks before claiming done — never trust stale or delegated claims. Use when finishing a task or verifying subagent output.
---

# Prove It Works

Never declare done from proxies, self-reports, or "it compiles." Verify the **real artifact** directly.

- Build → run the actual feature path → check end-to-end data flow (suspect the observation method first if a check looks off).
- For delegated work, inspect the real diff/files/runtime output — never trust the worker's summary alone.
- Prefer a rerunnable deterministic check script over one-time eyeballing.
