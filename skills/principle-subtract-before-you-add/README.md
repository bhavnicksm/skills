<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Subtract Before You Add" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Subtract Before You Add

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Both humans and LLMs suffer from a documented **addition bias**: when asked to improve a system, we overwhelmingly look for things to *add* (more guards, more options, more helper layers) rather than things to *remove*. Adding to a cluttered codebase compounds complexity; deleting dead code, obsolete flags, and speculative validators first shrinks the surface area and often makes the next change obvious.

Every out-of-spec feature drags hidden maintenance behind it — extra config parsing, error handling, migration paths, and tests. Cut to the essential minimum before investing in polish.

## Concrete Pattern & Anti-Patterns

- **Do:** Delete unused routes, dead CSS rules, stale stubs, and speculative checks *before* building the new feature.
- **Don't:** Layer new code on top of deprecated paths "to avoid touching existing files."

## History & Lineage

Backed by Gabrielle Adams et al.'s landmark *Nature* study (*People Systematically Overlook Subtractive Changes*, 2021), Antoine de Saint-Exupéry's design maxim (*"Perfection is achieved not when there is nothing more to add, but when there is nothing left to take away"*, 1939), and Ken Thompson's famous quote (*"One of my most productive days was throwing away 1,000 lines of code"*).

## References

- Gabrielle S. Adams et al., *People Systematically Overlook Subtractive Changes* (*Nature* 592, 2021) — https://doi.org/10.1038/s41586-021-03380-y
- Antoine de Saint-Exupéry, *Wind, Sand and Stars* (1939)
