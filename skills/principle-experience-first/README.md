<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Experience First" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Experience First

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Technical elegance that degrades the user's experience is a net negative. Every architectural choice — latency, error messages, API ergonomics, layout polish, defaults — shows up directly in how the work feels to whoever consumes it.

Crucially, **"the user" is recursive**:
- For an app or site, it is the end user.
- For a library, CLI, or internal API, it is the developer calling it.
- For a codebase, it is the next engineer (or agent) who has to read and maintain it.

Saying no to marginal features keeps the core workflow fast, coherent, and deeply polished. Three sharp, reliable workflows consistently beat ten half-finished ones.

## Concrete Pattern & Anti-Patterns

- **Do:** Trim secondary controls, sharpen error states and loading feedback, and test the real end-to-end flow from the consumer's seat.
- **Don't:** Expose internal database quirks or implementation shortcuts directly in the UI or CLI just because they were easier to wire up.

## History & Lineage

Echoes Steve Jobs's "start with the customer experience and work backwards to the technology" (WWDC 1997), Dieter Rams's *Ten Principles for Good Design* ("less, but better"), and Donald Norman's *The Design of Everyday Things* (1988).

## References

- Don Norman, *The Design of Everyday Things* (Basic Books, 1988; revised 2013)
- Dieter Rams, *Less and More: The Design Ethos of Dieter Rams* (Gestalten, 2009)
- Steve Jobs, *WWDC 1997 Closing Keynote* (working backwards from user experience)
