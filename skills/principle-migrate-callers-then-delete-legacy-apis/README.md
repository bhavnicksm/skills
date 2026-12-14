<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Migrate Callers Then Delete Legacy APIs" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Migrate Callers Then Delete Legacy APIs

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

When refactoring an **internal** API (where no external customers depend on backward compatibility), leaving the old API alongside the new one "for safety" almost always backfires:
- Every new reader has to learn two ways to do the same thing (and guess which one is canonical).
- AI agents copy surrounding patterns — so surviving legacy callers actively propagate the old API into new code.
- "Temporary" compatibility shims routinely live for years, doubling maintenance and test surface.

Instead, inventory every internal caller, migrate them in the same refactor wave, update tests to the new contract, and delete the legacy API and its obsolete tests immediately.

## Concrete Pattern & Anti-Patterns

- **Do:** `rg old_api`, migrate all callers, delete `old_api`, and verify tests pass on the single clean path.
- **Don't:** Leave `old_api` as a deprecated wrapper "just in case" when all callers live in the same repository.

## History & Lineage

Directly parallels Google's monorepo refactoring culture (*Software Engineering at Google*, Ch. 15 "Deprecation" — "the team introducing the new system is responsible for migrating existing users"), Martin Fowler's *Branch by Abstraction* (with strict cleanup completion), and Hyrum's Law (every surviving interface eventually acquires accidental dependents).

## References

- Titus Winters et al., *Software Engineering at Google* (O'Reilly, 2020), Ch. 15 ("Deprecation")
- Hyrum Wright, *Hyrum's Law* — https://www.hyrumslaw.com/
- Martin Fowler, *Refactoring* (2nd ed., Addison-Wesley, 2018)
