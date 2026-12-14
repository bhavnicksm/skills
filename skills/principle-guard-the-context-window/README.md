<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="./banner-light.png" />
    <img alt="Guard the Context Window" src="./banner-light.png" width="100%" />
  </picture>
</p>

# Guard the Context Window

> Compact agent rule: [`SKILL.md`](./SKILL.md)

## Deep Explanation

Within an AI agent session, the context window is a finite, non-renewable working memory. Dumping raw 2,000-line test logs, uncurated directory listings, or dozens of unrelated files into the main thread degrades attention, triggers lossy compaction, and measurably drops instruction adherence.

Guarding context means treating every token entering the main thread like RAM on an embedded device:
- **Isolate bulk work:** send verbose log analysis, wide codebase exploration, or screenshot inspection to fresh-context subagents and return only compact structured summaries.
- **Read selectively:** target exact line ranges and grep matches rather than slurping whole files speculatively.
- **Respect progressive disclosure:** keep tiny routing indexes and always-needed rules inline, and load deep references only when triggered.

## Concrete Pattern & Anti-Patterns

- **Do:** Pipe noisy command output through filters (`tail`, `rg`, `jq`) or delegate bulk file audits to subagents returning a 10-line summary.
- **Don't:** Read 15 files "just in case" or paste full raw build logs into the parent conversation.

## History & Lineage

Directly mirrors Nelson Liu et al.'s *Lost in the Middle* (TACL 2024), Anthropic's *Effective Context Engineering for AI Agents* (2025), and *SkillsBench* (2026) showing that compact, high-signal context outperforms comprehensive documentation by nearly 4×.

## References

- Nelson F. Liu et al., *Lost in the Middle: How Language Models Use Long Contexts* (TACL, 2024) — https://arxiv.org/abs/2307.03172
- Anthropic Engineering, *Effective Context Engineering for AI Agents* (2025) — https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents
- *SkillsBench* (arXiv:2602.12670, 2026)
