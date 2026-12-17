import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../models/weather_info.dart';

class WeatherDetailSheet extends StatelessWidget {
  const WeatherDetailSheet({
    super.key,
    required this.weather,
    required this.useFahrenheit,
    required this.onToggleUnit,
  });

  final WeatherInfo weather;
  final bool useFahrenheit;
  final VoidCallback onToggleUnit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unitSymbol = useFahrenheit ? '°F' : '°C';
    final temp =
        weather.formatTemp(weather.tempCelsius, useFahrenheit: useFahrenheit);
    final feels = weather.formatTemp(weather.feelsLikeCelsius,
        useFahrenheit: useFahrenheit);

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
                      Text(weather.location, style: theme.textTheme.titleLarge),
                      Text(
                        '${weather.conditionLabel} • Feels like $feels$unitSymbol',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                Text('$temp$unitSymbol', style: theme.textTheme.headlineMedium),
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
                _MetricBox(
                  label: 'Wind',
                  value: '${weather.windKmh} km/h',
                ),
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
                onPressed: () {
                  onToggleUnit();
                  Navigator.pop(context);
                },
                child: Text(
                  useFahrenheit ? 'Switch to Celsius (°C)' : 'Switch to Fahrenheit (°F)',
                ),
              ),
            ),
          ],
        ),
      ),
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
