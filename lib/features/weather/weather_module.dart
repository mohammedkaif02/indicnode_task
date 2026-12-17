import 'package:flutter/material.dart';

import '../../../core/services/service_module.dart';
import '../../../core/theme/app_colors.dart';
import 'data/mock_weather_repository.dart';
import 'models/weather_info.dart';
import 'widgets/weather_card.dart';
import 'widgets/weather_detail_sheet.dart';

class WeatherModule extends DashboardServiceModule {
  WeatherModule({
    MockWeatherRepository? repository,
  }) : _repository = repository ?? const MockWeatherRepository() {
    _weather = _repository.fetchWeather();
  }

  final MockWeatherRepository _repository;
  late WeatherInfo _weather;
  bool _useFahrenheit = false;

  WeatherInfo get weather => _weather;
  bool get useFahrenheit => _useFahrenheit;

  @override
  String get id => 'weather';

  @override
  String get title => 'Weather';

  @override
  String get categoryLabel => 'Weather';

  @override
  IconData get icon => Icons.wb_cloudy_rounded;

  @override
  Color get accentColor => AppColors.weatherAccent;

  @override
  ServicePriority get priority =>
      _weather.alert != null ? ServicePriority.high : ServicePriority.normal;

  @override
  bool get hasTimeSensitiveUpdate => _weather.alert != null;

  @override
  String get quickSummary {
    final temp =
        _weather.formatTemp(_weather.tempCelsius, useFahrenheit: _useFahrenheit);
    final unit = _useFahrenheit ? '°F' : '°C';
    final alertText = _weather.alert != null ? ' • ${_weather.alert!.title}' : '';
    return '$temp$unit ${_weather.conditionLabel}$alertText';
  }

  void toggleUnit() {
    _useFahrenheit = !_useFahrenheit;
    notifyListeners();
  }

  @override
  Future<void> refresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _weather = _repository.fetchWeather();
    notifyListeners();
  }

  @override
  Widget buildCard(BuildContext context) {
    return WeatherCard(
      weather: _weather,
      useFahrenheit: _useFahrenheit,
      onToggleUnit: toggleUnit,
      onTap: () => openDetails(context),
    );
  }

  @override
  void openDetails(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => WeatherDetailSheet(
        weather: _weather,
        useFahrenheit: _useFahrenheit,
        onToggleUnit: toggleUnit,
      ),
    );
  }
}
