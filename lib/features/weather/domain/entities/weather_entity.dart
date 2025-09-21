class WeatherEntity {
  final String cityName;
  final double temperature;
  final String description;
  final String mainCondition;

  const WeatherEntity({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.mainCondition,
  });
}