# Drafts

Experimental skills being dogfooded locally before promotion into `skills/`.

Drafts live outside `skills/` so `npx skills add` and plugin manifests never install unfinished workflows automatically. To test drafts locally, run:

```bash
./scripts/link-skills.sh --drafts
```

## Active drafts

- [`skill-issue`](./skill-issue/SKILL.md) — Set up the `skill-issue` harness if missing, fan out parallel subagents to author 10 easy/medium/hard eval samples, and run isolated baseline-vs-treatment or A/B/N evaluation.
- [`unslop`](./unslop/SKILL.md) — Strip AI writing tells from prose while keeping the author's meaning and voice.
- [`deslop`](./deslop/SKILL.md) — Remove AI-generated code slop from a diff or files while preserving behavior.
- [`10x`](./10x/SKILL.md) — Honest, benchmark-driven optimization loop targeting a real 10x win, keeping only measured improvements.
- [`how`](./how/SKILL.md) — Build a clear, code-grounded mental model of how a subsystem works end-to-end.
- [`why`](./why/SKILL.md) — Uncover design rationale, tradeoffs, and git history behind why code exists as-is.
- [`game`](./game/SKILL.md) — Turn any topic or concept into a playable self-contained interactive HTML learning game.
- [`bruh`](./bruh/SKILL.md) — Skeptically audit a diff, commit, PR, or agent session for hidden assumptions and regressions.
- [`bakeoff`](./bakeoff/SKILL.md) — Build 3–6 throwaway parallel prototypes side-by-side on one Paper or HTML canvas to experience options firsthand.
- [`cook`](./cook/SKILL.md) — Autonomous multi-round visual/UI/3D/game polish loop with fixed captures, persistent round state, and fresh-context critics.
