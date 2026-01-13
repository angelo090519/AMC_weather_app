  import 'package:flutter/foundation.dart';
  import 'package:http/http.dart' as http;
  import 'dart:convert';
  import '../models/weather.dart';
  import 'package:flutter/foundation.dart';

  class WeatherService {
  // TODO: Add your OpenWeatherMap API key here
  static const apiKey = 'c3651fbccddcd0b3731766171f7626ae';
  static const baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
  try {
  // 1. Fixed the query parameter syntax (added '=' after 'q')
   String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

  if (kIsWeb) {
    url = 'https://corsproxy.io/?' + Uri.encodeComponent(url);
  }

  final http.Response response = await http.get(
  Uri.parse(url),
  headers: {'Content-Type': 'application/json'},
  );

  if (response.statusCode == 200) {
  // 2. Fixed typo: changed 'reponse' to 'response'
  final Map<String, dynamic> data = json.decode(response.body);
  return Weather.fromJson(data);
  }
  // 3. Added missing parenthesis for 'if' condition and fixed 'reponse' typo
  else if (response.statusCode == 404) {
  throw Exception('City not found');
  }
  else {
  throw Exception('Failed to load weather data: ${response.statusCode}');
  }
  } on Exception catch (e) {
  // 4. Removed duplicate catch block and combined logic
  throw Exception('Error: $e');
  } catch (e) {
  throw Exception('An unexpected error occurred: $e');
  }
  }
  }