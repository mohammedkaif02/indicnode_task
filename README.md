# Unified Service Dashboard

A modern, responsive Flutter mobile application home screen that consolidates everyday services—**Transportation**, **Communication & Notifications**, **Weather**, and **Music & Entertainment**—into a single, scannable, extensible interface.

---

## Design Approach & Information Architecture

### 1. Visual Hierarchy & Prioritization
- **Attention Now Spotlight**: Time-sensitive updates (such as an arriving Uber ride or an active Weather Advisory) are automatically surfaced in a compact horizontal strip at the top of the dashboard for immediate situational awareness.
- **Priority-First Ordering**: Services with active or urgent states (`ServicePriority.high` / `critical`) are elevated above routine cards by default, while still allowing users to customize order and visibility.
- **Progressive Disclosure**: Each dashboard card presents only high-signal metrics (ETA, unread count, current temperature + 4-slot forecast, active track + inline playback controls). Tapping any card opens a dedicated modal bottom sheet with full details and secondary actions.

### 2. Visual Consistency & Accessibility
- **Design System Tokens**: Centralized `AppColors`, `AppSpacing`, `AppTypography`, and `AppTheme` provide consistent light and dark themes with WCAG-conscious contrast.
- **Reusable Components**: `ServiceCard`, `StatusBadge`, `SectionHeader`, and `ResponsiveServiceGrid` ensure uniform padding, radii, borders, and icon treatments across every service.
- **Accessibility**: Semantic labels (`Semantics`), minimum touch targets, ellipsis overflow guards, and system-aware + manual Light/Dark mode toggling.

### 3. Responsive Design
- `ResponsiveServiceGrid` adapts automatically using `LayoutBuilder`:
  - **Compact & Standard Phones (`< 640dp`)**: Single-column vertical feed with generous spacing.
  - **Tablets & Foldables (`>= 640dp`)**: Balanced 2-column grid constrained to a `960dp` max reading width.

---

## Extensible Architecture

The dashboard is built around a **Service Module Registry** pattern so new service categories (e.g., Calendar, Smart Home, Health, Finance) can be added without modifying the dashboard layout:

```
lib/
├── app.dart                                  # App root, theme state, ServiceRegistry wiring
├── main.dart                                 # Entry point
├── core/
│   ├── services/
│   │   ├── service_module.dart               # Abstract DashboardServiceModule contract
│   │   └── service_registry.dart             # Central registry, filtering, ordering, visibility
│   ├── theme/
│   │   ├── app_colors.dart                   # Light/dark & category accent tokens
│   │   ├── app_spacing.dart                  # Spacing, radii & breakpoints
│   │   ├── app_typography.dart               # Type scale
│   │   └── app_theme.dart                    # Material 3 light/dark ThemeData
│   └── widgets/
│       ├── responsive_grid.dart              # 1-col mobile / 2-col tablet layout
│       ├── section_header.dart               # Section title & action header
│       ├── service_card.dart                 # Unified card container
│       └── status_badge.dart                 # Semantic status pill with live dot
└── features/
    ├── dashboard/                            # Dashboard screen, header, spotlight, filters, customize sheet
    ├── transportation/                       # Ride-sharing module (Uber/Lyft), route, driver, trip history
    ├── communication/                        # Inbox/notifications module, unread counts, mark-read actions
    ├── weather/                              # Current conditions, Wind Advisory, °C/°F toggle, forecast
    └── music/                                # Now playing, procedural album art, playback controls & queue
```

### Adding a New Service Category
1. Implement `DashboardServiceModule` in `lib/features/<new_service>/`.
2. Register the module instance in `ServiceRegistry(initialModules: [...])` inside `lib/app.dart`.
3. The dashboard grid, `CategoryFilterBar`, `PrioritySpotlight`, and `CustomizeServicesSheet` automatically discover and render it.

---

## Verification & Running Locally

```bash
# Run static analysis
flutter analyze

# Run widget & architecture tests
flutter test

# Run on connected device/emulator
flutter run
```

### Screenshots
Captured on Android Emulator (`emulator-5554`):
- `screenshots/dashboard_top.png`
- `screenshots/dashboard_bottom.png`
