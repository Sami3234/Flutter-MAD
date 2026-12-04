import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/details_model.dart';
import '../models/forecast_model.dart';
import '../models/weather_model.dart' show asDouble, asInt;

/// Live reading "right now" (Open-Meteo updates it every 15 minutes).
class NowReading {
  final double temp;
  final double feelsLike;
  final int humidity;

  const NowReading({
    required this.temp,
    required this.feelsLike,
    required this.humidity,
  });
}

/// Extra data that the free OpenWeatherMap plan does not provide.
class ExtraForecast {
  final List<DailyItem> daily; // up to 7 days, starting today
  final double? uvToday;
  final NowReading? now;

  /// Hour-by-hour details for the next 7 days (humidity, wind, UV ...).
  final List<HourDetail> hours;

  /// Sunrise / sunset of each day (key = dayKey).
  final Map<int, SunTimes> sun;

  const ExtraForecast({
    required this.daily,
    required this.uvToday,
    this.now,
    this.hours = const [],
    this.sun = const {},
  });
}

/// Open-Meteo (free, no API key): 7-day forecast and UV index.
/// Never throws: returns null on any problem so the app keeps working.
class OpenMeteoService {
  final http.Client _client;

  OpenMeteoService({http.Client? client}) : _client = client ?? http.Client();

  Future<ExtraForecast?> fetch(double lat, double lon) async {
    try {
      final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
        'latitude': lat.toString(),
        'longitude': lon.toString(),
        'daily': 'weather_code,temperature_2m_max,temperature_2m_min,'
            'precipitation_probability_max,uv_index_max,sunrise,sunset',
        'hourly': 'relative_humidity_2m,pressure_msl,visibility,'
            'wind_speed_10m,wind_direction_10m,uv_index',
        'wind_speed_unit': 'ms',
        'current': 'temperature_2m,apparent_temperature,relative_humidity_2m',
        'timezone': 'auto',
        'forecast_days': '7',
      });
      final res = await _client.get(uri).timeout(const Duration(seconds: 10));
      if (res.statusCode != 200) return null;

      final root = json.decode(res.body) as Map<String, dynamic>;
      final d = root['daily'] as Map<String, dynamic>;
      final times = d['time'] as List;
      final codes = d['weather_code'] as List;
      final maxT = d['temperature_2m_max'] as List;
      final minT = d['temperature_2m_min'] as List;
      final pops = (d['precipitation_probability_max'] as List?) ?? const [];
      final uvs = (d['uv_index_max'] as List?) ?? const [];

      final days = <DailyItem>[];
      for (var i = 0; i < times.length; i++) {
        final code = asInt(codes[i]);
        days.add(DailyItem(
          date: DateTime.parse(times[i] as String),
          min: asDouble(minT[i]),
          max: asDouble(maxT[i]),
          pop: i < pops.length ? asDouble(pops[i]) / 100 : 0,
          icon: _icon(code),
          condition: _condition(code),
        ));
      }
      if (days.isEmpty) return null;

      final uv = (uvs.isNotEmpty && uvs.first is num)
          ? (uvs.first as num).toDouble()
          : null;
      // "Right now" reading (optional: ignored if missing or malformed).
      NowReading? now;
      final cur = root['current'];
      if (cur is Map<String, dynamic> && cur['temperature_2m'] is num) {
        now = NowReading(
          temp: asDouble(cur['temperature_2m']),
          feelsLike: cur['apparent_temperature'] is num
              ? asDouble(cur['apparent_temperature'])
              : asDouble(cur['temperature_2m']),
          humidity: asInt(cur['relative_humidity_2m']),
        );
      }

      return ExtraForecast(
        daily: days,
        uvToday: uv,
        now: now,
        hours: _parseHours(root['hourly']),
        sun: _parseSun(d),
      );
    } catch (_) {
      return null;
    }
  }

  static DateTime _wall(String iso) {
    final t = DateTime.parse(iso);
    return DateTime.utc(t.year, t.month, t.day, t.hour, t.minute);
  }

  /// Never throws: returns an empty list when the data is missing.
  List<HourDetail> _parseHours(dynamic raw) {
    try {
      if (raw is! Map<String, dynamic>) return const [];
      final times = raw['time'] as List;
      double? at(String key, int i) {
        final l = raw[key];
        if (l is List && i < l.length && l[i] is num) {
          return (l[i] as num).toDouble();
        }
        return null;
      }

      final out = <HourDetail>[];
      for (var i = 0; i < times.length; i++) {
        final t = _wall(times[i] as String);
        final vis = at('visibility', i);
        final deg = at('wind_direction_10m', i);
        out.add(HourDetail(
          time: DateTime.utc(t.year, t.month, t.day, t.hour),
          humidity: at('relative_humidity_2m', i),
          windSpeed: at('wind_speed_10m', i),
          windDeg: deg?.round(),
          pressure: at('pressure_msl', i),
          // OpenWeatherMap caps visibility at 10 km, do the same.
          visibility: vis == null ? null : vis.clamp(0.0, 10000.0).toDouble(),
          uv: at('uv_index', i),
        ));
      }
      return out;
    } catch (_) {
      return const [];
    }
  }

  Map<int, SunTimes> _parseSun(Map<String, dynamic> d) {
    try {
      final rise = d['sunrise'] as List;
      final set = d['sunset'] as List;
      final out = <int, SunTimes>{};
      for (var i = 0; i < rise.length && i < set.length; i++) {
        final r = _wall(rise[i] as String);
        out[dayKey(r)] = SunTimes(r, _wall(set[i] as String));
      }
      return out;
    } catch (_) {
      return const {};
    }
  }

  /// WMO weather code -> OpenWeatherMap-style icon code (used by WeatherIcon).
  String _icon(int c) {
    if (c == 0) return '01d';
    if (c == 1 || c == 2) return '02d';
    if (c == 3) return '04d';
    if (c == 45 || c == 48) return '50d';
    if ((c >= 51 && c <= 67) || (c >= 80 && c <= 82)) return '10d';
    if ((c >= 71 && c <= 77) || c == 85 || c == 86) return '13d';
    if (c >= 95) return '11d';
    return '03d';
  }

  String _condition(int c) {
    if (c == 0) return 'Clear';
    if (c <= 2) return 'Partly Cloudy';
    if (c == 3) return 'Cloudy';
    if (c == 45 || c == 48) return 'Fog';
    if ((c >= 51 && c <= 67) || (c >= 80 && c <= 82)) return 'Rain';
    if ((c >= 71 && c <= 77) || c == 85 || c == 86) return 'Snow';
    if (c >= 95) return 'Thunderstorm';
    return 'Cloudy';
  }
}
