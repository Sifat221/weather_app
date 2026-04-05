import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class TemperatureGraph extends StatelessWidget {
  const TemperatureGraph({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180, // 🔥 was 160 → increased
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      decoration: BoxDecoration(
        color: const Color(0xffEAF3FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Temperature",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xff1E69DE),
            ),
          ),

          const SizedBox(height: 8),

          Expanded(
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                borderData: FlBorderData(show: false),

                titlesData: FlTitlesData(
                  leftTitles:
                  AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles:
                  AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles:
                  AxisTitles(sideTitles: SideTitles(showTitles: false)),

                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 32, // 🔥 important
                      getTitlesWidget: (value, meta) {
                        switch (value.toInt()) {
                          case 0:
                            return _label("Morning", "26°");
                          case 1:
                            return _label("Afternoon", "24°");
                          case 2:
                            return _label("Evening", "28°");
                          case 3:
                            return _label("Night", "20°");
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                ),

                minX: 0,
                maxX: 3,
                minY: 18,
                maxY: 30,

                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 26),
                      FlSpot(1, 24),
                      FlSpot(2, 28),
                      FlSpot(3, 20),
                    ],
                    isCurved: true,
                    color: const Color(0xff1E69DE),
                    barWidth: 3,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, bar, index) {
                        return FlDotCirclePainter(
                          radius: 4,
                          color: Colors.white,
                          strokeWidth: 2,
                          strokeColor: const Color(0xff1E69DE),
                        );
                      },
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      color: const Color(0xff1E69DE).withOpacity(0.15),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _label(String text, String temp) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 9, // 🔥 was 10
            color: Colors.grey,
          ),
        ),
        Text(
          temp,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
