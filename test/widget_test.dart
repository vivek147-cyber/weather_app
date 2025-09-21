import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weather_app/features/weather/presentation/provider/weather_provider.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/features/weather/domain/repository/weather_repository_impl.dart';
import 'package:weather_app/core/network/network_info.dart';

class MockWeatherRepository extends Mock implements WeatherRepositoryImpl {}
class MockNetworkInfo extends Mock implements NetworkInfo {}

void main() {
  late MockWeatherRepository mockRepository;
  late MockNetworkInfo mockNetworkInfo;

  setUp(() {
    mockRepository = MockWeatherRepository();
    mockNetworkInfo = MockNetworkInfo();
    when(() => mockNetworkInfo.onConnectivityChanged)
        .thenAnswer((_) => const Stream<bool>.empty());
  });

  testWidgets('WeatherApp renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          weatherRepositoryProvider.overrideWithValue(mockRepository),
          
        ],
        child: const WeatherApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.text('Weather App'), findsOneWidget);
  });
}
