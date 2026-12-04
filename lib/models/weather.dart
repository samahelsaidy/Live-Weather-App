/// The weather data we show on screen.
class Weather {
  const Weather({
    required this.temperature,
    required this.windSpeed,
  });

  final double temperature; // degrees Celsius
  final double windSpeed; // km/h

  /// Builds a Weather object from the JSON returned by Open-Meteo.
  /// Both values are inside the "current" object.
  factory Weather.fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    return Weather(
      // JSON numbers can arrive as int or double, so we convert safely.
      temperature: (current['temperature_2m'] as num).toDouble(),
      windSpeed: (current['wind_speed_10m'] as num).toDouble(),
    );
  }
}
