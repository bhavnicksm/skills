<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Build the Lever" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Build the Lever

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Humans and AI agents both default to manual execution because typing the first edit feels faster than writing a script. For any non-trivial edit, migration, audit, or verification, that instinct backfires in two ways:

1. **Throughput & consistency:** Hand-editing 15 files invites drift, missed edge cases, and copy-paste typos. A 25-line script or codemod applies the exact same transform deterministically and reruns for free after a rebase.
2. **Reviewability:** A manual diff forces a reviewer to inspect every line on faith ("trust me"). A deterministic script turns review into "read 25 lines of logic and rerun it yourself."

The same rule applies to multi-agent delegation: if a deterministic script can do the job in one pass, run the script instead of fanning out subagents. When work genuinely needs parallel subagents, the "lever" is a single shared read-only skill/contract file they all follow so delegates do not drift.

## Concrete Pattern & Anti-Patterns

- **Do:** Perform unit #1 by hand to discover the exact recipe, write the smallest rerunnable script/codemod, run it on unit #1, and diff against your manual edit to prove equivalence.
- **Don't:** Hand-edit 20 YAML/code files or paste slightly different prose instructions into 6 subagent prompts.

## History & Lineage

Rooted in Unix toolsmithing (*Software Tools*, Kernighan & Plauger, 1976 — "let the machine do the dirty work"), Meta/Google large-scale automated refactoring (`jscodeshift`, ClangMR, Rosie), and modern agentic engineering where deterministic scripts dramatically outperform repeated LLM token generation in both cost and accuracy.

## References

- Brian W. Kernighan & P. J. Plauger, *Software Tools* (Addison-Wesley, 1976)
- Hyrum Wright et al., *Large-Scale Automated Refactoring Using ClangMR* (ICSM 2013)
- Titus Winters, Tom Manshreck & Hyrum Wright, *Software Engineering at Google* (O'Reilly, 2020), Ch. 22 ("Large-Scale Changes")
