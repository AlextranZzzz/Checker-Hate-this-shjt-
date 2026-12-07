---
name: subtle-loophole-defense
description: >-
  Harden web applications against subtle DevTools, HTTP, and edge-case bypass
  loopholes—including Unicode/whitespace/case tricks, floating-point rounding,
  type confusion, step-skipping, TOCTOU race conditions, DOM attribute tampering,
  IDOR/mass assignment, and debug/source-map leaks. Use when reviewing backend
  handlers, forms, coupons, workflows, or hardening against automated checkers.
---

# Subtle Loophole Defense (Anti-Checker & Edge-Case Hardening)

Even apps with basic server checks often fail on **subtle edge-case loopholes** that experienced QA checkers or DevTools tamperers probe via `Elements`, `Sources`, `Network -> Copy as fetch`, or crafted payloads. Use this skill to close micro-bypasses across inputs, math, workflows, and server exposure.

## 5 Subtle Loophole Categories to Audit

1. **Normalization & Encoding Desyncs (Text, Coupons, Emails, Paths)**
   - Case differences (`VIP10` vs `vip10`), trailing spaces, zero-width chars (`\u200B`), Unicode homoglyphs/NFKC variants, or URL double-encoding (`%2e%2e`) causing rate-limit or uniqueness checks to miss duplicates.
2. **Numeric, Rounding & Type Confusion**
   - Negative/zero quantities, `NaN`/`Infinity`, fractional cent rounding (`0.004 -> 0`), currency mismatches, or passing JSON arrays/objects (`coupon[]=...`) where a string is expected.
   - Read [Input & Math Loopholes](./references/input-and-math-loopholes.md) for server-side normalization and integer-unit fixes.
3. **DOM Attribute Tampering & Multi-Step State Skipping**
   - Removing `disabled` / `readonly` / `maxlength` in DevTools `Elements`, mutating `<input type="hidden">`, jumping directly to `/checkout/step-3`, or triggering concurrent TOCTOU tab replays.
4. **IDOR, Mass Assignment & Spoofable Headers**
   - Over-posting extra JSON fields (`role`, `isVerified`, `credits`, `userId`) via `Copy as fetch`, enumerating sequential numeric IDs, or trusting client headers (`X-Forwarded-For`, `Referer`, `X-User-Id`).
5. **DevTools Exposure & Debug Flags**
   - Shipping production `.map` source maps, leaking internal endpoints/keys in `NEXT_PUBLIC_` bundles, or leaving `?debug=1` / `?mock=true` / verbose stack traces active.
   - Read [Workflow & Exposure Defense](./references/workflow-and-exposure-defense.md) for concrete hardening patterns.

## Defensive Engineering Rule

> **Validate canonicalized data, enforce state-machine transitions server-side, and strip internal metadata from every browser-bound response.**
