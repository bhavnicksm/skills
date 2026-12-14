---
name: goal
description: Autonomous run-to-done execution with evidence-based completion — keep working, verifying, and fixing without premature stops until every deliverable is proven complete.
disable-model-invocation: true
---

# goal

Pursue the stated engineering objective autonomously until every deliverable is verified against concrete evidence — do not stop early on partial progress or ask "should I continue?".

- **Lock deliverables & proof:** At the start, extract a short checklist of every deliverable and the concrete verification command or artifact that proves each one (tests, build, lint, benchmark, file diff).
- **No premature stops:** Keep iterating, fixing failures, and waiting on delegated subagents until every checklist item passes — only pause for genuine external blockers (missing secrets, destructive approvals, contradictions).
- **Evidence-based sign-off:** Before concluding, re-read the original request and verify every checklist item against fresh command output or file contents — never equate effort with completion.
- **Report concisely:** End with the checklist mapped 1:1 to observed evidence (passing commands, commits, files).
