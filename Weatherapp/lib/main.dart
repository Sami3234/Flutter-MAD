import 'dart:async';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:skycast_weather/weather_service.dart';

void main() {
  runApp(const SkyCastApp());
}

class SkyCastApp extends StatelessWidget {
  const SkyCastApp({super.key, this.weatherRepository});

  final WeatherRepository? weatherRepository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkyCast Weather',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3478D4)),
        scaffoldBackgroundColor: const Color(0xFFF2F6FC),
      ),
      home: WeatherHomePage(weatherRepository: weatherRepository),
    );
  }
}

class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({super.key, this.weatherRepository});

  final WeatherRepository? weatherRepository;

  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  static const _cities = ['Lahore', 'Islamabad', 'Karachi', 'Peshawar'];

  late final WeatherRepository _repository;
  OpenWeatherService? _ownedService;
  CurrentWeather? _weather;
  String _city = 'Lahore';
  String? _error;
  bool _loading = true;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    final providedRepository = widget.weatherRepository;
    if (providedRepository == null) {
      final service = OpenWeatherService();
      _repository = service;
      _ownedService = service;
    } else {
      _repository = providedRepository;
    }
    _loadWeather();
  }

  @override
  void dispose() {
    _ownedService?.close();
    super.dispose();
  }

  Future<void> _loadWeather() async {
    final requestId = ++_requestId;
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final result = await _repository.fetchWeather(_city);
      if (!mounted || requestId != _requestId) {
        return;
      }
      setState(() {
        _weather = result;
        _loading = false;
      });
    } on WeatherApiException catch (error) {
      _setError(error.message, requestId);
    } on http.ClientException {
      _setError('Could not connect. Check your internet and try again.', requestId);
    } on TimeoutException {
      _setError('The request took too long. Please try again.', requestId);
    } on FormatException catch (error) {
      _setError(error.message, requestId);
    }
  }

  void _setError(String message, int requestId) {
    if (!mounted || requestId != _requestId) {
      return;
    }
    setState(() {
      _error = message;
      _loading = false;
    });
  }

  Future<void> _chooseCity() async {
    final selectedCity = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Text(
                'Choose a city',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
            ),
            for (final city in _cities)
              ListTile(
                leading: const Icon(Icons.location_on_outlined),
                title: Text(city),
                trailing: city == _city ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(context, city),
              ),
          ],
        ),
      ),
    );

    if (selectedCity != null && selectedCity != _city) {
      setState(() => _city = selectedCity);
      _loadWeather();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildHeader(),
                const SizedBox(height: 32),
                if (_loading)
                  const SizedBox(
                    height: 260,
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_error != null)
                  SizedBox(
                    height: 260,
                    child: Center(child: _buildError()),
                  )
                else
                  _buildWeather(_weather!),
                const SizedBox(height: 16),
                const Text(
                  'Weather data by OpenWeather',
                  style: TextStyle(color: Color(0xFF8491A3), fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Icon(Icons.cloud_rounded, color: Color(0xFF3478D4), size: 30),
        const SizedBox(width: 8),
        const Text(
          'SkyCast',
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
        ),
        const Spacer(),
        OutlinedButton.icon(
          onPressed: _chooseCity,
          icon: const Icon(Icons.location_on_outlined, size: 18),
          label: Text(_city),
        ),
      ],
    );
  }

  Widget _buildWeather(CurrentWeather weather) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6AA9F5), Color(0xFF3478D4)],
            ),
          ),
          child: Column(
            children: [
              Text(
                weather.city,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 18),
              Icon(weather.icon, color: const Color(0xFFFFE7A8), size: 76),
              const SizedBox(height: 8),
              Text(
                '${weather.temperature.round()}°C',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 64,
                  height: 1,
                  fontWeight: FontWeight.w300,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                weather.condition,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _infoCard(
                icon: Icons.water_drop_outlined,
                title: 'Humidity',
                value: '${weather.humidity}%',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _infoCard(
                icon: Icons.air_rounded,
                title: 'Wind',
                value: '${weather.windKmh.round()} km/h',
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        OutlinedButton.icon(
          onPressed: _loadWeather,
          icon: const Icon(Icons.refresh_rounded),
          label: const Text('Refresh weather'),
        ),
      ],
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF3478D4)),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(color: Color(0xFF77859A))),
          const SizedBox(height: 3),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.cloud_off_rounded, size: 42, color: Color(0xFF8491A3)),
        const SizedBox(height: 12),
        Text(_error!, textAlign: TextAlign.center),
        const SizedBox(height: 14),
        OutlinedButton.icon(
          onPressed: _loadWeather,
          icon: const Icon(Icons.refresh_rounded),
          label: const Text('Try again'),
        ),
      ],
    );
  }
}
