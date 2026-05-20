import 'package:weather/weather/data/datasource/remote_datasource.dart';
import 'package:weather/weather/domain/entities/weather.dart';
import 'package:weather/weather/domain/repository/base_weather_repository.dart';

class WeatherRepository extends BaseWeatherRepository {
  final BaseRemoteDatasource baseRemoteDatasource;

  WeatherRepository(this.baseRemoteDatasource);

  @override
  Future<Weather> getWeatherByCityName(String countryName) async {
    return await baseRemoteDatasource.getWeatherByCountryName(countryName);
  }
}
