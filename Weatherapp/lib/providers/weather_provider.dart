import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/api_config.dart';
import '../models/air_quality_model.dart';
import '../models/details_model.dart';
import '../models/forecast_model.dart';
import '../models/weather_model.dart';
import '../services/open_meteo_service.dart';
import '../services/weather_database.dart';
import '../services/weather_service.dart';
import '../utils/details_builder.dart';

class WeatherProvider extends ChangeNotifier {
  static const String defaultCity = 'Islamabad';
  static const String _kCities = 'saved_cities';
  static const String _kLast = 'last_city';

  final WeatherService _service;
  final OpenMeteoService _meteo;
  final WeatherDatabase _db;

  WeatherProvider({
    WeatherService? service,
    OpenMeteoService? meteo,
    WeatherDatabase? db,
  })  : _service = service ?? WeatherService(),
        _meteo = meteo ?? OpenMeteoService(),
        _db = db ?? WeatherDatabase();

  // ---- state ----
  WeatherModel? current;
  ForecastBundle? forecast;
  AirQuality? airQuality;

  /// Today's max UV index (null when not available).
  double? uv;
  bool loading = false;

  /// Set only when there is nothing to show at all (first load failed).
  WeatherException? fullError;

  String selectedCity = defaultCity;
  int selectedDay = 0;

  /// Selected hour in the hourly list (0 = "Now").
  int selectedHour = 0;

  // Data behind the "Weather Details" section for other hours / days.
  List<HourDetail> hourDetails = const [];
  List<AirPoint> airForecast = const [];
  Map<int, SunTimes> sunTimes = const {};

  /// Builds the details (tiles, air quality, sun arc) of now / an hour / a day.
  DetailsBuilder? get details {
    final w = current;
    if (w == null) return null;
    return DetailsBuilder(
      w: w,
      hours: hourDetails,
      air: airForecast,
      airNow: airQuality,
      sun: sunTimes,
      uvToday: uv,
    );
  }

  final List<String> _names = [];
  final Map<String, WeatherModel> _cache = {};

  List<WeatherModel> get savedCities => _names
      .map((n) => _cache[n.toLowerCase()])
      .whereType<WeatherModel>()
      .toList();

  // ---- lifecycle ----
  Future<void> init() async {
    var firstLaunch = false;
    String? dbLast;
    List<SavedCityEntry> dbCities = const [];

    try {
      dbLast = await _db.getLastCity();
      dbCities = await _db.getSavedCities();
    } catch (_) {}

    String? prefsLast;
    List<String>? prefsCities;
    try {
      final prefs = await SharedPreferences.getInstance();
      prefsLast = prefs.getString(_kLast);
      prefsCities = prefs.getStringList(_kCities);
    } catch (_) {
      // Ignore storage problems, defaults are used.
    }

    final last = dbLast ?? prefsLast;
    firstLaunch = last == null;
    selectedCity = last ?? defaultCity;

    _names.clear();
    _cache.clear();
    if (dbCities.isNotEmpty) {
      for (final entry in dbCities) {
        _names.add(entry.name);
        if (entry.weather != null) {
          _cache[entry.name.toLowerCase()] = entry.weather!;
        }
      }
    } else if (prefsCities != null && prefsCities.isNotEmpty) {
      _names.addAll(prefsCities);
    } else {
      _names.add(defaultCity);
    }

    if (_names.isEmpty) _names.add(defaultCity);

    // Migrate existing SharedPreferences values to SQLite on first run.
    if (dbLast == null || dbCities.isEmpty) {
      unawaited(_db.setLastCity(selectedCity));
      unawaited(_db.saveCities(_names, _cache));
    }

    // Load cached weather snapshot from SQLite for instant startup / offline view.
    final cached = await _db.getSnapshot(selectedCity);
    if (cached != null) {
      current = cached.current;
      forecast = cached.forecast;
      airQuality = cached.airQuality;
      uv = cached.uv;
      hourDetails = cached.hourDetails;
      airForecast = cached.airForecast;
      sunTimes = cached.sunTimes;
      selectedCity = cached.current.city;
      notifyListeners();
    }

    await loadCity(selectedCity);

    // First launch: show the default city at once, then try the device
    // location. If permission is denied, nothing changes.
    if (firstLaunch) unawaited(useMyLocation());
    unawaited(refreshSaved());
  }

