<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Laziness Protocol" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Laziness Protocol

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Human engineers naturally resist writing unnecessary boilerplate because typing and maintaining it is exhausting. AI agents have zero typing fatigue — which creates a systematic bias toward **over-engineering**: extra service layers, speculative config flags, helper factories, and plumbing signals through five layers when a direct 5-line edit would solve the problem.

The Laziness Protocol deliberately borrows a human maintainer's fatigue as a design filter:
- **Prefer deletion over addition** whenever improving or refactoring code.
- **Keep hierarchies flat:** if answering a straightforward question requires jumping across >3 files or layers, collapse it.
- **Minimize the diff:** the smallest clear change that solves the real problem beats an "architecturally pure" rewrite.

## Concrete Pattern & Anti-Patterns

- **Do:** Ask "what is the smallest, flattest change a tired senior maintainer would love reading at 2am?"
- **Don't:** Introduce a `StrategyFactory`, an interface with one implementation, and a new config field threaded through 6 files for a single behavior tweak.

## History & Lineage

Connects Extreme Programming's **YAGNI** ("You Aren't Gonna Need It", Ron Jeffries / Kent Beck), **Gall's Law** (John Gall, *Systemantics*, 1975 — "a complex system that works is invariably found to have evolved from a simple system that worked"), and Rich Hickey's *Simple Made Easy* (2011).

## References

- John Gall, *Systemantics* / *The Systems Bible* (1975)
- Rich Hickey, *Simple Made Easy* (Strange Loop, 2011)
- Martin Fowler, *Yagni* (2015) — https://martinfowler.com/bliki/Yagni.html
