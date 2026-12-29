import 'package:equatable/equatable.dart';

sealed class NewsEvent extends Equatable {
  const NewsEvent();

  @override
  List<Object?> get props => [];
}

final class GetNewsEvent extends NewsEvent {
  const GetNewsEvent({this.query = 'tesla'});

  final String query;

  @override
  List<Object?> get props => [query];
}

final class LoadMoreNewsEvent extends NewsEvent {}