  // ---- helpers ----
  Future<void> _ensureOnline() async {
    final result = await Connectivity().checkConnectivity();
    if (result.contains(ConnectivityResult.none)) {
      throw const WeatherException(
        WeatherErrorType.noInternet,
        'No internet connection. Please check your network and try again.',
      );
    }
  }

  /// Replaces "now" temperature, feels-like and humidity with the live
  /// Open-Meteo reading (same source as the high/low and 7-day forecast).
  /// Falls back to the OpenWeatherMap values when it is not available.
  WeatherModel _applyNow(WeatherModel raw, ExtraForecast? extra) {
    final now = extra?.now;
    if (now == null) return raw;
    return raw.withNow(
      temp: now.temp,
      feelsLike: now.feelsLike,
      humidity: now.humidity,
    );
  }

  void _store(WeatherModel w, {String? query}) {
    final key = w.city.toLowerCase();
    if (query != null) {
      final qi = _names.indexWhere((n) => n.toLowerCase() == query.toLowerCase());
      if (qi >= 0 && _names[qi].toLowerCase() != key) _names[qi] = w.city;
    }
    if (!_names.any((n) => n.toLowerCase() == key)) _names.add(w.city);
    final seen = <String>{};
    _names.retainWhere((n) => seen.add(n.toLowerCase()));
    _cache[key] = w;
    _persist();
  }

