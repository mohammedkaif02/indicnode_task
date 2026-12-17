import 'package:flutter/foundation.dart';

enum WeatherCondition {
  sunny,
  partlyCloudy,
  rainy,
  windy,
}

@immutable
class HourlyForecast {
  const HourlyForecast({
    required this.timeLabel,
    required this.tempCelsius,
    required this.condition,
  });

  final String timeLabel;
  final int tempCelsius;
  final WeatherCondition condition;
}

@immutable
class WeatherAlert {
  const WeatherAlert({
    required this.title,
    required this.description,
    required this.validUntil,
  });

  final String title;
  final String description;
  final String validUntil;
}

@immutable
class WeatherInfo {
  const WeatherInfo({
    required this.location,
    required this.tempCelsius,
    required this.feelsLikeCelsius,
    required this.highCelsius,
    required this.lowCelsius,
    required this.conditionLabel,
    required this.condition,
    required this.humidityPercent,
    required this.windKmh,
    required this.uvIndex,
    required this.hourlyForecast,
    this.alert,
  });

  final String location;
  final int tempCelsius;
  final int feelsLikeCelsius;
  final int highCelsius;
  final int lowCelsius;
  final String conditionLabel;
  final WeatherCondition condition;
  final int humidityPercent;
  final int windKmh;
  final int uvIndex;
  final List<HourlyForecast> hourlyForecast;
  final WeatherAlert? alert;

  int formatTemp(int celsius, {required bool useFahrenheit}) {
    if (!useFahrenheit) return celsius;
    return ((celsius * 9) / 5 + 32).round();
  }
}
