import 'package:weather_app/features/weather/domain/entities/weather_entity.dart';

class WeatherModel extends WeatherEntity {
  final double longitude;
  final double latitude;
  final int weatherId;
  final String icon;
  final double pressure;
  final int humidity;
  final double tempMin;
  final double tempMax;
  final int visibility;
  final double windSpeed;
  final int windDeg;
  final int clouds;
  final String country;
  final int timestamp;

  const WeatherModel({
    required super.cityName,
    required super.temperature,
    required super.description,
    required super.mainCondition,
    required this.longitude,
    required this.latitude,
    required this.weatherId,
    required this.icon,
    required this.pressure,
    required this.humidity,
    required this.tempMin,
    required this.tempMax,
    required this.visibility,
    required this.windSpeed,
    required this.windDeg,
    required this.clouds,
    required this.country,
    required this.timestamp,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final coord = json['coord'] ?? {};
    final main = json['main'] ?? {};
    final weather = json['weather'] != null && json['weather'].isNotEmpty 
        ? json['weather'][0] 
        : {};
    final wind = json['wind'] ?? {};
    final cloudsData = json['clouds'] ?? {};
    final sys = json['sys'] ?? {};

    return WeatherModel(
      cityName: json['name'] ?? '',
      temperature: (main['temp'] as num?)?.toDouble() ?? 0.0,
      description: weather['description'] ?? '',
      mainCondition: weather['main'] ?? '',
      longitude: (coord['lon'] as num?)?.toDouble() ?? 0.0,
      latitude: (coord['lat'] as num?)?.toDouble() ?? 0.0,
      weatherId: weather['id'] ?? 0,
      icon: weather['icon'] ?? '',
      pressure: (main['pressure'] as num?)?.toDouble() ?? 0.0,
      humidity: main['humidity'] ?? 0,
      tempMin: (main['temp_min'] as num?)?.toDouble() ?? 0.0,
      tempMax: (main['temp_max'] as num?)?.toDouble() ?? 0.0,
      visibility: json['visibility'] ?? 0,
      windSpeed: (wind['speed'] as num?)?.toDouble() ?? 0.0,
      windDeg: wind['deg'] ?? 0,
      clouds: cloudsData['all'] ?? 0,
      country: sys['country'] ?? '',
      timestamp: json['dt'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'coord': {
        'lon': longitude,
        'lat': latitude,
      },
      'weather': [
        {
          'id': weatherId,
          'main': mainCondition,
          'description': description,
          'icon': icon,
        }
      ],
      'main': {
        'temp': temperature,
        'pressure': pressure,
        'humidity': humidity,
        'temp_min': tempMin,
        'temp_max': tempMax,
      },
      'visibility': visibility,
      'wind': {
        'speed': windSpeed,
        'deg': windDeg,
      },
      'clouds': {
        'all': clouds,
      },
      'sys': {
        'country': country,
      },
      'name': cityName,
      'dt': timestamp,
    };
  }

  factory WeatherModel.fromEntity(WeatherEntity entity) {
    return WeatherModel(
      cityName: entity.cityName,
      temperature: entity.temperature,
      description: entity.description,
      mainCondition: entity.mainCondition,
      longitude: 0.0,
      latitude: 0.0,
      weatherId: 0,
      icon: '',
      pressure: 0.0,
      humidity: 0,
      tempMin: 0.0,
      tempMax: 0.0,
      visibility: 0,
      windSpeed: 0.0,
      windDeg: 0,
      clouds: 0,
      country: '',
      timestamp: 0,
    );
  }
}