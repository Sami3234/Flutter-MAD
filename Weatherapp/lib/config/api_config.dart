/// API configuration.
///
/// NOTE: do not upload this file with your real key to a public GitHub repo.
class ApiConfig {
  /// OpenWeatherMap key (current weather, hourly forecast, air quality).
  static const String apiKey = 'c28d6a7d773b1977e83bf1fd94e15486';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';

  /// The free OpenWeatherMap plan gives only 5 days and no UV index.
  /// When true, the next 7 days and the UV index come from Open-Meteo
  /// (free, no key). If that request fails, the app falls back to the
  /// 5-day OpenWeatherMap forecast and shows "N/A" for UV.
  static const bool useOpenMeteo = true;

  /// Weather icon image from OpenWeatherMap (scale 2 or 4).
  static String iconUrl(String code, {int scale = 2}) =>
      'https://openweathermap.org/img/wn/$code@${scale}x.png';
}
