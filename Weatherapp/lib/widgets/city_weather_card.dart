import 'package:flutter/material.dart';

import '../models/weather_model.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/formatters.dart';
import '../utils/weather_assets.dart';
import 'glass_container.dart';

/// Card in the "Weather in other cities" list.
class CityWeatherCard extends StatelessWidget {
  final WeatherModel weather;
  final bool isCurrent;
  final VoidCallback onTap;

  const CityWeatherCard({
    super.key,
    required this.weather,
    required this.isCurrent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      onTap: onTap,
      radius: 16,
      shadow: true,
      padding: const EdgeInsets.fromLTRB(20, 14, 14, 14),
      gradient: AppColors.cityCard,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(Fmt.temp(weather.temp), style: AppText.cityCardTemp),
                Text(
                  Fmt.titleCase(weather.description),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.cityCardCondition,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        weather.city,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.cityCardName,
                      ),
                    ),
                    if (isCurrent) ...[
                      const SizedBox(width: 4),
                      const Icon(Icons.location_on_outlined,
                          size: 18, color: Colors.white),
                    ],
                  ],
                ),
              ],
            ),
          ),
          WeatherIcon(code: weather.icon, size: 84),
        ],
      ),
    );
  }
}
