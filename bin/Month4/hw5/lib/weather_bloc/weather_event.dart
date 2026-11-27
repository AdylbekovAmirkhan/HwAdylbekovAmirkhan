sealed class WeatherEvent {}

final class GetTemperatureEvent extends WeatherEvent {
  final String latitude;
  final String longitude;

  GetTemperatureEvent({
    required this.latitude,
    required this.longitude,
  });
}
