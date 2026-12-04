import 'package:flutter/material.dart';

/// A 3D icon (transparent PNG in assets/icons/details/) with a plain
/// Material icon as a safety fallback, so the UI never breaks.
class Icon3D {
  final String asset;
  final IconData fallback;
  const Icon3D(this.asset, this.fallback);
}

/// All 3D icons used in the Air Quality, Weather Details and Sun cards.
/// To use your own artwork, replace the PNG files in assets/icons/details/
/// (keep the same file names, transparent PNG, 256x256 or larger).
class AppIcons {
  static const String _dir = 'assets/icons/details/';

  static const thermometer =
      Icon3D('${_dir}thermometer.png', Icons.thermostat);
  static const wind = Icon3D('${_dir}wind.png', Icons.air);
  static const droplet =
      Icon3D('${_dir}droplet.png', Icons.water_drop_outlined);
  static const sun = Icon3D('${_dir}sun.png', Icons.wb_sunny_outlined);
  static const gauge = Icon3D('${_dir}gauge.png', Icons.speed);
  static const eye = Icon3D('${_dir}eye.png', Icons.visibility_outlined);
  static const sunrise = Icon3D('${_dir}sunrise.png', Icons.wb_twilight);
  static const moon = Icon3D('${_dir}moon.png', Icons.nights_stay_outlined);
}

class AppIcon3D extends StatelessWidget {
  final Icon3D icon;
  final double size;

  const AppIcon3D(this.icon, {super.key, this.size = 32});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      icon.asset,
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      errorBuilder: (context, error, stack) =>
          Icon(icon.fallback, size: size * 0.7, color: Colors.white),
    );
  }
}
