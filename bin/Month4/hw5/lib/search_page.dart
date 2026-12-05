import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hw5/models/city_model.dart';
import 'package:hw5/search_bloc/search_bloc.dart';
import 'package:hw5/search_bloc/search_event.dart';
import 'package:hw5/search_bloc/search_state.dart';
import 'weather_page.dart';

class SearchPage extends StatelessWidget {
  SearchPage({super.key});
  final SearchBloc _searchBloc = SearchBloc();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Погода')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              onChanged: (value) =>
                  _searchBloc.add(GetCitiesEvent(name: value)),
            ),
            const SizedBox(height: 16),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    return BlocBuilder<SearchBloc, SearchState>(
      bloc: _searchBloc,
      builder: (context, state) {
        if (state is SearchLoadingState)
          return const Center(child: CircularProgressIndicator());
        if (state is SearchErrorState)
          return Center(
            child: Text(
              state.errorText,
              style: const TextStyle(color: Colors.red),
            ),
          );
        if (state is SearchLoadedState) return _buildCityList(state.cities);
        return const Center(child: Text('Введите город'));
      },
    );
  }

  Widget _buildCityList(List<CityModel> cities) {
    return ListView.separated(
      itemCount: cities.length,
      separatorBuilder: (_, __) => const Divider(height: 20),
      itemBuilder: (ctx, i) => GestureDetector(
        onTap: () => Navigator.push(
          ctx,
          MaterialPageRoute(builder: (_) => DetailPage(city: cities[i])),
        ),
        child: Text(
          '${cities[i].name}, ${cities[i].country}',
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
