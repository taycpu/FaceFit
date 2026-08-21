# FaceFit — Product Requirements Document

**Version:** 1.0 · **Date:** 2026-08-21 · **Platform:** iOS (SwiftUI) · **Status:** MVP implemented

---

## 1. Overview

FaceFit is a face-yoga app for iOS. It gives users short, guided facial exercise
routines that target six face areas: forehead, eyes, cheeks, jawline, neck, and lips.
Users play a routine with a step timer, track completed sessions, and save favorites.
The app is fully offline: all content is generated on device and all user data lives
in `UserDefaults`. Revenue comes from a subscription paywall.

### Problem

People who want non-invasive facial toning have two options: expensive facialists or
scattered free videos with no structure. FaceFit packages face yoga into short,
structured, trackable routines — "Feel great with just 5 minutes a day."

### Target user

Adults (primary persona: women 25–55) interested in natural skincare and facial
fitness, who want quick daily routines without equipment or appointments.

---

## 2. Goals

| Goal | Metric |
|---|---|
| Daily habit formation | Sessions completed per user per week |
| Session completion | % of started routines that reach the finish |
| Conversion | Paywall view → subscription rate |
| Retention | D7 / D30 return rate |

### Non-goals (this version)

- No accounts, sync, or backend. All data is local.
- No video content. Exercises are timed steps with names and illustrations.
- No AI face analysis or progress photos.
- No Android or web version.

---

## 3. Content model

- **Areas (6):** Forehead, Eyes, Cheeks, Jawline, Neck, Lips. Each has an id, name,
  two-letter code, and tint color.
- **Exercises:** 6 named exercises per area (36 total), each with a base duration of
  30 or 60 seconds.
- **Routines (38 total):**
  - 8 **featured** routines (Morning Lift, Full Face, Depuff, Jaw Unclench,
    Wind Down, Desk Reset, Glow Boost, Smile Lines), each with a description,
    a primary area, and 5–12 exercises mixed across areas.
  - 5 **area routines** per area (30 total), generated from that area's exercise pool.
- A routine's advertised minutes always equal the sum of its exercise durations.
- All content is defined in code (`RoutineCatalog`). No remote content.

---

## 4. Features

### 4.1 Navigation

Five tabs: **Home, Explore, Categories, Dashboard, Library.** A custom tab bar shows
on the five root screens and hides on Area List, Routine Detail, and Player. Push
navigation uses an internal stack with a back button.

### 4.2 Home

- Date header and weekday title.
- Session counter chip and a paywall entry button.
- Featured routine card.
- Search entry.
- "Browse by area" grid (6 area tiles → Area List).
- "Today's picks" (Morning Lift, Depuff).

### 4.3 Explore

- Search across all routine names (case-insensitive substring match, first 12
  results shown, with a result count).
- Recommended (Full Face, Wind Down) and Quick & Easy (Desk Reset, Jaw Unclench)
  sections.

### 4.4 Categories

Eight browsable categories (Depuffing, Glow Boost, Jaw Tension, Smile Lines,
Morning, Evening, At the Desk, Full Face), each opening its routine.

### 4.5 Area List

All routines for one area, tinted with the area color, each opening Routine Detail.

### 4.6 Routine Detail

- Name, minute count, description, and exercise list.
- Per-exercise duration adjustment: ±15-second steps, clamped to 15–180 seconds.
  Custom durations persist per routine + exercise.
- Favorite toggle.
- Start button → Player.

### 4.7 Player

- Full-screen step player with a large illustration circle (262 pt), exercise name,
  and countdown.
- A 1-second timer drives the countdown. When a step reaches zero, the player
  auto-advances to the next exercise.
- Controls: play/pause, previous, next. Leaving the player pauses it.
- Finishing the last exercise records a history entry, increments the session
  count, and navigates to the Dashboard.

### 4.8 Dashboard

Two sub-tabs:

- **Stats:** Glow gauge (`min(100, sessions × 14)` percent), streak label, and total
  minutes label.
- **History:** Completed sessions, newest first, with routine name, minutes, and
  area code.

### 4.9 Library

Favorited routines, saved across launches.

### 4.10 Paywall

- Opened from Home; modal with a close button.
- Terracotta gradient, benefit list, and three illustration circles.
- Plans: Yearly (£24.99/mo, "MOST POPULAR", strikethrough £99.99) and Monthly
  (£99.99/mo). Restore Purchases link.
- **Not implemented yet:** StoreKit purchase flow, receipt validation, and content
  gating. The paywall is currently visual only; no feature is locked behind it.

---

## 5. Data & persistence

All state persists in `UserDefaults`:

| Key | Data |
|---|---|
| `favorites` | Favorited routine ids |
| `customDurations` | Per-exercise duration overrides (`routineId:index` → seconds) |
| `history` | Completed sessions (JSON-encoded) |
| `sessionsDone` | Total completed session count |

No network calls, no analytics SDK, no crash reporting (yet).

---

## 6. Design

- Warm editorial palette: cream `#fbf6ef` background, espresso `#2b1e17` text,
  terracotta `#c96a4f` accent, muted earth tones per area.
- Custom design system (`Theme`) with sans + mono type styles and reusable
  components: TabBar, GlowGauge, AreaTile, RoutineCard, SectionHeader.
- Illustration set specified in `NeededAssets.md` (app icon, 6 area icons, 5 tab
  icons, 6 exercise illustrations, 8 routine covers, 3 paywall images). Assets are
  not yet generated; the UI currently uses colored placeholder shapes.

---

## 7. Open items / next steps

1. **Monetization:** wire StoreKit 2, define which content is free vs. premium, and
   gate it. Decide real pricing (current £24.99/mo-billed-yearly copy is placeholder
   and internally inconsistent with the £99.99 monthly plan).
2. **Assets:** generate and import the illustration set from `NeededAssets.md`.
3. **Streak logic:** `streakLabel` currently shows the session count as "N days";
   real streaks need per-day tracking.
4. **Onboarding:** no first-run flow exists.
5. **Notifications:** daily reminder would support the habit goal.
6. **App Store readiness:** health/beauty claims review, privacy manifest
   (trivial — no data leaves the device).
