import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hw5/models/city_model.dart';
import 'package:hw5/weather_bloc/weather_bloc.dart';
import 'package:hw5/weather_bloc/weather_state.dart';
import 'package:hw5/weather_bloc/weather_event.dart';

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
