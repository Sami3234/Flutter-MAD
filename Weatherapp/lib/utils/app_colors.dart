import 'package:flutter/material.dart';

class AppColors {
  static const Color top = Color(0xFF2B9DB8);
  static const Color mid = Color(0xFF3AB2CE);
  static const Color bottom = Color(0xFF2A9BB5);
  static const Color dark = Color(0xFF0B5568); // selected pill
  static const Color rain = Color(0xFF1E3FD8); // rain percentage text
  static const Color navBar = Color(0xFF36ACCB);
  static const Color sheetFill = Color(0xFF2690AB);

  /// White with the given opacity (0..1).
  static Color white(double opacity) => Color.fromRGBO(255, 255, 255, opacity);

  static const LinearGradient background = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [top, mid, bottom],
  );

  static const LinearGradient cityCard = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF33B3D2), Color(0xFF5AD3EB)],
  );

  static const LinearGradient tile = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color.fromRGBO(255, 255, 255, 0.24), Color.fromRGBO(255, 255, 255, 0.10)],
  );

  static const LinearGradient aqiBar = LinearGradient(
    colors: [
      Color(0xFF4CAF50),
      Color(0xFF6FA8A0),
      Color(0xFF8A6FA6),
      Color(0xFFB04A5A),
    ],
  );
}
