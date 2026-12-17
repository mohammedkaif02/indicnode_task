import 'package:flutter/material.dart';
import 'package:indicnode_task/core/services/service_registry.dart';
import 'package:indicnode_task/core/theme/app_spacing.dart';
import 'package:indicnode_task/core/widgets/responsive_grid.dart';
import 'package:indicnode_task/core/widgets/section_header.dart';
import 'package:indicnode_task/features/dashboard/widgets/category_filter_bar.dart';
import 'package:indicnode_task/features/dashboard/widgets/customize_services_sheet.dart';
import 'package:indicnode_task/features/dashboard/widgets/dashboard_header.dart';
import 'package:indicnode_task/features/dashboard/widgets/priority_spotlight.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.registry,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final ServiceRegistry registry;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListenableBuilder(
          listenable: registry,
          builder: (context, _) {
            final visibleModules = registry.visibleModules;
            final timeSensitive = registry.timeSensitiveModules;
            final activeModules = registry.allModules
                .where((m) => registry.isVisible(m.id))
                .toList();

            return RefreshIndicator(
              onRefresh: registry.refreshAll,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 960),
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.xl,
                        ),
                        sliver: SliverList(
                          delegate: SliverChildListDelegate([
                            DashboardHeader(
                              isDarkMode: isDarkMode,
                              onToggleTheme: onToggleTheme,
                              onOpenCustomize: () => _openCustomize(context),
                            ),
                            if (timeSensitive.isNotEmpty) ...[
                              const SizedBox(height: AppSpacing.md),
                              PrioritySpotlight(modules: timeSensitive),
                            ],
                            const SizedBox(height: AppSpacing.md),
                            CategoryFilterBar(
                              modules: activeModules,
                              selectedModuleId: registry.selectedFilterId,
                              onSelect: registry.setFilter,
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            SectionHeader(
                              title: registry.selectedFilterId == null
                                  ? 'Your Services'
                                  : 'Filtered Service',
                              subtitle:
                                  '${visibleModules.length} active • Pull down to refresh',
                              actionLabel: registry.selectedFilterId != null
                                  ? 'Show All'
                                  : null,
                              onActionTap: registry.selectedFilterId != null
                                  ? () => registry.setFilter(null)
                                  : null,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            if (visibleModules.isEmpty)
                              _EmptyServicesState(
                                onReset: () => _openCustomize(context),
                              )
                            else
                              ResponsiveServiceGrid(
                                children: [
                                  for (final module in visibleModules)
                                    module.buildCard(context),
                                ],
                              ),
                          ]),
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
    );
  }

  void _openCustomize(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => CustomizeServicesSheet(registry: registry),
    );
  }
}

class _EmptyServicesState extends StatelessWidget {
  const _EmptyServicesState({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          Icon(
            Icons.dashboard_customize_outlined,
            size: 40,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text('No services visible', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            'Enable one or more services in Customize Dashboard.',
            style: theme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.md),
          FilledButton(
            onPressed: onReset,
            child: const Text('Customize Services'),
          ),
        ],
      ),
    );
  }
}
