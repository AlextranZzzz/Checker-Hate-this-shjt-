# Maintainer Conventions

## 1. User-Invoked vs. Model-Invoked Skills

Every `SKILL.md` under `skills/<name>/` falls into one of two invocation tiers:

- **User-invoked** (explicit workflows/routers triggered only by the human):
  - Add `disable-model-invocation: true` in `SKILL.md` YAML frontmatter (Claude Code).
  - Add `policy:\n  allow_implicit_invocation: false` in `agents/openai.yaml` (Codex).
  - Keep `description` concise and human-facing (no `"Use when..."` auto-trigger bloat).
  - A user-invoked skill may instruct the agent to invoke model-invoked skills, **never** another user-invoked skill.
- **Model-invoked** (autonomous security/QA disciplines the agent reaches for when coding or auditing):
  - Omit `disable-model-invocation` and omit `policy` from `agents/openai.yaml`.
  - Keep `description` model-facing with crisp trigger conditions (`"Use when..."`).

## 2. Codex Metadata (`agents/openai.yaml`)

Every skill carries `agents/openai.yaml` alongside `SKILL.md` with:
- `interface.display_name`
- `interface.short_description`
- Optional `policy.allow_implicit_invocation: false` (synced with `disable-model-invocation: true`).

## 3. Harness-Neutral Skill Dependencies

- When a skill delegates to another model-invoked skill, state the skill name explicitly (e.g., *"Invoke the `owasp-injection-xss-defense` skill"*) rather than linking deep across `../other-skill/` files or assuming slash-command syntax.
- Reference docs live strictly inside the `references/` folder of the skill that owns them.

## 4. Antigravity Flat-Skill Rule

Keep all skills at `skills/<skill-name>/SKILL.md` (depth 1) so Antigravity native plugin discovery, `.claude-plugin/plugin.json`, Codex, and `skills.sh` all work without path conflicts.
