<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Separate Before Serializing Shared State" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Separate Before Serializing Shared State

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Concurrent writes to shared mutable state — whether from OS threads, goroutines, database workers, or parallel AI subagents editing files in the same repo — produce intermittent, maddening race conditions. Prose conventions ("please take turns") are not concurrency control.

The instinct when spotting a race is to slap a mutex or lockfile on it. **Check if the sharing is even necessary first:**
1. **Default — eliminate the shared write target:** give each actor its own owned file, worktree, branch, key prefix, or partition, and merge only at read/reporting time. Two workers updating different keys inside one `state.json` is still shared mutation; `worker-a.json` + `worker-b.json` is completely contention-free.
2. **Only when one shared writer is a genuine invariant:** enforce serialization structurally via lockfiles, single-writer actors, sequential phases, or atomic compare-and-swap.

## Concrete Pattern & Anti-Patterns

- **Do:** Give parallel subagents exclusive file ownership or separate git worktrees; partition per-worker state files.
- **Don't:** Tell two parallel workers to "carefully edit different parts of `render.js`," or reach for a global mutex before checking if ownership can be split.

## History & Lineage

Grounded in Tony Hoare's **Communicating Sequential Processes (CSP)** (1978), Carl Hewitt's **Actor Model** (1973), Rob Pike's Go proverb (*"Don't communicate by sharing memory; share memory by communicating"*), and Rust's ownership/aliasing model (XOR mutability: shared *or* mutable, never both).

## References

- C. A. R. Hoare, *Communicating Sequential Processes* (CACM, 1978)
- Rob Pike, *Go Proverbs* (Gopherfest 2015) — https://go-proverbs.github.io/
- Martin Kleppmann, *Designing Data-Intensive Applications* (O'Reilly, 2017), Ch. 7 ("Transactions")
