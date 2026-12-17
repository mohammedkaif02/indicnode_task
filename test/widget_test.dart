import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:indicnode_task/app.dart';
import 'package:indicnode_task/core/services/service_module.dart';
import 'package:indicnode_task/core/services/service_registry.dart';
import 'package:indicnode_task/features/communication/communication_module.dart';
import 'package:indicnode_task/features/music/music_module.dart';
import 'package:indicnode_task/features/transportation/transportation_module.dart';
import 'package:indicnode_task/features/weather/weather_module.dart';

class _MockCustomServiceModule extends DashboardServiceModule {
  @override
  String get id => 'smart_home';

  @override
  String get title => 'Smart Home';

  @override
  String get categoryLabel => 'Home';

  @override
  IconData get icon => Icons.home_rounded;

  @override
  Color get accentColor => Colors.green;

  @override
  ServicePriority get priority => ServicePriority.low;

  @override
  bool get hasTimeSensitiveUpdate => false;

  @override
  String get quickSummary => 'All doors locked';

  @override
  Widget buildCard(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Text('Smart Home Module Active'),
      ),
    );
  }

  @override
  void openDetails(BuildContext context) {}

  @override
  Future<void> refresh() async {}
}

void main() {
  testWidgets('Renders all four core service categories and attention spotlight',
      (WidgetTester tester) async {
    await tester.pumpWidget(const UnifiedDashboardApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('ATTENTION NOW'), findsOneWidget);
    expect(find.text('Transportation'), findsOneWidget);
    expect(find.text('Communication'), findsOneWidget);
    expect(find.text('Weather'), findsWidgets);
    expect(find.text('Music & Entertainment'), findsOneWidget);
  });

  testWidgets('Category filter chips isolate and restore services',
      (WidgetTester tester) async {
    await tester.pumpWidget(const UnifiedDashboardApp());
    await tester.pump(const Duration(milliseconds: 100));

    // Filter to Weather only
    await tester.tap(find.widgetWithText(FilterChip, 'Weather'));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Weather'), findsWidgets);
    expect(find.text('Transportation'), findsNothing);
    expect(find.text('Communication'), findsNothing);

    // Clear filter via All Services
    await tester.tap(find.widgetWithText(FilterChip, 'All Services'));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Transportation'), findsOneWidget);
    expect(find.text('Communication'), findsOneWidget);
  });

  testWidgets('Music playback controls toggle play/pause and advance tracks',
      (WidgetTester tester) async {
    await tester.pumpWidget(const UnifiedDashboardApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Midnight Horizon'), findsOneWidget);
    expect(find.text('Playing'), findsOneWidget);

    await tester.ensureVisible(find.byTooltip('Pause'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byTooltip('Pause'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Paused'), findsOneWidget);

    await tester.ensureVisible(find.byTooltip('Next track'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byTooltip('Next track'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Golden Hour'), findsOneWidget);
    expect(find.text('Playing'), findsOneWidget);
  });

  testWidgets('Weather unit toggle switches between Celsius and Fahrenheit',
      (WidgetTester tester) async {
    await tester.pumpWidget(const UnifiedDashboardApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('19°C'), findsOneWidget);

    await tester.tap(find.text('°C'));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('66°F'), findsOneWidget);
  });

  testWidgets('Responsive layout renders without overflow on compact and tablet',
      (WidgetTester tester) async {
    // Compact phone viewport
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const UnifiedDashboardApp());
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);

    // Tablet two-column viewport
    tester.view.physicalSize = const Size(800, 1024);
    await tester.pumpWidget(const UnifiedDashboardApp());
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);

    // Compact viewport with 1.4x accessibility text scaling
    tester.view.physicalSize = const Size(360, 780);
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(1.4)),
        child: UnifiedDashboardApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);
  });

  testWidgets('New service modules plug into ServiceRegistry without redesign',
      (WidgetTester tester) async {
    final registry = ServiceRegistry(
      initialModules: [
        TransportationModule(),
        CommunicationModule(),
        WeatherModule(),
        MusicModule(),
      ],
    );
    addTearDown(registry.dispose);

    await tester.pumpWidget(UnifiedDashboardApp(registry: registry));
    await tester.pump(const Duration(milliseconds: 100));

    registry.register(_MockCustomServiceModule());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.widgetWithText(FilterChip, 'Home'), findsOneWidget);
    expect(find.text('Smart Home Module Active'), findsOneWidget);
  });

  testWidgets('Detail sheets update live in place on user interaction',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const UnifiedDashboardApp());
    await tester.pump(const Duration(milliseconds: 100));

    // Open Transportation detail sheet and simulate update
    await tester.tap(find.text('Transportation'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('3 min away'), findsWidgets);

    await tester.ensureVisible(find.text('Simulate Update'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Simulate Update'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('18 min left'), findsWidgets);

    // Dismiss sheet
    await tester.tapAt(const Offset(10, 10));
    await tester.pump(const Duration(milliseconds: 300));

    // Open Communication detail sheet and mark all read
    await tester.ensureVisible(find.text('Communication'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Communication'));
    await tester.pump(const Duration(milliseconds: 500));

    await tester.ensureVisible(find.text('Mark all read'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Mark all read'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('0 unread emails • 0 unread messages'), findsOneWidget);
  });
}
