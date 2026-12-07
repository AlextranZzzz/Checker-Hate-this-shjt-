---
name: client-trust-hardening
description: >-
  Audit and harden web applications against DevTools tampering across SaaS
  paywalls, e-commerce transactions, and hidden-outcome flows (quizzes, games,
  auctions). Use when reviewing or securing code or live apps against
  client-side bypasses, price/parameter manipulation, or premature API/DOM data leaks.
---

# Client-Trust Hardening (Anti-DevTools Tampering)

AI-generated and client-heavy web apps frequently leave authorization, pricing, or unrevealed state exposed to anyone who opens Chrome DevTools (`F12`). Use this skill to **detect** those exposures and **harden** the architecture so the server remains the single source of truth.

## Core Security Invariant

> **Never rely on browser state, CSS, or client-side conditionals as a security boundary.** Anything shipped to the browser can be inspected, paused, replayed, or edited in DevTools.

## Audit Tracks by Web Domain

Select the reference checklist matching the target application:

1. **SaaS Paywalls, Entitlements & Blurred UI Gates**
   - Read [Paywall & Entitlements Hardening](./references/paywall-and-entitlements.md).
   - Checks: URL query param bypasses (`?proFeature=1`), `localStorage` flag spoofing (`isPro=true`), CSS-blurred DOM leaks (`filter: blur` readable via Elements/Accessibility Tree), and unauthenticated premium media URLs.
2. **E-Commerce, Payments & Checkout Integrity**
   - Read [Transaction Integrity Defense](./references/transaction-integrity-defense.md).
   - Checks: Client-supplied `price`/`discount`/`total` tampering, coupon stacking/replay, missing idempotency keys on double-submit, premature payment QR/intent creation, and unverified payment webhook/return URLs.
3. **Quizzes, Games, Raffles, Auctions & Progressive Reveals**
   - Read [State & Outcome Leak Defense](./references/state-and-outcome-leak-defense.md).
   - Checks: Answers, RNG seeds, hidden cards, or future results leaked early in `Fetch/XHR` responses, WebSocket frames, JS bundles, or SSR hydration scripts (`__NEXT_DATA__`).

## Hardening Output Format

For each vulnerability found:
1. Classify severity (`Critical/High` for direct paywall/transaction/data leaks).
2. Document the exact DevTools observation (e.g., Network payload field, DOM node, or URL parser path).
3. Provide the **server-authoritative fix** (middleware check, server-side price lookup, DTO field filtering, or signed entitlement token) plus any client UI cleanup.
