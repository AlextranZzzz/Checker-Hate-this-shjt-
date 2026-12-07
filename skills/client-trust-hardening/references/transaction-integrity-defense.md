# Transaction & Checkout Integrity Defense Checklist

When building or auditing e-commerce carts, SaaS upgrades, credit top-ups, or booking flows, assume a user can intercept and modify every `Fetch/XHR` request body in DevTools or via a local proxy.

## 1. Server-Authoritative Pricing, Totals & Discounts
- **DevTools probe to defend against:** Editing JSON request bodies (`price: 1`, `amount: 0`, `quantity: -5`, `discountPercent: 100`, `currency: "VND"` instead of `"USD"`).
- **Hardening rules:**
  - Accept only `itemId` / `planId`, integer `quantity >= 1`, and `couponCode` from the client.
  - Look up authoritative unit prices, tax rates, shipping, and coupon eligibility on the server inside the checkout/order-creation endpoint.
  - Reject negative, zero, float, or out-of-range quantities with HTTP `400` and strict schema validation (e.g., Zod).

## 2. Premature Payment Intent & QR Code Generation
- **DevTools probe to defend against:** Checking `Network -> Img / Fetch` on page load for dummy order requests (e.g., placeholder order codes like `ORDER00000`) or unauthenticated payment links.
- **Hardening rules:**
  - Never render payment QR URLs or create payment intents on initial page load.
  - Generate an unpredictable, server-issued `orderCode` (tied to user ID, expected `amount`, `currency`, and expiration timestamp) only after the user explicitly initiates checkout.

## 3. Idempotency & Race-Condition Protection (Double-Submit / Replay)
- **DevTools probe to defend against:** Rapidly clicking `Pay` / `Redeem Coupon` / `Apply Credits` or replaying the same `POST` request concurrently (`Network -> Replay XHR` / `Copy as fetch`).
- **Hardening rules:**
  - Require an `Idempotency-Key` header on payment/mutation endpoints.
  - Perform balance deductions, coupon redemptions, and inventory decrements inside atomic database transactions (`UPDATE ... WHERE balance >= amount` or optimistic version checks) so concurrent requests cannot double-spend or double-redeem.
  - Disable submit buttons immediately while in-flight on the client as UX defense-in-depth.

## 4. Callback, Redirect & Webhook Verification
- **DevTools probe to defend against:** Navigating manually to `/checkout/success?orderId=123&paid=true` or spoofing a client-triggered `"payment_succeeded"` API call.
- **Hardening rules:**
  - Never mark an order paid based on a client redirect URL or client callback.
  - Fulfill entitlements/orders exclusively from cryptographically signed provider webhooks (HMAC signature verification) or server-to-server payment status verification, checking both `status === "paid"` and `paidAmount >= expectedAmount`.
