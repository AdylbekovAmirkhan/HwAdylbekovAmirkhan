import '/models/city_model.dart';

sealed class SearchState {}

final class SearchInitialState extends SearchState {}

final class SearchLoadingState extends SearchState {}

final class SearchLoadedState extends SearchState {
  final List<CityModel> cities;
  SearchLoadedState({required this.cities});
}

final class SearchErrorState extends SearchState {
  final String errorText;
  SearchErrorState({this.errorText = 'Ошибка'});
}
