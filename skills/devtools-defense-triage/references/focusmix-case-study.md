# FocusMix Case Study (`BUG-01` – `BUG-10` Quick Reference)

Summary of real bugs found via the 5-step DevTools audit on `https://focusmix.pages.dev/` (full details in `FocusMix_Bug_Report.md`):

| Bug ID | Severity | DevTools Tab / Technique | Flaw Found | Defensive Fix |
| :--- | :--- | :--- | :--- | :--- |
| **BUG-01** | High | `Network -> Media` + URL bar | Free presets & URL params (`?purr=80`) load Pro `.mp3` files with no `isPro` gate, causing unstoppable "Ghost Audio". | Enforce entitlement check in both preset/URL hydration and server asset delivery; restrict Free presets to Free IDs. |
| **BUG-02** | Medium | `Elements` + UI interaction | Active `"Brown Noise"` card overlaps the `"Sleep Timer"` popover (`"Off"` button hidden). | Add `relative z-20` on the timer bar `<section>` or portal the popover. |
| **BUG-03** | Medium | Boundary input (`80x A`) | Long unbroken task string overflows drawer and pushes Delete icon off-screen. | Apply `min-w-0 flex-1 break-words` / `overflow-wrap: anywhere`. |
| **BUG-04** | Medium | Mobile `375x812` parity | `Reset Mixer`, `Sleep Timer`, and `Master Volume` vanish below `768px`. | Expose missing controls in Mobile bar or `Workspace` drawer. |
| **BUG-05** | Low–Med | Mobile `375x812` | Zen Mode `"Custom PRO"` button clipped in half on right edge. | Add `flex-wrap` or horizontal scroll container with end padding. |
| **BUG-06** | Low–Med | State sync (Path A -> Path B) | Turning on via toggle then dragging slider to `0%` leaves global button stuck on `"Pause"`. | Derive `isPlaying` directly from `activeSounds.length > 0`. |
| **BUG-07** | Medium | Timeout toast + `Elements` | 15s preview expiry toast hardcoded in Vietnamese during `EN` mode; `<html lang="en">` static; `aria-label` untranslated; duplicate brand `<title>`. | Route all async toasts, `aria-label`s, meta tags, and `<html lang>` through a single i18n dictionary. |
| **BUG-08** | Low–Med | `Application -> Local Storage` + sub-route | `/focus/[slug]` renders `50:00` until clicking `Start Timer`, then snaps to saved `25m`. | Hydrate timer display from `localStorage` consistently on mount (with safe SSR fallback). |
| **BUG-09** | Low | Accessibility Tree + `Elements` | Blurred Pro stats remain readable to Screen Readers (91 DOM buttons exposed). | Strip locked metrics from server payload or add `aria-hidden="true"` + `inert`. |
| **BUG-10** | Low | `Network -> Img` + Lighthouse | App fires dummy VietQR request (`FMPRO00000`) on load; canonical points to wrong domain; `text-slate-500` contrast is `3.84:1`. | Lazy-render QR only after real `orderCode` exists; fix canonical domain; upgrade contrast to `text-slate-400`. |
