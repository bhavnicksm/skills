<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Encode Lessons in Structure" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Encode Lessons in Structure

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Prose rules ("remember to always pass `--strict`", "never import `db` from `ui/`") rely on human or agent memory, attention, and voluntary compliance — and compliance decays as sessions grow longer. Structural mechanisms enforce invariants automatically with zero cognitive load.

Whenever you catch yourself repeating an instruction a second time, climb the **enforcement ladder** to the strongest rung the codebase supports:
1. **Unrepresentable in types** (compiler rejects the bug before it runs)
2. **Lint / static check / CI gate** (build fails automatically)
3. **Canonical helper / wrapper** (makes the right path the easiest path)
4. **Runtime assertion** (fails loudly at the boundary)
5. **Prose rule with a concrete failure example** (last resort, only for judgment calls)

Once the structural guard exists, **delete the prose instruction** — keeping both bloats context and signals distrust in the check.

## Concrete Pattern & Anti-Patterns

- **Do:** Turn a repeated "don't leave broken frontmatter in `SKILL.md`" reminder into `scripts/check-frontmatter.py` wired into CI, then remove the reminder from docs.
- **Don't:** Append 30 bullet points to `AGENTS.md` after every bug without adding a single test, lint rule, or schema check.

## History & Lineage

This is the software engineering descendant of Shigeo Shingo's **Poka-Yoke** (*mistake-proofing*, Toyota Production System, 1960s): design the assembly fixture so a part physically cannot be inserted backward rather than hanging a "please be careful" poster on the wall.

## References

- Shigeo Shingo, *Zero Quality Control: Source Inspection and the Poka-Yoke System* (Productivity Press, 1986)
- Google SRE Book, *Eliminating Toil* & *Postmortem Culture* — https://sre.google/sre-book/
- *Instruction Adherence Factorial Study* (arXiv:2605.10039, 2026) — demonstrates compliance decay with session length
