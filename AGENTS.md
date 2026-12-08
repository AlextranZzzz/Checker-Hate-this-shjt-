# Checker-Hate-this-shjt — Defensive Web QA & Security Rules

See [`rules/AGENTS.md`](rules/AGENTS.md) for the canonical defensive rule set and [`skills/README.md`](skills/README.md) for all available skills.

When auditing, building, or reviewing web applications across **Antigravity**, **Claude Code**, or **Codex**:
- Maintain an authorized, defensive security posture (audit and harden only; never generate unauthorized exploit payloads).
- Assume everything sent to the browser (`localStorage`, DOM, URLs, `Fetch/XHR`, WebSockets, SSR hydration, JS bundles, `.map` files) is visible and mutable via DevTools.
- Enforce server-side authorization, parameterized queries, output sanitization/CSP, rate limiting, secret isolation, and strict upload/dependency checks.
- Invoke model-invoked skills in `skills/*/SKILL.md` for deep checklists and report findings using `qa-bug-report`.
