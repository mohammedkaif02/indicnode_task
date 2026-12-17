import 'package:flutter/material.dart';

/// Priority level used to surface time-sensitive updates at the top of the
/// dashboard without manual layout changes.
enum ServicePriority {
  critical(0, 'Urgent'),
  high(1, 'Live'),
  normal(2, 'Normal'),
  low(3, 'Low');

  const ServicePriority(this.rank, this.label);

  final int rank;
  final String label;
}

/// Extensible contract for any service category displayed on the dashboard.
///
/// New service categories (e.g. Calendar, Smart Home, Health, Finance) can
/// implement [DashboardServiceModule] and register with [ServiceRegistry]
/// without modifying the dashboard layout or core UI.
abstract class DashboardServiceModule extends ChangeNotifier {
  /// Unique identifier for persistence, filtering, and reordering.
  String get id;

  /// Human-readable title shown in card headers and filter chips.
  String get title;

  /// Short category label used in filter pills.
  String get categoryLabel;

  /// Icon representing this service category.
  IconData get icon;

  /// Accent color for badges, icons, and highlights.
  Color get accentColor;

  /// Current priority used to elevate time-sensitive cards.
  ServicePriority get priority;

  /// Whether this service currently has a live or time-sensitive alert.
  bool get hasTimeSensitiveUpdate;

  /// Concise one-line status for priority spotlights and summary strips.
  String get quickSummary;

  /// Builds the compact dashboard card widget for this service.
  Widget buildCard(BuildContext context);

  /// Opens a detailed view (e.g., modal bottom sheet) for deeper interaction.
  void openDetails(BuildContext context);

  /// Refreshes mock or live data for this service.
  Future<void> refresh();
}
