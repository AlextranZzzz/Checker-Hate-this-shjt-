---
name: ui-mobile-a11y-audit
description: >-
  Audit web UI for z-index stacking overlaps, 375px mobile feature parity,
  horizontal clipping, i18n/async toast synchronization, SEO metadata hygiene,
  and WCAG AA contrast / Accessibility Tree leaks. Use when reviewing responsive
  layouts, modals, popovers, localization, or Lighthouse audits.
---

# UI, Mobile (`375px`), i18n & Accessibility Audit

AI-generated UIs are typically tuned for `1440px` desktop screens and often fail under `375px` mobile viewports, overlapping stacking contexts, language switches, and assistive tech inspection.

## 1. `z-index` & Stacking-Context Overlaps

- Activate interactive cards positioned directly below dropdowns, datepickers, or popovers, then open the popover.
- Check whether cards with `transform`, `opacity`, `backdrop-filter`, or `filter` create new stacking contexts that paint over the dropdown menu.
- **Fix:** Give the header/toolbar container an explicit higher stacking layer (e.g., `relative z-20` or portal the popover to `document.body`).

## 2. Mobile Viewport Parity (`375 x 812`)

Switch DevTools Device Toolbar (`Ctrl+Shift+M`) to `375 x 812` and check:
1. **Zero vanished features:** List every control available on Desktop (`Reset`, `Sleep Timer`, `Master Volume`, `Filters`, `Delete`) and verify each one is reachable on Mobile—not silently dropped with `hidden md:flex`.
2. **No horizontal clipping:** Inspect multi-button horizontal bars (scene bars, tab strips, action toolbars) to confirm the rightmost item isn't sliced in half (`flex-wrap` or horizontal scroll container with end padding).
3. **No orphan controls:** Ensure mode tabs (`Focus | Short Break | Long Break`) aren't rendered without their corresponding readout on Mobile.

## 3. Localization (i18n) & Async / Timeout Toasts

When a language toggle exists (`EN` <-> `VI`, etc.):
1. **Check delayed & edge UI:** Trigger async timeouts, error banners, upsell toasts, and secondary modals—hardcoded fallback strings often hide in timers (`Preview 15s` expiry toast).
2. **Check document & accessibility attributes:**
   - `<html lang="...">` updates dynamically with the selected locale.
   - `<title>`, `<meta name="description">`, `og:title`, and `og:locale` match the active language without duplicated brand suffixes (`Brand | Brand`).
   - All `aria-label` strings use the i18n dictionary, not hardcoded English.

## 4. Accessibility & SEO Hygiene

- **Contrast:** Run Lighthouse / DevTools Contrast check; ensure muted text meets WCAG AA **4.5:1** minimum (e.g., avoid `text-slate-500` on `#10151c` dark backgrounds—prefer `text-slate-400`).
- **Blurred/Hidden Paywalls:** Verify any visually obscured container uses `aria-hidden="true"` and `inert` (or better, omits locked data from the DOM altogether).
- **Canonical URL:** Confirm `<link rel="canonical">` and `og:url` match the active production domain.
