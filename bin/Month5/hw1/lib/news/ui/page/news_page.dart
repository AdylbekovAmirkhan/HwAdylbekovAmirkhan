
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hw1/core/di/injection.dart';
import 'package:hw1/news/ui/bloc/news_bloc.dart';
import 'package:hw1/news/ui/bloc/news_event.dart';
import 'package:hw1/news/ui/bloc/news_state.dart';
import 'package:hw1/news/ui/page/news_detail_page.dart';
import 'package:hw1/news/ui/widgets/news_card_widget.dart';
import 'package:hw1/news/ui/widgets/news_search.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _EveryThingPageState();
}

class _EveryThingPageState extends State<NewsPage> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late final NewsBloc _newsBloc;

  @override
  void initState() {
    super.initState();
    _newsBloc = getIt<NewsBloc>()..add(const GetNewsEvent());
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    _newsBloc.close();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _newsBloc.add(LoadMoreNewsEvent());
    }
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
                  'Everything',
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
                      if (state.articles.isEmpty) {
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

                      return Column(
                        children: [
                          Expanded(
                            child: GridView.builder(
                              controller: _scrollController,
                              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 24,
                                childAspectRatio: 0.56,
                              ),
                              itemCount: state.articles.length,
                              itemBuilder: (context, index) {
                                final article = state.articles[index];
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
                            ),
                          ),
                          if (state.isLoadingMore)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              child: CircularProgressIndicator(
                                color: Color(0xFF1A1A1A),
                              ),
                            ),
                        ],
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
