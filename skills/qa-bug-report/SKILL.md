---
name: qa-bug-report
description: >-
  Generate clear, developer-ready QA and security audit bug reports with
  severity levels, exact reproduction steps, actual vs. expected behavior, and
  root-cause hardening fixes. Use whenever reporting bugs or summarizing an
  audit of a web application.
---

# Standardized QA & Security Bug Report Format

Never report vague issues like *"The timer looks buggy"* or *"Paywall can be bypassed."* Structure every finding so a developer can reproduce, verify, and patch it within minutes.

## Severity Classification

- **`Critical / High`:** Breaks core workflows, locks users in an unrecoverable state, exposes sensitive/unrevealed data, or allows bypassing paywalls, permissions, or payment integrity.
- **`Medium`:** Secondary feature malfunction, `z-index` occlusion, horizontal overflow hiding controls, missing features on Mobile (`< 768px`), or untranslated primary/async flows.
- **`Low`:** Minor visual polish, duplicate `<title>` suffixes, canonical domain mismatch, or WCAG contrast slightly below `4.5:1`.

## Required Template Per Finding

```markdown
### [🔴/🟠/🟡] BUG-XX: <Concise Title>
- **Severity:** <High/Medium/Low> (<Category: Business Logic / UI Overlap / State Sync / Mobile UX / i18n / A11y>)
- **Steps to Reproduce:**
  1. <Exact starting state / URL / role / viewport>
  2. <Exact interaction>
  3. <Observed trigger>
- **Actual Result:** <What actually happened, including DevTools Network/Console/DOM evidence>
- **Expected Result:** <Exact correct behavior>
- **Root Cause & Hardening Fix:** <Specific component, CSS class, state selector, or server-side validation fix>
```

## Summary Header

Open full-app audit reports with a concise executive summary stating:
1. Target URL / environment & stack (if observed).
2. What already works well (HTTP asset health, XSS escaping, persistence).
3. Total bug count grouped by Severity (`Critical/High`, `Medium`, `Low`).
