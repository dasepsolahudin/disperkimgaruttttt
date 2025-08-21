import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class KecamatanChart extends StatelessWidget {
  const KecamatanChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Data Per Kecamatan',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Geist',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Perbandingan pengaduan, rutilahu, dan penyelesaian per kecamatan',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontFamily: 'Manrope',
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 250,
                  barTouchData: BarTouchData(enabled: true),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const kecamatan = [
                            'Tarogong\nKidul',
                            'Garut\nKota',
                            'Karang\npawitan',
                            'Leles',
                            'Banyur\nesmi',
                          ];
                          if (value.toInt() >= 0 && value.toInt() < kecamatan.length) {
                            return Text(
                              kecamatan[value.toInt()],
                              style: const TextStyle(fontSize: 10),
                              textAlign: TextAlign.center,
                            );
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: true),
                  barGroups: [
                    _buildBarGroup(0, 145, 234, 98),
                    _buildBarGroup(1, 132, 198, 89),
                    _buildBarGroup(2, 98, 167, 67),
                    _buildBarGroup(3, 87, 145, 56),
                    _buildBarGroup(4, 76, 123, 48),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _buildBarGroup(int x, double pengaduan, double rutilahu, double selesai) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: pengaduan,
          color: const Color(0xFF6366F1),
          width: 8,
        ),
        BarChartRodData(
          toY: rutilahu,
          color: const Color(0xFFD97706),
          width: 8,
        ),
        BarChartRodData(
          toY: selesai,
          color: const Color(0xFF059669),
          width: 8,
        ),
      ],
    );
  }
}
