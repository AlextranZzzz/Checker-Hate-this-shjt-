# Checker-Hate-this-shjt

> **Defensive Web QA, OWASP Hardening & Anti-DevTools-Bypass Skills for Antigravity, Claude Code & Codex**

Small, composable, defensive skills built to stop AI-generated ("vibe-coded") and production web apps from leaking state, trusting browser inputs, or falling to common DevTools and OWASP attacks.

---

## Installation (30-Second Setup)

Pick **one** install method per agent so you don't load duplicate skills.

<details>
<summary><strong>Antigravity</strong></summary>

```bash
agy plugin install https://github.com/AlextranZzzz/Checker-Hate-this-shjt-.git
```

Or run the cross-platform setup script (installs into `~/.gemini/config/plugins/checker-hate-this-shjt`):

```powershell
# Windows PowerShell
.\scripts\setup.ps1 -Target antigravity
```

```bash
# macOS / Linux
bash ./scripts/setup.sh --target antigravity
```

Pair with the `chrome-devtools` plugin in Antigravity for live F12 Console, Network, and 375px viewport audits.

</details>

<details>
<summary><strong>Claude Code</strong></summary>

Install via the built-in plugin marketplace (`.claude-plugin/marketplace.json`):

```bash
claude plugin marketplace add AlextranZzzz/Checker-Hate-this-shjt-
claude plugin install checker-hate-this-shjt@alextranzzzz
```

Or install all skills directly into `~/.claude/skills/`:

```bash
bash ./scripts/setup.sh --target claude
```

</details>

<details>
<summary><strong>OpenAI Codex CLI</strong></summary>

Install via plugin marketplace:

```bash
codex plugin marketplace add AlextranZzzz/Checker-Hate-this-shjt-
codex plugin add checker-hate-this-shjt@alextranzzzz
```

Or install all skills directly into `~/.codex/skills/`:

```bash
bash ./scripts/setup.sh --target codex
```

</details>

<details>
<summary><strong>All Agents / Editable Local Copy (`skills.sh` or Setup Script)</strong></summary>

```bash
npx skills@latest add AlextranZzzz/Checker-Hate-this-shjt-
```

Or install for Antigravity, Claude Code, and Codex at once:

```powershell
# Windows PowerShell
.\scripts\setup.ps1 -Target all
```

```bash
# macOS / Linux
bash ./scripts/setup.sh --target all
```

Maintainers can symlink live repo skills with `bash ./scripts/link-skills.sh` so `git pull` updates all harnesses automatically.

</details>

---

## Reference

Skills are split on one axis: **who invokes them** (see [`.agents/conventions.md`](./.agents/conventions.md)).

- **User-invoked** skills are explicit workflows/routers triggered only when you call them (e.g., `/ask-checker`, `/devtools-defense-triage`).
- **Model-invoked** skills are defensive engineering disciplines that the agent reaches for automatically while coding or reviewing—or that you can invoke directly.

### User-Invoked

- **[ask-checker](./skills/ask-checker/SKILL.md)**: Router that matches your situation (live audit, backend review, checkout hardening, or pre-deploy check) to the right skill(s).
- **[devtools-defense-triage](./skills/devtools-defense-triage/SKILL.md)**: Full 5-step Chrome DevTools, OWASP, and mobile defensive audit pipeline that outputs a developer-ready bug report.

### Model-Invoked

- **[client-trust-hardening](./skills/client-trust-hardening/SKILL.md)**: Harden paywalls, e-commerce checkouts, and hidden-outcome flows against URL/Storage tampering, premature QR/API calls, and SSR/XHR payload leaks.
- **[subtle-loophole-defense](./skills/subtle-loophole-defense/SKILL.md)**: Close edge-case bypasses including Unicode/whitespace/case tricks, rounding/type confusion, DOM `disabled`/`hidden` tampering, step-skipping/TOCTOU races, and `.map`/debug leaks.
- **[owasp-injection-xss-defense](./skills/owasp-injection-xss-defense/SKILL.md)**: Prevent SQL Injection (SQLi), XSS (Stored/Reflected/DOM + CSP), and File Upload vulnerabilities (magic bytes, UUID paths, SVG XSS).
- **[auth-access-ddos-defense](./skills/auth-access-ddos-defense/SKILL.md)**: Prevent Brute Force / Credential Stuffing, IDOR / Broken Access Control, and Application-Layer DDoS / resource exhaustion.
- **[secrets-and-supply-chain-defense](./skills/secrets-and-supply-chain-defense/SKILL.md)**: Prevent API key/secret exposure (`NEXT_PUBLIC_`, git history, logs) and Vulnerable Dependencies (lockfiles, CVE audits, lifecycle scripts).
- **[state-sync-and-edge-cases](./skills/state-sync-and-edge-cases/SKILL.md)**: Catch multi-path UI state desyncs, SSR hydration flicker, and 5-vector boundary/XSS/rapid-click bugs.
- **[ui-mobile-a11y-audit](./skills/ui-mobile-a11y-audit/SKILL.md)**: Audit `z-index` stacking overlaps, `375px` mobile feature parity, i18n async toast mismatches, SEO canonicals, and WCAG AA contrast.
- **[prompt-injection-defense](./skills/prompt-injection-defense/SKILL.md)**: Harden LLM apps, RAG pipelines, and AI agents against Direct/Indirect Prompt Injection, tool-use abuse, and Markdown/image exfiltration.
- **[evidence-driven-scope-discipline](./skills/evidence-driven-scope-discipline/SKILL.md)**: Enforce evidence-before-assumptions, strict user-intent boundaries, minimal intervention, anti-scope-creep execution, and honest verification reporting.
- **[qa-bug-report](./skills/qa-bug-report/SKILL.md)**: Format audit findings with Severity, reproducible Steps, Actual vs. Expected behavior, and code-level hardening fixes.

---

## Always-On Rules & Field Guide

- **Antigravity plugin rule:** [`rules/AGENTS.md`](./rules/AGENTS.md)
- **Codex / Claude Code root rules:** [`AGENTS.md`](./AGENTS.md) · [`CLAUDE.md`](./CLAUDE.md)
- **Scope & contribution bar:** [`SCOPE.md`](./SCOPE.md)
- **Standalone field guide:** [`Basic_QA_Bug_Hunting_Guide.md`](./Basic_QA_Bug_Hunting_Guide.md)

---

## Validation & CI/CD

Run local manifest, `agents/openai.yaml` parity, version sync, and link checks anytime:

```bash
python3 scripts/validate.py
python3 scripts/sync-version.py --check
```

The GitHub Actions workflow ([`.github/workflows/ci.yml`](./.github/workflows/ci.yml)) runs those checks on every push/PR, tests fresh and idempotent installs across **Ubuntu**, **macOS**, and **Windows**, and packages release bundles on `main` pushes and `v*` tags.

---

## Ethical & Authorized Use

This toolkit is strictly for **authorized QA testing, code review, and defensive security hardening** of web applications you own or have permission to audit.
