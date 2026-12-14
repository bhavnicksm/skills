#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

TARGETS=(
  "${HOME}/.claude/skills"
  "${HOME}/.agents/skills"
)

for target in "${TARGETS[@]}"; do
  mkdir -p "${target}"
done

linked=0
for skill_dir in "${REPO_ROOT}/skills"/*; do
  [[ -d "${skill_dir}" && -f "${skill_dir}/SKILL.md" ]] || continue
  skill_name="$(basename "${skill_dir}")"
  for target in "${TARGETS[@]}"; do
    ln -sfn "${skill_dir}" "${target}/${skill_name}"
  done
  linked=$((linked + 1))
done

echo "Linked ${linked} skill(s) into: ${TARGETS[*]}"
