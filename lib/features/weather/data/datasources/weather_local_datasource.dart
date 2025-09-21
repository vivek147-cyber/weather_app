import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather_model.dart';
import '../../../../core/errors/failures.dart';

abstract class WeatherLocalDataSource {
  Future<WeatherModel?> getCachedWeather();
  Future<void> cacheWeather(WeatherModel weather);
}

class WeatherLocalDataSourceImpl implements WeatherLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String cachedWeatherKey = 'CACHED_WEATHER';

  WeatherLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<WeatherModel?> getCachedWeather() async {
    try {
      final jsonString = sharedPreferences.getString(cachedWeatherKey);
      if (jsonString != null) {
        final jsonData = json.decode(jsonString);
        return WeatherModel.fromJson(jsonData);
      }
      return null;
    } catch (e) {
      throw const CacheFailure('Failed to load cached weather');
    }
  }

  @override
  Future<void> cacheWeather(WeatherModel weather) async {
    try {
      final jsonString = json.encode(weather.toJson());
      await sharedPreferences.setString(cachedWeatherKey, jsonString);
    } catch (e) {
      throw const CacheFailure('Failed to cache weather data');
    }
  }
}