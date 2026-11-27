class WeatherModel {
  final CurrentWeather currentWeather;

  WeatherModel({required this.currentWeather});

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      currentWeather: CurrentWeather.fromJson(json['current_weather'] ?? {}),
    );
  }
}

class CurrentWeather {
  final double temperature;

  CurrentWeather({required this.temperature});

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      temperature: (json['temperature'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
