import '../model/weather_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class WeatherServices {

  final String apikey = '44013a83ac94eefd45be887811f56030';

  Future<Weather> fetchWeather(String cityName) async {
    final url = Uri.parse("https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apikey");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}


