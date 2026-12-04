import '../utils/aqi_calculator.dart';
import 'weather_model.dart' show asDouble;

/// Air quality built from the /air_pollution endpoint (PM2.5 -> US AQI).
class AirQuality {
  final int aqi;
  final double pm25;

  const AirQuality({required this.aqi, required this.pm25});

  String get label => AqiCalculator.label(aqi);

  /// Position (0..1) of the marker on the gradient bar.
  double get position => (aqi / 300).clamp(0.0, 1.0).toDouble();

  factory AirQuality.fromJson(Map<String, dynamic> json) {
    final first = (json['list'] as List).first as Map<String, dynamic>;
    final comps = (first['components'] as Map<String, dynamic>?) ?? {};
    final pm25 = asDouble(comps['pm2_5']);
    return AirQuality(aqi: AqiCalculator.fromPm25(pm25), pm25: pm25);
  }

  Map<String, dynamic> toMap() => {'aqi': aqi, 'pm25': pm25};

  factory AirQuality.fromMap(Map<String, dynamic> map) {
    final pm25 = asDouble(map['pm25']);
    return AirQuality(
      aqi: map['aqi'] is num
          ? (map['aqi'] as num).toInt()
          : AqiCalculator.fromPm25(pm25),
      pm25: pm25,
    );
  }
}
