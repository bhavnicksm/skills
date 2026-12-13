# Contributing

Each promoted skill lives in a flat directory under `skills/<skill-name>/` with a `SKILL.md` file following the [Agent Skills specification](https://agentskills.io/specification). Work-in-progress skills live under `drafts/<skill-name>/` so `npx skills add` and plugin manifests only ship promoted skills.

## Skill Anatomy

```text
skills/<skill-name>/
├── SKILL.md           # YAML frontmatter + concise agent instructions (<500 lines)
├── README.md          # Human-facing argument for why the skill exists + example
├── references/        # Optional deep-dive docs loaded only when needed
└── scripts/           # Optional helper/validation scripts
```

## Frontmatter & Invocation Split

Every `SKILL.md` must start with valid YAML frontmatter:

```yaml
---
name: skill-name
description: What the skill does and when to use it.
---
```

- `name` must be lowercase kebab-case and match the folder name.
- **User-invoked** (manual workflows you trigger explicitly): set `disable-model-invocation: true` so agents do not auto-fire them.
- **Model-invoked** (guardrails/checklists the agent should apply automatically): omit `disable-model-invocation` and write clear trigger conditions (*"Use when..."*) in `description`.

## Validation & Local Linking

```bash
# Validate frontmatter, flat layout, and plugin manifests
python3 scripts/check-frontmatter.py

# Symlink promoted skills into ~/.claude/skills and ~/.agents/skills
./scripts/link-skills.sh

# Include drafts/ when dogfooding WIP skills
./scripts/link-skills.sh --drafts
```

> Note: Keep contributor rules in `CONTRIBUTING.md` rather than a root `AGENTS.md`, because harnesses like Devin inject a plugin's root `AGENTS.md` as an always-on rule in every session.
