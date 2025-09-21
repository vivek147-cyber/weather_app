import 'package:flutter_riverpod/legacy.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/repository/weather_repository_impl.dart';
import '../state/weather_state.dart';

class WeatherNotifier extends StateNotifier<WeatherState> {
  final WeatherRepositoryImpl repository;
  final NetworkInfo networkInfo;

  WeatherNotifier(this.repository, this.networkInfo)
      : super(const WeatherState()) {
    _initializeNetworkListener();
    _loadCachedWeather();
  }

  void _initializeNetworkListener() {
    networkInfo.onConnectivityChanged.listen((isOnline) {
      state = state.copyWith(isOnline: isOnline);
    });
  }

  Future<void> _loadCachedWeather() async {
    try {
      final cachedWeather = await repository.getCachedWeather();
      if (cachedWeather != null) {
        state = state.copyWith(weather: cachedWeather);
      }
    } catch (_) {}
  }

  Future<void> searchWeather(String cityName) async {
    if (cityName.trim().isEmpty) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final weather = await repository.getCurrentWeather(cityName);
      state = state.copyWith(
        weather: weather,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      String errorMessage = 'An error occurred';

      if (e is ServerFailure) {
        errorMessage = e.message;
      } else if (e is NetworkFailure) {
        errorMessage = e.message;
        final cachedWeather = await repository.getCachedWeather();
        if (cachedWeather != null) {
          state = state.copyWith(weather: cachedWeather);
        }
      }

      state = state.copyWith(
        isLoading: false,
        error: errorMessage,
      );
    }
  }
}
