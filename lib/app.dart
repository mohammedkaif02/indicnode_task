import 'package:flutter/material.dart';

import 'core/services/service_registry.dart';
import 'core/theme/app_theme.dart';
import 'features/communication/communication_module.dart';
import 'features/dashboard/screens/dashboard_screen.dart';
import 'features/music/music_module.dart';
import 'features/transportation/transportation_module.dart';
import 'features/weather/weather_module.dart';

class UnifiedDashboardApp extends StatefulWidget {
  const UnifiedDashboardApp({
    super.key,
    this.registry,
    this.initialThemeMode = ThemeMode.system,
  });

  /// Optional injected registry for testing or custom module configurations.
  final ServiceRegistry? registry;
  final ThemeMode initialThemeMode;

  @override
  State<UnifiedDashboardApp> createState() => _UnifiedDashboardAppState();
}

class _UnifiedDashboardAppState extends State<UnifiedDashboardApp> {
  late final ServiceRegistry _registry;
  late final bool _ownsRegistry;
  late ThemeMode _themeMode;

  @override
  void initState() {
    super.initState();
    _themeMode = widget.initialThemeMode;
    _ownsRegistry = widget.registry == null;
    _registry = widget.registry ??
        ServiceRegistry(
          initialModules: [
            TransportationModule(),
            CommunicationModule(),
            WeatherModule(),
            MusicModule(),
          ],
        );
  }

  @override
  void dispose() {
    if (_ownsRegistry) {
      _registry.dispose();
    }
    super.dispose();
  }

  void _toggleTheme(BuildContext context) {
    final platformBrightness = MediaQuery.platformBrightnessOf(context);
    final currentlyDark = _themeMode == ThemeMode.dark ||
        (_themeMode == ThemeMode.system &&
            platformBrightness == Brightness.dark);

    setState(() {
      _themeMode = currentlyDark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unified Service Dashboard',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: Builder(
        builder: (context) {
          final isDark = Theme.of(context).brightness == Brightness.dark;
          return DashboardScreen(
            registry: _registry,
            isDarkMode: isDark,
            onToggleTheme: () => _toggleTheme(context),
          );
        },
      ),
    );
  }
}
