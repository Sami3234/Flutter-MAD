import 'dart:convert';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/air_quality_model.dart';
import '../models/details_model.dart';
import '../models/forecast_model.dart';
import '../models/weather_model.dart';

/// Full cached weather state for one city stored in SQLite.
class WeatherSnapshot {
  final WeatherModel current;
  final ForecastBundle forecast;
  final AirQuality? airQuality;
  final double? uv;
  final List<HourDetail> hourDetails;
  final List<AirPoint> airForecast;
  final Map<int, SunTimes> sunTimes;
  final int updatedAt;

  const WeatherSnapshot({
    required this.current,
    required this.forecast,
    required this.airQuality,
    required this.uv,
    required this.hourDetails,
    required this.airForecast,
    required this.sunTimes,
    required this.updatedAt,
  });
}

/// One row from the `saved_cities` table.
class SavedCityEntry {
  final String name;
  final WeatherModel? weather;

  const SavedCityEntry({required this.name, this.weather});
}

/// Local SQLite database for persisting saved cities, settings, and cached
/// weather data (for instant startup and offline viewing).
class WeatherDatabase {
  static const String _dbName = 'weather_app.db';
  static const int _dbVersion = 1;

  static const String _tSavedCities = 'saved_cities';
  static const String _tSnapshots = 'weather_snapshots';
  static const String _tSettings = 'app_settings';
  static const String _kLastCity = 'last_city';

  final String? _customPath;
  final DatabaseFactory? _factory;

  Database? _db;
  Future<Database?>? _opening;

  WeatherDatabase({String? dbPath, DatabaseFactory? factory})
      : _customPath = dbPath,
        _factory = factory;

  bool get isSupported => !kIsWeb || _factory != null;

  static String _key(String city) => city.trim().toLowerCase();

  Future<Database?> _database() async {
    if (!isSupported) return null;
    if (_db != null && _db!.isOpen) return _db;
    return _opening ??= _open();
  }

