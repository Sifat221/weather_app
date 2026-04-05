import 'package:flutter/material.dart';

class ForecastCard extends StatelessWidget {
  final String day;
  final String icon;
  final int temp;

  const ForecastCard({
    super.key,
    required this.day,
    required this.icon,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(day, style: const TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 10),
          Icon(
            icon == "Rain" ? Icons.cloud : Icons.wb_sunny,
            color: Colors.orange,
          ),
          const SizedBox(height: 10),
          Text("$temp°",
              style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
