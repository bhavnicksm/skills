#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
INCLUDE_DRAFTS=0

for arg in "$@"; do
  case "${arg}" in
    --drafts) INCLUDE_DRAFTS=1 ;;
    *)
      echo "Usage: $0 [--drafts]" >&2
      exit 1
      ;;
  esac
done

TARGETS=(
  "${HOME}/.claude/skills"
  "${HOME}/.agents/skills"
)

for target in "${TARGETS[@]}"; do
  mkdir -p "${target}"
done

SOURCES=("${REPO_ROOT}/skills")
if [[ "${INCLUDE_DRAFTS}" -eq 1 ]]; then
  SOURCES+=("${REPO_ROOT}/drafts")
fi

linked=0
for src in "${SOURCES[@]}"; do
  [[ -d "${src}" ]] || continue
  for skill_dir in "${src}"/*; do
    [[ -d "${skill_dir}" && -f "${skill_dir}/SKILL.md" ]] || continue
    skill_name="$(basename "${skill_dir}")"
    for target in "${TARGETS[@]}"; do
      ln -sfn "${skill_dir}" "${target}/${skill_name}"
    done
    linked=$((linked + 1))
  done
done

echo "Linked ${linked} skill(s) into: ${TARGETS[*]}"
