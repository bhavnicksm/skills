#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGETS=(
  "${HOME}/.claude/skills"
  "${HOME}/.agents/skills"
)

BUCKETS=(
  "engineering"
  "productivity"
  "in-progress"
)

for target in "${TARGETS[@]}"; do
  mkdir -p "${target}"
done

linked=0
for bucket in "${BUCKETS[@]}"; do
  bucket_dir="${REPO_ROOT}/skills/${bucket}"
  [[ -d "${bucket_dir}" ]] || continue
  for skill_dir in "${bucket_dir}"/*; do
    [[ -d "${skill_dir}" && -f "${skill_dir}/SKILL.md" ]] || continue
    skill_name="$(basename "${skill_dir}")"
    for target in "${TARGETS[@]}"; do
      ln -sfn "${skill_dir}" "${target}/${skill_name}"
    done
    linked=$((linked + 1))
  done
done

echo "Linked ${linked} skill(s) into: ${TARGETS[*]}"
