# Basic Web App QA & Bug Hunting Guide (DevTools Defense & Audit)

> This guide distills **7 field-tested skills** for auditing and hardening any web app—especially AI-generated ("vibe-coded") apps—against DevTools-inspectable flaws, using real bugs caught on **FocusMix (`https://focusmix.pages.dev/`)** as concrete examples.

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
   - Filter by `Fetch/XHR`, `Img`, and `Media`: look for `4xx`/`5xx` responses, premature API calls before user action, or unauthenticated payload leaks.
   - *Real example on FocusMix:* Inspecting `Network -> Img` immediately caught the app auto-fetching a payment QR code image with a dummy order code `FMPRO00000` (`BUG-10`), and clicking a free preset revealed `Network -> Media` silently downloading Pro-tier `/sounds/heavy-rain.mp3` and `/sounds/cat-purring.mp3` (`BUG-01`).
3. **`Application` Tab (`Local Storage` / `Session Storage` / `Cookies`):**
   - Client-heavy or vibe-coded apps often persist critical state (`isPro`, `tasks`, `timerSettings`, `streak`) in `localStorage`.
   - **How to audit:** Open `Application -> Local Storage`, change settings, press `F5` (Reload), or navigate to a subpage (such as `/focus/rain-sounds-for-studying`) to verify whether the page reads persisted state cleanly on mount without flicker or mismatch.
   - *Real example on FocusMix:* Changing Focus duration on the home page to `25` minutes saved it to `localStorage`, but visiting `/focus/rain-sounds-for-studying` still rendered `50:00` until clicking `Start Timer`, when it snapped to `24:59` (`BUG-08` — initial state/hydration sync bug).

---

## Skill 2: Audit State Synchronization & Multi-Path Transitions

A classic flaw in vibe-coded apps is **multiple UI paths mutating the same state, where developers only wire up Path A and forget Path B**.

- **Testing principle:** Whenever a feature can be controlled in multiple ways (e.g., toggle switch, volume slider, preset button, URL query params), **enable it via Path A and disable it via Path B**.
- *Real example 1 on FocusMix (`BUG-06`):*
  - Turn on a sound via the **toggle switch** → master button switches to `"Pause"`.
  - Turn that sound off by **dragging its volume slider to `0%`** → the sound card turns off, but the master button fails to sync and stays stuck on `"Pause"`.
- *Real example 2 on FocusMix (`BUG-01`):*
  - Activate audio via the **`"Cozy Fireplace"` preset** → the app loads two Pro-tier sounds (`heavy-rain`, `purr`).
  - Because the user is on the Free tier, the Pro sound cards below stay locked with no off toggle → creating **"Ghost Audio"** playing in the background with no per-track way to stop it.

---

## Skill 3: Harden Against Client-Side Paywall & Access-Control Leaks

In client-heavy web apps, whenever features are gated behind **Pro / VIP** or paid tiers, audit these 3 attack/leak vectors so developers can move enforcement to the server:

1. **URL Query / Parameter Tampering:**
   - If the app shares state via URL parameters (e.g., `?brown=60`), test passing Pro feature IDs directly in the address bar (e.g., `?purr=80&heavy-rain=70`). If the parser reads URL params without checking `if (!isPro) return;` (and without server-side asset gating), the paywall fails (`BUG-01`).
2. **Blurred / Hidden DOM Data Leaks (CSS Blur Paywall):**
   - Many apps gate analytics or premium content by overlaying CSS blur (`backdrop-blur` or `filter: blur(8px)`).
   - Inspect `Elements` and the **Accessibility Tree** in DevTools to verify whether real data is rendered in plain DOM nodes underneath the blur and whether `Tab` navigation or Screen Readers can read right through the gate (`BUG-09`).
3. **`localStorage` / Client Flag Trust:**
   - Check whether entitlement relies solely on a mutable client flag like `focusmix_pro = "true"` in `localStorage` without server verification or signed tokens.

---

## Skill 4: Inject Boundary Values & Edge Cases Into Every Input

Never test only "happy" inputs like `"Study 25 mins"`. Run every `<input>`, `<textarea>`, and numeric field through this **5-vector boundary suite**:

