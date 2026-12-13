# Contributing

Each skill lives in its own directory under `skills/<bucket>/<skill-name>/` with a `SKILL.md` file following the [Agent Skills specification](https://agentskills.io/specification).

## Buckets

- `skills/engineering/` — promoted daily systems, AI infra, and engineering skills
- `skills/productivity/` — promoted learning, writing, and workflow skills
- `skills/in-progress/` — beta skills dogfooded locally via `scripts/link-skills.sh` before promotion

## Skill Anatomy

```text
skills/<bucket>/<skill-name>/
├── SKILL.md           # YAML frontmatter + concise instructions (<500 lines)
├── references/        # Optional deep-dive docs loaded only when needed
└── scripts/           # Optional helper/validation scripts
```

### Frontmatter

Every `SKILL.md` must start with valid YAML frontmatter:

```yaml
---
name: skill-name
description: What the skill does and when to use it.
---
```

- `name` must be lowercase kebab-case and match the folder name.
- User-invoked manual workflows should set `disable-model-invocation: true` so agents do not auto-trigger them.
- Model-invoked skills omit that flag and state clear trigger conditions (*"Use when..."*) in `description`.

## Validation

Run the validator locally before pushing:

```bash
python3 scripts/check-frontmatter.py
```

To symlink active skills into `~/.claude/skills` and `~/.agents/skills`:

```bash
./scripts/link-skills.sh
```

> Note: Keep contributor rules in `CONTRIBUTING.md` rather than a root `AGENTS.md`, because harnesses like Devin inject a plugin's root `AGENTS.md` as an always-on rule in every session.
