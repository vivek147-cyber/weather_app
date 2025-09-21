
import 'package:weather_app/features/weather/data/datasources/weather_local_datasource.dart';
import 'package:weather_app/features/weather/data/datasources/weather_remote_datasource.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';
import 'package:weather_app/features/weather/domain/repository/weather_repository.dart';

import '../../../../core/network/network_info.dart';
import '../../../../core/errors/failures.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;
  final WeatherLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  WeatherRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<WeatherModel?> getCurrentWeather(String cityName) async {
    if (await networkInfo.isConnected) {
      try {
        final weather = await remoteDataSource.getCurrentWeather(cityName);
        await localDataSource.cacheWeather(weather);
        return weather;
      } catch (e) {
        rethrow;
      }
    } else {
      throw const NetworkFailure('No internet connection');
    }
  }

  @override
  Future<WeatherModel?> getCachedWeather() async {
    return await localDataSource.getCachedWeather();
  }

  @override
  Future<void> cacheWeather(WeatherModel weather) async {
    await localDataSource.cacheWeather(weather);
  }

}