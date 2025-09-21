import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weather_app/core/network/network_info.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';
import 'package:weather_app/features/weather/domain/repository/weather_repository_impl.dart';
import 'package:weather_app/features/weather/presentation/provider/weather_notifier.dart';

class MockWeatherRepository extends Mock implements WeatherRepositoryImpl {}
class MockNetworkInfo extends Mock implements NetworkInfo {}

void main() {
  late WeatherNotifier notifier;
  late MockWeatherRepository repository;
  late MockNetworkInfo networkInfo;

  setUp(() {
    repository = MockWeatherRepository();
    networkInfo = MockNetworkInfo();

    when(() => networkInfo.onConnectivityChanged)
        .thenAnswer((_) => const Stream<bool>.empty());

    notifier = WeatherNotifier(repository, networkInfo);
  });

  final testWeather = WeatherModel(
    cityName: 'London',
    temperature: 20.0,
    description: 'Cloudy sky',
    mainCondition: 'Cloudy',
    longitude: 0.0,
    latitude: 0.0,
    weatherId: 800,
    icon: '04d',
    pressure: 1012,
    humidity: 65,
    tempMin: 18.0,
    tempMax: 22.0,
    visibility: 10000,
    windSpeed: 5.0,
    windDeg: 200,
    clouds: 40,
    country: 'GB',
    timestamp: 1695297600,
  );

  test('searchWeather updates state with weather on success', () async {
    when(() => networkInfo.isConnected).thenAnswer((_) async => true);
    when(() => repository.getCurrentWeather('London'))
        .thenAnswer((_) async => testWeather);
    when(() => repository.cacheWeather(testWeather))
        .thenAnswer((_) async {});

    await notifier.searchWeather('London');

    expect(notifier.state.weather, testWeather);
    expect(notifier.state.isLoading, false);
    expect(notifier.state.error, null);
  });
}
