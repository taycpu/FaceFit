# NeededAssets.md — FaceFit asset list with generation prompts

## Shared style block

Paste this block at the start of every prompt. It keeps all assets in one visual style.

> **STYLE:** Minimal flat vector illustration for a premium face-yoga iOS app.
> Warm editorial palette: cream background #fbf6ef, dark espresso brown #2b1e17,
> terracotta accent #c96a4f, muted earth tones (#7d5340, #d98f6f, #c98a63, #b4674c,
> #8a6a56, #a2453a). Soft rounded shapes, no gradients unless stated, no outlines,
> no text unless stated, generous negative space, calm and feminine but not childish.

---

## 1. App icon (required) — 1 image

**Size:** 1024×1024 PNG, no transparency, no rounded corners.

**Prompt:**
> [STYLE] iOS app icon, 1024x1024. An abstract minimal female face in profile or
> three-quarter view, built from a few soft overlapping organic shapes in
> terracotta #c96a4f, peach #d98f6f and espresso #2b1e17 on a cream #fbf6ef
> background. Centered, fills ~70% of the canvas. Flat vector, no text, no border,
> no gloss, square full-bleed background.

---

## 2. Area icons — 6 images

**Size:** 512×512 PNG. The app clips them into a circle, so keep the subject centered inside a circular safe zone.
Each icon: a circle filled with the tint color, a simple white (92% opacity) line-art glyph of the face area.

**Prompt template:**
> [STYLE] A flat circular badge icon, 512x512. Solid circle filled with {TINT}.
> Inside it, a simple minimal white line-art glyph of {SUBJECT}, stroke-style,
> centered, occupying ~55% of the circle. No text, no shadow, transparent
> background outside the circle.

| File | {TINT} | {SUBJECT} |
|---|---|---|
| `area-forehead` | #7d5340 | a smooth forehead with two eyebrows seen from the front |
| `area-eyes` | #d98f6f | a single open eye with a lash line |
| `area-cheeks` | #c98a63 | a cheek and cheekbone curve with two small blush dots |
| `area-jawline` | #b4674c | a jawline and chin contour seen from three-quarter view |
| `area-neck` | #8a6a56 | an elegant neck and collarbone line seen from the front |
| `area-lips` | #a2453a | a pair of softly closed lips |

---

## 3. Tab bar icons — 5 images

**Size:** 512×512 PNG, transparent background. Single solid color #2b1e17 (the app re-tints them, so one color only — export as template images).

**Prompt template:**
> [STYLE] A single flat glyph icon, 512x512, solid dark brown #2b1e17 on a
> transparent background. Geometric, rounded corners, even visual weight,
> centered, ~60% of canvas. No circle background, no text. Glyph: {GLYPH}.

| File | {GLYPH} |
|---|---|
| `tab-home` | a minimal house with a triangular roof |
| `tab-library` | a bookmark ribbon |
| `tab-explore` | two rotated diamonds side by side, one small and one large |
| `tab-dashboard` | two vertical bar-chart bars of different heights |
| `tab-categories` | a 2x2 grid of four dots |

---

## 4. Exercise illustrations — 6 images (per area, first pass)

**Size:** 1024×1024 PNG. Shown inside the large 262 pt player circle and as small row thumbnails.
One illustration per area covers all 6 exercises of that area. Per-exercise art (36 images) can come later.

**Prompt template:**
> [STYLE] A flat vector illustration of a woman doing a face-yoga exercise for
> the {AREA}, 1024x1024. Head and shoulders, three-quarter view, eyes calm or
> closed. Her hands {HANDS}. Skin in warm peach tones, background solid {TINT}.
> Soft rounded shapes, no outlines, no text.

