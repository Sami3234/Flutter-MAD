import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/formatters.dart';
import 'app_icon.dart';
import 'glass_container.dart';

/// Sunrise / sunset card with a semicircle arc and the sun's position.
/// [progress] is null when the sun should not be drawn (a future day).
class SunArcCard extends StatelessWidget {
  final DateTime sunrise; // city local time
  final DateTime sunset; // city local time
  final double? progress;

  const SunArcCard({
    super.key,
    required this.sunrise,
    required this.sunset,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: EdgeInsets.zero,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.white(0.22), AppColors.white(0.10)],
      ),
      child: SizedBox(
        height: 120,
        child: Stack(
          children: [
            Positioned.fill(child: CustomPaint(painter: _ArcPainter(progress))),
            Positioned(
              left: 14,
              bottom: 8,
              child: _label(AppIcons.sunrise, 'Sunrise', Fmt.clock(sunrise)),
            ),
            Positioned(
              right: 14,
              bottom: 8,
              child: _label(AppIcons.moon, 'Sunset', Fmt.clock(sunset)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(Icon3D icon, String title, String time) {
    return Column(
      children: [
        AppIcon3D(icon, size: 30),
        Text(title, style: TextStyle(fontSize: 10, color: AppColors.white(0.85))),
        Text(
          time,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

class _ArcPainter extends CustomPainter {
  final double? progress;
  _ArcPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(72, 18, size.width - 144, (size.height - 18) * 2);

    final fill = Paint()
      ..color = AppColors.white(0.10)
      ..style = PaintingStyle.fill;
    final stroke = Paint()
      ..color = AppColors.white(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    canvas.drawArc(rect, math.pi, math.pi, true, fill);
    canvas.drawArc(rect, math.pi, math.pi, false, stroke);

    final pr = progress;
    if (pr == null) return; // no sun marker for a future day

    final angle = math.pi + math.pi * pr;
    final c = rect.center;
    final pos = Offset(
      c.dx + rect.width / 2 * math.cos(angle),
      c.dy + rect.height / 2 * math.sin(angle),
    );
    canvas.drawCircle(pos, 13, Paint()..color = const Color(0x55FFC107));
    canvas.drawCircle(pos, 7, Paint()..color = const Color(0xFFFFC107));
  }

  @override
  bool shouldRepaint(covariant _ArcPainter old) => old.progress != progress;
}
