import 'package:hw1/news/data/model/news_article_model.dart';

abstract class NewsRepo {
  Future<List<NewsArticleModel>> getNewsArticles({
    String query = 'tesla',
    int page = 1,
    int pageSize = 10,
  });
}