  Future<void> _persist() async {
    try {
      await _db.setLastCity(selectedCity);
      await _db.saveCities(_names, _cache);
    } catch (_) {}
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_kCities, _names);
      await prefs.setString(_kLast, selectedCity);
    } catch (_) {}
  }

  // ---- actions ----

  /// Loads a city as the main (home) city.
  /// Returns an error message, or null on success.
  Future<String?> loadCity(String city) => _load(city: city);

  /// Loads the weather of coordinates as the main city.
  Future<String?> loadCoords(double lat, double lon) =>
      _load(lat: lat, lon: lon);

  Future<String?> _load({String? city, double? lat, double? lon}) async {
    final name = city?.trim();
    if (lat == null || lon == null) {
      if (name == null || name.isEmpty) return 'Please enter a city name.';
    }

    loading = true;
    fullError = null;
    notifyListeners();

    try {
      await _ensureOnline();
      final res = await Future.wait<dynamic>([
        (lat != null && lon != null)
            ? _service.fetchCurrentAt(lat, lon)
            : _service.fetchCurrent(name ?? ''),
        (lat != null && lon != null)
            ? _service.fetchForecastAt(lat, lon)
            : _service.fetchForecast(name ?? ''),
      ]);
      final raw = res[0] as WeatherModel;
      var f = res[1] as ForecastBundle;

      // Optional extras: start both requests, neither can throw.
      Future<AirQuality?> airFuture() async {
        try {
          return await _service.fetchAirQuality(raw.lat, raw.lon);
        } catch (_) {
          return null;
        }
      }

      final airF = airFuture();
      final airFcF = _service.fetchAirForecast(raw.lat, raw.lon, raw.timezone);
      final extraF = ApiConfig.useOpenMeteo
          ? _meteo.fetch(raw.lat, raw.lon)
          : Future<ExtraForecast?>.value(null);
      final aq = await airF;
      final airFc = await airFcF;
      final extra = await extraF;

      // Use the live Open-Meteo reading for "now" when available.
      final w = _applyNow(raw, extra);

      if (extra != null && extra.daily.length >= f.daily.length) {
        f = f.copyWithDaily(extra.daily);
      }

      current = w;
      forecast = f;
      airQuality = aq;
      uv = extra?.uvToday;
      // Hour-by-hour details: Open-Meteo, or the 3-hourly API data as backup.
      hourDetails = (extra != null && extra.hours.isNotEmpty)
          ? extra.hours
          : f.hourly.map(HourDetail.fromHourly).toList();
      sunTimes = extra?.sun ?? const {};
      airForecast = airFc;
      selectedDay = 0;
      selectedHour = 0;
      selectedCity = w.city;
      _store(w, query: name);
      await _db.saveSnapshot(
        WeatherSnapshot(
          current: w,
          forecast: f,
          airQuality: aq,
          uv: extra?.uvToday,
          hourDetails: hourDetails,
          airForecast: airFc,
          sunTimes: sunTimes,
          updatedAt: DateTime.now().millisecondsSinceEpoch,
        ),
      );
      loading = false;
      notifyListeners();
      return null;
    } on WeatherException catch (e) {
      loading = false;
      if (current == null) fullError = e;
      notifyListeners();
      return e.message;
    } catch (_) {
      const e = WeatherException(
        WeatherErrorType.unknown,
        'Something went wrong. Please try again.',
      );
      loading = false;
      if (current == null) fullError = e;
      notifyListeners();
      return e.message;
    }
  }

  /// Uses the device location (GPS / network) for the home city.
  /// Returns an error message, or null on success.
  Future<String?> useMyLocation() async {
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        return 'Location is turned off. Please turn it on and try again.';
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied) {
        return 'Location permission was denied.';
      }
      if (perm == LocationPermission.deniedForever) {
        return 'Location permission is blocked. Please allow it in the '
            'browser or phone settings.';
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 15),
        ),
      );
      return await loadCoords(pos.latitude, pos.longitude);
    } on TimeoutException {
      return 'Could not get your location in time. Please try again.';
    } catch (_) {
      return 'Could not get your location.';
    }
  }

  /// Re-fetches the current city. Returns an error message or null.
  Future<String?> refreshAll() async {
    final err = await loadCity(current?.city ?? selectedCity);
    if (err == null) unawaited(refreshSaved());
    return err;
  }

  /// Adds a city to the saved list. Returns an error message or null.
  Future<String?> addCity(String name) async {
    final q = name.trim();
    if (q.isEmpty) return 'Please enter a city name.';
    try {
      await _ensureOnline();
      final raw = await _service.fetchCurrent(q);
      final extra = ApiConfig.useOpenMeteo
          ? await _meteo.fetch(raw.lat, raw.lon)
          : null;
      _store(_applyNow(raw, extra));
      notifyListeners();
      return null;
    } on WeatherException catch (e) {
      return e.message;
    } catch (_) {
      return 'Something went wrong. Please try again.';
    }
  }

  void removeCity(String city) {
    _names.removeWhere((n) => n.toLowerCase() == city.toLowerCase());
    _cache.remove(city.toLowerCase());
    _persist();
    unawaited(_db.deleteCity(city));
    notifyListeners();
  }

  /// Refreshes the weather of every saved city (failures are ignored).
  Future<void> refreshSaved() async {
    final names = List<String>.from(_names);
    final results = await Future.wait<WeatherModel?>(
      names.map<Future<WeatherModel?>>((n) async {
        try {
          final raw = await _service.fetchCurrent(n);
          final extra = ApiConfig.useOpenMeteo
              ? await _meteo.fetch(raw.lat, raw.lon)
              : null;
          return _applyNow(raw, extra);
        } catch (_) {
          return null;
        }
      }),
    );
    for (var i = 0; i < names.length; i++) {
      final w = results[i];
      if (w != null) _store(w, query: names[i]);
    }
    notifyListeners();
  }

  void selectHour(int index) {
    selectedHour = index;
    notifyListeners();
  }

  void selectDay(int index) {
    selectedDay = index;
    notifyListeners();
  }

  @override
  void dispose() {
    unawaited(_db.close());
    super.dispose();
  }
}
