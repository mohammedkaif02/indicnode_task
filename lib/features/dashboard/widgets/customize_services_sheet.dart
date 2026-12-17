import 'package:flutter/material.dart';

import '../../../core/services/service_registry.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/dashboard_bottom_sheet.dart';

/// Allows users to toggle service visibility, reorder cards, and control
/// automatic prioritization of time-sensitive updates.
class CustomizeServicesSheet extends StatelessWidget {
  const CustomizeServicesSheet({
    super.key,
    required this.registry,
  });

  final ServiceRegistry registry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: registry,
      builder: (context, _) {
        final modules = registry.allModules;

        return DashboardBottomSheet(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Customize Dashboard', style: theme.textTheme.titleLarge),
              const SizedBox(height: 4),
              Text(
                'Show, hide, or reorder registered service modules.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.sm),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Prioritize live updates'),
                subtitle: const Text(
                  'Automatically elevate active rides and weather alerts',
                ),
                value: registry.prioritizeLiveUpdates,
                onChanged: registry.togglePrioritizeLiveUpdates,
              ),
              const Divider(),
              Flexible(
                child: ReorderableListView.builder(
                  shrinkWrap: true,
                  itemCount: modules.length,
                  onReorderItem: registry.reorderModule,
                  itemBuilder: (context, index) {
                    final module = modules[index];
                    final visible = registry.isVisible(module.id);

                    return ListTile(
                      key: ValueKey(module.id),
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(module.icon, color: module.accentColor),
                      title: Text(module.title),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Switch(
                            value: visible,
                            onChanged: (val) =>
                                registry.setModuleVisibility(module.id, val),
                          ),
                          const Icon(Icons.drag_handle_rounded),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
