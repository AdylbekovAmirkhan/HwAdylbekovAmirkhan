import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hw5/models/city_model.dart';
import 'package:hw5/models/weather_model.dart';
import 'package:hw5/search_bloc/search_bloc.dart';
import 'package:hw5/search_bloc/search_event.dart';
import 'package:hw5/search_bloc/search_state.dart';
import 'package:hw5/weather_bloc/weather_bloc.dart';
import 'package:hw5/weather_bloc/weather_state.dart';
import 'package:hw5/weather_bloc/weather_event.dart';

void main() =>
    runApp(MaterialApp(debugShowCheckedModeBanner: false, home: SearchPage()));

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

class DetailPage extends StatelessWidget {
  final CityModel city;
  final WeatherBloc _weatherBloc = WeatherBloc();

  DetailPage({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    _weatherBloc.add(
      GetTemperatureEvent(latitude: city.latitude, longitude: city.longitude),
    );
    return Scaffold(
      appBar: AppBar(title: Text(city.name)),
      body: Center(
        child: BlocBuilder<WeatherBloc, WeatherState>(
          bloc: _weatherBloc,
          builder: (context, state) {
            if (state is WeatherLoadingState)
              return const CircularProgressIndicator();
            if (state is WeatherErrorState)
              return Text(
                state.errorText,
                style: const TextStyle(color: Colors.red),
              );
            if (state is WeatherLoadedState)
              return Text(
                '${state.model.currentWeather.temperature} °C',
                style: const TextStyle(fontSize: 36),
              );
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
