import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/core/constants/api_url_constants.dart';
import '../models/weather_model.dart';
import '../../../../core/errors/failures.dart';

abstract class WeatherRemoteDataSource {
  Future<WeatherModel> getCurrentWeather(String cityName);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final http.Client client;

  WeatherRemoteDataSourceImpl({required this.client});

  @override
  Future<WeatherModel> getCurrentWeather(String cityName) async {
    final url = Uri.parse(
      '${ApiUrlConstants.baseUrl}${ApiUrlConstants.weatherEndpoint}?q=$cityName&appid=${ApiUrlConstants.apiKey}&units=metric',
    );

    try {
      final response = await client.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return WeatherModel.fromJson(jsonData);
      } else if (response.statusCode == 404) {
        throw const ServerFailure('City not found');
      } else {
        throw const ServerFailure('Failed to load weather data');
      }
    } catch (e) {
      if (e is ServerFailure) rethrow;
      throw const ServerFailure('Network error occurred');
    }
  }
}