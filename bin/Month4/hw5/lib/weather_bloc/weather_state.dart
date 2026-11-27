import '../models/weather_model.dart';

sealed class WeatherState {}

final class WeatherInitialState extends WeatherState {}

final class WeatherLoadingState extends WeatherState {}

final class WeatherLoadedState extends WeatherState {
  final WeatherModel model;
  WeatherLoadedState({required this.model});
}

final class WeatherErrorState extends WeatherState {
  final String errorText;
  WeatherErrorState({this.errorText = 'Ошибка'});
}
