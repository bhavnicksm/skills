#!/usr/bin/env python3
"""Validate SKILL.md frontmatter, layout, and plugin manifests."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
SKILL_ROOTS = [ROOT / "skills", ROOT / "drafts"]
NAME_RE = re.compile(r"^[a-z0-9][a-z0-9-]*$")
MANIFEST_PATHS = [
    ROOT / ".devin-plugin" / "plugin.json",
    ROOT / ".claude-plugin" / "plugin.json",
    ROOT / ".claude-plugin" / "marketplace.json",
    ROOT / ".codex-plugin" / "plugin.json",
    ROOT / ".cursor-plugin" / "plugin.json",
]


def extract_frontmatter(path: Path) -> tuple[dict | None, str | None]:
    text = path.read_text(encoding="utf-8")
    if not text.startswith("---\n"):
        return None, "missing opening '---' YAML frontmatter delimiter"
    end = text.find("\n---\n", 4)
    if end == -1:
        end = text.find("\n---", 4)
        if end == -1:
            return None, "missing closing '---' YAML frontmatter delimiter"
    raw = text[4:end]
    try:
        data = yaml.safe_load(raw)
    except yaml.YAMLError as exc:
        return None, f"invalid YAML: {exc}"
    if not isinstance(data, dict):
        return None, "frontmatter must be a YAML mapping"
    return data, None


def validate_skills() -> list[str]:
    errors: list[str] = []
    skill_files: list[Path] = []
    seen_names: dict[str, Path] = {}

    for base in SKILL_ROOTS:
        if not base.exists():
            continue
        for path in sorted(base.rglob("SKILL.md")):
            skill_files.append(path)
            rel = path.relative_to(ROOT)
            parts = path.relative_to(base).parts
            if len(parts) != 2:
                errors.append(f"{rel}: expected flat layout '{base.name}/<skill-name>/SKILL.md'")
                continue

            folder = path.parent.name
            data, err = extract_frontmatter(path)
            if err:
                errors.append(f"{rel}: {err}")
                continue

            assert data is not None
            name = data.get("name")
            desc = data.get("description")

            if not isinstance(name, str) or not name.strip():
                errors.append(f"{rel}: missing required 'name' field")
            else:
                if not NAME_RE.match(name):
                    errors.append(f"{rel}: 'name' ({name!r}) must be lowercase kebab-case")
                if name != folder:
                    errors.append(f"{rel}: 'name' ({name!r}) must match folder name ({folder!r})")
                if name in seen_names:
                    errors.append(f"{rel}: duplicate skill name {name!r} (also in {seen_names[name]})")
                else:
                    seen_names[name] = rel

            if not isinstance(desc, str) or not desc.strip():
                errors.append(f"{rel}: missing required 'description' field")
            elif len(desc) > 1024:
                errors.append(f"{rel}: 'description' exceeds 1024 characters ({len(desc)})")

            if "disable-model-invocation" in data and not isinstance(
                data["disable-model-invocation"], bool
            ):
                errors.append(f"{rel}: 'disable-model-invocation' must be a boolean")

            line_count = len(path.read_text(encoding="utf-8").splitlines())
            if line_count > 500:
                errors.append(
                    f"{rel}: SKILL.md is {line_count} lines (max 500; move deep docs to references/)"
                )

    print(f"Checked {len(skill_files)} SKILL.md file(s).")
    return errors


def validate_manifests() -> list[str]:
    errors: list[str] = []
    for path in MANIFEST_PATHS:
        if not path.exists():
            continue
        rel = path.relative_to(ROOT)
        try:
            json.loads(path.read_text(encoding="utf-8"))
        except json.JSONDecodeError as exc:
            errors.append(f"{rel}: invalid JSON ({exc})")
    print(f"Checked {sum(p.exists() for p in MANIFEST_PATHS)} plugin manifest(s).")
    return errors


def main() -> int:
    errors = validate_skills() + validate_manifests()
    if errors:
        for err in errors:
            print(f"ERROR: {err}", file=sys.stderr)
        return 1
    print("All checks passed.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
