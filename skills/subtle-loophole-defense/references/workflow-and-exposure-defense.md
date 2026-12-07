# Workflow, Access & DevTools Exposure Defense

Checkers inspect `Elements`, `Sources`, `Network`, and `Application` to find shortcuts around multi-step rules or hidden server internals.

## 1. DOM Constraint Tampering (`disabled`, `readonly`, `hidden`)
- **Loophole:** Frontend hides/disables a button (`disabled`), marks a price field `readonly`, or stores `step=2` / `discount=50` inside `<input type="hidden">`. A user removes the attribute in DevTools `Elements` and submits.
- **Defense:**
  - Treat `disabled`, `readonly`, `min`, `max`, `pattern`, and `<input type="hidden">` strictly as UX helpers—re-validate every permission, range, and immutable field on the server.

## 2. Multi-Step State-Machine Skipping & TOCTOU Races
- **Loophole:** User jumps directly to `POST /api/onboarding/complete` or `/checkout/confirm` without passing step 1/2 (email/OTP/captcha verification), or fires 10 parallel `fetch()` calls in Console to redeem a single-use reward before the DB flag updates (Time-of-Check to Time-of-Use).
- **Defense:**
  - Persist a server-side state machine (`status: "PENDING_VERIFY" -> "VERIFIED" -> "COMPLETED"`) and enforce exact allowed transitions in atomic SQL `UPDATE ... WHERE id = $1 AND status = 'VERIFIED' RETURNING *`.
  - Check `rowCount === 1` before issuing rewards, credits, or confirmation tokens.

## 3. Mass Assignment & IDOR (Insecure Direct Object Reference)
- **Loophole:** Spreading `await req.json()` into `db.update(users).set(body)` lets a DevTools `Copy as fetch` request inject `role: "admin"`, `plan: "pro"`, or `ownerId`. Or changing `?id=104` to `?id=103` reads another user's invoice.
- **Defense:**
  - Never spread request bodies into ORM queries; destructure an explicit field allowlist (`const { displayName, bio } = parsed`).
  - Always scope reads/writes by `WHERE id = $resourceId AND userId = $sessionUserId`, and prefer non-guessable UUIDv4/ULIDs over auto-incrementing integers.

## 4. Source Maps, Debug Flags & Spoofable Headers
- **Loophole:**
  - Production `.js.map` files leak internal comments, hidden routes, or business formulas in DevTools `Sources`.
  - Leftover query/storage overrides (`?debug=true`, `?bypassAuth=1`, `localStorage.mockPayment="1"`).
  - Rate limits or geo-checks trusting spoofable `X-Forwarded-For` / `Origin` / `Referer` headers.
- **Defense:**
  - Disable public `.map` uploads in production (`productionBrowserSourceMaps: false`; upload maps privately to your error tracker only).
  - Never ship dev/mock bypass switches in production builds (`NODE_ENV === "production"` guard + dead-code elimination).
  - Strip/ignore untrusted client proxy headers unless set by your verified reverse proxy/CDN, and never return stack traces or raw SQL errors in `500` responses.
