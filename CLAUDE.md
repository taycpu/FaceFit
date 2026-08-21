# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

FaceFit is a fully offline SwiftUI face-yoga app for iOS 17+. Single app target, no dependencies, no backend, no test target. All content is generated in code; all user data lives in `UserDefaults`. See `PRD.md` for the full product spec and open items (StoreKit is not wired; the paywall is visual only).

## Build & run

Prefer the XcodeBuildMCP tools (`build_sim`, `build_run_sim`, etc.) when available. CLI equivalent:

```sh
xcodebuild -project FaceFit.xcodeproj -scheme FaceFit \
  -destination 'platform=iOS Simulator,name=iPhone 16' build
```

There are no tests and no linter configured.

**Adding a Swift file:** `project.pbxproj` uses explicit, hand-authored file references (ids like `FACE000000000000000000NN`) — not filesystem-synchronized groups. A new file must be registered in the pbxproj (PBXFileReference, PBXBuildFile, group child, Sources phase) or it will not compile.

## Architecture

Single `@MainActor ObservableObject` store, no SwiftUI NavigationStack, no per-screen view models.

- `FaceFit/State/AppStore.swift` — the one source of truth. Owns navigation (a hand-rolled `Screen` enum + private `navStack`; `go(_:)` / `openArea` / `openRoutine` / `back()`), the player state machine (a 1 s `Timer` drives `tick()`, which counts down each exercise, inserts rest steps, and calls `finish()` to record history), search, favorites, per-exercise custom durations, and derived labels (streak, glow %, weekly minutes). All mutations that must persist call through `Persistence` immediately.
- `FaceFit/State/Persistence.swift` — thin `UserDefaults` wrapper. Keys: `favorites`, `customDurations`, `history`, `sessionsDone`, plus onboarding/goal/reminder keys.
- `FaceFit/Models/RoutineCatalog.swift` — the entire content catalog, generated in code: 6 areas × 6 exercises, 8 featured routines + 5 generated routines per area (38 total). Routine minutes are derived from exercise durations — keep them consistent. Also defines `restSeconds`.
- `FaceFit/Screens/RootView.swift` — switches on `store.screen` to pick the visible screen view; overlays the custom `TabBar` on root screens only; presents paywall and onboarding as full-screen covers; pauses the player when the scene leaves the active phase.
- `FaceFit/DesignSystem/Theme.swift` + `DesignSystem/Components/` — colors (cream/espresso/terracotta palette), type styles, and reusable views (TabBar, GlowGauge, AreaTile, RoutineCard, SectionHeader). Use `Theme` constants; do not hard-code colors.

Every screen takes `store` as a plain parameter (`@ObservedObject`/direct reference from `RootView`); only `RootView` owns it via `@StateObject`.

## Conventions

- Exercise duration overrides are keyed `"\(routineId):\(exerciseIndex)"` in `customDurations`; always read durations through `store.duration(for:exerciseIndex:)`, never `baseDuration` directly.
- Image assets follow fixed naming: `ex-<area>-<n>`, `area-<area>`, `routine-<slug>`, `onboarding-<n>`, `tab-<name>`, `paywall-<n>`. Source PNGs live in `GeneratedAssets/`; imported copies in `FaceFit/Assets.xcassets/`. `NeededAssets.md` documents the shared illustration style prompt — reuse it for any new asset.
