import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../models/weather_model.dart';
import '../widgets/weather_card.dart';
import '../widgets/bottom_nav.dart';
import 'home_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  final WeatherService _weatherService = WeatherService();

  WeatherModel? result;
  bool loading = false;
  bool error = false;

  void searchCity() async {
    if (_controller.text.isEmpty) return;

    setState(() {
      loading = true;
      error = false;
      result = null;
    });

    try {
      final data =
      await _weatherService.getCurrentWeather(_controller.text.trim());

      setState(() {
        result = WeatherModel.fromJson(data);
      });
    } catch (e) {
      setState(() {
        error = true;
      });
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F6FB),
      appBar: AppBar(
        title: const Text("Search City"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 🔍 Search input
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Enter city name",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: (_) => searchCity(),
            ),

            const SizedBox(height: 15),

            // 🔘 Search button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: searchCity,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff1E69DE),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text("Search"),
              ),
            ),

            const SizedBox(height: 25),

            // 🔄 Loading
            if (loading) const CircularProgressIndicator(),

            // ❌ Error
            if (error)
              const Text(
                "City not found",
                style: TextStyle(color: Colors.red),
              ),

            // 🌤 Result
            if (result != null) ...[
              WeatherCard(weather: result!),
              const SizedBox(height: 20),

              // 🔁 Go to Home with this city
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HomeScreen(
                          // future-proof: now just reuse Home
                        ),
                      ),
                    );
                  },
                  child: const Text("View on Home"),
                ),
              ),
            ],
          ],
        ),
      ),

      bottomNavigationBar: const BottomNav(currentIndex: 2),
    );
  }
}
