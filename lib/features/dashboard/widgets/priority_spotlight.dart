import 'package:flutter/material.dart';

import '../../../core/services/service_module.dart';
import '../../../core/theme/app_spacing.dart';

/// Compact horizontal strip highlighting time-sensitive updates at the top
/// of the dashboard for immediate situational awareness.
class PrioritySpotlight extends StatelessWidget {
  const PrioritySpotlight({
    super.key,
    required this.modules,
  });

  final List<DashboardServiceModule> modules;

  @override
  Widget build(BuildContext context) {
    if (modules.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ATTENTION NOW',
          style: theme.textTheme.labelSmall?.copyWith(
            letterSpacing: 0.9,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: modules.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
            itemBuilder: (context, index) {
              final module = modules[index];
              return Semantics(
                button: true,
                label: '${module.title}: ${module.quickSummary}',
                child: InkWell(
                  onTap: () => module.openDetails(context),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: module.accentColor.withValues(
                        alpha: isDark ? 0.18 : 0.10,
                      ),
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusPill),
                      border: Border.all(
                        color: module.accentColor.withValues(
                          alpha: isDark ? 0.42 : 0.28,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          module.icon,
                          size: 16,
                          color: module.accentColor,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          module.quickSummary,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
