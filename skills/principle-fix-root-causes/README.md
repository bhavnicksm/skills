<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Fix Root Causes" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Fix Root Causes

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Defensive workarounds — adding `if obj is None: return` to silence a `NoneType` crash, catching broad exceptions, or adding a `sleep(1)` to hide a race — convert loud bugs into silent data corruption. Each symptom patch adds another layer of mystery for the next person debugging the system.

Root-cause debugging follows a strict loop:
1. **Reproduce deterministically** (if you cannot reproduce it, you cannot prove you fixed it).
2. **Trace backward ("why?")** until you find the broken invariant or invalid state transition.
3. **Instrument instead of guessing** when the mechanism is unclear.
4. **Sweep for siblings:** once you know the pattern, grep the codebase and fix every other occurrence.
5. **For post-restart bugs, suspect state before code:** code did not change between runs; caches, lockfiles, serialized state, or config files did.

## Concrete Pattern & Anti-Patterns

- **Do:** Find why `user` was `None` in the first place (e.g., race on session expiry), fix the lifecycle invariant, and add a regression test.
- **Don't:** Wrap the crash site in `user?.profile?.name ?? ""` and move on.

## History & Lineage

Descends from Sakichi Toyoda's **5 Whys** (Toyota Production System), Andreas Zeller's **Scientific Debugging** (*Why Programs Fail*, 2005 — hypothesis, experiment, falsification), and David Agans's *Debugging* (2002 — "quit thinking and look").

## References

- Andreas Zeller, *Why Programs Fail: A Guide to Systematic Debugging* (Morgan Kaufmann, 2005)
- David J. Agans, *Debugging: The 9 Indispensable Rules for Finding Even the Most Elusive Software and Hardware Problems* (AMACOM, 2002)
- Taiichi Ohno, *Toyota Production System: Beyond Large-Scale Production* (1988)
