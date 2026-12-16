import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:hw1/news/domain/usecase/get_news_articles_use_case.dart';
import 'package:hw1/news/ui/bloc/news_event.dart';
import 'package:hw1/news/ui/bloc/news_state.dart';

@injectable
class NewsBloc extends Bloc<NewsEvent, NewsState> {
  NewsBloc({required this.getNewsArticlesUseCase}) : super(NewsInitial()) {
    on<GetNewsEvent>(_getNewsEvent);
  }

  final GetNewsArticlesUseCase getNewsArticlesUseCase;

  Future<void> _getNewsEvent(
    GetNewsEvent event,
    Emitter<NewsState> emit,
  ) async {
    emit(NewsLoading());
    try {
      final list = await getNewsArticlesUseCase.call(query: event.query);
      emit(NewsSuccess(list));
    } catch (e) {
      emit(NewsFailure(message: e.toString()));
    }
  }
}
