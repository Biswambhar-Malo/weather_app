import 'package:flutter/material.dart';
import '../model/weather_model.dart';
import '../services/weather_services.dart';
import '../widgets/weather_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherServices weatherServices = WeatherServices();
  Weather? weather;
  final TextEditingController cityController = TextEditingController();


  void fetchWeatherData() async {
    try {
      final result = await weatherServices.fetchWeather(cityController.text);
      if (!mounted) return;
      setState(() {
        weather = result;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather App')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: cityController,
              decoration: const InputDecoration(
                labelText: 'Enter city name',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: fetchWeatherData,
            child: const Text('Get Weather'),
          ),
          const SizedBox(height: 20),
          if (weather != null) WeatherCard  (weather: weather!),
        ],
      ),
    );
  }
}




