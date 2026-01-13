import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
// Ensure this path matches your actual file structure
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model Tests', () {
    test('should return a valid Weather model from a Manila API response', () {
      // 1. Realistic Manila sample from OpenWeatherMap API
      const String manilaJsonRaw = '''
      {
        "coord": { "lon": 120.9822, "lat": 14.5995 },
        "weather": [
          {
            "id": 801,
            "main": "Clouds",
            "description": "few clouds",
            "icon": "02d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 31.5,
          "feels_like": 34.2,
          "temp_min": 30.0,
          "temp_max": 33.0,
          "pressure": 1010,
          "humidity": 62
        },
        "visibility": 10000,
        "wind": { "speed": 4.12, "deg": 80 },
        "clouds": { "all": 20 },
        "dt": 1705132800,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1705101900,
          "sunset": 1705142800
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // 2. Decode the JSON
      final Map<String, dynamic> jsonMap = json.decode(manilaJsonRaw);

      // 3. Act: Convert to Weather object
      final weather = Weather.fromJson(jsonMap);

      // 4. Assert: Verify the data matches
      expect(weather.cityName, 'Manila');
      expect(weather.temperature, 31.5);
      expect(weather.mainCondition, 'Clouds');
    });

    test('should handle different main conditions (e.g., Rain)', () {
      final Map<String, dynamic> rainJson = {
        'name': 'Manila',
        'main': {'temp': 24.5},
        'weather': [
          {'main': 'Rain'}
        ],
      };

      final weather = Weather.fromJson(rainJson);

      expect(weather.mainCondition, 'Rain');
      expect(weather.temperature, 24.5);
    });
  });
}