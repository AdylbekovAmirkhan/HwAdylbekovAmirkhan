import 'package:flutter_bloc/flutter_bloc.dart';
import '/repository/weather_repository.dart';
import 'weather_event.dart';
import 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final WeatherRepository _repository = WeatherRepository();

  WeatherBloc() : super(WeatherInitialState()) {
    on<GetTemperatureEvent>((event, emit) async {
      emit(WeatherLoadingState());
      try {
        final weather = await _repository.getTemperature(
          latitude: event.latitude,
          longitude: event.longitude,
        );
        emit(WeatherLoadedState(model: weather));
      } catch (e) {
        emit(WeatherErrorState(errorText: e.toString()));
      }
    });
  }
}
