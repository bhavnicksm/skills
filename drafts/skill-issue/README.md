# `/skill-issue` (Draft)

End-to-end skill evaluation workflow: ensures the [`skill-issue`](https://github.com/bhavnicksm/skill-maker) harness and isolated runner (`opencode` / `pi`) are installed, spawns 3 parallel subagents to author 10 easy/medium/hard eval tasks + fixtures, runs isolated baseline-vs-treatment (or multi-variant) evals, and diagnoses failures from saved traces.

## Status

Private draft under `drafts/skill-issue/` while we iterate on it — not promoted into `skills/` yet.

## Usage

```text
/skill-issue skills/xqc/SKILL.md
/skill-issue skills/swarm/SKILL.md --compare /tmp/swarm-casual/SKILL.md
```
