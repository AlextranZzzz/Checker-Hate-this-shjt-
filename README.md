# Checker-Hate-this-shjt

> **Defensive Web QA, OWASP Security & Anti-DevTools-Bypass Kit for Antigravity, Claude Code & Codex**

**Checker-Hate-this-shjt** equips AI coding and QA agents with structured checklists, audit playbooks, and hardening rules to defend web applications against DevTools snooping, client-side bypasses, subtle edge-case loopholes, and major OWASP/infrastructure attacks.

---

## What's Inside

### Always-On Defensive Rules
- [`rules/AGENTS.md`](rules/AGENTS.md) (Antigravity plugin rule)
- [`AGENTS.md`](AGENTS.md) (Codex root instructions) & [`CLAUDE.md`](CLAUDE.md) (Claude Code root instructions)

### 9 Modular Agent Skills
| Skill | Purpose |
| :--- | :--- |
| [`devtools-defense-triage`](skills/devtools-defense-triage/SKILL.md) | 5-step Chrome DevTools inspection pipeline (`Console`, `Network`, `Application`, Security Hardening, Boundaries, `375px` Mobile & Lighthouse). |
| [`client-trust-hardening`](skills/client-trust-hardening/SKILL.md) | Hardens SaaS paywalls, e-commerce transactions, and hidden-outcome flows against URL/Storage tampering, premature QR/API calls, and SSR/XHR payload leaks. |
| [`subtle-loophole-defense`](skills/subtle-loophole-defense/SKILL.md) | Closes subtle edge-case bypasses: Unicode/whitespace/case normalization desyncs, rounding & type confusion, DOM `disabled`/`hidden` tampering, step-skipping/TOCTOU races, and `.map`/debug leaks. |
| [`owasp-injection-xss-defense`](skills/owasp-injection-xss-defense/SKILL.md) | Prevents **SQL Injection (SQLi)**, **XSS** (Stored/Reflected/DOM + CSP), and **File Upload vulnerabilities** (magic bytes, UUID paths, SVG XSS). |
| [`auth-access-ddos-defense`](skills/auth-access-ddos-defense/SKILL.md) | Prevents **Brute Force / Credential Stuffing**, **IDOR / Broken Access Control**, and **Application-Layer DDoS** / resource exhaustion. |
| [`secrets-and-supply-chain-defense`](skills/secrets-and-supply-chain-defense/SKILL.md) | Prevents **API Key / Secret Exposure** (`NEXT_PUBLIC_`, git history, logs) and **Vulnerable Dependencies** (lockfiles, CVE audits, lifecycle scripts). |
| [`state-sync-and-edge-cases`](skills/state-sync-and-edge-cases/SKILL.md) | Catches multi-path state desyncs ("enable via A, disable via B"), hydration flashes, and the 5-vector boundary/XSS/rapid-click suite. |
| [`ui-mobile-a11y-audit`](skills/ui-mobile-a11y-audit/SKILL.md) | Catches `z-index` stacking overlaps, missing features on `375px` mobile viewports, i18n async toast mismatches, SEO canonical errors, and WCAG contrast / Accessibility Tree leaks. |
| [`qa-bug-report`](skills/qa-bug-report/SKILL.md) | Formats findings with Severity, numbered Steps to Reproduce, Actual vs. Expected behavior, and code-level hardening fixes. |

### Standalone Field Guide
- [`Basic_QA_Bug_Hunting_Guide.md`](Basic_QA_Bug_Hunting_Guide.md) — Domain-agnostic English field guide covering the 7 core DevTools QA skills.

---

## Multi-Agent Setup (Antigravity + Claude Code + Codex)

### Quick Install Script (All or Selected Agents)

Clone the repository once, then run the setup script:

**Windows (PowerShell):**
```powershell
git clone https://github.com/AlextranZzzz/Checker-Hate-this-shjt-.git
cd Checker-Hate-this-shjt-
.\scripts\setup.ps1 -Target all   # or: antigravity | claude | codex
```

**macOS / Linux (Bash):**
```bash
git clone https://github.com/AlextranZzzz/Checker-Hate-this-shjt-.git
cd Checker-Hate-this-shjt-
bash ./scripts/setup.sh --target all   # or: antigravity | claude | codex
```

---

### Manual Setup by Platform

#### 1. Antigravity
```bash
agy plugin install https://github.com/AlextranZzzz/Checker-Hate-this-shjt-.git
```
Or clone directly into `~/.gemini/config/plugins/checker-hate-this-shjt` (global) or `.agents/plugins/checker-hate-this-shjt/` (workspace). Pair with the `chrome-devtools` plugin for live browser audits.

#### 2. Claude Code
- **Plugin format:** Includes [`.claude-plugin/plugin.json`](.claude-plugin/plugin.json) + [`CLAUDE.md`](CLAUDE.md) + `skills/*/SKILL.md`.
- **Manual skill install:** Copy `skills/*` into `~/.claude/skills/` (done automatically by `setup.sh --target claude` / `setup.ps1 -Target claude`).

#### 3. OpenAI Codex CLI
- **Instructions:** Includes root [`AGENTS.md`](AGENTS.md) for project-level use, or append [`rules/AGENTS.md`](rules/AGENTS.md) to `~/.codex/AGENTS.md`.
- **Skills:** Copy `skills/*` into `~/.codex/skills/` (done automatically by `setup.sh --target codex` / `setup.ps1 -Target codex`).

---

## Validation & CI/CD

Run local structure and link validation anytime:
```bash
python3 scripts/validate.py
```

The GitHub Actions workflow ([`.github/workflows/ci.yml`](.github/workflows/ci.yml)) automatically:
1. Validates manifests, `SKILL.md` frontmatter, and all Markdown links (`scripts/validate.py`).
2. Tests fresh and idempotent installs on **Ubuntu**, **macOS**, and **Windows** (`setup.sh` / `setup.ps1`).
3. Packages clean `.tar.gz` and `.zip` release bundles on `main` pushes and `v*` tags.

---

## Ethical & Authorized Use
This toolkit is strictly for **authorized QA testing, code review, and defensive security hardening** of web applications you own or have permission to audit.
