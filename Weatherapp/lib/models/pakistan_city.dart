/// One Pakistani city / urban locality stored in SQLite (`pakistan_cities`).
class PakistanCity {
  final String name;
  final String province;
  final double? lat;
  final double? lon;

  const PakistanCity({
    required this.name,
    required this.province,
    this.lat,
    this.lon,
  });

  factory PakistanCity.fromMap(Map<String, dynamic> map) => PakistanCity(
        name: (map['name'] as String?) ?? '',
        province: (map['province'] as String?) ?? '',
        lat: (map['lat'] as num?)?.toDouble(),
        lon: (map['lon'] as num?)?.toDouble(),
      );

  Map<String, dynamic> toMap() => {
        'name': name,
        'province': province,
        if (lat != null) 'lat': lat,
        if (lon != null) 'lon': lon,
      };
}
