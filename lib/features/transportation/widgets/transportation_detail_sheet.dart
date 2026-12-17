import 'package:flutter/material.dart';
import 'package:indicnode_task/core/theme/app_colors.dart';
import 'package:indicnode_task/core/theme/app_spacing.dart';
import 'package:indicnode_task/core/widgets/dashboard_bottom_sheet.dart';
import 'package:indicnode_task/core/widgets/status_badge.dart';
import 'package:indicnode_task/features/transportation/transportation_module.dart';

class TransportationDetailSheet extends StatelessWidget {
  const TransportationDetailSheet({super.key, required this.module});

  final TransportationModule module;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: module,
      builder: (context, _) {
        final ride = module.ride;

        return DashboardBottomSheet(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                      Text(
                        'Driver & Vehicle',
                        style: theme.textTheme.labelMedium,
                      ),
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
                      Text(
                        'Pickup: ${ride.pickupAddress}',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Dropoff: ${ride.dropoffAddress}',
                        style: theme.textTheme.bodyMedium,
                      ),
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
                            const SnackBar(
                              content: Text('Live ETA link copied for sharing'),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.share_location_rounded,
                          size: 18,
                        ),
                        label: const Text('Share ETA'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: module.advanceRideSimulation,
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
                    title: Text(
                      trip.destination,
                      style: theme.textTheme.titleSmall,
                    ),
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
      },
    );
  }
}
