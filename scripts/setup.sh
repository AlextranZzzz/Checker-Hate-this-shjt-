#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TARGET="all"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="${2:-all}"
      shift 2
      ;;
    *)
      echo "Usage: $0 [--target antigravity|claude|codex|all]"
      exit 1
      ;;
  esac
done

install_antigravity() {
  local dest="${HOME}/.gemini/config/plugins/checker-hate-this-shjt"
  mkdir -p "${dest}"
  cp -R "${REPO_ROOT}/plugin.json" "${REPO_ROOT}/rules" "${REPO_ROOT}/skills" "${REPO_ROOT}/assets" "${REPO_ROOT}/README.md" "${dest}/"
  echo "[Antigravity] Installed plugin to ${dest}"
}

install_claude() {
  local skills_dest="${HOME}/.claude/skills"
  mkdir -p "${skills_dest}"
  for skill_dir in "${REPO_ROOT}"/skills/*/; do
    local name
    name="$(basename "${skill_dir}")"
    rm -rf "${skills_dest:?}/${name}"
    cp -R "${skill_dir}" "${skills_dest}/${name}"
  done
  echo "[Claude Code] Installed skills to ${skills_dest}"
  echo "[Claude Code] Optional: merge rules/AGENTS.md into ${HOME}/.claude/CLAUDE.md or copy CLAUDE.md into your project."
}

install_codex() {
  local skills_dest="${HOME}/.codex/skills"
  mkdir -p "${skills_dest}"
  for skill_dir in "${REPO_ROOT}"/skills/*/; do
    local name
    name="$(basename "${skill_dir}")"
    rm -rf "${skills_dest:?}/${name}"
    cp -R "${skill_dir}" "${skills_dest}/${name}"
  done
  echo "[Codex] Installed skills to ${skills_dest}"
  echo "[Codex] Optional: merge rules/AGENTS.md into ${HOME}/.codex/AGENTS.md or copy AGENTS.md into your project."
}

case "${TARGET}" in
  antigravity) install_antigravity ;;
  claude) install_claude ;;
  codex) install_codex ;;
  all)
    install_antigravity
    install_claude
    install_codex
    ;;
  *)
    echo "Unknown target: ${TARGET}. Use antigravity, claude, codex, or all."
    exit 1
    ;;
esac