| Test Category | Sample Input | Audit Goal | FocusMix Result |
| :--- | :--- | :--- | :--- |
| **1. Empty / Whitespace** | `""` or `"     "` | Ensure blank/meaningless items cannot be created | Pass (App blocks empty task creation) |
| **2. Zero / Negative / Overflow** | `0`, `-50`, `999999`, `abc` | Catch `NaN:NaN` displays or negative countdowns | Pass (App clamps values to `1–180` mins) |
| **3. Long Unbroken String** | `AAAA...` (80–100 chars with no spaces) | Verify CSS `word-break` / `overflow-wrap`. Prevents container overflow pushing Delete buttons off-screen | **Caught `BUG-03`** (Text overflowed drawer, pushing the delete trash button off-screen) |
| **4. Special Chars / Emoji / HTML (XSS)** | `<script>alert(1)</script> & " ' 🚀` | Verify HTML escaping and prevent stored/reflected XSS | Pass (React/Next.js escapes safely) |
| **5. Rapid Click / Spam** | Rapidly click `Start/Pause` or `Preview 15s` 10 times | Catch stacked `setInterval` timers or duplicate requests | Pass |

---

## Skill 5: Catch `z-index` Overlaps & Mobile (`375px`) Regressions

AI-built layouts often look polished on wide Desktop screens (`1440px`), yet break or lose controls in two predictable scenarios:

1. **Opening Popovers / Dropdowns Above Active Elements (`z-index` Stacking Context):**
   - Activate cards located directly beneath a dropdown trigger, then open the dropdown to verify nothing overlaps it.
   - *Real example on FocusMix (`BUG-02`):* Activating `"Brown Noise"` and opening the `"Sleep Timer"` menu above it caused the `"Brown Noise"` card to cover the red `"Off"` button in the dropdown.
2. **Switch to Mobile Viewport (`Ctrl + Shift + M` in DevTools, e.g. `375 x 812` — iPhone SE / 13 Mini):**
   - **Check for vanished features:** Don't just judge aesthetics—ask: *"Can every Desktop action still be performed on Mobile?"* → Immediately caught that **Sleep Timer**, **Master Volume**, and **Reset Mixer** completely disappeared on Mobile (`BUG-04`).
   - **Inspect horizontal toolbars / scene bars:** At `375px` width, rows of 5–6 buttons easily clip the rightmost control → caught `"Custom PRO"` in Zen Mode being sliced in half (`BUG-05`).

---

## Skill 6: Audit Localization (i18n) & Async / Timeout Toasts

When an app provides a language switcher (e.g., `EN` <-> `VI`):
1. Look beyond the main screen. Trigger **secondary modals**, **error messages**, and especially **delayed/timeout notifications (toasts & upsell popups)**.
   - *Real example on FocusMix (`BUG-07`):* While set to English (`EN`), waiting for the 15-second Pro preview to expire triggered a hardcoded Vietnamese popup: *"Thích âm thanh này? Mở khóa toàn bộ kho Pro trọn đời chỉ 49.000đ."*
2. Inspect `<html lang="...">`, `<title>`, and `aria-label` attributes in DevTools to ensure they stay synchronized with the selected language.

---

## Skill 7: Write Actionable, Developer-Ready Bug Reports

Never send vague messages like *"Hey, that part looks broken."* A complete bug report that helps developers fix an issue in 5 minutes always contains **4 elements**:

1. **Concise Title + Severity:**
   - `High/Critical`: Breaks core functionality, locks up the app, leaks data, or allows payment/access-control bypass.
   - `Medium`: Secondary feature malfunction, UI overlap, or missing controls on Mobile.
   - `Low`: Minor visual polish, untranslated strings, contrast ratios, or SEO metadata mismatches.
2. **Steps to Reproduce:** Clear numbered steps `1 -> 2 -> 3` so anyone can reproduce the bug 100% of the time.
3. **Actual vs. Expected Behavior:** Explicitly describe what went wrong versus how it must behave.
4. **Technical Root-Cause Hint (if known):** Point to the missing `z-index`, missing `break-words`, unguarded URL query parser, or missing `aria-hidden` / server validation.
