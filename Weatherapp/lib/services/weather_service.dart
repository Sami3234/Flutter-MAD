import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/air_quality_model.dart';
import '../models/details_model.dart';
import '../models/forecast_model.dart';
import '../models/weather_model.dart';

enum WeatherErrorType {
  cityNotFound,
  noInternet,
  invalidKey,
  rateLimit,
  timeout,
  server,
  unknown,
}

/// Friendly error that can be shown directly to the user.
class WeatherException implements Exception {
  final WeatherErrorType type;
  final String message;

  const WeatherException(this.type, this.message);

  @override
  String toString() => message;
}

class WeatherService {
  final http.Client _client;

  WeatherService({http.Client? client}) : _client = client ?? http.Client();

  Future<dynamic> _get(String path, Map<String, String> params) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/$path').replace(
      queryParameters: {
        ...params,
        'appid': ApiConfig.apiKey,
        'units': 'metric',
      },
    );

    http.Response res;
    try {
      res = await _client.get(uri).timeout(const Duration(seconds: 10));
    } on SocketException {
      throw const WeatherException(
        WeatherErrorType.noInternet,
        'No internet connection. Please check your network and try again.',
      );
    } on http.ClientException {
      throw const WeatherException(
        WeatherErrorType.noInternet,
        'No internet connection. Please check your network and try again.',
      );
    } on TimeoutException {
      throw const WeatherException(
        WeatherErrorType.timeout,
        'The request timed out. Please try again.',
      );
    }

    switch (res.statusCode) {
      case 200:
        try {
          return json.decode(res.body);
        } on FormatException {
          throw const WeatherException(
            WeatherErrorType.server,
            'Received an invalid response from the server.',
          );
        }
      case 401:
        throw const WeatherException(
          WeatherErrorType.invalidKey,
          'Invalid API key. Please check your OpenWeatherMap key '
          '(new keys can take a little while to activate).',
        );
      case 404:
        throw const WeatherException(
          WeatherErrorType.cityNotFound,
          'City not found. Please check the spelling and try again.',
        );
      case 429:
        throw const WeatherException(
          WeatherErrorType.rateLimit,
          'Too many requests. Please wait a moment and try again.',
        );
      default:
        if (res.statusCode >= 500) {
          throw const WeatherException(
            WeatherErrorType.server,
            'Weather server error. Please try again later.',
          );
        }
        throw WeatherException(
          WeatherErrorType.unknown,
          'Something went wrong (code ${res.statusCode}).',
        );
    }
  }

  T _parse<T>(T Function() parser) {
    try {
      return parser();
    } catch (_) {
      throw const WeatherException(
        WeatherErrorType.unknown,
        'Unexpected data received from the weather service.',
      );
    }
  }

  Future<WeatherModel> fetchCurrent(String city) async {
    final data = await _get('weather', {'q': city});
    return _parse(() => WeatherModel.fromJson(data as Map<String, dynamic>));
  }

  /// Current weather for coordinates (used by "my location").
  Future<WeatherModel> fetchCurrentAt(double lat, double lon) async {
    final data = await _get('weather', {
      'lat': lat.toString(),
      'lon': lon.toString(),
    });
    return _parse(() => WeatherModel.fromJson(data as Map<String, dynamic>));
  }

  /// Forecast for coordinates (used by "my location").
  Future<ForecastBundle> fetchForecastAt(double lat, double lon) async {
    final data = await _get('forecast', {
      'lat': lat.toString(),
      'lon': lon.toString(),
    });
    return _parse(() => ForecastBundle.fromJson(data as Map<String, dynamic>));
  }

  Future<ForecastBundle> fetchForecast(String city) async {
    final data = await _get('forecast', {'q': city});
    return _parse(() => ForecastBundle.fromJson(data as Map<String, dynamic>));
  }

  Future<AirQuality> fetchAirQuality(double lat, double lon) async {
    final data = await _get('air_pollution', {
      'lat': lat.toString(),
      'lon': lon.toString(),
    });
    return _parse(() => AirQuality.fromJson(data as Map<String, dynamic>));
  }

  /// Hourly air-pollution forecast (about 4 days). Never throws: returns an
  /// empty list when it is not available.
  Future<List<AirPoint>> fetchAirForecast(
    double lat,
    double lon,
    int tzOffsetSeconds,
  ) async {
    try {
      final data = await _get('air_pollution/forecast', {
        'lat': lat.toString(),
        'lon': lon.toString(),
      });
      final list = (data['list'] as List).cast<Map<String, dynamic>>();
      return list.map((e) {
        final comps = (e['components'] as Map<String, dynamic>?) ?? {};
        final t = DateTime.fromMillisecondsSinceEpoch(
          ((e['dt'] as num).toInt() + tzOffsetSeconds) * 1000,
          isUtc: true,
        );
        return AirPoint(
          time: DateTime.utc(t.year, t.month, t.day, t.hour),
          pm25: asDouble(comps['pm2_5']),
        );
      }).toList();
    } catch (_) {
      return const [];
    }
  }
}
