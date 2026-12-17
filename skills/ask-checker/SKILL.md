---
name: ask-checker
description: Find the right defensive QA, anti-DevTools-bypass, or OWASP hardening skill for your situation.
disable-model-invocation: true
---

# Ask Checker (Defensive Skill Router)

Help the user choose the exact skill or sequence of skills from `Checker-Hate-this-shjt` for their current task.

## Routing Map

### Explicit Audit Workflows (User-Invoked)
- **Full live web app or PR audit (DevTools + Security + Mobile + UI):** Tell the user to run `/devtools-defense-triage`.

### Targeted Defense & Hardening Disciplines (Model-Invoked)
Recommend or invoke the matching model-invoked skill(s):
- **Paywalls, checkout totals, coupons, quizzes/games/auctions (anti-tampering & anti-peeking):** `client-trust-hardening`
- **Subtle edge-case bypasses (Unicode/whitespace/case, rounding, type confusion, step-skipping, TOCTOU, source maps, debug flags):** `subtle-loophole-defense`
- **SQL Injection, XSS / CSP, or File Upload hardening:** `owasp-injection-xss-defense`
- **Brute Force / Credential Stuffing, IDOR / Broken Access Control, or DDoS / Rate Limiting:** `auth-access-ddos-defense`
- **Exposed API keys / `.env` / frontend bundle leaks or Vulnerable Dependencies:** `secrets-and-supply-chain-defense`
- **LLM apps, RAG pipelines, or AI tool-calling (Direct/Indirect Prompt Injection & exfiltration):** `prompt-injection-defense`
- **Multi-path UI state desync, SSR hydration flicker, or 5-vector boundary/XSS/rapid-click tests:** `state-sync-and-edge-cases`
- **`z-index` overlaps, `375px` mobile feature parity, i18n toasts, SEO, or WCAG contrast:** `ui-mobile-a11y-audit`
- **Strict scope discipline, minimal intervention, and evidence-driven verification:** `evidence-driven-scope-discipline`
- **Formatting audit findings into developer-ready tickets:** `qa-bug-report`

## How to Respond
1. Ask 1–2 brief clarifying questions if the user's goal is ambiguous (e.g., live browser audit vs. backend code review vs. pre-deploy security check).
2. Name the exact recommended skill(s) and explain in one line what each checks.
3. If the user already specified a concrete target and wants to start immediately, invoke the matching model-invoked skill(s) directly (or instruct them to run `/devtools-defense-triage` for a full end-to-end sweep).
