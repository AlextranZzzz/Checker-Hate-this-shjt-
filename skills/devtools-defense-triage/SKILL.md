---
name: devtools-defense-triage
description: >-
  Run a 5-step Chrome DevTools defensive audit on a web application to catch
  bugs, state leaks, client-trust flaws, and UI regressions before users or
  DevTools snooping expose them. Use when the user asks to QA, audit, harden,
  or check a web app using DevTools or browser inspection.
---

# DevTools Defense Triage (5-Step Web Audit)

Use this workflow to systematically inspect a web application—whether via live browser/Chrome DevTools MCP tools or code + manual F12 review—and eliminate client-side flaws before release.

## 5-Step Audit Pipeline

```text
[1. DevTools Baseline (Console / Network / Application)]
       ↓
[2. Happy-Path & Feature Mapping]
       ↓
[3. Client-Trust & State-Sync Stressing (Auth / Paywall / URL / Storage)]
       ↓
[4. Boundary & Concurrency Injection]
       ↓
[5. Mobile Viewport (375px) & Lighthouse / Accessibility Audit]
```

## Step 1: DevTools Baseline (Before Clicking Anything)

1. **`Console` Tab:** Capture uncaught exceptions, React/Next.js hydration mismatches, 404 asset errors, or CORS failures on initial load and after interactions.
2. **`Network` Tab (`Fetch/XHR`, `Img`, `Media`):**
   - Flag any `4xx`/`5xx` calls on normal flows.
   - Flag **premature requests** fired before user intent (e.g., generating a payment QR image with a placeholder code on page load).
   - Flag **unauthorized asset/data fetches** (e.g., downloading gated `.mp3`/`.pdf`/JSON payloads in Free mode).
   - Inspect SSR hydration payloads (`__NEXT_DATA__`, RSC streams, initial JSON) for sensitive or unrevealed data.
3. **`Application` Tab (`Local Storage`, `Session Storage`, `Cookies`):**
   - Identify persisted client keys (`isPro`, `role`, `cart`, `settings`).
   - Modify settings, reload (`F5`), and navigate across sub-routes (including SEO landing pages) to verify state initializes consistently without stale flashes.

## Step 2: Map Features & Multi-Path Controls

List every entry point that mutates the same state (buttons, sliders, presets, keyboard shortcuts, URL query params). Hand off multi-path checks to `state-sync-and-edge-cases`.

## Step 3: Client-Trust, OWASP & Subtle Loophole Hardening

Run targeted defensive security checks based on the app's surface area:
- **Paywalls, Payments & Hidden Outcomes:** Invoke `client-trust-hardening` to verify nothing critical is enforced or leaked solely in the browser.
- **Subtle Bypasses & Logic Loopholes:** Invoke `subtle-loophole-defense` for Unicode/whitespace/case tricks, rounding/type confusion, step-skipping, TOCTOU races, mass assignment, and `.map`/debug leaks.
- **SQLi, XSS & File Uploads:** Invoke `owasp-injection-xss-defense` for query parameterization, DOM/CSP sanitization, and magic-byte/UUID upload hardening.
- **Brute Force, IDOR & DDoS:** Invoke `auth-access-ddos-defense` for rate limiting, object-level ownership (`WHERE id = $1 AND user_id = $session`), RBAC, and Layer-7 resource bounds.
- **Secrets & Dependencies:** Invoke `secrets-and-supply-chain-defense` for `NEXT_PUBLIC_`/`VITE_` leaks, `.gitignore`/history checks, and lockfile/CVE auditing.

## Step 4: Boundary, XSS & Rapid-Click Hardening

Run the 5-vector input and concurrency checks from `state-sync-and-edge-cases` on every form, search bar, task list, and action button.

## Step 5: Mobile (`375px`), `z-index`, i18n & Accessibility

Run `ui-mobile-a11y-audit` to verify desktop-to-mobile feature parity, popover stacking, localization consistency, and WCAG AA contrast.

## Output

Format all findings using `qa-bug-report`, including Severity, exact Steps to Reproduce, Actual vs. Expected behavior, and code-level hardening fixes.
