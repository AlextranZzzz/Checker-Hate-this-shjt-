# QA & Security Audit Report: FocusMix (`https://focusmix.pages.dev/`)

> **Overview:** FocusMix is a Next.js web application combining an Ambient Sound Mixer, Pomodoro Timer, To-do Tasks, Scratchpad Notes, and a full-screen Zen Mode.
> Strengths include a clean UI, reliable loading (`HTTP 200`) for all `.mp3` audio and `.webm`/`.webp` video assets, solid XSS escaping in Tasks/Notes, and smooth `localStorage` + URL state syncing.
> However, hands-on DevTools QA auditing uncovered **10 bugs ranging from High (Business Logic / Paywall Leak) to Medium & Low (UI/UX, Mobile, i18n, Accessibility, Network Hygiene)**.

---

## 1. Critical / High Severity

### 🔴 BUG-01: Client-Side Pro Paywall Bypass & Unstoppable "Ghost Audio" via Presets / URL Query
- **Severity:** **High (Business Logic & Core Experience)**
- **Steps to Reproduce:**
  1. Open `https://focusmix.pages.dev/` as a **Free** user (Pro not activated).
  2. Click the built-in **"Cozy Fireplace"** (or **"Morning Coffee Deadline"**) preset.
  3. Observe the URL change to `?heavy-rain=40&campfire=65&purr=35` (or `?rain=30&cafe=55&keyboard=35`) and the status badge show `3 sounds in harmony`.
  4. Turn off **"Campfire"** (the only Free-tier sound in the `Cozy Fireplace` preset).
- **Actual Result:**
  - Two default presets available to Free users activate **Pro-tier** sounds (`heavy-rain`, `purr`, `keyboard`).
  - Furthermore, passing any Pro sound ID directly in the URL query (e.g., `?purr=80&heavy-rain=70`) loads and plays the Pro `.mp3` files indefinitely **without the 15-second preview limit**.
  - **Worse (Ghost Audio bug):** Because the user is on the Free tier, the `Heavy Rain`, `Cat Purring`, and `Mechanical Keyboard` cards under `FocusMix Pro Library` remain locked (`PRO` + `Preview 15s` button) with **no volume slider and no off toggle**.
  - After turning off `Campfire`, every visible sound card on the page shows OFF (`0%`), yet the badge still reports `2 sounds in harmony` and heavy rain + cat purring keep playing in the background with no individual way to mute them (and on Mobile, where no `Reset` button exists, the user is completely stuck).
- **Expected Result:**
  - When loading sounds from a Preset or URL Query (`?soundId=vol`), enforce `isPro` validation:
    - Either restrict Free presets strictly to the 10 `Free Core Sounds` and strip/ignore Pro IDs from URL params for non-Pro users,
    - Or surface an active state with an off toggle / auto-stop after the 15-second preview.

---

## 2. UI, Mobile & State Sync Bugs (Medium)

### 🟠 BUG-02: "Sleep Timer" Popover Menu Occluded by Active Sound Card Below (`z-index` Stacking Context)
- **Severity:** **Medium (UI Overlap)**
- **Steps to Reproduce:**
  1. On Desktop, turn on **"Brown Noise"** (top-right card of the first row in `Free Core Sounds`, directly below the `Sleep Timer` control).
  2. Click **Sleep Timer** (clock icon on the right of the control bar) and select `15m`.
  3. Click **Sleep Timer (`14:59`)** again to reopen the menu (`15m`, `30m`, `60m`, `Off`).
- **Actual Result:**
  - The bottom of the dropdown menu (specifically the red **"Off"** button) is half-covered by the active **"Brown Noise"** card below it.
  - **Root Cause:** The `<section class="mb-9">` wrapping the Timer & Master Volume bar lacks `relative z-20` (or higher), so an active sound card beneath it (which creates a new stacking context via effects/transforms/opacity) renders above the popover.
- **Suggested Fix:** Add `relative z-20` to the `<section>` containing Focus Timer & Master Audio controls.

---

### 🟠 BUG-03: Long Unbroken Strings in `Workspace -> Tasks` Overflow Horizontally and Push Delete Button Off-Screen
- **Severity:** **Medium (UI Layout Overflow)**
- **Steps to Reproduce:**
  1. Click **Workspace** in the Header → switch to the **Tasks** tab.
  2. Enter a long string without spaces (e.g., a long URL or 80 consecutive `A` characters) and press `Enter`.
- **Actual Result:**
  - The text does not wrap and overflows past the right edge of the `Focus Suite` drawer, pushing the **Delete task** trash icon off-screen and triggering horizontal scroll.
- **Suggested Fix:** Add `break-words min-w-0 flex-1` (or `overflow-wrap: anywhere`) to the `<span>` displaying the task text.

---

### 🟠 BUG-04: Essential Mixer & Timer Controls Missing on Mobile Viewports (`< 768px`)
- **Severity:** **Medium (Mobile UX / Missing Functionality)**
- **Steps to Reproduce:**
  1. Open the app on a mobile viewport (e.g., `375x812`).
  2. Enable several sounds or click the `"Cozy Fireplace"` preset.
  3. Try to locate **Reset (Clear all sounds)**, **Sleep Timer**, or the **Master Volume** slider.
- **Actual Result:**
  - The Desktop control bar is completely hidden below `768px` (`md`).
  - The floating bottom bar (`Mobile quick controls`) only exposes 3 buttons: `Play`, `Timer`, and `Zen Mode`.
  - Mobile users have **no Reset/Clear mixer button** and **no Sleep Timer** anywhere (not even inside `Workspace` or `Zen Mode`). If a preset triggers hidden Pro audio (`BUG-01`), Mobile users have no way to stop the mixer other than manually editing the URL.
  - Additionally, the 3 mode tabs `Focus | Short Break | Long Break` float in the middle of the Mobile page without an accompanying digital timer display.
