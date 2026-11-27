sealed class SearchEvent {}

final class GetCitiesEvent extends SearchEvent {
  final String name;
  GetCitiesEvent({required this.name});
}
