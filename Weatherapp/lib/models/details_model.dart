import 'air_quality_model.dart';
import 'forecast_model.dart';

/// Wall-clock helpers. All times in the app are the city's local clock time
/// stored in a UTC DateTime, so these keys are time-zone safe.
int hourKey(DateTime t) => ((t.year * 100 + t.month) * 100 + t.day) * 100 + t.hour;
int dayKey(DateTime t) => (t.year * 100 + t.month) * 100 + t.day;
DateTime wall(DateTime t) => DateTime.utc(t.year, t.month, t.day, t.hour);

/// Weather details of one hour (used for the "Weather Details" tiles).
class HourDetail {
  final DateTime time; // city wall-clock time (UTC flagged)
  final double? humidity;
  final double? windSpeed; // m/s
  final int? windDeg;
  final double? pressure; // hPa
  final double? visibility; // meters
  final double? uv;

  const HourDetail({
    required this.time,
    this.humidity,
    this.windSpeed,
    this.windDeg,
    this.pressure,
    this.visibility,
    this.uv,
  });

  factory HourDetail.fromHourly(HourlyItem h) => HourDetail(
        time: wall(h.time),
        humidity: h.humidity,
        windSpeed: h.windSpeed,
        windDeg: h.windDeg,
        pressure: h.pressure,
        visibility: h.visibility,
      );

  Map<String, dynamic> toMap() => {
        'time': time.millisecondsSinceEpoch,
        'humidity': humidity,
        'windSpeed': windSpeed,
        'windDeg': windDeg,
        'pressure': pressure,
        'visibility': visibility,
        'uv': uv,
      };

  factory HourDetail.fromMap(Map<String, dynamic> map) => HourDetail(
        time: DateTime.fromMillisecondsSinceEpoch(
          (map['time'] as num).toInt(),
          isUtc: true,
        ),
        humidity: (map['humidity'] as num?)?.toDouble(),
        windSpeed: (map['windSpeed'] as num?)?.toDouble(),
        windDeg: (map['windDeg'] as num?)?.toInt(),
        pressure: (map['pressure'] as num?)?.toDouble(),
        visibility: (map['visibility'] as num?)?.toDouble(),
        uv: (map['uv'] as num?)?.toDouble(),
      );
}

/// One air-pollution forecast point.
class AirPoint {
  final DateTime time; // city wall-clock time (UTC flagged)
  final double pm25;
  const AirPoint({required this.time, required this.pm25});

  Map<String, dynamic> toMap() => {
        'time': time.millisecondsSinceEpoch,
        'pm25': pm25,
      };

  factory AirPoint.fromMap(Map<String, dynamic> map) => AirPoint(
        time: DateTime.fromMillisecondsSinceEpoch(
          (map['time'] as num).toInt(),
          isUtc: true,
        ),
        pm25: (map['pm25'] as num).toDouble(),
      );
}

class SunTimes {
  final DateTime rise; // city wall-clock time
  final DateTime set;
  const SunTimes(this.rise, this.set);

  Map<String, dynamic> toMap() => {
        'rise': rise.millisecondsSinceEpoch,
        'set': set.millisecondsSinceEpoch,
      };

  factory SunTimes.fromMap(Map<String, dynamic> map) => SunTimes(
        DateTime.fromMillisecondsSinceEpoch(
          (map['rise'] as num).toInt(),
          isUtc: true,
        ),
        DateTime.fromMillisecondsSinceEpoch(
          (map['set'] as num).toInt(),
          isUtc: true,
        ),
      );
}

/// Everything the "Weather Details" section shows for the selected hour/day.
class DetailsView {
  final String label; // "Now", "3 PM", "Tue"
  final String tempText;
  final double? windSpeed;
  final double? windDeg;
  final double? humidity;
  final double? uv;
  final double? pressure;
  final double? visibility; // meters
  final AirQuality? air;
  final DateTime sunrise;
  final DateTime sunset;

  /// Sun position on the arc (0..1), or null to hide the sun.
  final double? sunProgress;

  const DetailsView({
    required this.label,
    required this.tempText,
    required this.windSpeed,
    required this.windDeg,
    required this.humidity,
    required this.uv,
    required this.pressure,
    required this.visibility,
    required this.air,
    required this.sunrise,
    required this.sunset,
    required this.sunProgress,
  });
}
