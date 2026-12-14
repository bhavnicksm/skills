<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Never Block on the Human" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Never Block on the Human

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Human attention is the scarcest resource in an asynchronous human–agent workflow, while code edits on a branch are cheap and reversible. Every time an agent stops to ask "should I refactor this helper?" or "want me to run the tests?", it stalls execution and forces a context switch on the human for a low-stakes decision.

Draw a crisp line using **reversibility**:
- **Reversible actions** (writing code, editing docs, running tests, opening a draft PR, splitting tasks): decide reasonably, execute, and present the concrete result for async review.
- **Irreversible actions** (force-pushing shared history, deleting production data, spending money, sending external messages) or **genuine product ambiguity**: pause and ask.

## Concrete Pattern & Anti-Patterns

- **Do:** Make the sensible default choice on a branch, verify it, and state your choice concisely in the handoff so the human can course-correct in one line if needed.
- **Don't:** Ask permission before every small implementation step on a reversible branch.

## History & Lineage

Maps directly to Jeff Bezos's **Type 1 (one-way door) vs. Type 2 (two-way door)** decision framework (Amazon 2015 Shareholder Letter) and asynchronous engineering cultures (GitLab/Linear/Stripe) that optimize for bias-to-action on reversible work.

## References

- Jeff Bezos, *2015 Amazon Shareholder Letter* (Type 1 vs. Type 2 decisions)
- David Marquet, *Turn the Ship Around!* (Portfolio, 2013 — "I intend to..." vs. asking permission)
