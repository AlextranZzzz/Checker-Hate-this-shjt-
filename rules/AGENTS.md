# Checker-Hate-this-shjt — Defensive Web QA & DevTools Hardening Rules

When building, reviewing, or auditing any web application while this plugin is active:

1. **Authorized & Defensive Posture Only:** Use DevTools inspection techniques strictly to audit, detect, and harden web applications you own or have explicit permission to test—never for unauthorized exploitation, payment fraud, or bypassing third-party services.
2. **Assume Users Will Open F12:** Treat everything running in or sent to the browser (`localStorage`, `sessionStorage`, cookies, URL query parameters, client JS state, DOM nodes, `Fetch/XHR`, WebSocket frames, and SSR hydration payloads) as fully visible and user-modifiable.
3. **Zero Client Trust for Security & Business Logic:**
   - Never enforce paywalls, roles, feature gates, or premium assets solely in client UI state or CSS (`filter: blur`, `display: none`, `disabled`, `readonly`, `<input type="hidden">`).
   - Never trust client-submitted prices, discounts, quantities, balances, timestamps, or spoofable headers (`X-Forwarded-For`, `Referer`); normalize, recompute, and authorize on the server with atomic transitions and strict schemas.
   - Never send unrevealed answers, future RNG outcomes, production source maps, or locked data to the browser before authorization/reveal time.
4. **Verify Multi-Path State & Mobile Parity:** Test every control across all interaction paths (buttons, sliders, presets, URL params, reloads) and verify full feature parity at `375px` mobile width.
5. **Report Bugs with Reproducible Precision:** Every finding must include Severity, numbered Steps to Reproduce, Actual vs. Expected behavior, and a concrete code-level hardening fix.
