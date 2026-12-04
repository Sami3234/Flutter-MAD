import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

/// Teal gradient with the soft sun glow and cloud haze from the design.
class AppBackground extends StatelessWidget {
  final Widget child;
  final bool sun;

  const AppBackground({super.key, required this.child, this.sun = false});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(gradient: AppColors.background),
        ),
        if (sun)
          Positioned(
            top: -110,
            right: -120,
            child: IgnorePointer(
              child: _glow(360, const Color(0xE6FFD54F), const Color(0x00FFD54F)),
            ),
          ),
        Positioned(
          left: -80,
          top: 150,
          child: IgnorePointer(child: _haze(260)),
        ),
        Positioned(
          right: -90,
          bottom: 140,
          child: IgnorePointer(child: _haze(240)),
        ),
        child,
      ],
    );
  }

  Widget _glow(double size, Color inner, Color outer) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [inner, outer]),
      ),
    );
  }

  Widget _haze(double size) {
    return Transform.scale(
      scaleX: 2.0,
      child: _glow(size, const Color(0x59FFFFFF), const Color(0x00FFFFFF)),
    );
  }
}
