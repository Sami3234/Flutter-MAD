import 'dart:math' as math;

import 'package:flutter/material.dart';

enum _Kind { sun, sunCloud, cloud, rain, storm, moon, moonCloud, snow, mist }

_Kind _kindOf(String code) {
  if (code.length < 2) return _Kind.cloud;
  final night = code.endsWith('n');
  switch (code.substring(0, 2)) {
    case '01':
      return night ? _Kind.moon : _Kind.sun;
    case '02':
      return night ? _Kind.moonCloud : _Kind.sunCloud;
    case '03':
    case '04':
      return _Kind.cloud;
    case '09':
    case '10':
      return _Kind.rain;
    case '11':
      return _Kind.storm;
    case '13':
      return _Kind.snow;
    case '50':
      return _Kind.mist;
    default:
      return _Kind.cloud;
  }
}

/// Vector "3D-style" weather icon, used when a PNG asset is missing.
class PaintedWeatherIcon extends StatelessWidget {
  final String code;
  final double size;

  const PaintedWeatherIcon({super.key, required this.code, required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _WeatherPainter(_kindOf(code))),
    );
  }
}

class _WeatherPainter extends CustomPainter {
  final _Kind kind;
  _WeatherPainter(this.kind);

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    switch (kind) {
      case _Kind.sun:
        _sun(canvas, Offset(s * .5, s * .5), s * .22);
        break;
      case _Kind.sunCloud:
        _sun(canvas, Offset(s * .60, s * .36), s * .19);
        _cloud(canvas, Rect.fromLTWH(s * .06, s * .36, s * .84, s * .50));
        break;
      case _Kind.cloud:
        _cloud(
          canvas,
          Rect.fromLTWH(s * .34, s * .14, s * .58, s * .38),
          top: const Color(0xFFF2F8FB),
          bottom: const Color(0xFFB9D6E3),
        );
        _cloud(canvas, Rect.fromLTWH(s * .06, s * .34, s * .82, s * .52));
        break;
      case _Kind.rain:
        _cloud(
          canvas,
          Rect.fromLTWH(s * .10, s * .14, s * .80, s * .50),
          top: const Color(0xFFEAF3F8),
          bottom: const Color(0xFFA9C8D8),
        );
        _drops(canvas, s);
        break;
      case _Kind.storm:
        _cloud(
          canvas,
          Rect.fromLTWH(s * .10, s * .12, s * .80, s * .50),
          top: const Color(0xFFEAF3F8),
          bottom: const Color(0xFFA9C8D8),
        );
        _bolt(canvas, Rect.fromLTWH(s * .38, s * .54, s * .26, s * .38));
        break;
      case _Kind.moon:
        _moon(canvas, Offset(s * .5, s * .5), s * .26);
        break;
      case _Kind.moonCloud:
        _moon(canvas, Offset(s * .58, s * .34), s * .20);
        _cloud(canvas, Rect.fromLTWH(s * .06, s * .38, s * .84, s * .50));
        break;
      case _Kind.snow:
        _cloud(
          canvas,
          Rect.fromLTWH(s * .10, s * .14, s * .80, s * .50),
          top: const Color(0xFFEAF3F8),
          bottom: const Color(0xFFA9C8D8),
        );
        final p = Paint()..color = Colors.white;
        for (var i = 0; i < 3; i++) {
          canvas.drawCircle(Offset(s * (.32 + .18 * i), s * (.76 + (i % 2) * .08)), s * .035, p);
        }
        break;
      case _Kind.mist:
        _cloud(
          canvas,
          Rect.fromLTWH(s * .14, s * .12, s * .72, s * .46),
          top: const Color(0xFFEAF3F8),
          bottom: const Color(0xFFA9C8D8),
        );
        final line = Paint()
          ..color = const Color(0xCCFFFFFF)
          ..strokeWidth = s * .04
          ..strokeCap = StrokeCap.round;
        for (var i = 0; i < 3; i++) {
          final y = s * (.68 + .1 * i);
          canvas.drawLine(Offset(s * (.22 + .04 * i), y), Offset(s * (.78 - .04 * i), y), line);
        }
        break;
    }
  }

  Path _cloudPath(Rect r) {
    final w = r.width;
    final h = r.height;
    return Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(r.left, r.top + h * .40, w, h * .60),
        Radius.circular(h * .30),
      ))
      ..addOval(Rect.fromCircle(
        center: Offset(r.left + w * .32, r.top + h * .42),
        radius: h * .30,
      ))
      ..addOval(Rect.fromCircle(
        center: Offset(r.left + w * .60, r.top + h * .36),
        radius: h * .36,
      ));
  }

  void _cloud(
    Canvas c,
    Rect r, {
    Color top = Colors.white,
    Color bottom = const Color(0xFFCFE6F0),
  }) {
    final path = _cloudPath(r);
    c.drawPath(
      path.shift(Offset(0, r.height * .06)),
      Paint()
        ..color = const Color(0x33084F63)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r.height * .08),
    );
    c.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [top, bottom],
        ).createShader(r),
    );
  }

  void _sun(Canvas c, Offset ctr, double r) {
    c.drawCircle(
      ctr,
      r * 1.25,
      Paint()
        ..color = const Color(0x44FFD54F)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * .5),
    );
    final ray = Paint()
      ..color = const Color(0xFFFFB800)
      ..strokeWidth = r * .22
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 8; i++) {
      final a = i * math.pi / 4;
      final d = Offset(math.cos(a), math.sin(a));
      c.drawLine(ctr + d * (r * 1.35), ctr + d * (r * 1.7), ray);
    }
    c.drawCircle(
      ctr,
      r,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-.3, -.3),
          colors: [Color(0xFFFFF176), Color(0xFFFFC107), Color(0xFFFF9800)],
          stops: [0, .6, 1],
        ).createShader(Rect.fromCircle(center: ctr, radius: r)),
    );
  }

  void _moon(Canvas c, Offset ctr, double r) {
    final full = Path()..addOval(Rect.fromCircle(center: ctr, radius: r));
    final cut = Path()
      ..addOval(Rect.fromCircle(
        center: ctr.translate(r * .55, -r * .35),
        radius: r * .85,
      ));
    final crescent = Path.combine(PathOperation.difference, full, cut);
    c.drawPath(
      crescent,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-.4, -.4),
          colors: [Color(0xFFFFF8D6), Color(0xFFFFD86B)],
        ).createShader(Rect.fromCircle(center: ctr, radius: r)),
    );
  }

  void _drops(Canvas c, double s) {
    final p = Paint()
      ..color = const Color(0xFF4FA8E8)
      ..strokeWidth = s * .045
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 3; i++) {
      final x = s * (.30 + .20 * i);
      final y1 = s * (.70 + (i % 2) * .05);
      c.drawLine(Offset(x, y1), Offset(x - s * .03, y1 + s * .14), p);
    }
  }

  void _bolt(Canvas c, Rect r) {
    final w = r.width;
    final h = r.height;
    final path = Path()
      ..moveTo(r.left + w * .55, r.top)
      ..lineTo(r.left, r.top + h * .56)
      ..lineTo(r.left + w * .42, r.top + h * .56)
      ..lineTo(r.left + w * .25, r.top + h)
      ..lineTo(r.left + w, r.top + h * .38)
      ..lineTo(r.left + w * .58, r.top + h * .38)
      ..close();
    c.drawPath(
      path,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFF176), Color(0xFFFFB300)],
        ).createShader(r),
    );
  }

  @override
  bool shouldRepaint(covariant _WeatherPainter old) => old.kind != kind;
}
