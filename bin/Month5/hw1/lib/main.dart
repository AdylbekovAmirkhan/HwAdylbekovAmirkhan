import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hw1/news/data/data_source/remote/api/impl/news_remote_data_source_impl.dart';
import 'package:hw1/news/data/repo_impl/news_repo_impl.dart';
import 'package:hw1/news/domain/usecase/get_news_articles_use_case.dart';
import 'package:hw1/news/ui/bloc/news_bloc.dart';
import 'package:hw1/news/ui/page/news_page.dart';

void main() {
  final dio = Dio(
    BaseOptions(baseUrl: 'https://newsapi.org'),
  );
  final remoteDataSource = NewsRemoteDataSourceImpl(dio: dio);
  final repository = NewsRepoImpl(dataSource: remoteDataSource);
  final useCase = GetNewsArticlesUseCase(repo: repository);
  final newsBloc = NewsBloc(getNewsArticlesUseCase: useCase);

  runApp(MyApp(newsBloc: newsBloc));
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.newsBloc,
  });

  final NewsBloc newsBloc;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NewsPage(newsBloc: newsBloc),
    );
  }
}
