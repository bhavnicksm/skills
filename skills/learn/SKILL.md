---
name: learn
description: Distill session corrections and hard-won fixes into a concise rule (AGENTS.md) or skill (SKILL.md) proposal — prefers updating existing files and never writes without approval.
disable-model-invocation: true
---

# learn

Capture reusable lessons from this session (user corrections, recurring gotchas, or multi-step fixes that finally worked) as a concrete proposal before touching any config file.

- **Isolate the real lesson:** Scan the session (or the user's explicit prompt) for corrections, failed attempts vs. the actual root-cause fix, and durable invariants. If nothing reusable happened, say so and stop.
- **Classify cleanly:** Propose a **rule** (`AGENTS.md` / rules file) for short always-on constraints or invariants, or a **skill** (`SKILL.md`) for reusable multi-step procedures invoked on demand.
- **Update over duplicate:** Inspect existing rules and skills first; prefer tightening or updating an existing file over creating a new one.
- **Propose before writing:** Show the exact target file path, scope (repo vs. global), rationale, and minimal diff/text addition — never write or edit any rule or skill file until the user approves.
