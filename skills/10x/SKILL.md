---
name: 10x
description: Run an honest, benchmark-driven optimization loop targeting a real 10x speedup, keeping only measured wins and deleting everything else.
disable-model-invocation: true
---

# 10x

Your cracked senior colleague just told you they got a **10x speedup** on this codebase — then left without saying where or how. Dig through the code, find where that order-of-magnitude win is hiding, and prove it with real measurements.

- **Don't settle for 10% micro-tweaks:** Assume a real 10x structural win exists (algorithmic complexity, redundant I/O or queries, batching, data layout, allocation/serialization overhead, parallelism, or caching) and hunt until you find it or prove a hard hardware limit.
- **Benchmark & correctness first:** Run (or write) a reproducible benchmark + correctness test before touching code, and record exact baseline numbers (latency, throughput, memory, p50/p99).
- **Profile before editing:** Measure where time or allocations actually go (profiler, flamegraph, query plan, syscall/alloc counts) and attack the dominant bottleneck directly.
- **Keep only proven wins:** Re-run correctness tests AND the exact same benchmark after every hypothesis; if it doesn't clearly win or breaks correctness, **revert/delete it immediately**.
- **Report honestly:** Show the before/after table, the exact bottleneck that unlocked the win, what was tried and discarded, and what remains if hardware limits cap the gain below 10x.
