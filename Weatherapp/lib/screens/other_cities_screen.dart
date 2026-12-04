import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/weather_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../widgets/app_background.dart';
import '../widgets/city_weather_card.dart';

class OtherCitiesScreen extends StatefulWidget {
  const OtherCitiesScreen({super.key});

  @override
  State<OtherCitiesScreen> createState() => _OtherCitiesScreenState();
}

class _OtherCitiesScreenState extends State<OtherCitiesScreen> {
  final TextEditingController _ctrl = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  Future<void> _search(String value) async {
    if (_busy) return;
    FocusScope.of(context).unfocus();
    final provider = context.read<WeatherProvider>();
    setState(() => _busy = true);
    final err = await provider.addCity(value);
    if (!mounted) return;
    setState(() => _busy = false);
    if (err != null) {
      _snack(err);
    } else {
      _ctrl.clear();
    }
  }

  Future<void> _select(String city) async {
    final provider = context.read<WeatherProvider>();
    final err = await provider.loadCity(city);
    if (!mounted) return;
    if (err != null) {
      _snack(err);
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<WeatherProvider>();
    final cities = p.savedCities;

    // Responsive: 1 card per row on phones, 2 or 3 on wide screens.
    final width = MediaQuery.of(context).size.width;
    final cols = width < 700 ? 1 : (width < 1100 ? 2 : 3);
    final searchPad = width > 600 ? (width - 560) / 2 : 20.0;

    return Scaffold(
      backgroundColor: AppColors.mid,
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Back',
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const Expanded(
                      child: Text('Weather in other cities', style: AppText.title),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(searchPad, 14, searchPad, 14),
                child: TextField(
                  controller: _ctrl,
                  textInputAction: TextInputAction.search,
                  onSubmitted: _search,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Search for a city',
                    hintStyle: TextStyle(color: AppColors.white(0.8)),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 13),
                    prefixIcon: const Icon(Icons.search, color: Colors.white),
                    suffixIcon: _busy
                        ? const Padding(
                            padding: EdgeInsets.all(12),
                            child: SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            ),
                          )
                        : null,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: AppColors.white(0.6)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(color: Colors.white, width: 1.5),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: p.refreshSaved,
                  child: cities.isEmpty
                      ? ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: const [
                            SizedBox(height: 80),
                            Center(
                              child: Text(
                                'Search for a city to add it here',
                                style: AppText.cardBody,
                              ),
                            ),
                          ],
                        )
                      : GridView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                          itemCount: cities.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: cols,
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                            mainAxisExtent: 128,
                          ),
                          itemBuilder: (context, i) {
                            final c = cities[i];
                            final isCurrent = p.current?.city == c.city;
                            return Dismissible(
                              key: ValueKey(c.city),
                              direction: isCurrent
                                  ? DismissDirection.none
                                  : DismissDirection.endToStart,
                              onDismissed: (_) => p.removeCity(c.city),
                              background: Container(
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.only(right: 20),
                                decoration: BoxDecoration(
                                  color: Colors.redAccent,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(Icons.delete, color: Colors.white),
                              ),
                              child: CityWeatherCard(
                                weather: c,
                                isCurrent: isCurrent,
                                onTap: () => _select(c.city),
                              ),
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
