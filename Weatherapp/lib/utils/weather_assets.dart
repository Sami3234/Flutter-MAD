import 'package:flutter/material.dart';

import 'weather_painter.dart';

/// Maps OpenWeatherMap icon codes (01d, 10n ...) to the local 3D PNG icons.
class WeatherAssets {
  static const String _dir = 'assets/icons/weather/';

  static String fileFor(String code) {
    if (code.length < 2) return '${_dir}cloud.png';
    final night = code.endsWith('n');
    switch (code.substring(0, 2)) {
      case '01':
        return night ? '${_dir}moon.png' : '${_dir}sun.png';
      case '02':
        return night ? '${_dir}moon_cloud.png' : '${_dir}sun_cloud.png';
      case '03':
      case '04':
        return '${_dir}cloud.png';
      case '09':
      case '10':
        return '${_dir}rain_cloud.png';
      case '11':
        return '${_dir}storm.png';
      case '13':
        return '${_dir}snow.png';
      case '50':
        return '${_dir}mist.png';
      default:
        return '${_dir}cloud.png';
    }
  }
}

/// 3D weather icon: the PNG asset, or a painted vector icon if it is missing.
class WeatherIcon extends StatelessWidget {
  final String code;
  final double size;

  const WeatherIcon({super.key, required this.code, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      WeatherAssets.fileFor(code),
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stack) =>
          PaintedWeatherIcon(code: code, size: size),
    );
  }
}
