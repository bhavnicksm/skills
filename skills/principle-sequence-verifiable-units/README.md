<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Sequence Verifiable Units" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Sequence Verifiable Units

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Large, unverified batches of edits hide which change broke the build and force painful bisection. Sequencing work into small, verifiable units works at two altitudes simultaneously:

1. **Execution altitude:** Start from a clean, known-good baseline. Make one small change, run its check until green, then advance. Never make 15 edits and run tests once at the end.
2. **Delivery altitude:** Stack commits or PRs so the history reads like a proof to a reviewer — e.g., commit 1 adds the failing regression test (red), commit 2 applies the fix (green); or commit 1 deletes dead code, commit 2 introduces the new feature on the clean base.

## Concrete Pattern & Anti-Patterns

- **Do:** Break migrations and refactors into atomic commits where each commit builds, passes its check, and tells a clear step in the story.
- **Don't:** Push a 1,200-line "WIP fixes" commit mixing formatting, dead-code removal, a refactor, and a bug fix.

## History & Lineage

Descends from Kent Beck's **Test-Driven Development** (red → green → refactor, 2002), Linux kernel patch-series discipline (*Submitting Patches* — one logical change per bisectable commit for `git bisect`), and stacked-PR workflows popularized at Meta (Phabricator) and Google (Critique).

## References

- Kent Beck, *Test-Driven Development: By Example* (Addison-Wesley, 2002)
- Linux Kernel Documentation, *Submitting Patches* — https://www.kernel.org/doc/html/latest/process/submitting-patches.html
