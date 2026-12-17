import 'package:flutter/material.dart';
import 'package:indicnode_task/core/theme/app_colors.dart';
import 'package:indicnode_task/core/theme/app_spacing.dart';
import 'package:indicnode_task/core/widgets/dashboard_bottom_sheet.dart';
import 'package:indicnode_task/features/weather/weather_module.dart';

class WeatherDetailSheet extends StatelessWidget {
  const WeatherDetailSheet({super.key, required this.module});

  final WeatherModule module;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: module,
      builder: (context, _) {
        final weather = module.weather;
        final useFahrenheit = module.useFahrenheit;
        final unitSymbol = useFahrenheit ? '°F' : '°C';
        final temp = weather.formatTemp(
          weather.tempCelsius,
          useFahrenheit: useFahrenheit,
        );
        final feels = weather.formatTemp(
          weather.feelsLikeCelsius,
          useFahrenheit: useFahrenheit,
        );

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
                            weather.location,
                            style: theme.textTheme.titleLarge,
                          ),
                          Text(
                            '${weather.conditionLabel} • Feels like $feels$unitSymbol',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '$temp$unitSymbol',
                      style: theme.textTheme.headlineMedium,
                    ),
                  ],
                ),
                if (weather.alert != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.warning.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      border: Border.all(
                        color: AppColors.warning.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.warning_amber_rounded,
                          color: AppColors.warning,
                          size: 20,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${weather.alert!.title} (until ${weather.alert!.validUntil})',
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                weather.alert!.description,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    _MetricBox(
                      label: 'Humidity',
                      value: '${weather.humidityPercent}%',
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _MetricBox(label: 'Wind', value: '${weather.windKmh} km/h'),
                    const SizedBox(width: AppSpacing.sm),
                    _MetricBox(
                      label: 'UV Index',
                      value: '${weather.uvIndex} Mod',
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: module.toggleUnit,
                    child: Text(
                      useFahrenheit
                          ? 'Switch to Celsius (°C)'
                          : 'Switch to Fahrenheit (°F)',
                    ),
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

class _MetricBox extends StatelessWidget {
  const _MetricBox({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: theme.textTheme.bodySmall),
            const SizedBox(height: 4),
            Text(value, style: theme.textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}
