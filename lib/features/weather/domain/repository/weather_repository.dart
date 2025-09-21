import 'package:weather_app/features/weather/data/models/weather_model.dart';

abstract class WeatherRepository {
  Future<WeatherModel?> getCurrentWeather(String cityName);
  Future<WeatherModel?> getCachedWeather();
  Future<void> cacheWeather(WeatherModel weather);
  
}