- **Suggested Fix:** Expose `Reset Mixer`, `Master Volume`, and `Sleep Timer` in the Mobile quick-control bar or inside the `Workspace` drawer.

---

### 🟠 BUG-05: `"Custom PRO"` Button Clipped in Zen Mode on Mobile
- **Severity:** **Low–Medium (Mobile UI Clipping)**
- **Steps to Reproduce:**
  1. On a Mobile viewport (`375px`), tap **Zen Mode** in the bottom bar.
  2. Inspect the scene selector bar at the bottom (`Dark | Rainy | Lounge | Midnight | Cat | Custom PRO`).
- **Actual Result:**
  - The rightmost `"Custom PRO"` button has half of its icon and label clipped because the row overflows `375px` without `flex-wrap` or padded horizontal scrolling.

---

### 🟠 BUG-06: Global `"Play Sound / Pause"` Button Desyncs When Dragging Volume Slider to `0%`
- **Severity:** **Low–Medium (State Sync Bug)**
- **Steps to Reproduce:**
  1. Turn on any sound (e.g., **"White Noise"** at `45%`). The global button switches from `Play Sound` to `Pause`.
  2. Drag the **"White Noise"** volume slider down to `0%`.
- **Actual Result:**
  - The `"White Noise"` card turns off, the URL resets to `/`, the badge reads `0 sounds in harmony`, and the `Reset` button disappears — **yet the global playback button stays stuck on `"Pause"`** even though no audio is playing.
- **Expected Result:** When the active sound count drops to `0`, global `isPlaying` state must reset to `false` (`"Play Sound"`).

---

## 3. Localization (i18n), Hydration & Accessibility (Low–Medium)

### 🟡 BUG-07: English–Vietnamese Localization (i18n) & `<html lang>` Desynchronization
- **Severity:** **Medium (Localization / SEO)**
- **4 Observed Issues:**
  1. **Hardcoded Vietnamese upsell toast while in English (`EN`) mode:**
     - With language set to `EN`, click `Preview 15s` on any Pro sound and wait 15 seconds.
     - The toast mixes Vietnamese and English: *"Thích âm thanh này? Mở khóa toàn bộ kho Pro trọn đời chỉ 49.000đ."* alongside English buttons `"Dismiss"` and `"✨ Unlock Pro"`.
  2. **Mismatch between `<html lang="en">` and Vietnamese Meta Tags:**
     - The default page sets `<html lang="en">` and renders English UI, while `<title>`, `<meta name="description">`, `og:title`, and `og:locale="vi_VN"` are entirely in Vietnamese. Switching to `VI` also leaves `<html lang="en">` unchanged.
  3. **Untranslated `aria-label` attributes when switched to Vietnamese (`VI`):**
     - Examples: `Switch language`, `Quick atmosphere presets`, `Focus timer and master volume`, `Toggle Tiếng ồn trắng`, `Tiếng ồn trắng volume`.
  4. **Duplicate brand name in subpage `<title>`:**
     - `/contact` renders `<title>Contact Us — FocusMix | FocusMix</title>`.

---

### 🟡 BUG-08: Pomodoro Timer on SEO Pages (`/focus/[slug]`) Displays Stale `50:00` Before Snapping to Saved Duration
- **Severity:** **Low–Medium (State Hydration Bug)**
- **Steps to Reproduce:**
  1. On the home page (`/`), change Focus duration from `50` minutes to `25` minutes.
  2. Navigate to an SEO landing page from the footer, e.g. `https://focusmix.pages.dev/focus/rain-sounds-for-studying`.
  3. Observe the right-hand Pomodoro card displaying `POMODORO 50m` and `50:00`, then click **"Start Timer"**.
- **Actual Result:**
  - Clicking **"Start Timer"** causes the clock to jump abruptly from `50:00` to `24:59` (the `25`-minute value saved in `localStorage`), while the header badge still reads `POMODORO 50m`.

---

### 🟡 BUG-09: Blurred Pro Analytics in `Stats` Modal Still Readable in DOM & Screen Readers
- **Severity:** **Low (Accessibility & Paywall Leak)**
- **Steps to Reproduce:**
  1. Open the **Stats** (`Focus Stats`) modal without Pro unlocked.
  2. Inspect the DOM tree or Accessibility Tree in DevTools.
- **Actual Result:**
  - `Longest Streak`, `LAST 7 DAYS`, and `12-WEEK DEEP WORK HEATMAP` are only visually obscured with CSS (`filter: blur`) without `aria-hidden="true"` or `inert`. Screen readers can read all 91 underlying data buttons through the Pro lock.

---

### 🟡 BUG-10: Premature Dummy VietQR Image Request (`FMPRO00000`) & Canonical Domain Mismatch
- **Severity:** **Low (Network / SEO Hygiene)**
- **Details:**
  1. Before any real order is initiated, the app fires a request to `https://img.vietqr.io/image/MB-2456987654-compact2.png?amount=49000&addInfo=FMPRO00000&accountName=PHAN+QUOC+LOC` with placeholder code `FMPRO00000`. The VietQR `<img>` should only render once the Pro modal is opened and a real `orderCode` is generated.
  2. `<link rel="canonical">` and `og:url` point to `https://focusmix.id.vn` instead of the active host `https://focusmix.pages.dev`.
  3. **Color Contrast (Lighthouse `96/100`):** Secondary text using `text-slate-500` (`#62748e`) on dark background (`#10151c`) yields a **3.84:1** contrast ratio (below WCAG AA minimum **4.5:1**); upgrade to `text-slate-400`.
