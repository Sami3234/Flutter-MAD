/// Converts PM2.5 (ug/m3) to the US EPA Air Quality Index (0-500),
/// so the card can show text like "25-Good Quality".
class AqiCalculator {
  // [concLow, concHigh, aqiLow, aqiHigh]
  static const List<List<double>> _breakpoints = [
    [0.0, 12.0, 0.0, 50.0],
    [12.1, 35.4, 51.0, 100.0],
    [35.5, 55.4, 101.0, 150.0],
    [55.5, 150.4, 151.0, 200.0],
    [150.5, 250.4, 201.0, 300.0],
    [250.5, 350.4, 301.0, 400.0],
    [350.5, 500.4, 401.0, 500.0],
  ];

  static int fromPm25(double pm25) {
    final c = (pm25 * 10).floor() / 10; // EPA truncates to 1 decimal
    for (final b in _breakpoints) {
      if (c <= b[1]) {
        final aqi = (b[3] - b[2]) / (b[1] - b[0]) * (c - b[0]) + b[2];
        return aqi.round();
      }
    }
    return 500;
  }

  static String label(int aqi) {
    if (aqi <= 50) return 'Good Quality';
    if (aqi <= 100) return 'Moderate Quality';
    if (aqi <= 150) return 'Unhealthy for Sensitive Groups';
    if (aqi <= 200) return 'Unhealthy';
    if (aqi <= 300) return 'Very Unhealthy';
    return 'Hazardous';
  }
}
