# Checker-Hate-this-shjt

> **Defensive Web QA & Anti-DevTools-Bypass Plugin for Antigravity**

**Checker-Hate-this-shjt** equips AI coding and QA agents with structured checklists, audit playbooks, and hardening rules to defend web applications against DevTools-based snooping, client-side tampering, subtle edge-case loopholes, premature data leaks, state desynchronization, and mobile/UI regressions.

---

## What's Inside

### Always-On Rule
- [`rules/AGENTS.md`](rules/AGENTS.md) — Enforces an authorized, defensive QA posture, a zero-client-trust standard for paywalls/transactions/outcomes/inputs, and a reproducible bug-report structure.

### Modular Skills
| Skill | Purpose |
| :--- | :--- |
| [`devtools-defense-triage`](skills/devtools-defense-triage/SKILL.md) | 5-step Chrome DevTools inspection pipeline (`Console`, `Network`, `Application`, State Sync, Boundaries, `375px` Mobile & Lighthouse). |
| [`client-trust-hardening`](skills/client-trust-hardening/SKILL.md) | Hardens SaaS paywalls, e-commerce transactions, and hidden-outcome flows (quizzes/games/auctions) against URL/Storage tampering, premature QR/API calls, and SSR/XHR payload leaks. |
| [`subtle-loophole-defense`](skills/subtle-loophole-defense/SKILL.md) | Closes subtle edge-case bypasses: Unicode/whitespace/case normalization desyncs, rounding & type confusion, DOM `disabled`/`hidden` tampering, step-skipping/TOCTOU races, IDOR/mass assignment, and `.map`/debug leaks. |
| [`state-sync-and-edge-cases`](skills/state-sync-and-edge-cases/SKILL.md) | Catches multi-path state desyncs ("enable via A, disable via B"), hydration flashes, and the 5-vector boundary/XSS/rapid-click suite. |
| [`ui-mobile-a11y-audit`](skills/ui-mobile-a11y-audit/SKILL.md) | Catches `z-index` stacking overlaps, missing features on `375px` mobile viewports, i18n async toast mismatches, SEO canonical errors, and WCAG contrast / Accessibility Tree leaks. |
| [`qa-bug-report`](skills/qa-bug-report/SKILL.md) | Formats findings with Severity, numbered Steps to Reproduce, Actual vs. Expected behavior, and code-level hardening fixes. |

### Standalone Field Guide
- [`Basic_QA_Bug_Hunting_Guide.md`](Basic_QA_Bug_Hunting_Guide.md) — Domain-agnostic English field guide covering the 7 core DevTools QA skills.

---

## Antigravity Setup & Installation

### Option 1: Install via Antigravity CLI (Recommended)
```bash
agy plugin install https://github.com/AlextranZzzz/Checker-Hate-this-shjt-.git
```

### Option 2: Global Manual Install
Clone the repository into your Antigravity global plugins directory:
```bash
git clone https://github.com/AlextranZzzz/Checker-Hate-this-shjt-.git ~/.gemini/config/plugins/checker-hate-this-shjt
```
*(Windows PowerShell)*:
```powershell
git clone https://github.com/AlextranZzzz/Checker-Hate-this-shjt-.git "$env:USERPROFILE\.gemini\config\plugins\checker-hate-this-shjt"
```

### Option 3: Project-Scoped (Workspace) Install
Clone or copy into `.agents/plugins/checker-hate-this-shjt/` inside any repository so your team gets the plugin automatically when opening the workspace.

> **Tip:** Pair this plugin with the `chrome-devtools` plugin in Antigravity so your agent can inspect live Console logs, Network traffic, DOM Accessibility Trees, and `375px` mobile viewports directly.

---

## Ethical & Authorized Use
This plugin is strictly for **authorized QA testing, code review, and defensive security hardening** of web applications you own or have permission to audit.
