<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Foundational Thinking" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Foundational Thinking

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Not all decisions carry equal cost to reverse. **Structural decisions** (core data shapes, ownership boundaries, concurrency isolation, test/CI scaffolding) compound across every line written after them; getting them wrong forces a rewrite later, while getting them right makes downstream code almost trivial. **Code-level decisions** (helper decomposition, local formatting) are cheap to change and should stay simple.

This explains an apparent paradox: **DRY the data model, not every line of code.** Converge on one authoritative representation of core entities, while tolerating three similar lines of local logic instead of inventing a premature abstraction. And sequence work for option value: subtract dead weight → lay shared scaffolding (types, tests, CI) → build features.

## Concrete Pattern & Anti-Patterns

- **Do:** Trace the dominant read/write/concurrency access patterns and design the core types before writing business logic.
- **Don't:** Start coding handlers against ad-hoc dicts, then try to bolt on concurrency safety or a real schema after 20 files depend on the old shape.

## History & Lineage

One of the oldest truths in computer science:
- **Fred Brooks** (*The Mythical Man-Month*, 1975): *"Show me your flowchart and conceal your tables, and I shall continue to be mystified. Show me your tables, and I won't usually need your flowchart; it'll be obvious."*
- **Rob Pike** (*Notes on Programming in C*, 1989, Rule 5): *"Data dominates. If you've chosen the right data structures and organized things well, the algorithms will almost always be self-evident."*
- **Linus Torvalds** (Git mailing list, 2006): *"Bad programmers worry about the code. Good programmers worry about data structures and their relationships."*

## References

- Frederick P. Brooks Jr., *The Mythical Man-Month* (1975)
- Rob Pike, *Notes on Programming in C* (1989) — https://www.lysator.liu.se/c/pikestyle.html
- Sandi Metz, *The Wrong Abstraction* (2016) — https://sandimetz.com/blog/2016/1/20/the-wrong-abstraction
