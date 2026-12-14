---
name: principle-type-system-discipline
description: Make invalid states unrepresentable with narrow types, discriminated unions, and exhaustive checks. Use when designing types or signatures in a statically-typed language.
---

# Type System Discipline

Treat the type checker as a proof assistant — push invariants from runtime checks into compile-time types.

- **Make illegal states unrepresentable:** use sum types/discriminated unions instead of bags of optional booleans/fields.
- **Brand semantic primitives:** distinct IDs/units shouldn't be interchangeable strings/numbers.
- **Parse at boundaries, never lie:** no blind casts/`any`/`as`; validate once at entry and narrow.
- **Exhaustive matching & single schema:** force compiler errors on unhandled variants; derive types from authoritative schemas (OpenAPI/SQL/proto) instead of hand-duplicating.
