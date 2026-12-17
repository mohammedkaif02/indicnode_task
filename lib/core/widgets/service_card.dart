import 'package:flutter/material.dart';
import 'package:indicnode_task/core/theme/app_spacing.dart';

class ServiceCard extends StatelessWidget {
  const ServiceCard({
    super.key,
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.child,
    this.subtitle,
    this.badge,
    this.trailing,
    this.onTap,
    this.isHighlighted = false,
    this.semanticLabel,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final Color accentColor;
  final Widget? badge;
  final Widget? trailing;
  final Widget child;
  final VoidCallback? onTap;
  final bool isHighlighted;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final baseBorder = theme.colorScheme.outlineVariant;
    final borderColor = isHighlighted
        ? accentColor.withValues(alpha: isDark ? 0.55 : 0.45)
        : baseBorder;

    return Semantics(
      label: semanticLabel ?? '$title service card',
      button: onTap != null,
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(
            color: borderColor,
            width: isHighlighted ? 1.4 : 1.0,
          ),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: (isHighlighted ? accentColor : Colors.black)
                        .withValues(alpha: isHighlighted ? 0.08 : 0.03),
                    blurRadius: isHighlighted ? 18 : 12,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _CardHeader(
                    title: title,
                    subtitle: subtitle,
                    icon: icon,
                    accentColor: accentColor,
                    badge: badge,
                    trailing: trailing,
                    hasTap: onTap != null,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  child,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CardHeader extends StatelessWidget {
  const _CardHeader({
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.hasTap,
    this.subtitle,
    this.badge,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final Color accentColor;
  final Widget? badge;
  final Widget? trailing;
  final bool hasTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxBadgeWidth = (constraints.maxWidth * 0.44).clamp(72.0, 168.0);

        return Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: isDark ? 0.18 : 0.11),
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: Icon(icon, size: 20, color: accentColor),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 1),
                    Text(
                      subtitle!,
                      style: theme.textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            if (badge != null) ...[
              const SizedBox(width: AppSpacing.xs),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxBadgeWidth),
                child: badge!,
              ),
            ],
            if (trailing != null) ...[
              const SizedBox(width: AppSpacing.xs),
              trailing!,
            ] else if (hasTap) ...[
              const SizedBox(width: AppSpacing.xxs),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: theme.textTheme.bodySmall?.color,
              ),
            ],
          ],
        );
      },
    );
  }
}
