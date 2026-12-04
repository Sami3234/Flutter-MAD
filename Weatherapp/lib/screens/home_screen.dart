import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/forecast_model.dart';
import '../providers/weather_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/formatters.dart';
import '../utils/weather_assets.dart';
import '../widgets/app_background.dart';
import '../widgets/custom_bottom_nav.dart';
import '../widgets/error_view.dart';
import '../widgets/search_sheet.dart';
import '../widgets/weather_sheet.dart';
import 'other_cities_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  static const double _navBase = 86;
  static const double _collapsedContent = 244; // handle + tabs + pills

  /// 0 = sheet collapsed, 1 = sheet fully expanded.
  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
  );
  final ScrollController _list = ScrollController();

  /// Pixels between collapsed and expanded sheet (set while building).
  double _range = 1;

  @override
  void dispose() {
    _anim.dispose();
    _list.dispose();
    super.dispose();
  }

  // ---- sheet behaviour: mouse wheel, mouse / touch drag, handle tap ----

  void _animateTo(double target) {
    if (target == 0 && _list.hasClients && _list.offset > 0) {
      _list.animateTo(
        0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
    _anim.animateTo(
      target,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
    );
  }

  void _toggle() => _animateTo(_anim.value > 0.5 ? 0 : 1);

  void _dragUpdate(DragUpdateDetails d) {
    _anim.value = (_anim.value - d.delta.dy / _range).clamp(0.0, 1.0).toDouble();
  }

  void _dragEnd(DragEndDetails d) {
    final v = d.primaryVelocity ?? 0;
    if (v < -300) {
      _animateTo(1);
    } else if (v > 300) {
      _animateTo(0);
    } else {
      _animateTo(_anim.value > 0.5 ? 1 : 0);
    }
  }

  void _wheel(PointerSignalEvent e) {
    if (e is! PointerScrollEvent || _anim.isAnimating) return;
    final dy = e.scrollDelta.dy;
    if (dy > 0 && _anim.value < 1) {
      _animateTo(1);
    } else if (dy < 0 &&
        _anim.value > 0 &&
        (!_list.hasClients || _list.offset <= 0.5)) {
      _animateTo(0);
    }
  }

  // ---- actions ----

  Future<void> _myLocation() async {
    final err = await context.read<WeatherProvider>().useMyLocation();
    if (!mounted || err == null) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(err), behavior: SnackBarBehavior.floating),
      );
  }

  void _openCities() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const OtherCitiesScreen()),
    );
  }

  void _openSearch() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const SearchSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<WeatherProvider>();

    return Scaffold(
      backgroundColor: AppColors.mid,
      resizeToAvoidBottomInset: false,
      body: AppBackground(sun: true, child: _body(p)),
    );
  }

  Widget _body(WeatherProvider p) {
    final w = p.current;

    if (w == null) {
      if (p.fullError != null) {
        return SafeArea(
          child: ErrorView(
            error: p.fullError!,
            onRetry: () => p.loadCity(p.selectedCity),
          ),
        );
      }
      return const Center(child: CircularProgressIndicator(color: Colors.white));
    }

    final f = p.forecast;
    final DailyItem? day = (f != null && f.daily.isNotEmpty)
        ? f.daily[p.selectedDay.clamp(0, f.daily.length - 1)]
        : null;

    final dayLine = day == null
        ? '${Fmt.day(Fmt.cityNow(w.timezone))} ${w.tempMax.round()}°/${w.tempMin.round()}°'
        : '${Fmt.day(day.date)} ${day.max.round()}°/${day.min.round()}°';

    final bottomInset = MediaQuery.of(context).padding.bottom;
    final navH = _navBase + bottomInset;

    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerSignal: _wheel,
      child: LayoutBuilder(
        builder: (context, c) {
          final h = c.maxHeight;
          final minH = math.min(navH + _collapsedContent, h * 0.7);
          final maxH = math.min(math.max(h * 0.78, minH + 120), h);
          _range = math.max(1, maxH - minH);

          return Stack(
            children: [
              Positioned.fill(
                child: SafeArea(
                  bottom: false,
                  child: AnimatedBuilder(
                    animation: _anim,
                    builder: (context, _) {
                      final t = _anim.value;
                      final big = (1 - t * 2).clamp(0.0, 1.0).toDouble();
                      final compact = ((t - 0.5) * 2).clamp(0.0, 1.0).toDouble();
                      final hero = (1 - t * 1.8).clamp(0.0, 1.0).toDouble();
                      return Stack(
                        children: [
                          Positioned.fill(
                            child: Column(
                              children: [
                                const SizedBox(height: 16),
                                Opacity(
                                  opacity: big,
                                  child: Column(
                                    children: [
                                      Text(w.city, style: AppText.city),
                                      Text(Fmt.temp(w.temp), style: AppText.temp),
                                      Text(
                                        Fmt.titleCase(w.description),
                                        style: AppText.condition,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Text(dayLine, style: AppText.dateLine),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.only(bottom: minH),
                                    child: Opacity(
                                      opacity: hero,
                                      child: Center(
                                        // Shrinks on short windows so the icon is never cut.
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: WeatherIcon(code: w.icon, size: 230),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            top: 16,
                            left: 0,
                            right: 0,
                            child: Opacity(
                              opacity: compact,
                              child: Column(
                                children: [
                                  Text(w.city, style: AppText.cityCompact),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(Fmt.temp(w.temp), style: AppText.tempCompact),
                                      Container(
                                        width: 1.5,
                                        height: 24,
                                        margin: const EdgeInsets.symmetric(horizontal: 10),
                                        color: AppColors.white(0.9),
                                      ),
                                      Text(
                                        Fmt.titleCase(w.description),
                                        style: AppText.conditionCompact,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: AnimatedBuilder(
                  animation: _anim,
                  builder: (context, _) {
                    final t = _anim.value;
                    return SizedBox(
                      height: minH + (maxH - minH) * t,
                      child: GestureDetector(
                        onVerticalDragUpdate: _dragUpdate,
                        onVerticalDragEnd: _dragEnd,
                        child: WeatherSheet(
                          controller: _list,
                          scrollable: t >= 0.999,
                          bottomPadding: navH,
                          onHandleTap: _toggle,
                        ),
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: navH,
                child: CustomBottomNav(
                  onLeft: _myLocation,
                  onRight: _openCities,
                  onAdd: _openSearch,
                ),
              ),
              if (p.loading)
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: LinearProgressIndicator(
                    minHeight: 3,
                    color: Colors.white,
                    backgroundColor: Colors.transparent,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
