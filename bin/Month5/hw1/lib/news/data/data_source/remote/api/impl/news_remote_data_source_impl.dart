import 'package:dio/dio.dart';
import 'package:hw1/news/data/data_source/remote/api/news_remote_data_source.dart';
import 'package:hw1/news/data/model/news_article_model.dart';

final class _Api {
  static const String news = '/v2/everything';
  static const String apiKey = '6d10ad0c18774be7b37c2c3d3a40d50a';
}

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  const NewsRemoteDataSourceImpl({required this.dio});

  final Dio dio;

  @override
  Future<List<NewsArticleModel>> getNewsArticles() async {
    final response = await dio.get(
      _Api.news,
      queryParameters: {
        'q': 'tesla',
        'apiKey': _Api.apiKey,
      },
    );

    return NewsArticleModel.fromJsonList(response.data['articles']);
  }
}
