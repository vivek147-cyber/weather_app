import '../../data/models/weather_model.dart';

class WeatherState {
  final WeatherModel? weather;
  final bool isLoading;
  final String? error;
  final bool isOnline;

  const WeatherState({
    this.weather,
    this.isLoading = false,
    this.error,
    this.isOnline = true,
  });

  WeatherState copyWith({
    WeatherModel? weather,
    bool? isLoading,
    String? error,
    bool? isOnline,
  }) {
    return WeatherState(
      weather: weather ?? this.weather,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isOnline: isOnline ?? this.isOnline,
    );
  }
}
