import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

/// Bottom bar with the raised arch and the big white "+" button.
class CustomBottomNav extends StatelessWidget {
  final VoidCallback onLeft;
  final VoidCallback onRight;
  final VoidCallback onAdd;

  const CustomBottomNav({
    super.key,
    required this.onLeft,
    required this.onRight,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(child: CustomPaint(painter: _NavPainter())),
            Positioned(
              left: 20,
              top: 38,
              child: IconButton(
                tooltip: 'Use my location',
                onPressed: onLeft,
                icon: const Icon(Icons.place_outlined,
                    color: Colors.white, size: 28),
              ),
            ),
            Positioned(
              right: 20,
              top: 38,
              child: IconButton(
                tooltip: 'Other cities',
                onPressed: onRight,
                icon: const Icon(Icons.format_list_bulleted_rounded,
                    color: Colors.white, size: 28),
              ),
            ),
            Positioned(
              left: w / 2 - 34,
              top: 6,
              child: GestureDetector(
                onTap: onAdd,
                child: Container(
                  width: 68,
                  height: 68,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x33000000),
                        blurRadius: 14,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.add, size: 42, color: AppColors.dark),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _NavPainter extends CustomPainter {
  static const double _top = 30;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final cx = w / 2;

    final edge = Path()
      ..moveTo(0, _top)
      ..lineTo(cx - 128, _top)
      ..cubicTo(cx - 84, _top, cx - 74, 0, cx, 0)
      ..cubicTo(cx + 74, 0, cx + 84, _top, cx + 128, _top)
      ..lineTo(w, _top);

    final body = Path.from(edge)
      ..lineTo(w, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawShadow(body, const Color(0x55000000), 6, false);
    canvas.drawPath(body, Paint()..color = AppColors.navBar);
    canvas.drawPath(
      edge,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = AppColors.white(0.4),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
