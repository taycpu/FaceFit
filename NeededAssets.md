# NeededAssets.md — FaceFit asset list with generation prompts

**Status (2026-08-21):** The full first-pass set (31 images) is generated and imported:
app icon, 6 area icons, 5 tab icons, 6 per-area exercise illustrations, 8 routine
covers, 3 paywall images, home hero, avatar placeholder. Source PNGs live in
`GeneratedAssets/`, imported copies in `FaceFit/Assets.xcassets/`. This file now
lists only what is still needed.

## Shared style block

Paste this block at the start of every prompt. It keeps all assets in one visual style.

> **STYLE:** Minimal flat vector illustration for a premium face-yoga iOS app.
> Warm editorial palette: cream background #fbf6ef, dark espresso brown #2b1e17,
> terracotta accent #c96a4f, muted earth tones (#7d5340, #d98f6f, #c98a63, #b4674c,
> #8a6a56, #a2453a). Soft rounded shapes, no gradients unless stated, no outlines,
> no text unless stated, generous negative space, calm and feminine but not childish.

---

## 1. Onboarding illustrations — 2 images

The onboarding intro pages (`OnboardingView.swift`, pages 1–2) are text-only.
One illustration per page, shown above the title.

**Size:** 1024×1024 PNG, transparent background.

**Prompt template:**
> [STYLE] A flat vector illustration, 1024x1024, transparent background.
> {SCENE}. Centered composition, soft rounded shapes, no text.

| File | {SCENE} |
|---|---|
| `onboarding-1` | A serene woman's face with closed eyes surrounded by a loose ring of small soft shapes (sun arc, leaf, water drop) in the palette colors — the "5 minutes a day" promise |
| `onboarding-2` | Three small vignettes in a gentle diagonal row: a routine card, a circular countdown ring, a rising bar chart — pick, play, track |

Code change needed: add the two `Image` views to the intro pages after import.

---

## 2. Per-exercise illustrations — 36 images (second pass)

The player currently shows one shared illustration per area (`exercise-{area}`).
Per-exercise art replaces it. One image per exercise, same composition rules as
the per-area set: head and shoulders, three-quarter view, eyes calm or closed,
skin in warm peach tones, background solid area tint.

**Size:** 1024×1024 PNG.

**Prompt template:**
> [STYLE] A flat vector illustration of a woman doing the face-yoga exercise
> "{NAME}", 1024x1024. Head and shoulders, three-quarter view, eyes calm or
> closed. {ACTION}. Skin in warm peach tones, background solid {TINT}. Soft
> rounded shapes, no outlines, no text.

### Forehead — tint #7d5340

| File | {NAME} | {ACTION} |
|---|---|---|
| `ex-forehead-1` | Brow Smoother | Her fingertips rest flat on her forehead and smooth outward toward the temples |
| `ex-forehead-2` | Third Eye Press | Two middle fingertips press gently between her eyebrows |
| `ex-forehead-3` | Temple Lift | Her palms rest on her temples and lift slightly upward |
| `ex-forehead-4` | Forehead Sweep | One hand sweeps up the forehead from brow to hairline |
| `ex-forehead-5` | Surprise Brows | Her eyebrows raise high, eyes wide, hands relaxed at her jaw |
| `ex-forehead-6` | Frown Release | Her fingertips hold the inner brows apart while she relaxes a frown |

### Eyes — tint #d98f6f

| File | {NAME} | {ACTION} |
|---|---|---|
| `ex-eyes-1` | Eye Circles | One fingertip traces a soft circle around her closed eye |
| `ex-eyes-2` | Lower Lid Lift | Her lower lids squint upward while her fingers rest at the outer corners |
| `ex-eyes-3` | Outer Corner Smoother | Two fingertips smooth the outer eye corners toward the temples |
| `ex-eyes-4` | Blink Release | Her eyes squeeze softly shut, hands resting on her cheeks |
| `ex-eyes-5` | Under-Eye Tap | Two fingertips tap gently under her eyes |
| `ex-eyes-6` | Wide Gaze Hold | Her eyes open wide and look up, hands folded under her chin |

