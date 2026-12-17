import 'package:flutter/material.dart';

import 'package:indicnode_task/core/theme/app_colors.dart';
import 'package:indicnode_task/core/theme/app_spacing.dart';
import 'package:indicnode_task/core/widgets/service_card.dart';
import 'package:indicnode_task/core/widgets/status_badge.dart';
import 'package:indicnode_task/features/transportation/models/ride_update.dart';

class TransportationCard extends StatelessWidget {
  const TransportationCard({
    super.key,
    required this.ride,
    required this.onTap,
  });

  final RideUpdate ride;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return ServiceCard(
      title: 'Transportation',
      subtitle: '${ride.provider} • ${ride.serviceTier}',
      icon: Icons.directions_car_filled_rounded,
      accentColor: AppColors.transportationAccent,
      isHighlighted: ride.isActive,
      onTap: onTap,
      semanticLabel:
          'Transportation: ${ride.provider} ${ride.statusLabel}, tap for trip details',
      badge: StatusBadge(
        label: ride.statusLabel,
        color: ride.isActive
            ? AppColors.transportationAccent
            : theme.colorScheme.onSurfaceVariant,
        showLiveDot: ride.isActive,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: Column(
              children: [
                _RouteRow(
                  dotColor: AppColors.transportationAccent,
                  label: 'Pickup',
                  address: ride.pickupAddress,
                ),
                const SizedBox(height: AppSpacing.xs),
                _RouteRow(
                  dotColor: AppColors.urgent,
                  label: 'Dropoff',
                  address: ride.dropoffAddress,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
            child: LinearProgressIndicator(
              value: ride.progress,
              minHeight: 5,
              backgroundColor: AppColors.transportationAccent.withValues(
                alpha: isDark ? 0.2 : 0.14,
              ),
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.transportationAccent,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${ride.driverName} (★ ${ride.driverRating.toStringAsFixed(2)}) • ${ride.vehicleInfo}',
                  style: theme.textTheme.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: theme.colorScheme.outlineVariant),
                ),
                child: Text(
                  ride.licensePlate,
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
            ],
          ),
          if (ride.recentTrips.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Last trip: ${ride.recentTrips.first.provider} to ${ride.recentTrips.first.destination} (${ride.recentTrips.first.statusLabel})',
              style: theme.textTheme.bodySmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }
}

class _RouteRow extends StatelessWidget {
  const _RouteRow({
    required this.dotColor,
    required this.label,
    required this.address,
  });

  final Color dotColor;
  final String label;
  final String address;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: AppSpacing.xs),
        Text('$label:', style: theme.textTheme.bodySmall),
        const SizedBox(width: AppSpacing.xxs + 2),
        Expanded(
          child: Text(
            address,
            style: theme.textTheme.titleSmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
