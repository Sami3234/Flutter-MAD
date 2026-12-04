import 'package:intl/intl.dart';

class Fmt {
  /// Converts unix seconds (UTC) to the city's local time.
  static DateTime local(int unixSeconds, int tzOffsetSeconds) =>
      DateTime.fromMillisecondsSinceEpoch(
        (unixSeconds + tzOffsetSeconds) * 1000,
        isUtc: true,
      );

  static DateTime cityNow(int tzOffsetSeconds) =>
      DateTime.now().toUtc().add(Duration(seconds: tzOffsetSeconds));

  static String hour(DateTime d) => DateFormat('h a').format(d);
  static String day(DateTime d) => DateFormat('E').format(d);
  static String clock(DateTime d) => DateFormat('HH:mm').format(d);
  static String temp(double t) => '${t.round()}°C';
  static String percent(double fraction) => '${(fraction * 100).round()}%';

  static String titleCase(String s) => s
      .split(' ')
      .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
      .join(' ');

  /// UV tile text, e.g. "2 Very Weak".
  static String uvLabel(double uv) {
    final v = uv.round();
    String word;
    if (v <= 2) {
      word = 'Very Weak';
    } else if (v <= 5) {
      word = 'Moderate';
    } else if (v <= 7) {
      word = 'High';
    } else if (v <= 10) {
      word = 'Very High';
    } else {
      word = 'Extreme';
    }
    return '$v $word';
  }

  /// 16-point compass direction from degrees.
  static String windDir(int deg) {
    const dirs = [
      'N', 'NNE', 'NE', 'ENE', 'E', 'ESE', 'SE', 'SSE',
      'S', 'SSW', 'SW', 'WSW', 'W', 'WNW', 'NW', 'NNW',
    ];
    return dirs[((deg % 360) / 22.5 + 0.5).floor() % 16];
  }

  /// Short wind description from speed in m/s.
  static String windWord(double ms) {
    if (ms < 0.3) return 'Calm';
    if (ms < 1.6) return 'Light Air';
    if (ms < 5.5) return 'Breeze';
    if (ms < 10.8) return 'Strong';
    if (ms < 17.2) return 'Gale';
    return 'Storm';
  }
}
