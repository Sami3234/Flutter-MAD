import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/air_quality_model.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import 'app_icon.dart';
import 'glass_container.dart';

class AirQualityCard extends StatelessWidget {
  final AirQuality? air;

  const AirQualityCard({super.key, required this.air});

  @override
  Widget build(BuildContext context) {
    final aq = air;
    return GlassContainer(
      radius: 18,
      gradient: AppColors.tile,
      shadow: true,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              AppIcon3D(AppIcons.wind, size: 30),
              SizedBox(width: 6),
              Text('Air Quality', style: AppText.cardTitle),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            aq == null ? 'Not available' : '${aq.aqi}-${aq.label}',
            style: AppText.cardBody,
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, c) {
              final x = c.maxWidth * (aq?.position ?? 0.0);
              return SizedBox(
                height: 14,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: 5,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 3,
                        decoration: BoxDecoration(
                          gradient: AppColors.aqiBar,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                    if (aq != null)
                      Positioned(
                        left: x - 5,
                        top: 2,
                        child: Transform.rotate(
                          angle: math.pi / 4,
                          child: Container(
                            width: 9,
                            height: 9,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
