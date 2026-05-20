import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:weather/core/utils/constants.dart';
import 'package:weather/weather/data/models/weather_model.dart';

abstract class BaseRemoteDatasource {
  Future<WeatherModel> getWeatherByCountryName(String countryName);
}

class RemoteDatasource implements BaseRemoteDatasource {
  @override
  Future<WeatherModel> getWeatherByCountryName(String countryName) async {
    final dio = Dio();

    try {
      final response = await dio.get(
        '${AppConstants.baseUrl}/weather?q=$countryName&appid=${AppConstants.apiKey}',
      );
      print(response.data);
      return WeatherModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch weather data for $countryName');
    }
  }
}
