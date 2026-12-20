---
name: 10x
description: "Hunt for a structural 10x speedup using an honest, profile-driven benchmark loop, keeping only verified wins and reverting everything else. Use for /10x, '10x this', or when an order-of-magnitude performance win is hiding in a codebase."
disable-model-invocation: true
---

# 10x

Your cracked senior colleague just told you they got a **10x speedup** on this codebase, then walked out without saying where or how. Dig through the code, find where that order-of-magnitude win is hiding, and prove it with real measurements. Use when invoked via `/10x` or when the user says **"10x this"**.

**Mindset:** Do not settle for 5–15% micro-tweaks. Assume a structural win exists until you land it or **prove a hard hardware/protocol ceiling** (memory bandwidth, disk IOPS, network RTT, or irreducible compute).

## Phase A — Baseline & Correctness Lock

Before touching any code:
1. **Lock correctness:** run (or write) a deterministic correctness check (existing tests plus output equivalence or golden hash on the target workload).
2. **Lock benchmark:** run (or write) a reproducible benchmark pinning the exact workload, input size, warmup, sample count (`N`), and metric (`p50`/`p95`/`p99`, throughput, or allocations).
3. **Record baseline:** note the starting commit SHA, exact benchmark command, and baseline numbers. Never optimize blind.

## Phase B — Profile & Find the ≥90% Bottleneck

1. **Profile first:** measure where time, I/O, or allocations actually go (CPU profiler/flamegraph, `EXPLAIN ANALYZE`, alloc/GC stats, syscall trace, or timing breakdown).
2. **Apply Amdahl's Law:** a 10x end-to-end speedup requires attacking a bottleneck taking **≥90%** of total time (or compounding wins across the dominant phases). Ignore cold paths.
3. **Hunt structural levers first:**
   - **Algorithmic:** `O(n^2)` to `O(n log n)` or `O(n)`, hash/index lookups instead of linear scans.
   - **I/O & queries:** eliminate N+1 queries, batch RPCs/writes, add missing indexes, cut redundant disk/network round-trips.
   - **Memory & data layout:** remove per-item allocations, repeated parsing/regex/serialization in hot loops, and unnecessary copies (prefer streaming or zero-copy).
   - **Redundant work & parallelism:** eliminate duplicate work, cache safely where inputs repeat, or parallelize independent CPU/I/O work.

## Phase C — Hypothesis Loop

For each candidate optimization (one lever at a time):
1. Implement the minimal change targeting the profiled bottleneck.
2. Run **correctness tests first**, then the **exact same benchmark** (same input, warmup, sample count, and order).
3. **No cheating:** never skip required work, weaken accuracy, shrink inputs, or compare a cold baseline against a warm-cache run.
4. **Keep or revert:** keep the change only if correctness passes and the gain clearly exceeds run-to-run variance; otherwise **revert/delete it immediately**.
5. **Stop** when you hit ≥10x, exhaust structural levers, or measure a hard hardware/protocol floor.

## Phase D — Summary

Finish in 2–3 sentences: before/after numbers with the exact benchmark command, the bottleneck that unlocked the gain (plus anything reverted), and the measured ceiling if below 10x.