### Cheeks — tint #c98a63

| File | {NAME} | {ACTION} |
|---|---|---|
| `ex-cheeks-1` | Cheek Lift | Her fingertips lift her cheeks upward toward her eyes while she smiles softly |
| `ex-cheeks-2` | Fish Face | Her cheeks suck in and lips pucker into a fish face |
| `ex-cheeks-3` | Puff & Hold | Her cheeks puff full of air, lips sealed, hands framing her face |
| `ex-cheeks-4` | Smile Smoother | Her fingertips smooth outward from the corners of a closed smile |
| `ex-cheeks-5` | Cheekbone Press | Her fingers press lightly along the tops of her cheekbones |
| `ex-cheeks-6` | Air Roll | One cheek puffs with air, mid-roll, lips sealed |

### Jawline — tint #b4674c

| File | {NAME} | {ACTION} |
|---|---|---|
| `ex-jawline-1` | Jaw Release | Her jaw hangs softly open while her palms rest on the sides of her face |
| `ex-jawline-2` | Chin Lift | Her chin tilts up, lower lip pushed slightly over the upper |
| `ex-jawline-3` | Lion's Breath | Her mouth opens wide, tongue out, eyes closed in exhale |
| `ex-jawline-4` | Tongue Press | Her lips are closed and cheeks slightly tense, tongue pressed to the roof of the mouth |
| `ex-jawline-5` | Jaw Glide | Her jaw shifts gently to one side, one finger tracing the jawline |
| `ex-jawline-6` | Masseter Massage | Her knuckles massage the jaw muscles in circular motion |

### Neck — tint #8a6a56

| File | {NAME} | {ACTION} |
|---|---|---|
| `ex-neck-1` | Neck Stretch | Her head tilts back, chin up, one hand sweeping up her stretched neck |
| `ex-neck-2` | Platysma Lift | Her lower lip and jaw jut forward, neck cords softly visible, chin raised |
| `ex-neck-3` | Chin Tuck | Her chin tucks straight back, posture tall, two fingers on her chin |
| `ex-neck-4` | Collar Press | Her fingertips press lightly along her collarbone |
| `ex-neck-5` | Side Tilt | Her head tilts to one shoulder, opposite hand smoothing the neck side |
| `ex-neck-6` | Swan Reach | Her neck extends long and diagonal like a swan, chin leading upward |

### Lips — tint #a2453a

| File | {NAME} | {ACTION} |
|---|---|---|
| `ex-lips-1` | Lip Pucker | Her lips pucker forward, an index finger at each mouth corner |
| `ex-lips-2` | Smile Stretch | Her closed smile stretches wide, fingertips at the corners |
| `ex-lips-3` | O-E Stretch | Her mouth forms a tall round O shape |
| `ex-lips-4` | Nasolabial Smoother | Two fingertips smooth the folds from nose to mouth corners |
| `ex-lips-5` | Lip Roll | Her lips roll inward over her teeth, gently pressed |
| `ex-lips-6` | Corner Lift | Her fingertips lift the corners of her mouth upward |

Code change needed: `PlayerView` maps `Exercise` to `Areas.area(...).exerciseImage`
(one image per area). Switch it to a per-exercise lookup after import. The `pool`
order in `RoutineCatalog.swift` defines index 1–6 per area.

---

## Not needed as generated images

- **Search icon, player controls, "⋯" button, bookmark:** SF Symbols or drawn in code. Keep.
- **GlowGauge, progress ring:** drawn in code. Keep.
- **Quiz and reminder onboarding pages:** stay text-and-control only.

## Export checklist

- PNG, sRGB.
- Transparent background where the table says so.
- Naming: use the `File` column, add `@2x`/`@3x` only if you skip 1024 masters.
