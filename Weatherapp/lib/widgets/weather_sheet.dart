import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/forecast_model.dart';
import '../models/details_model.dart';
import '../providers/weather_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/formatters.dart';
import 'air_quality_card.dart';
import 'app_icon.dart';
import 'daily_card.dart';
import 'detail_tile.dart';
import 'hourly_card.dart';
import 'sun_arc_card.dart';

/// Content of the glass bottom sheet: a fixed header (handle + tabs) and a
/// scrollable body (forecast, air quality, details, sun arc).
class WeatherSheet extends StatefulWidget {
  final ScrollController controller;

  /// The body only scrolls when the sheet is fully expanded.
  final bool scrollable;

  /// Space reserved at the bottom for the floating bottom bar.
  final double bottomPadding;

  /// Called when the drag handle is tapped (expand / collapse the sheet).
  final VoidCallback? onHandleTap;

  const WeatherSheet({
    super.key,
    required this.controller,
    required this.scrollable,
    required this.bottomPadding,
    this.onHandleTap,
  });

  @override
  State<WeatherSheet> createState() => _WeatherSheetState();
}

class _WeatherSheetState extends State<WeatherSheet> {
  bool _weekly = false;

  @override
  Widget build(BuildContext context) {
    final p = context.watch<WeatherProvider>();
    final w = p.current;
    if (w == null) return const SizedBox.shrink();
    final f = p.forecast;
    final builder = p.details!;

    // Hourly steps are shared by the list and the details below it.
    final steps = f == null
        ? <HourlyItem>[]
        : f.hourlySteps(
            nowLocal: Fmt.cityNow(w.timezone),
            nowTemp: w.temp,
            nowIcon: w.icon,
            count: 12,
          );

    // Details of the selected hour (hourly tab) or day (weekly tab).
    DetailsView view;
    if (f != null && _weekly && f.daily.isNotEmpty) {
      view = builder.forDay(f.daily[p.selectedDay.clamp(0, f.daily.length - 1)]);
    } else if (f != null && !_weekly && steps.isNotEmpty) {
      final i = p.selectedHour.clamp(0, steps.length - 1);
      view = builder.forHour(steps[i], isNow: i == 0);
    } else {
      view = builder.forNow();
    }

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(34)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.white(0.14),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(34)),
            border: Border.all(color: AppColors.white(0.35)),
          ),
          child: Column(
            children: [
              GestureDetector(
                onTap: widget.onHandleTap,
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 12, 0, 6),
                  child: Center(
                    child: Container(
                      width: 46,
                      height: 5,
                      decoration: BoxDecoration(
                        color: AppColors.dark,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _Tab(
                      text: 'Hourly Forecast',
                      active: !_weekly,
                      onTap: () => setState(() => _weekly = false),
                    ),
                    _Tab(
                      text: 'Weekly Forecast',
                      active: _weekly,
                      onTap: () => setState(() => _weekly = true),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: ListView(
                  controller: widget.controller,
                  physics: widget.scrollable
                      ? const ClampingScrollPhysics()
                      : const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(
                    18,
                    0,
                    18,
                    widget.bottomPadding + 24,
                  ),
                  children: [
                    SizedBox(
                      height: 146,
                      child: f == null
                          ? const Center(child: Text('Forecast not available'))
                          : _weekly
                              ? _weeklyList(p, f)
                              : _hourlyList(p, steps),
                    ),
                    const SizedBox(height: 18),
                    AirQualityCard(air: view.air),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(left: 4, right: 4),
                      child: Row(
                        children: [
                          const Text('Weather Details', style: AppText.section),
                          const Spacer(),
                          Text(view.label, style: AppText.cardBody),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    GridView(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        // 3 per row on a phone, all 6 in one row on a wide screen.
                        crossAxisCount:
                            MediaQuery.of(context).size.width >= 900 ? 6 : 3,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        mainAxisExtent: 100,
                      ),
                      children: [
                        DetailTile(
                          icon: AppIcons.thermometer,
                          label: 'Temperature',
                          value: view.tempText,
                        ),
                        DetailTile(
                          icon: AppIcons.wind,
                          label: view.windSpeed == null || view.windDeg == null
                              ? 'Wind'
                              : '${Fmt.windDir(view.windDeg!.round())} Wind',
                          value: view.windSpeed == null
                              ? 'N/A'
                              : Fmt.windWord(view.windSpeed!),
                        ),
                        DetailTile(
                          icon: AppIcons.droplet,
                          label: 'Humidity',
                          value: view.humidity == null
                              ? 'N/A'
                              : '${view.humidity!.round()}%',
                        ),
                        DetailTile(
                          icon: AppIcons.sun,
                          label: 'UV',
                          value: view.uv == null ? 'N/A' : Fmt.uvLabel(view.uv!),
                        ),
                        DetailTile(
                          icon: AppIcons.gauge,
                          label: 'Air Pressure',
                          value: view.pressure == null
                              ? 'N/A'
                              : '${view.pressure!.round()} HPA',
                        ),
                        DetailTile(
                          icon: AppIcons.eye,
                          label: 'Visibility',
                          value: view.visibility == null
                              ? 'N/A'
                              : '${(view.visibility! / 1000).round()} KM',
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SunArcCard(
                      sunrise: view.sunrise,
                      sunset: view.sunset,
                      progress: view.sunProgress,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _hourlyList(WeatherProvider p, List<HourlyItem> steps) {
    final selected = p.selectedHour.clamp(0, steps.isEmpty ? 0 : steps.length - 1);
    return Center(
      child: ListView.separated(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: steps.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final h = steps[i];
          return HourlyCard(
            label: i == 0 ? 'Now' : Fmt.hour(h.time),
            icon: h.icon,
            temp: h.temp,
            pop: h.pop,
            selected: i == selected,
            onTap: () => p.selectHour(i),
          );
        },
      ),
    );
  }

  Widget _weeklyList(WeatherProvider p, ForecastBundle f) {
    return Center(
      child: ListView.separated(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: f.daily.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) => DailyCard(
          item: f.daily[i],
          selected: i == p.selectedDay,
          onTap: () => p.selectDay(i),
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  final String text;
  final bool active;
  final VoidCallback onTap;

  const _Tab({required this.text, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Text(text, style: active ? AppText.tabActive : AppText.tabInactive),
          const SizedBox(height: 3),
          Container(
            height: 2,
            width: 76,
            decoration: BoxDecoration(
              color: active ? AppColors.white(0.85) : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}