| File | {AREA} | {HANDS} | {TINT} |
|---|---|---|---|
| `exercise-forehead` | forehead | rest flat on her forehead with fingertips smoothing outward toward the temples | #7d5340 |
| `exercise-eyes` | eye area | tap gently under her eyes with two fingertips | #d98f6f |
| `exercise-cheeks` | cheeks | press lightly on her cheekbones while she puffs her cheeks | #c98a63 |
| `exercise-jawline` | jawline | massage the jaw muscles with circular knuckle motion | #b4674c |
| `exercise-neck` | neck | sweep upward along the sides of her stretched neck, chin tilted up | #8a6a56 |
| `exercise-lips` | lips and mouth area | frame her puckered lips with an index finger on each corner | #a2453a |

---

## 5. Featured routine covers — 8 images (optional)

**Size:** 1024×1024 PNG.

**Prompt template:**
> [STYLE] A flat vector cover illustration for a face-yoga routine named
> "{NAME}", 1024x1024. Mood: {MOOD}. Abstract composition of soft organic
> shapes with a small minimal female face element. Background {TINT}. No text.

| File | {NAME} | {MOOD} | {TINT} |
|---|---|---|---|
| `routine-morning-lift` | Morning Lift | fresh sunrise energy, a rising sun arc | #c98a63 |
| `routine-full-face` | Full Face | complete and balanced, concentric shapes around a face | #7d5340 |
| `routine-depuff` | Depuff | cool calm morning, soft water-drop shapes | #d98f6f |
| `routine-jaw-unclench` | Jaw Unclench | tension releasing, loosening knot shapes | #b4674c |
| `routine-evening-wind-down` | Wind Down | dusky evening calm, a moon crescent | #8a6a56 |
| `routine-desk-reset` | Desk Reset | quick discreet break, a small desk plant silhouette | #a2453a |
| `routine-glow-boost` | Glow Boost | radiant warmth, subtle rays around a cheek | #c98a63 |
| `routine-smile-lines` | Smile Lines | gentle smile, soft parenthesis curves around lips | #a2453a |

---

## 6. Paywall images — 3 images

**Size:** 512×512 PNG. Shown as three 74 pt circles in a row on the terracotta paywall gradient.

**Prompt template:**
> [STYLE] A flat circular illustration, 512x512, full-bleed circle. {SUBJECT}.
> Rich warm tones that stand out on a terracotta gradient background
> (#c4785a to #7d3f2c). No text, transparent outside the circle.

| File | {SUBJECT} |
|---|---|
| `paywall-1` | a serene female face with closed eyes, deep espresso background #5e3527 |
| `paywall-2` | two hands gently sweeping up a cheek, peach background #d98f6f |
| `paywall-3` | a glowing face with small radiance marks, brown background #8a5a44 |

---

## 7. Home hero illustration — 1 image (optional)

Replaces the decorative circle cluster on the home screen.

**Size:** 1200×400 PNG, transparent background.

**Prompt:**
> [STYLE] A wide decorative horizontal composition, 1200x400, transparent
> background. A loose row of 8–10 soft circles and organic blobs of different
> sizes in the palette colors (#7d5340, #d98f6f, #5e4034, #e0c3a6, #8a4f45,
> #8a5a44, #f0b8a4, #b4674c, #a97e8e, #cbb8a4), slightly overlapping, gentle
> vertical offsets, like a warm abstract garland. No text.

---

## 8. Profile avatar placeholder — 1 image (optional)

**Size:** 256×256 PNG.

**Prompt:**
> [STYLE] A flat circular avatar placeholder, 256x256. A minimal abstract
> female head-and-shoulders silhouette in espresso #2b1e17 on a warm sand
> #e0d0bd circle. No facial features, no text, transparent outside the circle.

---

## Not needed as generated images

- **Search icon, player controls (play, pause, next, previous), more "⋯" button:** use SF Symbols (`magnifyingglass`, `play.fill`, `pause.fill`, `forward.fill`, `backward.fill`, `ellipsis`). No art needed.
- **Library bookmark:** already an SF Symbol.
- **GlowGauge, progress ring:** drawn in code. Keep.

## Export checklist

- PNG, sRGB.
- Transparent background where the table says so.
- Tab icons: single color, they must work as template images.
- App icon: opaque, square, no alpha channel.
- Naming: use the `File` column, add `@2x`/`@3x` only if you skip 1024 masters.
