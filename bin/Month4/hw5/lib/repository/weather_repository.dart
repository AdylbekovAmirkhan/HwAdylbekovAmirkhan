import 'package:dio/dio.dart';
import '/models/city_model.dart';
import '/models/weather_model.dart';

class WeatherRepository {
  final Dio _dio = Dio();

  Future<List<CityModel>> searchCity(String name) async {
    final Response response = await _dio.get(
      'https://openstreetmap.org',
      queryParameters: {
        'q': name,
        'format': 'json',
      },
      options: Options(headers: {'User-Agent': 'FlutterApp'}),
    );

    List<dynamic> listJson = response.data;
    List<CityModel> listCity = [];
    listJson.forEach((json) {
      listCity.add(CityModel.fromJson(json));
    });
    return listCity;
  }

  Future<WeatherModel> getTemperature({
    required String latitude,
    required String longitude,
  }) async {
    final Response response = await _dio.get(
      'https://open-meteo.com',
      queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'current_weather': true,
      },
    );

    return WeatherModel.fromJson(response.data);
  }
}
