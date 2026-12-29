import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hw1/news/domain/usecase/get_news_articles_use_case.dart';
import 'package:hw1/news/ui/bloc/news_event.dart';
import 'package:hw1/news/ui/bloc/news_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class NewsBloc extends Bloc<NewsEvent, NewsState> {
  NewsBloc({required this.getNewsArticlesUseCase}) : super(NewsInitial()) {
    on<GetNewsEvent>(_onGetNewsEvent);
    on<LoadMoreNewsEvent>(_onLoadMoreNewsEvent);
  }

  final GetNewsArticlesUseCase getNewsArticlesUseCase;

  static const int _pageSize = 10;
  int _currentPage = 1;
  String _currentQuery = 'tesla';

  Future<void> _onGetNewsEvent(
    GetNewsEvent event,
    Emitter<NewsState> emit,
  ) async {
    _currentPage = 1;
    _currentQuery = event.query.trim().isEmpty ? 'tesla' : event.query.trim();
    emit(NewsLoading());
    try {
      final list = await getNewsArticlesUseCase.call(
        query: _currentQuery,
        page: _currentPage,
        pageSize: _pageSize,
      );
      emit(
        NewsSuccess(
          articles: list,
          hasReachedMax: list.length < _pageSize,
        ),
      );
    } catch (e) {
      emit(NewsFailure(message: e.toString()));
    }
  }

  Future<void> _onLoadMoreNewsEvent(
    LoadMoreNewsEvent event,
    Emitter<NewsState> emit,
  ) async {
    final currentState = state;
    if (currentState is! NewsSuccess ||
        currentState.isLoadingMore ||
        currentState.hasReachedMax) {
      return;
    }

    emit(currentState.copyWith(isLoadingMore: true));
    try {
      _currentPage++;
      final nextArticles = await getNewsArticlesUseCase.call(
        query: _currentQuery,
        page: _currentPage,
        pageSize: _pageSize,
      );

      emit(
        NewsSuccess(
          articles: [...currentState.articles, ...nextArticles],
          isLoadingMore: false,
          hasReachedMax: nextArticles.length < _pageSize,
        ),
      );
    } catch (e) {
      _currentPage--;
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }
}
