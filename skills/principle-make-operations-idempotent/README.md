<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Make Operations Idempotent" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Make Operations Idempotent

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

In real systems — CLI tools, migrations, cron jobs, CI pipelines, distributed workers, and agent harnesses — crashes, network timeouts, restarts, and retries are not edge cases; they are normal operating conditions. If running an operation twice corrupts data or crashes on "already exists," every failure becomes a manual cleanup incident.

An idempotent operation satisfies $f(f(x)) = f(x)$ and converges to the desired target state from **any** partial prior state:
- **Convergent startup:** inspect actual state on disk/DB, adopt live work, clean stale artifacts.
- **Content-based matching:** deduplicate/clean by content or deterministic key, not fragile creation order.
- **Self-healing locks:** record PID/lease timestamps so dead processes never wedge future runs.

## Concrete Pattern & Anti-Patterns

- **Do:** Use `CREATE TABLE IF NOT EXISTS`, upsert by deterministic idempotency key, atomic temp-file + `rename`, and PID/lease checks on lockfiles.
- **Don't:** Append blindly to a state file on retry or assume a previous run always reached its `finally` block.

## History & Lineage

Foundational to distributed systems and reliability engineering: Jim Gray's work on transaction recovery, Pat Helland's *Idempotence Is Not a Medical Condition* (ACM Queue, 2012), George Candea & Armando Fox's **Crash-Only Software** (HotOS 2003), and Kubernetes's level-triggered reconciliation loops.

## References

- Pat Helland, *Idempotence Is Not a Medical Condition* (ACM Queue, 2012) — https://queue.acm.org/detail.cfm?id=2187821
- George Candea & Armando Fox, *Crash-Only Software* (HotOS IX, 2003)
- Stripe Engineering, *Designing Robust and Predictable APIs with Idempotency* — https://stripe.com/blog/idempotency
