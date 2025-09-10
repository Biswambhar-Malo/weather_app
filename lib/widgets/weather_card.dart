import 'package:flutter/material.dart';
import '../model/weather_model.dart';
import 'package:lottie/lottie.dart';
import 'package:intl/intl.dart';

class WeatherCard extends StatelessWidget {
  final Weather weather;

  const WeatherCard({super.key, required this.weather});

  String formatTime(int seconds) {
    final date = DateTime.fromMillisecondsSinceEpoch(seconds * 1000);
    return DateFormat('hh:mm a').format(date);
  }

  String getAnimationPath(String description) {
    if (description.contains('rain')) return 'assets/storm1757492705.json';
    if (description.contains('clear')) return 'assets/sun_1757492866.json';
    if (description.contains('cloud')) return 'assets/cloudy_1757492825.json';
    if (description.contains('snow')) return 'assets/winter1757492807.json';
    return 'assets/default-weather.json';
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade100, Colors.white],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                getAnimationPath(weather.description),
                height: 200,
                width: 200,
              ),
              Text(
                weather.cityName,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Text(
                '${weather.temperature.toStringAsFixed(1)}°C',
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Text(
                weather.description,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    'Humidity: ${weather.humidity}%',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    'Wind: ${weather.windSpeed} m/s',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      const Icon(Icons.wb_sunny_outlined, color: Colors.orange),
                      Text('Sunrise',
                          style: Theme.of(context).textTheme.titleMedium),
                      Text(formatTime(weather.sunrise),
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                  Column(
                    children: [
                      const Icon(Icons.nightlight_round, color: Colors.purple),
                      Text('Sunset',
                          style: Theme.of(context).textTheme.titleMedium),
                      Text(formatTime(weather.sunset),
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}