import 'weather_model.dart' show asDouble, asInt;

/// One forecast entry (time is already in the city's local time).
class HourlyItem {
  final DateTime time;
  final double temp;
  final double pop; // probability of precipitation 0..1
  final String icon;
  final String condition;

  // Extra readings (only available for items parsed from the API).
  final double? humidity;
  final double? pressure;
  final double? windSpeed;
  final int? windDeg;
  final double? visibility;

  const HourlyItem({
    required this.time,
    required this.temp,
    required this.pop,
    required this.icon,
    required this.condition,
    this.humidity,
    this.pressure,
    this.windSpeed,
    this.windDeg,
    this.visibility,
  });

  Map<String, dynamic> toMap() => {
        'time': time.millisecondsSinceEpoch,
        'temp': temp,
        'pop': pop,
        'icon': icon,
        'condition': condition,
        'humidity': humidity,
        'pressure': pressure,
        'windSpeed': windSpeed,
        'windDeg': windDeg,
        'visibility': visibility,
      };

  factory HourlyItem.fromMap(Map<String, dynamic> map) => HourlyItem(
        time: DateTime.fromMillisecondsSinceEpoch(
          asInt(map['time']),
          isUtc: true,
        ),
        temp: asDouble(map['temp']),
        pop: asDouble(map['pop']),
        icon: (map['icon'] as String?) ?? '01d',
        condition: (map['condition'] as String?) ?? '',
        humidity: (map['humidity'] as num?)?.toDouble(),
        pressure: (map['pressure'] as num?)?.toDouble(),
        windSpeed: (map['windSpeed'] as num?)?.toDouble(),
        windDeg: (map['windDeg'] as num?)?.toInt(),
        visibility: (map['visibility'] as num?)?.toDouble(),
      );
}

/// One day summary built from the 3-hourly entries.
class DailyItem {
  final DateTime date;
  final double min;
  final double max;
  final double pop;
  final String icon;
  final String condition;

  const DailyItem({
    required this.date,
    required this.min,
    required this.max,
    required this.pop,
    required this.icon,
    required this.condition,
  });

  Map<String, dynamic> toMap() => {
        'date': DateTime.utc(date.year, date.month, date.day).toIso8601String(),
        'min': min,
        'max': max,
        'pop': pop,
        'icon': icon,
        'condition': condition,
      };

  factory DailyItem.fromMap(Map<String, dynamic> map) => DailyItem(
        date: DateTime.parse(map['date'] as String),
        min: asDouble(map['min']),
        max: asDouble(map['max']),
        pop: asDouble(map['pop']),
        icon: (map['icon'] as String?) ?? '01d',
        condition: (map['condition'] as String?) ?? '',
      );
}

class _Raw {
  final HourlyItem item;
  final double min;
  final double max;
  _Raw(this.item, this.min, this.max);
}

/// Parsed /forecast response.
class ForecastBundle {
  final List<HourlyItem> hourly; // 3-hourly from the API
  final List<DailyItem> daily;

  const ForecastBundle({required this.hourly, required this.daily});

  /// Same hourly data, but with a different daily list (e.g. 7 days).
  ForecastBundle copyWithDaily(List<DailyItem> newDaily) =>
      ForecastBundle(hourly: hourly, daily: newDaily);

