<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Exhaust the Design Space" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Exhaust the Design Space

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

The first design idea you think of is rarely the best one — it is merely the most salient. When facing a novel UI interaction, information architecture, or system boundary with no established precedent in the codebase, jumping straight into production code locks you into that first idea via sunk-cost bias.

Building **2–3 genuinely divergent prototypes** (different mental models, not minor color tweaks) and comparing them side by side exposes hidden tradeoffs in minutes instead of weeks. Equally important is knowing **when not to use it**: mechanical fixes, established codebase patterns, and tightly constrained tasks should go straight to implementation.

## Concrete Pattern & Anti-Patterns

- **Do:** Sketch 3 distinct layouts or API shapes in cheap throwaway HTML/stubs, compare them against real user tasks, pick the winner, and delete the rest.
- **Don't:** Spend 3 hours polishing the first architecture you thought of, or waste time prototyping 3 options for a standard CRUD endpoint that already has a repo pattern.

## History & Lineage

Grounded in **parallel prototyping** research from Stanford HCI (Dow et al., *Parallel Prototyping Leads to Better Design Results, More Divergence, and Increased Self-Efficacy*, ACM TOCHI 2010), Toyota's **Set-Based Concurrent Engineering**, and Bill Buxton's *Sketching User Experiences* (2007).

## References

- Steven P. Dow et al., *Parallel Prototyping Leads to Better Design Results, More Divergence, and Increased Self-Efficacy* (ACM TOCHI, 2010)
- Bill Buxton, *Sketching User Experiences* (Morgan Kaufmann, 2007)
- Allen Ward et al., *The Second Toyota Paradox: How Delaying Decisions Can Make Better Cars Faster* (Sloan Management Review, 1995)
