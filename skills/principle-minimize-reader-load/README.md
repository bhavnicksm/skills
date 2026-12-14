<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Minimize Reader Load" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Minimize Reader Load

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Code is written once and read dozens or hundreds of times. Proxy metrics like lines of code or "number of design patterns" miss what actually slows teams down: **cognitive load** on the reader. Reader load has two independent axes:

1. **Layers to trace:** how many indirections, wrappers, and files stand between a question ("where is pricing computed?") and the answer.
2. **State to hold in mind:** how much hidden, implicit, or mutable state (globals, module singletons, action-at-a-distance mutations) the reader must mentally simulate.

A flat file full of 40 mutable globals is just as unreadable as a 7-layer Enterprise Java adapter stack. Cut both: inline single-caller wrappers, prefer pure returns over mutation, narrow variable scope, and derive values instead of manually keeping copies in sync.

## Concrete Pattern & Anti-Patterns

- **Do:** Apply the 30-second test: can a newcomer answer "where does `X` come from?" and "what can mutate `X`?" in under 30 seconds?
- **Don't:** Split a 40-line cohesive function into 8 single-use private helpers scattered across 3 files, or hide state transitions in side-effecting setters.

## History & Lineage

Synthesizes John Ousterhout's *A Philosophy of Software Design* (2018 — **deep modules** with simple interfaces vs. shallow pass-through wrappers), George Miller's working-memory limits (1956), and Edsger Dijkstra's *Go To Statement Considered Harmful* (1968 — bridging static text and dynamic execution).

## References

- John Ousterhout, *A Philosophy of Software Design* (Yaknyam Press, 2018; 2nd ed. 2021)
- Edsger W. Dijkstra, *Go To Statement Considered Harmful* (CACM, 1968)
- Casey Muratori, *Semantic Compression* (2014) — https://caseymuratori.com/blog_0015
