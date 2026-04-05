import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F6FB),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // 🔹 Fake Map UI (design only)
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: Colors.blue.shade50,
                ),
                child: Stack(
                  children: [
                    const Center(
                      child: Text(
                        "Map View",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),

                    // 🌤 Gotham weather card
                    Positioned(
                      top: 30,
                      left: 30,
                      child: _cityWeather("Gotham", "24°", Icons.wb_sunny),
                    ),

                    // 🌧 Trenton weather card
                    Positioned(
                      bottom: 80,
                      left: 40,
                      child: _cityWeather("Trenton", "22°", Icons.cloud),
                    ),

                    // 📍 Location button
                    Positioned(
                      bottom: 20,
                      right: 20,
                      child: CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.send,
                            color: Colors.blue.shade700),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // 🔥 Bottom Nav (Map active)
        bottomNavigationBar: const BottomNav(currentIndex: 1),
    );
  }

  static Widget _cityWeather(String city, String temp, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.orange, size: 18),
          const SizedBox(width: 6),
          Text("$city  $temp",
              style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
