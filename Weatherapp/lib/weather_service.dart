import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const _apiKey = String.fromEnvironment('OPENWEATHER_API_KEY');

abstract class WeatherRepository {
  Future<CurrentWeather> fetchWeather(String city);
}

class OpenWeatherService implements WeatherRepository {
  OpenWeatherService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  @override
  Future<CurrentWeather> fetchWeather(String city) async {
    if (_apiKey.isEmpty) {
      throw const WeatherApiException(
        'API key missing. Run with the local weather API config.',
      );
    }

    final uri = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      'q': city,
      'appid': _apiKey,
      'units': 'metric',
    });

    final response = await _client.get(uri).timeout(
      const Duration(seconds: 15),
    );
    if (response.statusCode != 200) {
      final message = switch (response.statusCode) {
        401 => 'API key is invalid or not active yet.',
        404 => 'City not found. Please choose another city.',
        429 => 'Too many requests. Please try again later.',
        _ => 'Weather service error (${response.statusCode}).',
      };
      throw WeatherApiException(message);
    }

    final data = jsonDecode(response.body);
    if (data is! Map<String, dynamic>) {
      throw const FormatException('Weather response was not valid.');
    }
    return CurrentWeather.fromJson(data, city);
  }

  void close() {
    _client.close();
  }
}

class WeatherApiException implements Exception {
  const WeatherApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class CurrentWeather {
  const CurrentWeather({
    required this.city,
    required this.temperature,
    required this.condition,
    required this.humidity,
    required this.windKmh,
    required this.icon,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json, String fallbackCity) {
    final main = _asMap(json['main'], 'main');
    final wind = _asMap(json['wind'], 'wind');
    final weatherList = json['weather'];
    if (weatherList is! List || weatherList.isEmpty) {
      throw const FormatException('Weather condition is missing.');
    }
    final condition = _asMap(weatherList.first, 'weather');
    final responseCity = json['name'];

    return CurrentWeather(
      city: responseCity is String ? responseCity : fallbackCity,
      temperature: _number(main['temp'], 'temperature'),
      condition: _titleCase(_string(condition['description'], 'description')),
      humidity: _number(main['humidity'], 'humidity').round(),
      windKmh: _number(wind['speed'], 'wind speed') * 3.6,
      icon: _weatherIcon(_string(condition['icon'], 'weather icon')),
    );
  }

  final String city;
  final double temperature;
  final String condition;
  final int humidity;
  final double windKmh;
  final IconData icon;
}

Map<String, dynamic> _asMap(Object? value, String field) {
  if (value is Map<String, dynamic>) {
    return value;
  }
  throw FormatException('Weather field "$field" is missing.');
}

double _number(Object? value, String field) {
  if (value is num) {
    return value.toDouble();
  }
  throw FormatException('Weather field "$field" is not a number.');
}

String _string(Object? value, String field) {
  if (value is String) {
    return value;
  }
  throw FormatException('Weather field "$field" is not text.');
}

String _titleCase(String value) {
  if (value.isEmpty) {
    return value;
  }
  return '${value[0].toUpperCase()}${value.substring(1)}';
}

IconData _weatherIcon(String code) {
  if (code.startsWith('01')) {
    return Icons.wb_sunny_rounded;
  }
  if (code.startsWith('02') || code.startsWith('03') || code.startsWith('04')) {
    return Icons.cloud_rounded;
  }
  if (code.startsWith('09') || code.startsWith('10') || code.startsWith('11')) {
    return Icons.water_drop_rounded;
  }
  return Icons.cloud_queue_rounded;
}
