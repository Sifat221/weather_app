import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F6FB),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // 🔹 Title
              const Text(
                "Next 7 Days",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Weekly forecast list
              Expanded(
                child: ListView(
                  children: const [
                    _DayTile("Monday", "12 Apr", "24°", Icons.wb_sunny),
                    _DayTile("Tuesday", "13 Apr", "23°", Icons.wb_sunny),
                    _DayTile("Wednesday", "14 Apr", "22°", Icons.cloud),
                    _DayTile("Thursday", "15 Apr", "25°", Icons.wb_sunny),
                    _DayTile("Friday", "16 Apr", "26°", Icons.wb_sunny),
                    _DayTile("Saturday", "17 Apr", "18°", Icons.thunderstorm),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // ❤️ Favorite active
      bottomNavigationBar: const BottomNav(currentIndex: 3),
    );
  }
}

// 🔹 Single day row (exact image style)
class _DayTile extends StatelessWidget {
  final String day;
  final String date;
  final String temp;
  final IconData icon;

  const _DayTile(this.day, this.date, this.temp, this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(day,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(date,
                  style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),

          Row(
            children: [
              Icon(icon, color: Colors.orange),
              const SizedBox(width: 12),
              Text(temp,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}
