# Paywall & Entitlements Hardening Checklist

When auditing or building SaaS apps, content memberships, or freemium tools, verify that users cannot unlock paid capabilities by inspecting or editing browser state.

## 1. URL Query & Deep-Link Parameter Gatekeeping
- **What attackers/testers check in DevTools:** Passing paid feature IDs, plan flags, or hidden mode flags via query params (`?plan=pro`, `?purr=80`, `?admin=true`, `?preview=false`).
- **How to defend:**
  - Treat URL query params as untrusted user input.
  - Validate every hydrated parameter against server-verified entitlements before mounting state or triggering media/API calls.
  - Never allow client-side URL hydration to bypass timer limits (`Preview 15s`) or load locked asset IDs (`BUG-01`).

## 2. Client Storage (`localStorage` / `sessionStorage` / Unverified Cookies)
- **What attackers/testers check in DevTools (`Application` tab):** Editing `isPro: "true"`, `credits: 999`, `trialExpired: false`, or `role: "admin"` directly in Storage.
- **How to defend:**
  - Keep `localStorage` strictly for non-security UI preferences (theme, volume, collapsed panels).
  - Store session identity and entitlements in `HttpOnly`, `Secure`, `SameSite` cookies or verify signed JWTs/sessions server-side on every privileged API call.

## 3. CSS Blur / Hidden DOM Paywalls
- **What attackers/testers check in DevTools (`Elements` / `Accessibility` tab):** Removing `filter: blur(8px)`, deleting an overlay `<div>`, or reading values via Screen Reader / Console `$0.textContent` (`BUG-09`).
- **How to defend:**
  - **Best practice:** Do not send locked rows, full analytics, or full articles in the API/SSR response for unentitled users; return masked/aggregated placeholder series from the server.
  - **UI-only fallback (for static demo blur only):** Always pair visual blur with `aria-hidden="true"` and `inert` so keyboard focus and assistive tech cannot traverse into masked containers, and never place real proprietary values inside blurred DOM nodes.

## 4. Direct Media & Static Asset URL Protection
- **What attackers/testers check in DevTools (`Network -> Media / Img / Fetch`):** Copying direct `.mp3`, `.mp4`, `.pdf`, or API URLs and downloading them outside the paywall.
- **How to defend:**
  - For genuine paid assets, serve them through authenticated endpoints or short-lived signed URLs (e.g., R2/S3 presigned URLs, Cloudflare Workers token checks) rather than open public `/sounds/pro-*.mp3` paths—or provide separate watermarked/15-second truncated preview clips for Free users.
