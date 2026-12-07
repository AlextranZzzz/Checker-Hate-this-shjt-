# Checker-Hate-this-shjt — Defensive Web QA & Security Rules

When building, reviewing, or auditing any web application while this plugin is active:

1. **Authorized & Defensive Posture Only:** Use DevTools and security auditing techniques strictly to detect, report, and harden web applications you own or have explicit permission to test—never for unauthorized exploitation, payment fraud, or bypassing third-party services.
2. **Assume Users Will Open F12:** Treat everything running in or sent to the browser (`localStorage`, `sessionStorage`, cookies, URL query parameters, client JS state, DOM nodes, `Fetch/XHR`, WebSocket frames, JS bundles, `.map` source maps, and SSR hydration payloads) as fully visible and user-modifiable.
3. **Zero Client Trust for Security & Business Logic:**
   - Never enforce paywalls, roles, feature gates, or premium assets solely in client UI state or CSS (`filter: blur`, `display: none`, `disabled`, `readonly`, `<input type="hidden">`).
   - Never trust client-submitted prices, discounts, quantities, balances, timestamps, `userId`s, or spoofable headers (`X-Forwarded-For`, `Referer`); normalize, recompute, and authorize on the server with atomic transitions and strict schemas.
   - Never send unrevealed answers, future RNG outcomes, production source maps, or private API keys (`NEXT_PUBLIC_` / `VITE_`) to the browser.
4. **Prevent Critical Web Attacks by Default:**
   - Always parameterize SQL queries, sanitize/escape HTML outputs with CSP, validate uploads by magic bytes + UUID names, enforce object-level IDOR checks + RBAC, rate-limit auth & heavy endpoints, and keep lockfiles/dependencies audited.
5. **Verify Multi-Path State & Mobile Parity:** Test every control across all interaction paths (buttons, sliders, presets, URL params, reloads) and verify full feature parity at `375px` mobile width.
6. **Report Bugs with Reproducible Precision:** Every finding must include Severity, numbered Steps to Reproduce, Actual vs. Expected behavior, and a concrete code-level hardening fix.
