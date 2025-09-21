import 'package:flutter/material.dart';
import '../../data/models/weather_model.dart';

class WeatherDisplay extends StatelessWidget {
  final WeatherModel weather;
  final bool isOfflineData;

  const WeatherDisplay({
    super.key,
    required this.weather,
    this.isOfflineData = false,
  });

  IconData _getWeatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return Icons.wb_sunny;
      case 'clouds':
        return Icons.cloud;
      case 'rain':
      case 'drizzle':
        return Icons.umbrella;
      case 'snow':
        return Icons.ac_unit;
      case 'thunderstorm':
        return Icons.flash_on;
      case 'mist':
      case 'fog':
        return Icons.blur_on;
      default:
        return Icons.wb_cloudy;
    }
  }

  Color _getWeatherColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return Colors.orange;
      case 'clouds':
        return Colors.grey;
      case 'rain':
      case 'drizzle':
        return Colors.blue;
      case 'snow':
        return Colors.lightBlue;
      case 'thunderstorm':
        return Colors.purple;
      case 'mist':
      case 'fog':
        return Colors.blueGrey;
      default:
        return Colors.grey;
    }
  }

  String _getWindDirection(int degrees) {
    const directions = ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'];
    final index = ((degrees / 45) + 0.5).floor() % 8;
    return directions[index];
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isOfflineData)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.orange),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.wifi_off, size: 16, color: Colors.orange),
                    SizedBox(width: 8),
                    Text(
                      'Offline Data',
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            if (isOfflineData) const SizedBox(height: 16),
            
            
            Icon(
              _getWeatherIcon(weather.mainCondition),
              size: 80,
              color: _getWeatherColor(weather.mainCondition),
            ),
            const SizedBox(height: 16),
            
            Text(
              '${weather.cityName}${weather.country.isNotEmpty ? ', ${weather.country}' : ''}',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            
            Text(
              '${weather.temperature.round()}°C',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w300,
                color: _getWeatherColor(weather.mainCondition),
              ),
            ),
            const SizedBox(height: 8),
            
            Text(
              weather.description.toUpperCase(),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                letterSpacing: 1.2,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildWeatherDetail(
                  icon: Icons.thermostat,
                  label: 'Feels',
                  value: '${weather.tempMin.round()}°/${weather.tempMax.round()}°',
                ),
                _buildWeatherDetail(
                  icon: Icons.water_drop,
                  label: 'Humidity',
                  value: '${weather.humidity}%',
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildWeatherDetail(
                  icon: Icons.air,
                  label: 'Wind',
                  value: '${weather.windSpeed.toStringAsFixed(1)} m/s ${_getWindDirection(weather.windDeg)}',
                ),
                _buildWeatherDetail(
                  icon: Icons.compress,
                  label: 'Pressure',
                  value: '${weather.pressure.round()} hPa',
                ),
              ],
            ),
            if (weather.visibility > 0) ...[
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildWeatherDetail(
                    icon: Icons.visibility,
                    label: 'Visibility',
                    value: '${(weather.visibility / 1000).toStringAsFixed(1)} km',
                  ),
                  _buildWeatherDetail(
                    icon: Icons.cloud,
                    label: 'Clouds',
                    value: '${weather.clouds}%',
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherDetail({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, size: 24, color: Colors.grey[600]),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}