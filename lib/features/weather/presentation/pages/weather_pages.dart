import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/snackbar_utils.dart';
import '../provider/weather_provider.dart';
import '../widgets/loading_widget.dart';
import '../widgets/search_widgets.dart';
import '../widgets/weather_display.dart';

class WeatherPage extends ConsumerStatefulWidget {
  const WeatherPage({super.key});

  @override
  ConsumerState<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends ConsumerState<WeatherPage> {
  bool? _previousOnlineStatus;

  @override
  Widget build(BuildContext context) {
    final weatherState = ref.watch(weatherNotifierProvider);

    if (_previousOnlineStatus != null &&
        _previousOnlineStatus != weatherState.isOnline) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        SnackbarUtils.showNetworkStatus(context, weatherState.isOnline);
      });
    }
    _previousOnlineStatus = weatherState.isOnline;

    if (weatherState.error != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        SnackbarUtils.showError(context, weatherState.error!);
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: weatherState.isOnline ? Colors.green : Colors.red,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  weatherState.isOnline ? Icons.wifi : Icons.wifi_off,
                  size: 16,
                  color: Colors.white,
                ),
                const SizedBox(width: 4),
                Text(
                  weatherState.isOnline ? 'Online' : 'Offline',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SearchWidget(
            onSearch: (cityName) {
              ref.read(weatherNotifierProvider.notifier).searchWeather(cityName);
            },
          ),
          Expanded(
            child: weatherState.isLoading
                ? const LoadingWidget()
                : weatherState.weather != null
                    ? SingleChildScrollView(
                        child: WeatherDisplay(
                          weather: weatherState.weather!,
                          isOfflineData: !weatherState.isOnline,
                        ),
                      )
                    : const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search,
                              size: 80,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Search for a city to get weather information',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}
