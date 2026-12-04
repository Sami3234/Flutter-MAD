import 'dart:math' as math;

import '../models/air_quality_model.dart';
import '../models/details_model.dart';
import '../models/forecast_model.dart';
import '../models/weather_model.dart';
import 'aqi_calculator.dart';
import 'formatters.dart';

/// Builds the "Weather Details" values for "now", one hour or one day.
class DetailsBuilder {
  final WeatherModel w;
  final List<HourDetail> hours;
  final List<AirPoint> air;
  final AirQuality? airNow;
  final Map<int, SunTimes> sun;
  final double? uvToday;

  const DetailsBuilder({
    required this.w,
    required this.hours,
    required this.air,
    required this.airNow,
    required this.sun,
    required this.uvToday,
  });

  DateTime get _now => Fmt.cityNow(w.timezone);

  // ---- helpers ----

  SunTimes _sunFor(DateTime t) {
    final s = sun[dayKey(t)];
    if (s != null) return s;
    // Fallback: shift today's sunrise / sunset by the number of days.
    final rise = Fmt.local(w.sunrise, w.timezone);
    final set = Fmt.local(w.sunset, w.timezone);
    final diff = DateTime.utc(t.year, t.month, t.day)
        .difference(DateTime.utc(rise.year, rise.month, rise.day))
        .inDays;
    return SunTimes(
      rise.add(Duration(days: diff)),
      set.add(Duration(days: diff)),
    );
  }

  double _progress(SunTimes s, DateTime t) {
    final span = s.set.difference(s.rise).inSeconds.toDouble();
    if (span <= 0) return 0.5;
    final done = t.difference(s.rise).inSeconds.toDouble();
    return (done / span).clamp(0.0, 1.0).toDouble();
  }

  HourDetail? _nearestHour(DateTime t, {int maxHours = 2}) {
    final target = wall(t);
    HourDetail? best;
    var bestD = 1 << 30;
    for (final h in hours) {
      final d = h.time.difference(target).inHours.abs();
      if (d < bestD) {
        bestD = d;
        best = h;
      }
    }
    return bestD <= maxHours ? best : null;
  }

  AirQuality? _airAt(DateTime t) {
    final target = wall(t);
    AirPoint? best;
    var bestD = 1 << 30;
    for (final a in air) {
      final d = a.time.difference(target).inHours.abs();
      if (d < bestD) {
        bestD = d;
        best = a;
      }
    }
    if (best == null || bestD > 1) return null;
    return AirQuality(aqi: AqiCalculator.fromPm25(best.pm25), pm25: best.pm25);
  }

  double? _avg(Iterable<double?> values) {
    final v = values.whereType<double>().toList();
    if (v.isEmpty) return null;
    return v.reduce((a, b) => a + b) / v.length;
  }

  double? _meanDir(List<HourDetail> hs) {
    var sx = 0.0;
    var sy = 0.0;
    for (final h in hs) {
      if (h.windSpeed == null || h.windDeg == null) continue;
      final rad = h.windDeg! * math.pi / 180;
      sx += h.windSpeed! * math.sin(rad);
      sy += h.windSpeed! * math.cos(rad);
    }
    if (sx == 0 && sy == 0) return null;
    final deg = math.atan2(sx, sy) * 180 / math.pi;
    return deg < 0 ? deg + 360 : deg;
  }

  // ---- views ----

  /// Current conditions (the "Now" hour).
  DetailsView forNow() {
    final now = _now;
    final hd = _nearestHour(now, maxHours: 1);
    final s = _sunFor(now);
    return DetailsView(
      label: 'Now',
      tempText: Fmt.temp(w.temp),
      windSpeed: w.windSpeed,
      windDeg: w.windDeg.toDouble(),
      humidity: w.humidity.toDouble(),
      uv: hd?.uv ?? uvToday,
      pressure: w.pressure.toDouble(),
      visibility: w.visibility.toDouble(),
      air: airNow,
      sunrise: s.rise,
      sunset: s.set,
      sunProgress: _progress(s, now),
    );
  }

  /// One hour from the hourly forecast.
  DetailsView forHour(HourlyItem step, {required bool isNow}) {
    if (isNow) return forNow();
    final hd = _nearestHour(step.time);
    final s = _sunFor(step.time);
    return DetailsView(
      label: Fmt.hour(step.time),
      tempText: Fmt.temp(step.temp),
      windSpeed: hd?.windSpeed,
      windDeg: hd?.windDeg?.toDouble(),
      humidity: hd?.humidity,
      uv: hd?.uv,
      pressure: hd?.pressure,
      visibility: hd?.visibility,
      air: _airAt(step.time),
      sunrise: s.rise,
      sunset: s.set,
      sunProgress: _progress(s, step.time),
    );
  }

  /// One day from the weekly forecast (averages, UV = highest of the day).
  DetailsView forDay(DailyItem d) {
    final key = dayKey(d.date);
    final hs = hours.where((h) => dayKey(h.time) == key).toList();
    final isToday = key == dayKey(_now);

    final uvs = hs.map((h) => h.uv).whereType<double>().toList();
    double? uv = uvs.isEmpty ? null : uvs.reduce(math.max);
    if (uv == null && isToday) uv = uvToday;

    final pts = air.where((a) => dayKey(a.time) == key).toList();
    AirQuality? aq;
    if (pts.isNotEmpty) {
      final pm = pts.map((a) => a.pm25).reduce((a, b) => a + b) / pts.length;
      aq = AirQuality(aqi: AqiCalculator.fromPm25(pm), pm25: pm);
    }

    final s = _sunFor(d.date);
    return DetailsView(
      label: Fmt.day(d.date),
      tempText: '${d.min.round()}°–${d.max.round()}°C',
      windSpeed: _avg(hs.map((h) => h.windSpeed)),
      windDeg: _meanDir(hs),
      humidity: _avg(hs.map((h) => h.humidity)),
      uv: uv,
      pressure: _avg(hs.map((h) => h.pressure)),
      visibility: _avg(hs.map((h) => h.visibility)),
      air: aq,
      sunrise: s.rise,
      sunset: s.set,
      sunProgress: isToday ? _progress(s, _now) : null,
    );
  }
}
