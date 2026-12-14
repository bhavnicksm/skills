---
name: 10x
description: Run an honest, benchmark-driven optimization loop targeting a real 10x speedup, keeping only measured wins and deleting everything else.
disable-model-invocation: true
---

# 10x

Optimize the target workload toward a real **10x** (or best achievable order-of-magnitude) improvement using a strict measure-profile-iterate loop.

- **Benchmark first:** Build or run a reproducible benchmark + correctness test before touching code. Record baseline numbers (latency, throughput, memory, p50/p99). Never guess or optimize blind.
- **Profile before editing:** Measure where time or allocations actually go (profiler, flamegraph, query plan, syscall/alloc counts) and attack the dominant bottleneck — favor algorithmic, data-layout, batching, caching, or I/O wins over micro-tweaks.
- **Keep only proven wins:** After each hypothesis, re-run correctness tests AND the exact same benchmark. If an attempt doesn't move the needle or breaks correctness, **revert/delete it immediately** so no speculative code accumulates.
- **Stop honestly:** Loop until hitting 10x or diminishing returns on real hardware limits, then report a clean before/after table, what won, what was tried and discarded, and the remaining bottleneck.
