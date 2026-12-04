import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/weather.dart';
import '../repo/weather_repo.dart';
import 'city_provider.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
      sendTimeout: const Duration(seconds: 5),
    ),
  );
});

final weatherRepoProvider = Provider<WeatherRepo>((ref) {
  return WeatherRepo(ref.watch(dioProvider));
});

/// Loads the weather of the selected city.
/// Because it WATCHES selectedCityProvider, Riverpod reruns this function
/// automatically every time the city changes.
final weatherProvider = FutureProvider<Weather>((ref) {
  final city = ref.watch(selectedCityProvider);
  final repo = ref.watch(weatherRepoProvider);
  return repo.getWeather(city.latitude, city.longitude);
});
