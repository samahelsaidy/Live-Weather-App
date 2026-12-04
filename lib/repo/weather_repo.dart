import 'package:dio/dio.dart';

import '../models/weather.dart';

/// Talks to the Open-Meteo API. It receives Dio through the constructor.
class WeatherRepo {
  WeatherRepo(this.dio);

  final Dio dio;

  Future<Weather> getWeather(double latitude, double longitude) async {
    final response = await dio.get(
      'https://api.open-meteo.com/v1/forecast',
      queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'current': 'temperature_2m,wind_speed_10m',
      },
    );
    // Dio already decoded the JSON into a Map for us.
    return Weather.fromJson(response.data);
  }
}
