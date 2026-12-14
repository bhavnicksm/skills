<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
  <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
  <img alt="Principles banner" src="./banner-light.png" width="100%" />
</picture>

# Principles

A **model-invoked** progressive-disclosure index of 21 engineering principles (adapted from [poteto/plugins](https://github.com/poteto/plugins) and [poteto/brainmaxxing](https://github.com/poteto/brainmaxxing)), split into two layers:

- **Agent layer ([`SKILL.md`](./SKILL.md) + `references/*.md`):** ~50–90 words per principle (-72.8% vs. full prose) so the AI self-loads only the 1–2 relevant rules on demand without bloating context.
- **Human layer (`docs/*.md`):** deeper explanations, anti-patterns, CS/engineering history, and primary references — zero token cost to the agent.

## All 21 Principles

| Principle | Agent Rule (compact) | Human Deep Dive (history & references) |
| --- | --- | --- |
| **Boundary Discipline** | [`references/boundary-discipline.md`](./references/boundary-discipline.md) (71w) | [`docs/boundary-discipline.md`](./docs/boundary-discipline.md) (316w) |
| **Build the Lever** | [`references/build-the-lever.md`](./references/build-the-lever.md) (86w) | [`docs/build-the-lever.md`](./docs/build-the-lever.md) (302w) |
| **Cost-Aware Delegation** | [`references/cost-aware-delegation.md`](./references/cost-aware-delegation.md) (69w) | [`docs/cost-aware-delegation.md`](./docs/cost-aware-delegation.md) (256w) |
| **Encode Lessons in Structure** | [`references/encode-lessons-in-structure.md`](./references/encode-lessons-in-structure.md) (91w) | [`docs/encode-lessons-in-structure.md`](./docs/encode-lessons-in-structure.md) (282w) |
| **Exhaust the Design Space** | [`references/exhaust-the-design-space.md`](./references/exhaust-the-design-space.md) (48w) | [`docs/exhaust-the-design-space.md`](./docs/exhaust-the-design-space.md) (267w) |
| **Experience First** | [`references/experience-first.md`](./references/experience-first.md) (58w) | [`docs/experience-first.md`](./docs/experience-first.md) (247w) |
| **Fix Root Causes** | [`references/fix-root-causes.md`](./references/fix-root-causes.md) (67w) | [`docs/fix-root-causes.md`](./docs/fix-root-causes.md) (268w) |
| **Foundational Thinking** | [`references/foundational-thinking.md`](./references/foundational-thinking.md) (76w) | [`docs/foundational-thinking.md`](./docs/foundational-thinking.md) (303w) |
| **Guard the Context Window** | [`references/guard-the-context-window.md`](./references/guard-the-context-window.md) (61w) | [`docs/guard-the-context-window.md`](./docs/guard-the-context-window.md) (249w) |
| **Laziness Protocol** | [`references/laziness-protocol.md`](./references/laziness-protocol.md) (70w) | [`docs/laziness-protocol.md`](./docs/laziness-protocol.md) (244w) |
| **Make Operations Idempotent** | [`references/make-operations-idempotent.md`](./references/make-operations-idempotent.md) (67w) | [`docs/make-operations-idempotent.md`](./docs/make-operations-idempotent.md) (250w) |
| **Migrate Callers Then Delete Legacy APIs** | [`references/migrate-callers-then-delete-legacy-apis.md`](./references/migrate-callers-then-delete-legacy-apis.md) (60w) | [`docs/migrate-callers-then-delete-legacy-apis.md`](./docs/migrate-callers-then-delete-legacy-apis.md) (243w) |
| **Minimize Reader Load** | [`references/minimize-reader-load.md`](./references/minimize-reader-load.md) (71w) | [`docs/minimize-reader-load.md`](./docs/minimize-reader-load.md) (268w) |
| **Never Block on the Human** | [`references/never-block-on-the-human.md`](./references/never-block-on-the-human.md) (58w) | [`docs/never-block-on-the-human.md`](./docs/never-block-on-the-human.md) (237w) |
| **Outcome-Oriented Execution** | [`references/outcome-oriented-execution.md`](./references/outcome-oriented-execution.md) (57w) | [`docs/outcome-oriented-execution.md`](./docs/outcome-oriented-execution.md) (218w) |
| **Prove It Works** | [`references/prove-it-works.md`](./references/prove-it-works.md) (67w) | [`docs/prove-it-works.md`](./docs/prove-it-works.md) (263w) |
| **Redesign From First Principles** | [`references/redesign-from-first-principles.md`](./references/redesign-from-first-principles.md) (58w) | [`docs/redesign-from-first-principles.md`](./docs/redesign-from-first-principles.md) (232w) |
| **Separate Before Serializing Shared State** | [`references/separate-before-serializing-shared-state.md`](./references/separate-before-serializing-shared-state.md) (69w) | [`docs/separate-before-serializing-shared-state.md`](./docs/separate-before-serializing-shared-state.md) (264w) |
| **Sequence Verifiable Units** | [`references/sequence-verifiable-units.md`](./references/sequence-verifiable-units.md) (70w) | [`docs/sequence-verifiable-units.md`](./docs/sequence-verifiable-units.md) (226w) |
| **Subtract Before You Add** | [`references/subtract-before-you-add.md`](./references/subtract-before-you-add.md) (46w) | [`docs/subtract-before-you-add.md`](./docs/subtract-before-you-add.md) (230w) |
| **Type System Discipline** | [`references/type-system-discipline.md`](./references/type-system-discipline.md) (82w) | [`docs/type-system-discipline.md`](./docs/type-system-discipline.md) (320w) |
