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
  const NewsSuccess({
    required this.articles,
    this.isLoadingMore = false,
    this.hasReachedMax = false,
  });

  final List<NewsArticleEntity> articles;
  final bool isLoadingMore;
  final bool hasReachedMax;

  NewsSuccess copyWith({
    List<NewsArticleEntity>? articles,
    bool? isLoadingMore,
    bool? hasReachedMax,
  }) {
    return NewsSuccess(
      articles: articles ?? this.articles,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object?> get props => [articles, isLoadingMore, hasReachedMax];
}

final class NewsFailure extends NewsState {
  const NewsFailure({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
