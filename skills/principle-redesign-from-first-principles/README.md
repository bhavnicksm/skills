<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Redesign From First Principles" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Redesign From First Principles

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Software ages poorly not because of individual bugs, but because new requirements get **bolted onto** designs that never anticipated them: an extra optional boolean here, a special-case `if` branch there, a second config file beside the first. Over a few quarters, the system becomes an archaeological dig of past requirements.

Redesigning from first principles asks a simple question before coding: *"If we were building this component today knowing this requirement from day one, what would it look like?"* Read all affected files holistically, reshape the core design so the new requirement fits naturally, propagate cleanly through types and docs, and deliver the result incrementally.

## Concrete Pattern & Anti-Patterns

- **Do:** When adding dark mode, multi-tenancy, or explicit invocation flags, rethink the core model so the new capability is first-class rather than a side-channel override.
- **Don't:** Bolt `isSpecialCaseMode?: boolean` onto 6 functions to avoid rethinking a 100-line module.

## History & Lineage

Draws from Aristotle's *first principles* reasoning (*Physics* / *Metaphysics*), David Parnas's *Software Aging* (ICSE 1994), and Fred Brooks's concept of **conceptual integrity** (*The Mythical Man-Month*, 1975 — a system should reflect one unified set of design ideas).

## References

- David Lorge Parnas, *Software Aging* (ICSE 1994)
- Frederick P. Brooks Jr., *The Mythical Man-Month* (1975), Ch. 4 ("Aristocracy, Democracy, and System Design" — conceptual integrity)
