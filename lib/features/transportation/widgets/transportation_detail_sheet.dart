import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/status_badge.dart';
import '../models/ride_update.dart';

class TransportationDetailSheet extends StatelessWidget {
  const TransportationDetailSheet({
    super.key,
    required this.ride,
    required this.onAdvanceStatus,
  });

  final RideUpdate ride;
  final VoidCallback onAdvanceStatus;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${ride.provider} • ${ride.serviceTier}',
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Est. Fare ${ride.estimatedFare}',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                StatusBadge(
                  label: ride.statusLabel,
                  color: AppColors.transportationAccent,
                  showLiveDot: ride.isActive,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Driver & Vehicle', style: theme.textTheme.labelMedium),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${ride.driverName} • ★ ${ride.driverRating.toStringAsFixed(2)}',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${ride.vehicleInfo} • Plate ${ride.licensePlate}',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const Divider(height: AppSpacing.lg),
                  Text('Pickup: ${ride.pickupAddress}',
                      style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 4),
                  Text('Dropoff: ${ride.dropoffAddress}',
                      style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('ETA shared with emergency contacts'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.share_location_rounded, size: 18),
                    label: const Text('Share ETA'),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      onAdvanceStatus();
                      Navigator.pop(context);
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.transportationAccent,
                    ),
                    icon: const Icon(Icons.update_rounded, size: 18),
                    label: const Text('Simulate Update'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Recent Trips', style: theme.textTheme.titleSmall),
            const SizedBox(height: AppSpacing.xs),
            for (final trip in ride.recentTrips)
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                leading: const Icon(Icons.history_rounded, size: 20),
                title: Text(trip.destination, style: theme.textTheme.titleSmall),
                subtitle: Text('${trip.provider} • ${trip.dateLabel}'),
                trailing: Text(
                  trip.fare,
                  style: theme.textTheme.titleSmall,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
