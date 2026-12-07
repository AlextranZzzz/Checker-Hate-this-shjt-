# Basic Web App QA & Bug Hunting Guide (DevTools Defense & Audit)

> This guide distills **7 field-tested skills** for auditing and hardening any web app—especially AI-generated ("vibe-coded") apps—against DevTools-inspectable flaws and client-side bypasses.

---

## 5-Step Audit Workflow Overview

```text
[1. Inspect DevTools (Console / Network / Application)]
       ↓
[2. Map Features & Core Happy Paths]
       ↓
[3. Stress State Sync & Client-Side Access Controls (State / Paywall / URL)]
       ↓
[4. Inject Boundary & Edge-Case Inputs]
       ↓
[5. Resize to Mobile Viewport (375px) & Run Lighthouse Audit]
```

---

## Skill 1: Open F12 (Chrome DevTools) Before Clicking Any Button

Beginners only look at the UI and click around. Experienced QA engineers and security auditors open **F12** from second one and watch 3 key tabs:

1. **`Console` Tab:**
   - Check for red errors (`Uncaught TypeError`, `Hydration failed`, `CORS error`, `404 Not Found`) on initial page load and after every interaction.
2. **`Network` Tab:**
   - Filter by `Fetch/XHR`, `Img`, and `Media`: look for `4xx`/`5xx` responses, premature API calls before user intent (e.g., rendering a payment QR code with a dummy order code on initial load), or silent downloads of gated media/data before authorization.
3. **`Application` Tab (`Local Storage` / `Session Storage` / `Cookies`):**
   - Client-heavy or vibe-coded apps often persist state (`isPro`, `tasks`, `timerSettings`, `streak`) in `localStorage`.
   - **How to audit:** Open `Application -> Local Storage`, change settings, press `F5` (Reload), or navigate to a secondary/SEO route to verify whether the page initializes persisted state cleanly without flashing stale defaults.

---

## Skill 2: Audit State Synchronization & Multi-Path Transitions

A classic flaw in vibe-coded apps is **multiple UI paths mutating the same state, where developers only wire up Path A and forget Path B**.

- **Testing principle:** Whenever a feature can be controlled in multiple ways (e.g., toggle switch, volume slider, preset button, URL query params), **enable it via Path A and disable it via Path B**.
- **Watch for:**
  - Global buttons (`Play / Pause`) or active counter badges staying stuck after disabling individual items via sliders or secondary controls.
  - Presets or URL hydration activating locked/hidden resources ("Ghost Audio" or orphan background timers) that have no visible UI toggle to stop them.

---

## Skill 3: Harden Against Client-Side Paywall & Access-Control Leaks

In client-heavy web apps, whenever features are gated behind **Pro / VIP** or paid tiers, audit these 3 leak vectors so developers move enforcement to the server:

1. **URL Query / Parameter Tampering:**
   - If the app shares state via URL parameters (e.g., `?theme=dark`), test passing paid feature IDs or mode flags directly in the address bar (e.g., `?proFeature=1`). If the parser reads URL params without checking authorization (and without server-side asset gating), the paywall fails.
2. **Blurred / Hidden DOM Data Leaks (CSS Blur Paywall):**
   - Many apps gate analytics or premium content by overlaying CSS blur (`backdrop-blur` or `filter: blur(8px)`).
   - Inspect `Elements` and the **Accessibility Tree** in DevTools to verify that real data is not exposed in plain DOM nodes underneath the blur and that `Tab` navigation or Screen Readers cannot read through the lock.
3. **`localStorage` / Client Flag Trust:**
   - Check whether entitlement relies solely on a mutable client flag like `isPro = "true"` in `localStorage` without server verification or signed tokens.

---

## Skill 4: Inject Boundary Values & Edge Cases Into Every Input

Never test only "happy" inputs like `"Study 25 mins"`. Run every `<input>`, `<textarea>`, and numeric field through this **5-vector boundary suite**:

| Test Category | Sample Input | Audit Goal |
| :--- | :--- | :--- |
| **1. Empty / Whitespace** | `""` or `"     "` | Ensure blank/meaningless records cannot be created |
| **2. Zero / Negative / Overflow** | `0`, `-50`, `999999`, `abc` | Catch `NaN:NaN` displays, negative totals, or invalid countdowns |
| **3. Long Unbroken String** | `AAAA...` (80–100 chars with no spaces) | Verify CSS `word-break` / `overflow-wrap` (`min-w-0 flex-1 break-words`) so Delete/Action buttons aren't pushed off-screen |
| **4. Special Chars / Emoji / HTML (XSS)** | `<script>alert(1)</script> & " ' 🚀` | Verify HTML escaping and prevent stored/reflected XSS |
| **5. Rapid Click / Spam** | Rapidly click `Start/Pause`, `Preview`, or `Submit` 10 times | Catch stacked `setInterval` timers or duplicate API submissions |

---

## Skill 5: Catch `z-index` Overlaps & Mobile (`375px`) Regressions

AI-built layouts often look polished on wide Desktop screens (`1440px`), yet break or lose controls in two predictable scenarios:

1. **Opening Popovers / Dropdowns Above Active Elements (`z-index` Stacking Context):**
   - Activate cards located directly beneath a dropdown trigger, then open the dropdown to verify nothing overlaps it (`relative z-20` or portal fixes).
2. **Switch to Mobile Viewport (`Ctrl + Shift + M` in DevTools, e.g. `375 x 812` — iPhone SE / 13 Mini):**
   - **Check for vanished features:** Ask *"Can every Desktop action still be performed on Mobile?"* (e.g., `Reset`, `Timer`, `Master Volume`, or drawer actions hidden behind `hidden md:flex`).
   - **Inspect horizontal toolbars / action bars:** At `375px` width, rows of 5–6 buttons easily clip the rightmost control unless wrapped (`flex-wrap`) or given padded horizontal scrolling.

---

## Skill 6: Audit Localization (i18n) & Async / Timeout Toasts

When an app provides a language switcher (e.g., `EN` <-> `VI`):
1. Look beyond the main screen. Trigger **secondary modals**, **error messages**, and especially **delayed/timeout notifications (toasts & upsell popups)** where hardcoded strings often hide.
2. Inspect `<html lang="...">`, `<title>`, meta tags, and `aria-label` attributes in DevTools to ensure they stay synchronized with the selected language.

---

## Skill 7: Write Actionable, Developer-Ready Bug Reports

Never send vague messages like *"Hey, that part looks broken."* A complete bug report that helps developers fix an issue in 5 minutes always contains **4 elements**:

1. **Concise Title + Severity (`Critical/High`, `Medium`, `Low`)**
2. **Steps to Reproduce:** Clear numbered steps `1 -> 2 -> 3` so anyone can reproduce the bug 100% of the time.
3. **Actual vs. Expected Behavior:** Explicitly describe what went wrong versus how it must behave.
4. **Technical Root-Cause & Hardening Fix:** Point to the missing `z-index`, missing `break-words`, unguarded URL query parser, missing `aria-hidden` / `inert`, or missing server validation.
