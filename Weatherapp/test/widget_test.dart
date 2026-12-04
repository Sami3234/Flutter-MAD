import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skycast_weather/main.dart';
import 'package:skycast_weather/weather_service.dart';

void main() {
  testWidgets('shows current weather and simple details', (tester) async {
    await tester.pumpWidget(
      const SkyCastApp(weatherRepository: _FakeWeatherRepository()),
    );
    await tester.pumpAndSettle();

    expect(find.text('SkyCast'), findsOneWidget);
    expect(find.text('Lahore'), findsWidgets);
    expect(find.text('24°C'), findsOneWidget);
    expect(find.text('Clear sky'), findsOneWidget);
    expect(find.text('Humidity'), findsOneWidget);
    expect(find.text('Wind'), findsOneWidget);
  });

  testWidgets('changing city requests weather for the selected city', (
    tester,
  ) async {
    await tester.pumpWidget(
      const SkyCastApp(weatherRepository: _FakeWeatherRepository()),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lahore').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Karachi'));
    await tester.pumpAndSettle();

    expect(find.text('Karachi'), findsWidgets);
  });
}

class _FakeWeatherRepository implements WeatherRepository {
  const _FakeWeatherRepository();

  @override
  Future<CurrentWeather> fetchWeather(String city) async {
    return CurrentWeather(
      city: city,
      temperature: 24,
      condition: 'Clear sky',
      humidity: 55,
      windKmh: 10,
      icon: Icons.wb_sunny_rounded,
    );
  }
}
