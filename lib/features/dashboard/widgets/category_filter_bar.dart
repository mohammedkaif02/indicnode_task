import 'package:flutter/material.dart';

import '../../../core/services/service_module.dart';
import '../../../core/theme/app_spacing.dart';

/// Dynamically built filter bar driven by registered [DashboardServiceModule]s.
class CategoryFilterBar extends StatelessWidget {
  const CategoryFilterBar({
    super.key,
    required this.modules,
    required this.selectedModuleId,
    required this.onSelect,
  });

  final List<DashboardServiceModule> modules;
  final String? selectedModuleId;
  final ValueChanged<String?> onSelect;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _FilterPill(
            label: 'All Services',
            isSelected: selectedModuleId == null,
            onTap: () => onSelect(null),
          ),
          const SizedBox(width: AppSpacing.xs),
          for (final module in modules) ...[
            _FilterPill(
              label: module.categoryLabel,
              icon: module.icon,
              accentColor: module.accentColor,
              isSelected: selectedModuleId == module.id,
              onTap: () => onSelect(
                selectedModuleId == module.id ? null : module.id,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
          ],
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.icon,
    this.accentColor,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final IconData? icon;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeColor = accentColor ?? theme.colorScheme.primary;

    return FilterChip(
      selected: isSelected,
      showCheckmark: false,
      avatar: icon != null
          ? Icon(
              icon,
              size: 16,
              color: isSelected ? Colors.white : activeColor,
            )
          : null,
      label: Text(label),
      labelStyle: theme.textTheme.labelMedium?.copyWith(
        color: isSelected ? Colors.white : theme.colorScheme.onSurface,
      ),
      selectedColor: activeColor,
      backgroundColor: theme.colorScheme.surface,
      side: BorderSide(
        color: isSelected ? activeColor : theme.colorScheme.outlineVariant,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      onSelected: (_) => onTap(),
    );
  }
}
