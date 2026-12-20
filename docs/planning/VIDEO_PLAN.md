# Cuackdra — Demo Video Plan

Storyboard for the investor video. Eight shots, roughly 90 seconds, plus an optional technical closer.

**Tone:** confident, specific, unhurried. Let the product do the work. Every claim on screen should be visibly true in the frame, because the audience is assumed to be technical.

---

## Preflight — do these before you record

These are the things that will ruin the take if they are wrong.

1. **Run against the real backend.** `lib/main.dart:34` defaults `MOCK` to `true`, so a plain `flutter run` shows fake data. Launch with:
   ```
   flutter run --dart-define=MOCK=false
   ```
   Then confirm in the frame that prices, stock and the product list match the database, not a fixture.

2. **Have the server running and the catalog seeded**, so the first load is not an empty state.

3. **Two windows on one screen.** For the live-update shot, put the **iOS Simulator and the Chrome admin panel side by side on the same display** and record the display with a single camera. One continuous take of both is far more convincing than a cut between two separately recorded screens.

4. **Reset state before the take.** Empty the cart, clear favorites, start with a clean order history. A messy account makes the story harder to follow.

5. **Have a second, unused demo account** in case you corrupt the state of the main one mid-take.

6. **Clean the device.** No notification banners, no personal apps in the app switcher, no real names in the profile screen. Use a seeded account, not a personal one.

---

## Shot list

### Shot 1 — Launch (0:00–0:05)

**On screen:** Splash screen, then the home screen resolving in.

**Voiceover:**
> "This is Cuackdra — a collectible rubber duck store, built with Flutter and a real-time Serverpod backend. Three things make it different, and I'll show you all three."

**Setup notes:** Enable Do Not Disturb before recording. Make sure the splash is not longer than about two seconds in the take, or trim it.

---

### Shot 2 — Home (0:05–0:12)

**On screen:** The curated home. Scroll one carousel slowly.

**Voiceover:**
> "Collectors buy these in series, so the home is curated rather than a flat list — featured pieces, series, and the things worth looking at twice."

**Setup notes:** Load the home fully before you start scrolling. A half-loaded skeleton on camera reads as "unfinished", not as "loading".

---

### Shot 3 — Search and filters (0:12–0:20)

**On screen:** Type a query, apply a category filter, land on results.

**Voiceover:**
> "Full-text search with filters, served by the backend — not a local list being filtered on the device."

**Setup notes:** Type slowly and deliberately. If the results update per keystroke, let one update land and pause on it; it shows the round trip.

---

### Shot 4 — The 3D viewer, on the product page (0:20–0:38) — the centrepiece

**On screen:** The product page. The model is auto-rotating. Then: drag to orbit it around, long-press to light up the highlight, tap reset.

**Voiceover:**
> "This is the core of the product. Every product page has a real-time 3D viewer, so you can inspect the piece before you buy it. It spins on its own, you drag to orbit it around, and press and hold to light up the detail — which is exactly what a collector does with a real one, tilting it toward the light to look at the paint. All of that interaction is real: quaternion camera math against your gesture, running on the device at sixty frames."

**On the model itself — say this, don't skip it:**
> "The model you're seeing is a placeholder asset we shipped for the demo — the stock Flutter duck. The viewer is model-agnostic; the next build attaches a model per product, with an upload path in the admin. So think of what you're looking at as the interaction, not the asset."

**Setup notes:**
- Let the auto-rotation run a couple of seconds *before* you touch it, so the viewer is clearly alive before you demonstrate control of it.
- Do the drag slowly and deliberately. A fast drag looks like a glitch; a slow one reads as "this is controllable".
- Land on a clean, readable angle at the end of the shot, then pause for a beat before cutting.
- If the model stutters on the device you are recording, record on a higher-end device. A 3D demo that drops frames undoes the whole pitch.

---

### Shot 5 — Favorites and cart (0:38–0:47)

**On screen:** Tap favorite, open the cart, adjust quantity.

**Voiceover:**
> "Favorites and the cart are server-side. A guest can browse and build a cart, and it follows them into an account when they sign in."

**Setup notes:** Show the quantity change actually reflecting in the order total. That is the moment that proves the cart is computed, not decorative.

---

### Shot 6 — Checkout, order, and Cuacks (0:47–1:00)

**On screen:** Checkout, place the order, then open the order and the profile to show the Cuacks balance.

**Voiceover:**
> "Checkout creates a real order on the server — in a single database transaction that snapshots the prices, clears the cart, and awards loyalty points. Every product carries a points value, and the server adds them to your balance. Those are Cuacks. They are earned on the server, in the same transaction that creates the order, so your balance can never drift from your order history."

**On payment — say this:**
> "One thing to be clear about: the payment method is recorded, but no gateway is integrated yet. That's the top of our build list."

**Setup notes:** Say that line plainly and move on. Naming the gap yourself is what makes the rest of the video believable — and the investor will find it in the code anyway.

---

### Shot 7 — Admin panel: change something (1:00–1:12)

**On screen:** Switch to the Chrome window with the admin panel. Open a product, change the price, save. Show the confirmation.

**Voiceover:**
> "The same catalog, managed from a separate web admin. Products, photos, publication state, and order management. No API calls, no database console — a merchandising team doesn't need one."

**Setup notes:** Have the admin panel already open and logged in before the take. Type the new price clearly enough to read on camera.

---

### Shot 8 — The storefront updates itself (1:12–1:22) — the payoff

**On screen:** Switch back to the simulator. The product page already shows the new price. No refresh, no pull-to-refresh gesture. Then, if you have time, edit the product's published state in admin and show the item appearing or disappearing in the app.

**Voiceover:**
> "No refresh. The admin posted a change to a server-push channel, and the app received it while we were looking at it. That's the difference between a store that answers when you ask, and a store that tells you when something changed."

**Setup notes:** This is the shot the whole video is built toward — do not cut before it. If you can only shoot one sequence well, shoot this one.

---

### Optional Shot 9 — Technical closer (1:22–1:35)

**On screen:** Split screen of the codebase, the test run, and the server console.

**Voiceover:**
> "Around twenty-six thousand lines of code across the app, the backend and the admin, plus nearly seven thousand lines of tests. Seventy-seven app tests, thirty-one admin, eighty-eight on the server. The order endpoint is where I'd start reading: prices come from the database, never from the client, and the whole order is one transaction."

**Setup notes:** Only include this if the video has an engineering audience. For a general investor audience it is noise.

---

## Do not show

These are real, and they are in the repository, which is exactly why they should not be in the video.

- **Database credentials or the `.env` / config files** used to connect the backend.
- **The admin session token or any credential embedded in the app bundle.**
- **JWT secrets or key material** from the server configuration.
- **The security audit itself.** `docs/Security.md` is an internal work document listing open findings. It is a strength that it exists, and it is not footage. If an investor asks about security, the honest answer is that the audit is done and here is what we are fixing.

**On the demo credentials:** the seeded login in the repository will be rotated and removed from the README before anything is published. Recording them is fine in the video; just be aware they are on screen.

---

## Technical notes

- **Run the app with `--dart-define=MOCK=false`.** This is the single most important line in this document. The app ships with mock data on by default, and a video recorded on mock data while narrating "real backend" is the one mistake that would undermine everything above it.
- **Record at 60fps**, or 30fps if the device can't hold 60. A stuttering 3D viewer is worse than a lower frame rate that is stable.
- **Shoot the display, not the device**, for the app-plus-admin shots. On a phone screen at arm's length, the admin panel and the simulator would both be too small to read.
- **Keep the voiceover slightly ahead of the action.** Investors skim; let them see the result a beat before you name it.
