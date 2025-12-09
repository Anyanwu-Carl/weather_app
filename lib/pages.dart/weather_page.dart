import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_services.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  // API KEY
  final _weatherService = WeatherService("");
  Weather? _weather;

  // FETCH WEATHER
  _fetchWeather() async {
    // GET CURRENT CITY
    String cityName = await _weatherService.getCurrentCity();

    // GET WEATHER FOR CITY
    try {
      final weather = await _weatherService.getWeather(cityName);
      setState(() {
        _weather = weather;
      });
    }
    // ANY ERRORS
    catch (e) {
      print(e);
    }
  }

  // WEATHER ANIMATIONS
  String getWeatherAnimation(String? mainCondition) {
    if (mainCondition == null) return 'assets/cloud.json';

    switch (mainCondition.toLowerCase()) {
      case 'clouds':
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'dust':
      case 'fog':
      case 'rain':
        return 'assets/rain.json';
      case 'drizzle':
      case 'shower rain':
        return 'assets/rain.json';
      case 'thunder storm':
        return 'assets/rain.json';
      case 'clear':
        return 'assets/cloud.json';
      default:
        return 'assets/cloud.json';
    }
  }

  // INIT STATE
  @override
  void initState() {
    super.initState();

    // FETCH WEATHER ON START UP
    _fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // CITY NAME
            Text(
              _weather?.cityName ?? "Loading City",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),

            // ANIMATION
            Lottie.asset(
              getWeatherAnimation(_weather?.mainCondition),
              width: 200,
            ),

            // TEMPERATURE
            Text(
              "${_weather?.temperature.round()}°C",
              style: TextStyle(fontSize: 20),
            ),

            // WEATHER CONDITION
            Text(
              _weather?.mainCondition ?? "",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