  /// Builds a 1-hour step list starting at "Now" (the current hour), like in
  /// the design. The free API is 3-hourly, so temperatures in between are
  /// interpolated; icon and rain chance come from the nearest entry.
  List<HourlyItem> hourlySteps({
    required DateTime nowLocal,
    required double nowTemp,
    required String nowIcon,
    int count = 12,
  }) {
    final start = DateTime.utc(
      nowLocal.year,
      nowLocal.month,
      nowLocal.day,
      nowLocal.hour,
    );

    final points = <HourlyItem>[
      HourlyItem(
        time: start,
        temp: nowTemp,
        pop: hourly.isEmpty ? 0 : hourly.first.pop,
        icon: nowIcon,
        condition: '',
      ),
      ...hourly.where((h) => h.time.isAfter(start)),
    ];

    final out = <HourlyItem>[];
    for (var i = 0; i < points.length - 1 && out.length < count; i++) {
      final a = points[i];
      final b = points[i + 1];
      final hours = b.time.difference(a.time).inHours;
      if (hours <= 0) continue;
      for (var k = 0; k < hours && out.length < count; k++) {
        final f = k / hours;
        out.add(HourlyItem(
          time: a.time.add(Duration(hours: k)),
          temp: a.temp + (b.temp - a.temp) * f,
          pop: f < 0.5 ? a.pop : b.pop,
          icon: f < 0.5 ? a.icon : b.icon,
          condition: f < 0.5 ? a.condition : b.condition,
        ));
      }
    }
    if (out.isEmpty) out.add(points.first);
    return out;
  }

  factory ForecastBundle.fromJson(Map<String, dynamic> json) {
    final tz = asInt((json['city'] as Map<String, dynamic>)['timezone']);
    final list = (json['list'] as List).cast<Map<String, dynamic>>();

    final hourly = <HourlyItem>[];
    final groups = <String, List<_Raw>>{};

    for (final e in list) {
      final w = (e['weather'] as List).first as Map<String, dynamic>;
      final m = e['main'] as Map<String, dynamic>;
      final time = DateTime.fromMillisecondsSinceEpoch(
        (asInt(e['dt']) + tz) * 1000,
        isUtc: true,
      );
      final wind = e['wind'] is Map<String, dynamic>
          ? e['wind'] as Map<String, dynamic>
          : <String, dynamic>{};
      final item = HourlyItem(
        time: time,
        temp: asDouble(m['temp']),
        pop: asDouble(e['pop']),
        icon: (w['icon'] as String?) ?? '01d',
        condition: (w['main'] as String?) ?? '',
        humidity: m['humidity'] is num ? asDouble(m['humidity']) : null,
        pressure: m['pressure'] is num ? asDouble(m['pressure']) : null,
        windSpeed: wind['speed'] is num ? asDouble(wind['speed']) : null,
        windDeg: wind['deg'] is num ? asInt(wind['deg']) : null,
        visibility: e['visibility'] is num ? asDouble(e['visibility']) : null,
      );
      hourly.add(item);

      final key = '${time.year}-${time.month}-${time.day}';
      groups
          .putIfAbsent(key, () => [])
          .add(_Raw(item, asDouble(m['temp_min']), asDouble(m['temp_max'])));
    }

    final daily = groups.values.map((g) {
      // Use the entry closest to 1 PM for the day's icon.
      final pick = g.reduce((a, b) =>
          (a.item.time.hour - 13).abs() <= (b.item.time.hour - 13).abs()
              ? a
              : b);
      return DailyItem(
        date: g.first.item.time,
        min: g.map((r) => r.min).reduce((a, b) => a < b ? a : b),
        max: g.map((r) => r.max).reduce((a, b) => a > b ? a : b),
        pop: g.map((r) => r.item.pop).reduce((a, b) => a > b ? a : b),
        icon: pick.item.icon.replaceAll('n', 'd'),
        condition: pick.item.condition,
      );
    }).take(6).toList();

    return ForecastBundle(hourly: hourly, daily: daily);
  }

  Map<String, dynamic> toMap() => {
        'hourly': hourly.map((h) => h.toMap()).toList(),
        'daily': daily.map((d) => d.toMap()).toList(),
      };

  factory ForecastBundle.fromMap(Map<String, dynamic> map) => ForecastBundle(
        hourly: ((map['hourly'] as List?) ?? const [])
            .map((e) => HourlyItem.fromMap(e as Map<String, dynamic>))
            .toList(),
        daily: ((map['daily'] as List?) ?? const [])
            .map((e) => DailyItem.fromMap(e as Map<String, dynamic>))
            .toList(),
      );
}
