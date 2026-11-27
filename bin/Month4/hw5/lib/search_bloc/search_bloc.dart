import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/weather_repository.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final WeatherRepository _repository = WeatherRepository();

  SearchBloc() : super(SearchInitialState()) {
    on<GetCitiesEvent>((event, emit) async {
      if (event.name.trim().isEmpty) {
        emit(SearchInitialState());
        return;
      }

      emit(SearchLoadingState());
      try {
        final list = await _repository.searchCity(event.name);
        emit(SearchLoadedState(cities: list));
      } catch (e) {
        emit(SearchErrorState(errorText: e.toString()));
      }
    });
  }
}
