<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Prove It Works" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Prove It Works

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

"It compiles", "the diff looks right", and "the subagent said tests passed" are **proxies**, not proof. Proxies routinely hide broken wiring, wrong env vars, stale build artifacts, and silent regressions — and AI agents are especially prone to confident self-reports of what they *intended* to do rather than what actually executed.

Direct verification checks the real artifact end to end:
1. Build it (necessary, never sufficient).
2. Run the actual feature path against real inputs and inspect real outputs.
3. For delegated work, inspect the actual `git diff`, file contents, and command exit codes — never trust the summary alone.
4. When a check gives a surprising result, suspect your observation method before blaming the system.
5. Whenever possible, capture the check as a deterministic rerunnable script.

## Concrete Pattern & Anti-Patterns

- **Do:** Run the exact test command, curl the live endpoint, or inspect the rendered screenshot after the final edit, and report exact observed output.
- **Don't:** Declare done after editing a file because "this should fix it," or trust a cached screenshot from before the last commit.

## History & Lineage

Rooted in Richard Feynman's *Cargo Cult Science* (1974 — "the first principle is that you must not fool yourself, and you are the easiest person to fool"), Ronald Reagan's *Trust, but verify*, and the empirical testing ethos of Continuous Delivery (Humble & Farley, 2010).

## References

- Richard P. Feynman, *Cargo Cult Science* (Caltech Commencement Address, 1974)
- Jez Humble & David Farley, *Continuous Delivery* (Addison-Wesley, 2010)
