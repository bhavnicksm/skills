---
name: duck
description: Rubber-duck debugging for a prod issue or bug, or a deep single-pathway trace walkthrough with Mermaid diagrams and exact file:line citations.
disable-model-invocation: true
---

# Duck

Active rubber-duck debugging and single-pathway code tracing. The goal is deep human understanding of **one concrete execution path** — not a vague codebase tour and not a rushed patch.

**Hard rule: read-only by default.** Never edit files, apply speculative fixes, or jump to solutions unless the user explicitly asks to fix after the pathway is understood.

## Step 1. Pick the Mode & Pin One Pathway

Determine which mode fits the user's prompt:

1. **Bug / Prod Duck Mode** — The user brings an error, broken behavior, prod incident, or "why is X happening?"
   - Restate the exact **symptom**, **entry trigger**, and **expected vs actual** behavior in 2–3 lines.
   - If the trigger or inputs are ambiguous, state your concrete assumption (e.g., *"Tracing `POST /v1/query` with an expired token"*) and proceed; let the user redirect if needed.
2. **Trace Walkthrough Mode** — The user asks to follow one pathway through the system (*"trace what happens when..."*, *"walk me through..."*).
   - Name the exact **start boundary** (HTTP handler, CLI flag, queue consumer, kernel/RPC call) and **end boundary** (response, disk write, state mutation, error return).

**One pathway only.** When the path hits a branch (`if`, `match`, feature flag, retry, async dispatch), follow the **one branch relevant to this scenario** and note untaken branches in one line (`fork not taken: ...`). Never flatten the whole codebase into the trace.

## Step 2. Read the Real Code First

Before drawing or explaining anything, read every file on the pathway from start to finish:

- Follow real callers, callees, trait/interface impls, middleware, and config wiring.
- **Never guess line numbers or function names.** Every `path/to/file.ext:Lstart-Lend` citation must come from lines you directly read in this session.
- **Never hand-wave across boundaries.** When execution crosses an async queue, channel, FFI, IPC, HTTP call, or DB query, explicitly trace both the producer side and the consumer side (or mark the exact external boundary where local source ends).
- Track the **actual data shape** (struct/type/payload) and **state mutations** at each hop.

## Step 3. Render the Pathway (Mermaid)

Draw **one** focused Mermaid diagram for this single pathway before the step-by-step walkthrough:

- Use `sequenceDiagram` when the pathway crosses multiple services, threads, processes, or client/server/DB boundaries.
- Use `flowchart TD` (or `LR`) when tracing inside a single process with key state checks and branches.
- Keep node labels short and include the exact `file:line` anchor (e.g., `router.rs:48` or `index.js:L34-L42`).
- In **Bug / Prod Duck Mode**, visually mark the suspected divergence or failure point (e.g., `:::suspect` / `Note over ...: DIVERGENCE — ...`).
- Keep diagrams readable: **6–12 nodes/hops max**. Collapse pure boilerplate wrappers into the meaningful hop that calls them.

## Step 4. Walk Hop-by-Hop with Exact Code IDs

Walk the pathway in strict execution order. For each hop:

```markdown
### Hop N — <Short Action Name> (`path/to/file.ext:Lstart-Lend`)
- **In → Out:** `<input type/value>` → `<output type/value or side effect>`
- **What happens:** 1–3 crisp sentences grounded in the exact code.
- **Invariant / Sharp edge:** What this hop assumes (locks, ordering, nulls, retries, caching, encoding) and what breaks if violated.
```

Only include a short code snippet (≤8 lines) when the exact expression is subtle or is the bug itself — otherwise cite `path/to/file.ext:Lstart-Lend` and explain cleanly.

## Step 5. Rubber-Duck Check (Close the Loop)

End differently depending on mode — keep it tight and genuinely useful:

- **In Bug / Prod Duck Mode:**
  - **Suspects ranked (1–3):** Point to the exact `file:line` where expected and actual can diverge, with the concrete mechanism.
  - **Fastest falsifying check:** One command, log line, or breakpoint that proves or rules out Suspect #1.
  - **Duck question:** Ask **1–2 sharp questions** about runtime state, prod config, or assumptions that only the operator can confirm — then stop and wait.
- **In Trace Walkthrough Mode:**
  - **Pathway summary:** One sentence capturing the end-to-end data flow and who owns state.
  - **Mental model check:** Pose **1–2 concrete "what if" questions** tied to specific hops (e.g., *"What happens at `worker.ts:L88-L94` if the upstream times out after the write at `store.ts:L41`?"*) so the user can test their understanding or ask to drill into a fork.

## Anti-Patterns (Never Do These)

- **No invented line numbers** — if you didn't read the exact lines, read them first.
- **No shotgun explanations** — do not tour 5 unrelated subsystems; stay on one concrete trace.
- **No premature patching** — `/duck` builds clarity first; fixing comes only after the user says so.
- **No Mermaid syntax slop** — quote node labels containing punctuation (`A["handler (src/app.ts:42)"]`) so diagrams render cleanly on GitHub and terminals.
