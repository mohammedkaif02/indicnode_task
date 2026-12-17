import 'package:indicnode_task/features/weather/models/weather_info.dart';

class MockWeatherRepository {
  const MockWeatherRepository();

  WeatherInfo fetchWeather() {
    return const WeatherInfo(
      location: 'San Francisco, CA',
      tempCelsius: 19,
      feelsLikeCelsius: 18,
      highCelsius: 22,
      lowCelsius: 13,
      conditionLabel: 'Partly Cloudy',
      condition: WeatherCondition.partlyCloudy,
      humidityPercent: 64,
      windKmh: 28,
      uvIndex: 4,
      alert: WeatherAlert(
        title: 'Wind Advisory',
        description: 'Gusts up to 45 km/h expected along the bay and bridges this evening.',
        validUntil: '8:00 PM',
      ),
      hourlyForecast: [
        HourlyForecast(
          timeLabel: 'Now',
          tempCelsius: 19,
          condition: WeatherCondition.partlyCloudy,
        ),
        HourlyForecast(
          timeLabel: '5 PM',
          tempCelsius: 18,
          condition: WeatherCondition.windy,
        ),
        HourlyForecast(
          timeLabel: '7 PM',
          tempCelsius: 15,
          condition: WeatherCondition.windy,
        ),
        HourlyForecast(
          timeLabel: '9 PM',
          tempCelsius: 14,
          condition: WeatherCondition.partlyCloudy,
        ),
      ],
    );
  }
}
