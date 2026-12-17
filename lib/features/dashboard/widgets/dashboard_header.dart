import 'package:flutter/material.dart';

import '../../../core/theme/app_spacing.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onOpenCustomize,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenCustomize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _dateLabel(),
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _greeting(),
                style: theme.textTheme.headlineMedium,
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: onToggleTheme,
          tooltip: isDarkMode ? 'Switch to light mode' : 'Switch to dark mode',
          icon: Icon(
            isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
          ),
        ),
        const SizedBox(width: AppSpacing.xxs),
        IconButton(
          onPressed: onOpenCustomize,
          tooltip: 'Customize dashboard services',
          icon: const Icon(Icons.tune_rounded),
        ),
      ],
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  String _dateLabel() {
    final now = DateTime.now();
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${weekdays[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}';
  }
}
