double asDouble(dynamic v) => (v is num) ? v.toDouble() : 0.0;
int asInt(dynamic v) => (v is num) ? v.toInt() : 0;

/// Current weather of a city (/weather endpoint).
class WeatherModel {
  final String city;
  final String country;
  final String condition;
  final String description;
  final String icon;
  final double temp;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final double windSpeed;
  final int windDeg;
  final int humidity;
  final int pressure;
  final int visibility; // meters
  final int sunrise; // unix seconds (UTC)
  final int sunset; // unix seconds (UTC)
  final int timezone; // offset from UTC in seconds
  final double lat;
  final double lon;

  const WeatherModel({
    required this.city,
    required this.country,
    required this.condition,
    required this.description,
    required this.icon,
    required this.temp,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.windSpeed,
    required this.windDeg,
    required this.humidity,
    required this.pressure,
    required this.visibility,
    required this.sunrise,
    required this.sunset,
    required this.timezone,
    required this.lat,
    required this.lon,
  });

  /// Same weather with a different "right now" temperature, feels-like and
  /// humidity (used to apply the live Open-Meteo reading).
  WeatherModel withNow({
    required double temp,
    required double feelsLike,
    required int humidity,
  }) {
    return WeatherModel(
      city: city,
      country: country,
      condition: condition,
      description: description,
      icon: icon,
      temp: temp,
      feelsLike: feelsLike,
      tempMin: tempMin,
      tempMax: tempMax,
      windSpeed: windSpeed,
      windDeg: windDeg,
      humidity: humidity,
      pressure: pressure,
      visibility: visibility,
      sunrise: sunrise,
      sunset: sunset,
      timezone: timezone,
      lat: lat,
      lon: lon,
    );
  }

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final weather = (json['weather'] as List).first as Map<String, dynamic>;
    final main = json['main'] as Map<String, dynamic>;
    final wind = (json['wind'] as Map<String, dynamic>?) ?? <String, dynamic>{};
    final sys = (json['sys'] as Map<String, dynamic>?) ?? <String, dynamic>{};
    final coord =
        (json['coord'] as Map<String, dynamic>?) ?? <String, dynamic>{};

    return WeatherModel(
      city: (json['name'] as String?) ?? '',
      country: (sys['country'] as String?) ?? '',
      condition: (weather['main'] as String?) ?? '',
      description: (weather['description'] as String?) ?? '',
      icon: (weather['icon'] as String?) ?? '01d',
      temp: asDouble(main['temp']),
      feelsLike: asDouble(main['feels_like']),
      tempMin: asDouble(main['temp_min']),
      tempMax: asDouble(main['temp_max']),
      windSpeed: asDouble(wind['speed']),
      windDeg: asInt(wind['deg']),
      humidity: asInt(main['humidity']),
      pressure: asInt(main['pressure']),
      visibility: json['visibility'] == null ? 10000 : asInt(json['visibility']),
      sunrise: asInt(sys['sunrise']),
      sunset: asInt(sys['sunset']),
      timezone: asInt(json['timezone']),
      lat: asDouble(coord['lat']),
      lon: asDouble(coord['lon']),
    );
  }

  Map<String, dynamic> toMap() => {
        'city': city,
        'country': country,
        'condition': condition,
        'description': description,
        'icon': icon,
        'temp': temp,
        'feelsLike': feelsLike,
        'tempMin': tempMin,
        'tempMax': tempMax,
        'windSpeed': windSpeed,
        'windDeg': windDeg,
        'humidity': humidity,
        'pressure': pressure,
        'visibility': visibility,
        'sunrise': sunrise,
        'sunset': sunset,
        'timezone': timezone,
        'lat': lat,
        'lon': lon,
      };

  factory WeatherModel.fromMap(Map<String, dynamic> map) => WeatherModel(
        city: (map['city'] as String?) ?? '',
        country: (map['country'] as String?) ?? '',
        condition: (map['condition'] as String?) ?? '',
        description: (map['description'] as String?) ?? '',
        icon: (map['icon'] as String?) ?? '01d',
        temp: asDouble(map['temp']),
        feelsLike: asDouble(map['feelsLike']),
        tempMin: asDouble(map['tempMin']),
        tempMax: asDouble(map['tempMax']),
        windSpeed: asDouble(map['windSpeed']),
        windDeg: asInt(map['windDeg']),
        humidity: asInt(map['humidity']),
        pressure: asInt(map['pressure']),
        visibility: asInt(map['visibility']),
        sunrise: asInt(map['sunrise']),
        sunset: asInt(map['sunset']),
        timezone: asInt(map['timezone']),
        lat: asDouble(map['lat']),
        lon: asDouble(map['lon']),
      );
}
