# NeededAssets.md — FaceFit asset list with generation prompts

**Status (2026-08-21): complete.** All assets are generated and imported (source
PNGs in `GeneratedAssets/`, imported copies in `FaceFit/Assets.xcassets/`).

## Shared style block

Paste this block at the start of every prompt. It keeps all assets in one visual style.

> **STYLE:** Minimal flat vector illustration for a premium face-yoga iOS app.
> Warm editorial palette: cream background #fbf6ef, dark espresso brown #2b1e17,
> terracotta accent #c96a4f, muted earth tones (#7d5340, #d98f6f, #c98a63, #b4674c,
> #8a6a56, #a2453a). Soft rounded shapes, no gradients unless stated, no outlines,
> no text unless stated, generous negative space, calm and feminine but not childish.

---

## Area routine thumbnails — 30 images (complete)

**Problem:** `RoutineCatalog.card(for:)` gives a thumbnail only to the 8 featured
routines. The 30 generated area routines fall back to `area.icon`, so every row in
an area shows the same picture.

**Where they appear in the app:**

- `FaceFit/Screens/AreaListView.swift` — the routine rows of one area (the screen
  in the report), 34 pt circle, `RoutineRow`.
- `FaceFit/DesignSystem/Components/RoutineCard.swift` — `RoutineRow` (circle) and
  `RoutineCard` (large card). Used by `ExploreView`, `LibraryView`, `HomeView`.
- `FaceFit/Screens/CategoriesView.swift` — category tiles.

**Code change after import:** in `RoutineCatalog.card(for:)` replace
`let image = featured[id] != nil ? "routine-\(id)" : a.icon` with
`let image = "routine-\(id)"`. The generated ids are `<area>-1` ... `<area>-5`, so
the file names below match `routine-\(id)` with no other change.

**Size:** 1024×1024 PNG, solid background (the image is clipped to a circle in
`RoutineRow`; keep the subject centred and inside the middle 70 %).

**Prompt template:**
> [STYLE] A flat vector illustration for the face-yoga routine "{NAME}",
> 1024x1024. Head and shoulders of a woman, three-quarter view, eyes calm or
> closed, {ACTION}. Skin in warm peach tones, background solid {TINT}. Centred
> subject inside the middle 70 percent of the frame, soft rounded shapes, no
> outlines, no text.

### Forehead — tint #7d5340

| File | {NAME} | {ACTION} |
|---|---|---|
| `routine-forehead-1` | Brow Wake-Up | eyebrows raised high, eyes wide open, hands relaxed |
| `routine-forehead-2` | Frown Line Release | two fingertips holding the inner brows apart, forehead calm |
| `routine-forehead-3` | Smooth & Sweep | one flat hand sweeping up the forehead from brow to hairline |
| `routine-forehead-4` | Tension Melt | both palms resting on the temples, eyes closed |
| `routine-forehead-5` | Complete Forehead | fingertips flat across the whole forehead, smoothing outward to both temples |

### Eyes — tint #d98f6f

| File | {NAME} | {ACTION} |
|---|---|---|
| `routine-eyes-1` | Bright Eyes | two fingertips tapping under open, bright eyes |
| `routine-eyes-2` | Screen Strain Relief | eyes squeezed softly shut, hands resting on the cheeks |
| `routine-eyes-3` | Crow's Feet Care | two fingertips smoothing the outer eye corners toward the temples |
| `routine-eyes-4` | Morning Depuff | fingertips tapping along the under-eye and cheekbone line, small drop shapes for lymph flow |
| `routine-eyes-5` | Complete Eyes | one fingertip tracing a full soft circle around one closed eye |

### Cheeks — tint #c98a63

| File | {NAME} | {ACTION} |
|---|---|---|
| `routine-cheeks-1` | Cheek Sculpt | fingertips lifting both cheeks upward while she smiles softly |
| `routine-cheeks-2` | Apple Lift | fingertips pressing on the round apples of the cheeks, lifting them |
| `routine-cheeks-3` | Circulation Boost | one cheek puffed with air mid-roll, lips sealed |
| `routine-cheeks-4` | Soft Release | fingers pressing lightly along the tops of the cheekbones, face relaxed |
| `routine-cheeks-5` | Complete Cheeks | both cheeks puffed full of air, lips sealed, hands framing the face |

### Jawline — tint #b4674c

| File | {NAME} | {ACTION} |
|---|---|---|
| `routine-jawline-1` | Quick Unclench | knuckles massaging the jaw muscles in a circular motion |
| `routine-jawline-2` | Jaw Definition | chin tilted up, lower lip pushed slightly over the upper lip |
| `routine-jawline-3` | Stress Melt | mouth open wide, tongue out, eyes closed in a long exhale |
| `routine-jawline-4` | Tension Reset | jaw shifted gently to one side, one finger tracing the jawline |
| `routine-jawline-5` | Complete Jawline | jaw hanging softly open, both palms resting on the sides of the face |

### Neck — tint #8a6a56

| File | {NAME} | {ACTION} |
|---|---|---|
| `routine-neck-1` | Neck Melt | head tilted to one shoulder, the opposite hand smoothing the side of the neck |
| `routine-neck-2` | Tech Neck Fix | chin tucked straight back, posture tall, two fingers on the chin |
| `routine-neck-3` | Firm & Lift | lower lip and jaw jutting forward, chin raised, neck cords softly visible |
| `routine-neck-4` | Lymph Flow | fingertips pressing along the collarbone, small drop shapes for lymph flow |
| `routine-neck-5` | Complete Neck | head tilted back, chin up, one hand sweeping up the stretched neck |

### Lips — tint #a2453a

| File | {NAME} | {ACTION} |
|---|---|---|
| `routine-lips-1` | Lip Tone-Up | lips puckered forward, an index finger at each mouth corner |
| `routine-lips-2` | Smile Line Softener | two fingertips smoothing the folds from nose to mouth corners |
| `routine-lips-3` | Corner Lift & Hold | fingertips lifting both corners of the mouth upward |
| `routine-lips-4` | Mouth Mobility | mouth forming a tall round O shape |
| `routine-lips-5` | Complete Lips | lips rolled inward over the teeth, gently pressed, fingertips at the corners |

---

## Not needed as generated images

- **Search icon, player controls, "⋯" button, bookmark:** SF Symbols or drawn in code. Keep.
- **GlowGauge, progress ring:** drawn in code. Keep.
- **Quiz and reminder onboarding pages:** stay text-and-control only.

## Export checklist

- PNG, sRGB.
- Transparent background where the table says so.
- Naming: use the `File` column, add `@2x`/`@3x` only if you skip 1024 masters.
