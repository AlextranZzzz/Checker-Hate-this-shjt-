#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TARGET="all"
HOME_DIR="${HOME}"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="${2:-all}"
      shift 2
      ;;
    --home)
      HOME_DIR="${2:-${HOME}}"
      shift 2
      ;;
    *)
      echo "Usage: $0 [--target antigravity|claude|codex|all] [--home <dir>]"
      exit 1
      ;;
  esac
done

install_antigravity() {
  local dest="${HOME_DIR}/.gemini/config/plugins/checker-hate-this-shjt"
  mkdir -p "${dest}"
  rm -rf "${dest}/rules" "${dest}/skills" "${dest}/assets"
  cp "${REPO_ROOT}/plugin.json" "${REPO_ROOT}/README.md" "${dest}/"
  cp -R "${REPO_ROOT}/rules" "${dest}/rules"
  cp -R "${REPO_ROOT}/skills" "${dest}/skills"
  cp -R "${REPO_ROOT}/assets" "${dest}/assets"
  echo "[Antigravity] Installed plugin to ${dest}"
}

install_skills_to() {
  local skills_dest="$1"
  local label="$2"
  local rule_tip="$3"
  mkdir -p "${skills_dest}"
  for skill_dir in "${REPO_ROOT}"/skills/*/; do
    local name
    name="$(basename "${skill_dir}")"
    rm -rf "${skills_dest:?}/${name}"
    cp -R "${skill_dir%/}" "${skills_dest}/${name}"
  done
  echo "[${label}] Installed skills to ${skills_dest}"
  echo "[${label}] ${rule_tip}"
}

case "${TARGET}" in
  antigravity) install_antigravity ;;
  claude)
    install_skills_to "${HOME_DIR}/.claude/skills" "Claude Code" "Optional: append rules/AGENTS.md to ${HOME_DIR}/.claude/CLAUDE.md or copy CLAUDE.md into your project."
    ;;
  codex)
    install_skills_to "${HOME_DIR}/.codex/skills" "Codex" "Optional: append rules/AGENTS.md to ${HOME_DIR}/.codex/AGENTS.md or copy AGENTS.md into your project."
    ;;
  all)
    install_antigravity
    install_skills_to "${HOME_DIR}/.claude/skills" "Claude Code" "Optional: append rules/AGENTS.md to ${HOME_DIR}/.claude/CLAUDE.md or copy CLAUDE.md into your project."
    install_skills_to "${HOME_DIR}/.codex/skills" "Codex" "Optional: append rules/AGENTS.md to ${HOME_DIR}/.codex/AGENTS.md or copy AGENTS.md into your project."
    ;;
  *)
    echo "Unknown target: ${TARGET}. Use antigravity, claude, codex, or all."
    exit 1
    ;;
esac
