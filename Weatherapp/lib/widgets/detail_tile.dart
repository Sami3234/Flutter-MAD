import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import 'app_icon.dart';
import 'glass_container.dart';

/// Glass tile for Temperature / Wind / Humidity / UV / Pressure / Visibility.
class DetailTile extends StatelessWidget {
  final Icon3D icon;
  final String label;
  final String value;

  const DetailTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(8),
      radius: 16,
      gradient: AppColors.tile,
      shadow: true,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppIcon3D(icon, size: 34),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.tileLabel,
          ),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.tileValue,
          ),
        ],
      ),
    );
  }
}
