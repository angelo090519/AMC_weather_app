import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../services/weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({Key? key}) : super(key: key);

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _cityController = TextEditingController();
  late Future<Weather> weatherFuture;

  @override
  void initState() {
    super.initState();
    weatherFuture = WeatherService.getWeather('Manila'); // Default city
  }

  void _searchWeather() {
    if (_cityController.text.isNotEmpty) {
      setState(() {
        weatherFuture = WeatherService.getWeather(_cityController.text);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Blue and Pink Gradient Background
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFa1c4fd), // Soft Blue
              Color(0xFFff9a9e), // Soft Pink
              Color(0xFFfad0c4), // Peach/Pink tint
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                const Text(
                  '🌤️ Weather App',
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [Shadow(color: Colors.black26, blurRadius: 2, offset: Offset(1, 1))]
                  ),
                ),
                const SizedBox(height: 20),

                // Search Bar
                TextField(
                  controller: _cityController,
                  style: const TextStyle(color: Colors.black87),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.5),
                    hintText: 'Enter city name...',
                    hintStyle: const TextStyle(color: Colors.black54),
                    prefixIcon: const Icon(Icons.location_on, color: Colors.white),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.search, color: Colors.white),
                      onPressed: _searchWeather,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onSubmitted: (_) => _searchWeather(),
                ),

                const SizedBox(height: 40),

                FutureBuilder<Weather>(
                  future: weatherFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator(color: Colors.white));
                    } else if (snapshot.hasError) {
                      return Container(
                        padding: const EdgeInsets.all(10),
                        color: Colors.white24,
                        child: Text(
                            'Error: ${snapshot.error.toString().replaceFirst('Exception: ', '')}',
                            style: const TextStyle(color: Colors.white)
                        ),
                      );
                    } else if (snapshot.hasData) {
                      final weather = snapshot.data!;
                      return Column(
                        children: [
                          Text(
                            weather.cityName,
                            style: const TextStyle(
                                fontSize: 42,
                                fontWeight: FontWeight.w300,
                                color: Colors.white
                            ),
                          ),
                          Text(
                            '${weather.temperature.round()}°C',
                            style: const TextStyle(
                                fontSize: 90,
                                fontWeight: FontWeight.bold,
                                color: Colors.white
                            ),
                          ),
                          Text(
                            weather.mainCondition.toUpperCase(),
                            style: const TextStyle(
                                fontSize: 22,
                                letterSpacing: 2,
                                color: Colors.white70,
                                fontWeight: FontWeight.w500
                            ),
                          ),
                          const SizedBox(height: 60),

                          // Humidity and Wind Speed Glassmorphism Card
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 10),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(color: Colors.white.withOpacity(0.3)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildInfoDetail(Icons.water_drop_outlined, 'HUMIDITY', '${weather.humidity}%'),
                                _buildInfoDetail(Icons.air_rounded, 'WIND', '${weather.windSpeed} m/s'),
                              ],
                            ),
                          ),
                        ],
                      );
                    }
                    return const Text('Search for a city', style: TextStyle(color: Colors.white));
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoDetail(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 30),
        const SizedBox(height: 8),
        Text(
            label,
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white70,
                fontSize: 12
            )
        ),
        Text(
            value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold
            )
        ),
      ],
    );
  }
}