class CityModel {
  final String name;
  final String country;
  final String latitude;
  final String longitude;

  CityModel({
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
  });

    factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      name: json['display_name'] ?? '', // или json['name'] ?? ''
      country: json['type'] ?? '',
      latitude: (json['lat'] ?? '').toString(),
      longitude: (json['lon'] ?? '').toString(),
    );
  }

  }
