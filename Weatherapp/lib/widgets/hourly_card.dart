import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/weather_assets.dart';

/// Tall capsule used for both hourly and weekly forecast items.
class ForecastPill extends StatelessWidget {
  final String label;
  final String icon;
  final String temp;
  final double pop; // 0..1
  final bool highlighted;
  final VoidCallback? onTap;

  const ForecastPill({
    super.key,
    required this.label,
    required this.icon,
    required this.temp,
    this.pop = 0,
    this.highlighted = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 58,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: highlighted ? AppColors.dark : null,
          gradient: highlighted
              ? null
              : LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.white(0.26), AppColors.white(0.08)],
                ),
          borderRadius: BorderRadius.circular(29),
          border: Border.all(color: AppColors.white(highlighted ? 0.45 : 0.35)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1F000000),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppText.pillTime),
            WeatherIcon(code: icon, size: 32),
            Text(
              pop > 0 ? '${(pop * 100).round()}%' : ' ',
              style: highlighted
                  ? AppText.pillPop.copyWith(color: Colors.lightBlueAccent)
                  : AppText.pillPop,
            ),
            Text(temp, style: AppText.pillTemp),
          ],
        ),
      ),
    );
  }
}

/// Hourly forecast item (Now, 2 PM, 3 PM ...).
class HourlyCard extends StatelessWidget {
  final String label;
  final String icon;
  final double temp;
  final double pop;
  final bool selected;
  final VoidCallback? onTap;

  const HourlyCard({
    super.key,
    required this.label,
    required this.icon,
    required this.temp,
    required this.pop,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ForecastPill(
      label: label,
      icon: icon,
      temp: '${temp.round()}°C',
      pop: pop,
      highlighted: selected,
      onTap: onTap,
    );
  }
}
