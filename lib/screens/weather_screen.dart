import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';
import '../providers/city_provider.dart';
import '../providers/weather_providers.dart';

// Temperature thresholds (in Celsius) used to choose the weather icon.
const double hotThreshold = 30; // 30 or above  -> hot
const double coldThreshold = 15; // below 15      -> cold
// Anything in between is mild.

IconData iconForTemperature(double temperature) {
  if (temperature >= hotThreshold) return Icons.wb_sunny; // hot
  if (temperature < coldThreshold) return Icons.ac_unit; // cold
  return Icons.wb_cloudy; // mild
}

Color colorForTemperature(double temperature) {
  if (temperature >= hotThreshold) return Colors.orange;
  if (temperature < coldThreshold) return Colors.lightBlue;
  return Colors.blueGrey;
}

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity = ref.watch(selectedCityProvider);
    final weatherAsync = ref.watch(weatherProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Weather App'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(weatherProvider),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            DropdownButton<City>(
              value: selectedCity,
              isExpanded: true,
              items: [
                for (final city in cities)
                  DropdownMenuItem(value: city, child: Text(city.name)),
              ],
              onChanged: (city) {
                if (city != null) {
                  ref.read(selectedCityProvider.notifier).selectCity(city);
                }
              },
            ),
            Expanded(
              child: Center(
                child: weatherAsync.when(
                  skipLoadingOnRefresh: false,
                  skipLoadingOnReload: false,
                  loading: () => const CircularProgressIndicator(),
                  error: (error, stackTrace) => Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error_outline,
                          color: Colors.red, size: 48),
                      const SizedBox(height: 12),
                      const Text(
                        'Could not load the weather.\n'
                        'Please check your internet connection.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.red, fontSize: 16),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => ref.invalidate(weatherProvider),
                        child: const Text('Try Again'),
                      ),
                    ],
                  ),
                  data: (weather) => Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        iconForTemperature(weather.temperature),
                        size: 96,
                        color: colorForTemperature(weather.temperature),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        selectedCity.name,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      Text(
                        '${weather.temperature.toStringAsFixed(1)} °C',
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Wind: ${weather.windSpeed.toStringAsFixed(1)} km/h',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
