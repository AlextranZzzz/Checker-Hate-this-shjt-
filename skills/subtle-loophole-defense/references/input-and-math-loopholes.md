# Input, Normalization & Math Loophole Hardening

Checkers frequently probe mismatches between **how the frontend validates input** and **how the backend parses, normalizes, or stores it**.

## 1. Unicode, Whitespace & Case Normalization Desyncs
- **Loophole:** A user redeems a "one-per-account" promo code `"WELCOME10"` twice by submitting `"welcome10 "` or `"WELCOME10\u200B"`, or registers duplicate accounts using `Alice+1@gmail.com` / homoglyphs / fullwidth characters (`Ａｌｉｃｅ`).
- **Defense:**
  - Strip invisible zero-width characters (`[\u200B-\u200D\uFEFF]`), trim whitespace, apply Unicode `NFKC` normalization, and lowercase identifiers/coupons **before** uniqueness checks, DB lookups, or rate-limit keys.
  - Enforce `UNIQUE` database indexes on normalized columns (not just application-level `if (exists)` checks).

## 2. Floating-Point Rounding & Fractional Abuse
- **Loophole:** Discount percentages, currency conversions, or micro-transactions round down (`0.004 -> 0.00`), allowing free items, dust withdrawals, or penny-shaving discrepancies.
- **Defense:**
  - Store and compute all money in **integer minor units** (cents, xu, satoshis—never IEEE-754 floats).
  - Apply deterministic rounding (`Math.ceil` for amounts owed by users, `Math.floor` for payouts/rewards) and reject non-integer or `<= 0` calculated totals.

## 3. Type Confusion & Over-Sized Payloads
- **Loophole:** Sending `{"quantity": [1]}` or `{"code": {"$ne": ""}}` or `{"amount": "1e20"}` or `NaN`/`Infinity` via `fetch()` in DevTools Console to crash checks or bypass string-length validation.
- **Defense:**
  - Parse every API request body with a strict runtime schema (e.g., Zod `z.object(...).strict()`) that rejects unexpected types, non-finite numbers, and extra keys.
  - Cap string lengths, array sizes, and pagination limits (`limit <= 100`) on the server—never rely on HTML `maxlength` or client dropdown options.

## 4. Path Traversal & URL Double-Encoding
- **Loophole:** Proxy/API path checks allow `%2e%2e%2fadmin` or trailing slashes/query params (`/api/free?next=/admin`) when routing differs from auth middleware.
- **Defense:**
  - Normalize/decode paths once at the edge, reject `..` segments and backslash ambiguities, and enforce auth inside the target handler itself—never solely via URL-prefix middleware.
