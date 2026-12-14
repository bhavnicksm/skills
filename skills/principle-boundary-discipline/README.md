<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Boundary Discipline" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Boundary Discipline

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Software systems fail at two places: **unvalidated untrusted input** entering from the outside world, and **defensive clutter** smeared across every internal function. Boundary Discipline resolves both by drawing a hard perimeter:

- **At the perimeter** (HTTP handlers, CLI argument parsers, config loaders, IPC/RPC decoders, database readers, third-party API adapters): assume input is hostile or malformed, parse it into strongly typed domain values, and return explicit errors.
- **Inside the core**: trust the types unconditionally. Business logic lives in pure functions (`DomainInput -> DomainOutput`) with no framework imports, no redundant `if x is None` guards for invariants already enforced at the boundary, and trivial unit testing without spinning up web servers or databases.

When validation is duplicated across five internal layers, changing a rule means hunting down five subtly inconsistent checks, and readers can never tell which layer actually owns the invariant.

## Concrete Pattern & Anti-Patterns

- **Do:** Parse raw JSON/env/CLI strings once into a typed `Config` or `Command` struct at startup/request entry; pass that typed struct into pure domain functions.
- **Don't:** Thread raw `dict[str, Any]` or `req` objects through service layers and sprinkle `if not data.get("id"): raise ...` in four different helpers.

## History & Lineage

This principle synthesizes three major lineages in software architecture:
- **Functional Core, Imperative Shell** (Gary Bernhardt, *Boundaries*, 2012): push I/O and side effects to a thin outer shell while keeping decisions in pure functions.
- **Hexagonal Architecture / Ports & Adapters** (Alistair Cockburn, 2005): isolate domain logic from delivery mechanisms and external adapters.
- **Parse, Don't Validate** (Alexis King, 2019): validation discards proof after checking; parsing encodes the proof into the output type so downstream code never has to re-check.

## References

- Alexis King, *Parse, Don't Validate* (2019) — https://lexi-lambda.github.io/blog/2019/11/05/parse-dont-validate/
- Gary Bernhardt, *Boundaries* (SCNA 2012) — https://www.destroyallsoftware.com/talks/boundaries
- Alistair Cockburn, *Hexagonal Architecture* (2005) — https://alistair.cockburn.us/hexagonal-architecture/
