# indicnode_task

A Flutter home screen dashboard that brings everyday updates from **Communication**, **Transportation**, **Weather**, and **Music & Entertainment** into one calm, scannable interface.

---

## Design Approach

Most mobile dashboards become noisy when four unrelated services compete for equal attention on a small screen. My goal was to make the home screen answer *"What do I need to know right now?"* in the first two seconds, while keeping deeper controls one tap away.

- **Clear Information Hierarchy**: Time-sensitive events—like an arriving ride or an active weather advisory—surface automatically in the **Attention Now** strip at the top and take priority in the main feed. Routine updates sit calmly below.
- **Calm, Uncluttered Cards**: Each card shows only the essentials (ETA and pickup/dropoff for rides, unread totals and two recent previews for inbox/messages, current temperature with a compact forecast strip for weather, and inline playback controls for music). Secondary information like trip history, full inbox items, hourly metrics, and the music queue live inside modal bottom sheets.
- **Visual Consistency & Accessibility**: Shared spacing, typography, and light/dark color tokens keep all four services cohesive. Distinct accent colors help users recognize each service at a glance, while status pills, generous tap targets, semantic labels, and flexible layouts hold up across different screen sizes and larger system font scales.
- **Responsive Layout**: On standard phones, services stack in a single scrollable column. On tablets and wider screens (`>= 640dp`), the layout shifts cleanly into a balanced two-column grid capped at a comfortable reading width.

---

## Key Implementation Decisions

- **Extensible Service Registry (`DashboardServiceModule` + `ServiceRegistry`)**: Rather than hardcoding four cards inside the dashboard screen, each service implements a common `DashboardServiceModule` contract and registers with `ServiceRegistry`. The dashboard header, **Attention Now** strip, category filter bar, and **Customize Dashboard** sheet are all driven dynamically by that registry. Introducing a fifth category later (such as Calendar, Smart Home, or Fitness) only requires creating a new module and registering it—no layout rewrite needed.
- **Feature-First Structure with Shared UI Primitives**: Reusable widgets (`ServiceCard`, `StatusBadge`, `DashboardBottomSheet`, `SectionHeader`, `ResponsiveServiceGrid`) live under `lib/core/`, while each service keeps its own models, mock repository, card, and detail sheet inside `lib/features/<service>/`.
- **Lightweight State Management with Live Sheet Reactivity**: Built on Flutter's native `ChangeNotifier` and `ListenableBuilder` to avoid unnecessary package overhead. Detail bottom sheets listen directly to their module, so actions like marking messages as read, toggling `°C`/`°F`, advancing ride status, or skipping tracks update both the open sheet and the dashboard card immediately.
- **Self-Contained Mock Data & Procedural Artwork**: All services run on clean mock repositories without external API dependencies, and the music player renders vector-styled gradient album art (`AlbumArtwork`) so the app works reliably offline and at any display density.

---

## Running & Verifying

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

Screenshots captured on the Android emulator are included in `screenshots/dashboard_top.png` and `screenshots/dashboard_bottom.png`.
