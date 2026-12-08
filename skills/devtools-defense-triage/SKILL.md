---
name: devtools-defense-triage
description: Run a full 5-step Chrome DevTools, OWASP, and mobile defensive audit on a web application and output a developer-ready bug report.
disable-model-invocation: true
---

# DevTools Defense Triage (5-Step Web Audit)

Use this orchestrator workflow to systematically inspect a web application—via live browser / Chrome DevTools MCP tools or code + manual F12 review—and eliminate client-side flaws and security gaps before release.

## 5-Step Audit Pipeline

```text
[1. DevTools Baseline (Console / Network / Application)]
       ↓
[2. Happy-Path & Multi-Path Feature Mapping]
       ↓
[3. Client-Trust, OWASP & Subtle Loophole Hardening]
       ↓
[4. Boundary & Concurrency Stressing]
       ↓
[5. Mobile Viewport (375px), i18n & Accessibility Audit]
```

## Step 1: DevTools Baseline (Before Clicking Anything)

1. **`Console` Tab:** Capture uncaught exceptions, hydration mismatches, 404 asset errors, or CORS failures on initial load and after every interaction.
2. **`Network` Tab (`Fetch/XHR`, `Img`, `Media`):**
   - Flag any `4xx`/`5xx` calls on normal flows.
   - Flag **premature requests** fired before user intent (e.g., generating a payment QR image with a placeholder code on page load).
   - Flag **unauthorized asset/data fetches** (e.g., downloading gated media/JSON payloads in Free mode).
   - Inspect SSR hydration payloads (`__NEXT_DATA__`, RSC streams, initial JSON) for unrevealed or sensitive fields.
3. **`Application` Tab (`Local Storage`, `Session Storage`, `Cookies`):**
   - Identify persisted client keys (`isPro`, `role`, `cart`, `settings`).
   - Modify settings, reload (`F5`), and navigate across sub-routes to verify state initializes cleanly without stale flashes.

## Step 2: Map Features & Multi-Path Controls

List every entry point that mutates the same state (buttons, sliders, presets, keyboard shortcuts, URL query params).

## Step 3: Client-Trust, OWASP & Subtle Loophole Hardening

Invoke the relevant model-invoked skill(s) one per call based on the app's surface area:
- **Paywalls, Payments & Hidden Outcomes:** Invoke the `client-trust-hardening` skill.
- **Subtle Bypasses & Logic Loopholes:** Invoke the `subtle-loophole-defense` skill.
- **SQLi, XSS & File Uploads:** Invoke the `owasp-injection-xss-defense` skill.
- **Brute Force, IDOR & DDoS:** Invoke the `auth-access-ddos-defense` skill.
- **Secrets & Dependencies:** Invoke the `secrets-and-supply-chain-defense` skill.

## Step 4: Boundary, XSS & Rapid-Click Hardening

Invoke the `state-sync-and-edge-cases` skill to run multi-path state checks and the 5-vector boundary suite on every form, search bar, and action button.

## Step 5: Mobile (`375px`), `z-index`, i18n & Accessibility

Invoke the `ui-mobile-a11y-audit` skill to verify desktop-to-mobile feature parity, popover stacking, localization consistency, and WCAG AA contrast.

## Output

Invoke the `qa-bug-report` skill to format all findings with Severity, exact Steps to Reproduce, Actual vs. Expected behavior, and code-level hardening fixes.
