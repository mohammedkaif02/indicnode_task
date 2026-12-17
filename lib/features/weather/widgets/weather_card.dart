import 'package:flutter/material.dart';

import 'package:indicnode_task/core/theme/app_colors.dart';
import 'package:indicnode_task/core/theme/app_spacing.dart';
import 'package:indicnode_task/core/widgets/service_card.dart';
import 'package:indicnode_task/core/widgets/status_badge.dart';
import 'package:indicnode_task/features/weather/models/weather_info.dart';

class WeatherCard extends StatelessWidget {
  const WeatherCard({
    super.key,
    required this.weather,
    required this.useFahrenheit,
    required this.onToggleUnit,
    required this.onTap,
  });

  final WeatherInfo weather;
  final bool useFahrenheit;
  final VoidCallback onToggleUnit;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unitSymbol = useFahrenheit ? '°F' : '°C';
    final currentTemp = weather.formatTemp(
      weather.tempCelsius,
      useFahrenheit: useFahrenheit,
    );
    final high = weather.formatTemp(
      weather.highCelsius,
      useFahrenheit: useFahrenheit,
    );
    final low = weather.formatTemp(
      weather.lowCelsius,
      useFahrenheit: useFahrenheit,
    );

    return ServiceCard(
      title: 'Weather',
      subtitle: weather.location,
      icon: _conditionIcon(weather.condition),
      accentColor: AppColors.weatherAccent,
      isHighlighted: weather.alert != null,
      onTap: onTap,
      semanticLabel:
          'Weather in ${weather.location}: $currentTemp$unitSymbol, ${weather.conditionLabel}',
      badge: weather.alert != null
          ? StatusBadge(
              label: weather.alert!.title,
              color: AppColors.warning,
              icon: Icons.warning_amber_rounded,
            )
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '$currentTemp$unitSymbol',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      weather.conditionLabel,
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'H: $high°  L: $low°  •  Wind ${weather.windKmh} km/h',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Semantics(
                label:
                    'Switch temperature unit, currently ${useFahrenheit ? "Fahrenheit" : "Celsius"}',
                button: true,
                child: InkWell(
                  onTap: onToggleUnit,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minWidth: 44,
                      minHeight: 44,
                    ),
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xs,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusSm),
                        ),
                        child: Text(
                          useFahrenheit ? '°F' : '°C',
                          style: theme.textTheme.labelMedium,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs + 2,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final slot in weather.hourlyForecast)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(slot.timeLabel, style: theme.textTheme.bodySmall),
                      const SizedBox(height: 4),
                      Icon(
                        _conditionIcon(slot.condition),
                        size: 16,
                        color: AppColors.weatherAccent,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${weather.formatTemp(slot.tempCelsius, useFahrenheit: useFahrenheit)}°',
                        style: theme.textTheme.titleSmall,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _conditionIcon(WeatherCondition condition) {
    switch (condition) {
      case WeatherCondition.sunny:
        return Icons.wb_sunny_rounded;
      case WeatherCondition.partlyCloudy:
        return Icons.wb_cloudy_rounded;
      case WeatherCondition.rainy:
        return Icons.grain_rounded;
      case WeatherCondition.windy:
        return Icons.air_rounded;
    }
  }
}
