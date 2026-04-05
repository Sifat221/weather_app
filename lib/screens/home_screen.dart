import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../models/weather_model.dart';
import '../widgets/forecast_card.dart';
import '../widgets/weather_card.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/temperature_graph.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService weatherService = WeatherService();
  WeatherModel? weather;
  bool isError = false;

  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  void fetchWeather() async {
    try {
      final data = await weatherService.getCurrentWeather("Dhaka");
      setState(() {
        weather = WeatherModel.fromJson(data);
        isError = false;
      });
    } catch (e) {
      setState(() => isError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F6FB),

      // 🔥 BODY
      body: SafeArea(
        child: isError
            ? const Center(child: Text("Failed to load weather"))
            : weather == null
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 🔹 Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        weather!.city,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        "Today",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  const Icon(Icons.search, size: 26),
                ],
              ),

              const SizedBox(height: 30),

              // 🔹 Main Weather Card
              WeatherCard(weather: weather!),

              const SizedBox(height: 30),

              // 🔹 Temperature Graph (UI only)
              const TemperatureGraph(),


              const SizedBox(height: 25),

              // 🔹 Today / Next days label
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Today",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Next 7 Days",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // 🔹 Forecast Row
              SizedBox(
                height: 110,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    ForecastCard(day: "Mon", icon: "Sun", temp: 24),
                    ForecastCard(day: "Tue", icon: "Sun", temp: 26),
                    ForecastCard(day: "Wed", icon: "Rain", temp: 22),
                    ForecastCard(day: "Thu", icon: "Sun", temp: 25),
                    ForecastCard(day: "Fri", icon: "Sun", temp: 27),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),

      // 🔥 BOTTOM NAVIGATION BAR
      bottomNavigationBar: const BottomNav(currentIndex: 0),

    );
  }
}
