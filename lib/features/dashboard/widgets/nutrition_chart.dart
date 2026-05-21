import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class NutritionChart extends StatelessWidget {
  final double totalCalories;

  const NutritionChart({super.key, required this.totalCalories});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: PieChart(
        PieChartData(
          sections: [
            PieChartSectionData(
              value: totalCalories,
              color: const Color(0xFF2E7D32), // Vert foncé NutriVision [cite: 13]
              title: '${totalCalories.toInt()} Cal',
              radius: 50,
            ),
            PieChartSectionData(
              value: 2000 - totalCalories, // Objectif journalier
              color: const Color(0xFFD9F99D), // Vert clair [cite: 53]
              title: 'Restant',
              radius: 40,
            ),
          ],
        ),
      ),
    );
  }
}