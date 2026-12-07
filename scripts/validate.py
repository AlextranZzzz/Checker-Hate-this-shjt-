#!/usr/bin/env python3
"""Validate Checker-Hate-this-shjt plugin manifests, skills, links, and installs."""

from __future__ import annotations

import argparse
import json
import pathlib
import re
import sys

ALLOWED_PLUGIN_KEYS = {
    "name",
    "description",
    "logo",
    "suggestedPrompts",
    "displayName",
    "version",
    "author",
    "homepage",
    "repository",
    "disabled",
}


def parse_frontmatter(text: str) -> tuple[dict[str, str], str]:
    match = re.match(r"^---\r?\n(.*?)\r?\n---\r?\n?(.*)$", text, flags=re.DOTALL)
    if not match:
        return {}, text
    raw_meta, body = match.groups()
    meta: dict[str, str] = {}
    current_key: str | None = None
    for line in raw_meta.splitlines():
        if not line.strip():
            continue
        if re.match(r"^[A-Za-z0-9_-]+:\s*", line):
            key, val = line.split(":", 1)
            current_key = key.strip()
            meta[current_key] = val.strip()
        elif current_key and line.startswith((" ", "\t")):
            meta[current_key] = f"{meta[current_key]} {line.strip()}".strip()
    return meta, body


def validate_repo(root: pathlib.Path) -> list[str]:
    manifest_path = root / "plugin.json"
    if not manifest_path.is_file():
        raise AssertionError("Missing plugin.json")
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))

    extra = set(manifest) - ALLOWED_PLUGIN_KEYS
    if extra:
        raise AssertionError(f"Unsupported top-level keys in plugin.json: {sorted(extra)}")
    if not re.match(r"^[a-z0-9-]+$", manifest.get("name", "")):
        raise AssertionError("plugin.json 'name' must be lowercase kebab-case")
    if not manifest.get("description"):
        raise AssertionError("plugin.json 'description' is required")

    logo_rel = manifest.get("logo")
    if logo_rel and not (root / logo_rel).is_file():
        raise AssertionError(f"Missing logo asset: {logo_rel}")

    prompts = manifest.get("suggestedPrompts", [])
    if len(prompts) > 3:
        raise AssertionError("plugin.json 'suggestedPrompts' must have at most 3 entries")

    claude_manifest_path = root / ".claude-plugin" / "plugin.json"
    if not claude_manifest_path.is_file():
        raise AssertionError("Missing .claude-plugin/plugin.json")
    claude_manifest = json.loads(claude_manifest_path.read_text(encoding="utf-8"))
    if claude_manifest.get("name") != manifest["name"]:
        raise AssertionError(".claude-plugin/plugin.json 'name' does not match plugin.json")

    for req_file in ("rules/AGENTS.md", "AGENTS.md", "CLAUDE.md", "README.md", "scripts/setup.sh", "scripts/setup.ps1"):
        path = root / req_file
        if not path.is_file() or not path.read_text(encoding="utf-8").strip():
            raise AssertionError(f"Missing or empty required file: {req_file}")

    rules_text = (root / "rules" / "AGENTS.md").read_text(encoding="utf-8")
    if rules_text.lstrip().startswith("---"):
        raise AssertionError("rules/AGENTS.md must be plain markdown without YAML frontmatter")

    skill_files = sorted((root / "skills").glob("*/SKILL.md"))
    if not skill_files:
        raise AssertionError("No skills found under skills/*/SKILL.md")

    skill_names: list[str] = []
    for skill_md in skill_files:
        folder_name = skill_md.parent.name
        meta, body = parse_frontmatter(skill_md.read_text(encoding="utf-8"))
        if not meta.get("name") or not meta.get("description"):
            raise AssertionError(f"{skill_md} must define 'name' and 'description' frontmatter")
        if meta["name"] != folder_name:
            raise AssertionError(f"{skill_md} name '{meta['name']}' != directory '{folder_name}'")
        if not re.match(r"^[a-z0-9-]+$", meta["name"]):
            raise AssertionError(f"{skill_md} name '{meta['name']}' must be lowercase kebab-case")
        if not body.strip():
            raise AssertionError(f"{skill_md} has empty body")
        skill_names.append(folder_name)

    for md_file in root.rglob("*.md"):
        content = md_file.read_text(encoding="utf-8")
        if "focusmix" in content.lower():
            raise AssertionError(f"Unexpected app-specific 'focusmix' reference in {md_file}")
        for target in re.findall(r"\[[^\]]+\]\(([^)]+)\)", content):
            if target.startswith(("http://", "https://", "#")):
                continue
            resolved = (md_file.parent / target).resolve()
            if not resolved.exists():
                raise AssertionError(f"Broken relative link in {md_file}: {target}")

    return skill_names


def validate_install(home_dir: pathlib.Path, expected_skills: list[str]) -> None:
    ag_root = home_dir / ".gemini" / "config" / "plugins" / "checker-hate-this-shjt"
    for rel in ("plugin.json", "rules/AGENTS.md", "assets/logo.svg", "README.md"):
        if not (ag_root / rel).is_file():
            raise AssertionError(f"Antigravity install missing {ag_root / rel}")
    if (ag_root / "skills" / "skills").exists():
        raise AssertionError("Nested skills/skills directory detected in Antigravity install")

    for skill in expected_skills:
        for base, label in (
            (ag_root / "skills", "Antigravity"),
            (home_dir / ".claude" / "skills", "Claude Code"),
            (home_dir / ".codex" / "skills", "Codex"),
        ):
            skill_md = base / skill / "SKILL.md"
            if not skill_md.is_file():
                raise AssertionError(f"{label} install missing {skill_md}")
            if (base / skill / skill).exists():
                raise AssertionError(f"Nested {skill}/{skill} directory detected in {label} install")


def main() -> int:
    parser = argparse.ArgumentParser(description="Validate plugin repo and optional install tree.")
    parser.add_argument("--root", type=pathlib.Path, default=pathlib.Path(__file__).resolve().parent.parent)
    parser.add_argument("--verify-install", type=pathlib.Path, default=None)
    args = parser.parse_args()

    skills = validate_repo(args.root.resolve())
    print(f"Repo validation passed ({len(skills)} skills): {', '.join(skills)}")

    if args.verify_install is not None:
        validate_install(args.verify_install.resolve(), skills)
        print(f"Install validation passed at {args.verify_install.resolve()}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
