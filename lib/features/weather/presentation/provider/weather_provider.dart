import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/features/weather/domain/repository/weather_repository_impl.dart';

import '../../../../core/network/network_info.dart';
import '../../data/datasources/weather_remote_datasource.dart';
import '../../data/datasources/weather_local_datasource.dart';
import 'weather_notifier.dart';
import '../state/weather_state.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});

final httpClientProvider = Provider<http.Client>((ref) => http.Client());

final connectivityProvider = Provider<Connectivity>((ref) => Connectivity());

final networkInfoProvider = Provider<NetworkInfo>((ref) {
  return NetworkInfoImpl(ref.watch(connectivityProvider));
});

final weatherRemoteDataSourceProvider =
    Provider<WeatherRemoteDataSource>((ref) {
  return WeatherRemoteDataSourceImpl(client: ref.watch(httpClientProvider));
});

final weatherLocalDataSourceProvider =
    Provider<WeatherLocalDataSource>((ref) {
  return WeatherLocalDataSourceImpl(
    sharedPreferences: ref.watch(sharedPreferencesProvider),
  );
});

final weatherRepositoryProvider = Provider<WeatherRepositoryImpl>((ref) {
  return WeatherRepositoryImpl(
    remoteDataSource: ref.watch(weatherRemoteDataSourceProvider),
    localDataSource: ref.watch(weatherLocalDataSourceProvider),
    networkInfo: ref.watch(networkInfoProvider),
  );
});

final weatherNotifierProvider =
    StateNotifierProvider<WeatherNotifier, WeatherState>((ref) {
  return WeatherNotifier(
    ref.watch(weatherRepositoryProvider),
    ref.watch(networkInfoProvider),
  );
});
