import 'package:flutter/material.dart';

import '../models/forecast_model.dart';
import '../utils/formatters.dart';
import 'hourly_card.dart';

/// Weekly forecast item (Mon, Tue ...).
class DailyCard extends StatelessWidget {
  final DailyItem item;
  final bool selected;
  final VoidCallback onTap;

  const DailyCard({
    super.key,
    required this.item,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ForecastPill(
      label: Fmt.day(item.date),
      icon: item.icon,
      temp: Fmt.temp(item.max),
      pop: item.pop,
      highlighted: selected,
      onTap: onTap,
    );
  }
}
