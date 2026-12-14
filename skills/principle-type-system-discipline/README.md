<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Type System Discipline" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Type System Discipline

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

In any statically-typed language (TypeScript, Rust, Go, Swift, Kotlin, Haskell, OCaml), the type checker is a free, instant, exhaustive proof assistant. Every invariant you leave as a runtime check or a doc comment is a bug waiting to happen in production.

Six core practices carry 90% of the payoff:
1. **Make illegal states unrepresentable:** Replace bags of optional fields (`{ completed: boolean; completedAt?: Date }`, which allows `completed: true` with `completedAt: undefined`) with tagged unions / sum types (`{ kind: "open" } | { kind: "done"; at: Date }`).
2. **Brand semantic primitives:** Distinguish `UserId` from `OrderId` (or `Milliseconds` from `Seconds`) via newtypes/branded types so argument swaps fail at compile time.
3. **Parse external data at boundaries:** JSON, env vars, CLI args, and DB rows are `unknown` until parsed into typed domain values.
4. **Never lie to the compiler:** Avoid blind `as`, `any`, or `unsafe` casts; narrow or refine the type instead.
5. **Enforce exhaustive matching:** Use `never` checks / compiler exhaustiveness so adding a new enum variant flags every unhandled call site automatically.
6. **Derive from authoritative schemas:** Generate types from OpenAPI, Protobuf, GraphQL, or SQL schemas instead of hand-maintaining parallel copies that drift.

## Concrete Pattern & Anti-Patterns

- **Do:** Model state machines as discriminated unions with exhaustive `switch` checks and branded IDs.
- **Don't:** Use 4 optional booleans (`isLoading?`, `isError?`, `isSuccess?`, `data?`) or silence type errors with `as any`.

## History & Lineage

Rooted in ML/Haskell algebraic data types (Robin Milner, 1970s), the **Curry–Howard correspondence** (types as propositions, programs as proofs), Yaron Minsky's influential Jane Street talk *Effective ML* (2010 — coining **"Make illegal states unrepresentable"**), and Alexis King's *Parse, Don't Validate* (2019).

## References

- Yaron Minsky, *Effective ML* (Jane Street, 2010) — https://blog.janestreet.com/effective-ml-revisited/
- Alexis King, *Parse, Don't Validate* (2019) — https://lexi-lambda.github.io/blog/2019/11/05/parse-dont-validate/
- Benjamin C. Pierce, *Types and Programming Languages* (MIT Press, 2002)
