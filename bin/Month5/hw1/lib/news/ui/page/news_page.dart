
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hw1/core/di/injection.dart';
import 'package:hw1/news/domain/entity/news_article_entity.dart';
import 'package:hw1/news/ui/bloc/news_bloc.dart';
import 'package:hw1/news/ui/bloc/news_event.dart';
import 'package:hw1/news/ui/bloc/news_state.dart';
import 'package:hw1/news/ui/page/news_detail_page.dart';
import 'package:hw1/news/ui/widgets/news_card_widget.dart';
import 'package:hw1/news/ui/widgets/news_search.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  final TextEditingController _searchController = TextEditingController();
  late final NewsBloc _newsBloc;

  @override
  void initState() {
    super.initState();
    _newsBloc = getIt<NewsBloc>()..add(const GetNewsEvent());
  }

  @override
  void dispose() {
    _searchController.dispose();
    _newsBloc.close();
    super.dispose();
  }

  void _onSearch() {
    FocusScope.of(context).unfocus();
    _newsBloc.add(GetNewsEvent(query: _searchController.text));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _newsBloc,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Text(
                  'News',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
              ),
              NewsSearchBarWidget(
                controller: _searchController,
                onSearch: _onSearch,
              ),
              Expanded(
                child: BlocBuilder<NewsBloc, NewsState>(
                  builder: (context, state) {
                    if (state is NewsLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF1A1A1A),
                        ),
                      );
                    }

                    if (state is NewsFailure) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            'Ошибка запроса: ${state.message}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      );
                    }

                    if (state is NewsSuccess) {
                      final List<NewsArticleEntity> articles = state.articles;

                      if (articles.isEmpty) {
                        return const Center(
                          child: Text(
                            'Нет данных',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                        );
                      }

                      return GridView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 24,
                          childAspectRatio: 0.56,
                        ),
                        itemCount: articles.length,
                        itemBuilder: (context, index) {
                          final article = articles[index];
                          return NewsCardWidget(
                            article: article,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      NewsDetailPage(article: article),
                                ),
                              );
                            },
                          );
                        },
                      );
                    }

                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