  Future<Database?> _open() async {
    try {
      final path =
          _customPath ?? p.join(await getDatabasesPath(), _dbName);
      final factory = _factory ?? databaseFactory;
      _db = await factory.openDatabase(
        path,
        options: OpenDatabaseOptions(
          version: _dbVersion,
          onCreate: _onCreate,
        ),
      );
      return _db;
    } catch (_) {
      return null;
    } finally {
      _opening = null;
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_tSavedCities (
        city_key TEXT PRIMARY KEY,
        city_name TEXT NOT NULL,
        sort_order INTEGER NOT NULL,
        weather_json TEXT,
        updated_at INTEGER NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE $_tSnapshots (
        city_key TEXT PRIMARY KEY,
        city_name TEXT NOT NULL,
        weather_json TEXT NOT NULL,
        forecast_json TEXT NOT NULL,
        air_quality_json TEXT,
        uv REAL,
        hour_details_json TEXT NOT NULL,
        air_forecast_json TEXT NOT NULL,
        sun_times_json TEXT NOT NULL,
        updated_at INTEGER NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE $_tSettings (
        key TEXT PRIMARY KEY,
        value TEXT NOT NULL
      )
    ''');
  }

  Future<String?> getLastCity() async {
    try {
      final db = await _database();
      if (db == null) return null;
      final rows = await db.query(
        _tSettings,
        columns: ['value'],
        where: 'key = ?',
        whereArgs: [_kLastCity],
        limit: 1,
      );
      if (rows.isEmpty) return null;
      return rows.first['value'] as String?;
    } catch (_) {
      return null;
    }
  }

  Future<void> setLastCity(String city) async {
    try {
      final db = await _database();
      if (db == null) return;
      await db.insert(
        _tSettings,
        {'key': _kLastCity, 'value': city},
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (_) {}
  }

  Future<List<SavedCityEntry>> getSavedCities() async {
    try {
      final db = await _database();
      if (db == null) return const [];
      final rows = await db.query(
        _tSavedCities,
        orderBy: 'sort_order ASC',
      );
      return rows.map((row) {
        final rawWeather = row['weather_json'] as String?;
        WeatherModel? weather;
        if (rawWeather != null && rawWeather.isNotEmpty) {
          try {
            weather = WeatherModel.fromMap(
              json.decode(rawWeather) as Map<String, dynamic>,
            );
          } catch (_) {}
        }
        return SavedCityEntry(
          name: row['city_name'] as String,
          weather: weather,
        );
      }).toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveCities(
    List<String> names,
    Map<String, WeatherModel> cache,
  ) async {
    try {
      final db = await _database();
      if (db == null) return;
      final now = DateTime.now().millisecondsSinceEpoch;
      await db.transaction((txn) async {
        await txn.delete(_tSavedCities);
        for (var i = 0; i < names.length; i++) {
          final name = names[i];
          final key = _key(name);
          final w = cache[key];
          await txn.insert(
            _tSavedCities,
            {
              'city_key': key,
              'city_name': name,
              'sort_order': i,
              'weather_json': w == null ? null : json.encode(w.toMap()),
              'updated_at': now,
            },
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
        }
      });
    } catch (_) {}
  }

  Future<void> deleteCity(String cityName) async {
    try {
      final db = await _database();
      if (db == null) return;
      final key = _key(cityName);
      await db.transaction((txn) async {
        await txn.delete(
          _tSavedCities,
          where: 'city_key = ?',
          whereArgs: [key],
        );
        await txn.delete(
          _tSnapshots,
          where: 'city_key = ?',
          whereArgs: [key],
        );
      });
    } catch (_) {}
  }

  Future<void> saveSnapshot(WeatherSnapshot snapshot) async {
    try {
      final db = await _database();
      if (db == null) return;
      final sunMap = <String, dynamic>{
        for (final entry in snapshot.sunTimes.entries)
          entry.key.toString(): entry.value.toMap(),
      };
      await db.insert(
        _tSnapshots,
        {
          'city_key': _key(snapshot.current.city),
          'city_name': snapshot.current.city,
          'weather_json': json.encode(snapshot.current.toMap()),
          'forecast_json': json.encode(snapshot.forecast.toMap()),
          'air_quality_json': snapshot.airQuality == null
              ? null
              : json.encode(snapshot.airQuality!.toMap()),
          'uv': snapshot.uv,
          'hour_details_json': json.encode(
            snapshot.hourDetails.map((h) => h.toMap()).toList(),
          ),
          'air_forecast_json': json.encode(
            snapshot.airForecast.map((a) => a.toMap()).toList(),
          ),
          'sun_times_json': json.encode(sunMap),
          'updated_at': snapshot.updatedAt,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (_) {}
  }

  Future<WeatherSnapshot?> getSnapshot(String cityName) async {
    try {
      final db = await _database();
      if (db == null) return null;
      final rows = await db.query(
        _tSnapshots,
        where: 'city_key = ?',
        whereArgs: [_key(cityName)],
        limit: 1,
      );
      if (rows.isEmpty) return null;
      final row = rows.first;
      final current = WeatherModel.fromMap(
        json.decode(row['weather_json'] as String) as Map<String, dynamic>,
      );
      final forecast = ForecastBundle.fromMap(
        json.decode(row['forecast_json'] as String) as Map<String, dynamic>,
      );
      final rawAq = row['air_quality_json'] as String?;
      final airQuality = rawAq == null || rawAq.isEmpty
          ? null
          : AirQuality.fromMap(json.decode(rawAq) as Map<String, dynamic>);
      final hourDetails =
          (json.decode(row['hour_details_json'] as String) as List)
              .map((e) => HourDetail.fromMap(e as Map<String, dynamic>))
              .toList();
      final airForecast =
          (json.decode(row['air_forecast_json'] as String) as List)
              .map((e) => AirPoint.fromMap(e as Map<String, dynamic>))
              .toList();
      final rawSun =
          json.decode(row['sun_times_json'] as String) as Map<String, dynamic>;
      final sunTimes = <int, SunTimes>{
        for (final entry in rawSun.entries)
          int.parse(entry.key): SunTimes.fromMap(
            entry.value as Map<String, dynamic>,
          ),
      };
      return WeatherSnapshot(
        current: current,
        forecast: forecast,
        airQuality: airQuality,
        uv: (row['uv'] as num?)?.toDouble(),
        hourDetails: hourDetails,
        airForecast: airForecast,
        sunTimes: sunTimes,
        updatedAt: (row['updated_at'] as num).toInt(),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> close() async {
    final db = _db;
    _db = null;
    if (db != null && db.isOpen) {
      await db.close();
    }
  }
}
