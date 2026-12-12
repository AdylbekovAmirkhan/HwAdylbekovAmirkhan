import 'package:equatable/equatable.dart';
import 'package:hw1/news/domain/entity/news_article_entity.dart';

sealed class NewsState extends Equatable {
  const NewsState();

  @override
  List<Object?> get props => [];
}

final class NewsInitial extends NewsState {}

final class NewsLoading extends NewsState {}

final class NewsSuccess extends NewsState {
  const NewsSuccess(this.articles);

  final List<NewsArticleEntity> articles;

  @override
  List<Object?> get props => [articles];
}

final class NewsFailure extends NewsState {
  const NewsFailure({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
