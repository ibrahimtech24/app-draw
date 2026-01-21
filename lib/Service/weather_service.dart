import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class WeatherData {
  final String city;
  final double temperature;
  final String description;
  final String icon;
  final int humidity;
  final double windSpeed;

  WeatherData({
    required this.city,
    required this.temperature,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    return WeatherData(
      city: json['name'] ?? '',
      temperature: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'] ?? '',
      icon: json['weather'][0]['icon'] ?? '01d',
      humidity: json['main']['humidity'] ?? 0,
      windSpeed: (json['wind']['speed'] as num).toDouble(),
    );
  }
}

class WeatherService {
  // Free OpenWeatherMap API key - you can get your own at openweathermap.org
  static const String _apiKey = '4d8fb5b93d4af21d66a2948710284366';
  static const String _baseUrl =
      'https://api.openweathermap.org/data/2.5/weather';

  // Kurdistan cities
  static const List<Map<String, dynamic>> kurdistanCities = [
    {'name': 'هەولێر', 'lat': 36.191, 'lon': 44.009},
    {'name': 'سلێمانی', 'lat': 35.556, 'lon': 45.435},
    {'name': 'دهۆک', 'lat': 36.867, 'lon': 42.950},
    {'name': 'کەرکوک', 'lat': 35.468, 'lon': 44.392},
    {'name': 'هەڵەبجە', 'lat': 35.177, 'lon': 45.983},
  ];

  Future<WeatherData?> getWeather(double lat, double lon) async {
    try {
      final url =
          '$_baseUrl?lat=$lat&lon=$lon&appid=$_apiKey&units=metric&lang=ku';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return WeatherData.fromJson(json);
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching weather: $e');
      }
    }
    return null;
  }

  Future<List<WeatherData>> getAllCitiesWeather() async {
    List<WeatherData> weatherList = [];

    for (var city in kurdistanCities) {
      final weather = await getWeather(city['lat'], city['lon']);
      if (weather != null) {
        weatherList.add(weather);
      }
    }

    return weatherList;
  }

  // Get weather emoji based on icon code
  static String getWeatherEmoji(String iconCode) {
    switch (iconCode.substring(0, 2)) {
      case '01':
        return '☀️'; // clear sky
      case '02':
        return '⛅'; // few clouds
      case '03':
        return '☁️'; // scattered clouds
      case '04':
        return '☁️'; // broken clouds
      case '09':
        return '🌧️'; // shower rain
      case '10':
        return '🌦️'; // rain
      case '11':
        return '⛈️'; // thunderstorm
      case '13':
        return '❄️'; // snow
      case '50':
        return '🌫️'; // mist
      default:
        return '🌤️';
    }
  }
}
