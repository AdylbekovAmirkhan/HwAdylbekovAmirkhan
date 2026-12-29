import 'package:hw1/news/data/model/news_article_model.dart';
import 'package:hw1/news/domain/entity/news_article_entity.dart';
import 'package:hw1/news/domain/repo/news_repo.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetNewsArticlesUseCase {
  const GetNewsArticlesUseCase({required this.repo});

  final NewsRepo repo;

  Future<List<NewsArticleEntity>> call({
    String query = 'tesla',
    int page = 1,
    int pageSize = 10,
  }) async {
    final List<NewsArticleModel> list = await repo.getNewsArticles(
      query: query,
      page: page,
      pageSize: pageSize,
    );

    return list
        .map(
          (model) => NewsArticleEntity(
            author: model.author ?? 'Unknown author',
            title: model.title ?? 'No title',
            description: model.description ?? 'No description',
            url: model.url ?? '',
            urlToImage: model.urlToImage ?? '',
            publishedAt: model.publishedAt ?? '',
            content: model.content ?? '',
          ),
        )
        .toList();
  }
}
