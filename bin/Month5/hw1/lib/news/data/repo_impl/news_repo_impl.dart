import 'package:hw1/news/data/data_source/remote/api/news_remote_data_source.dart';
import 'package:hw1/news/data/model/news_article_model.dart';
import 'package:hw1/news/domain/repo/news_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: NewsRepo)
class NewsRepoImpl implements NewsRepo {
  const NewsRepoImpl({required this.dataSource});

  final NewsRemoteDataSource dataSource;

  @override
  Future<List<NewsArticleModel>> getNewsArticles({
    String query = 'tesla',
    int page = 1,
    int pageSize = 10,
  }) async {
    return await dataSource.getNewsArticles(
      query: query,
      page: page,
      pageSize: pageSize,
    );
  }
}
