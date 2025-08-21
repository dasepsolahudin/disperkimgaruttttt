import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class TrendChart extends StatelessWidget {
  const TrendChart({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 1024) {
          return Row(
            children: [
              Expanded(child: _buildTrendLineChart(context)),
              const SizedBox(width: 24),
              Expanded(child: _buildRutilahuAreaChart(context)),
            ],
          );
        } else {
          return Column(
            children: [
              Expanded(child: _buildTrendLineChart(context)),
              const SizedBox(height: 24),
              Expanded(child: _buildRutilahuAreaChart(context)),
            ],
          );
        }
      },
    );
  }

  Widget _buildTrendLineChart(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Trend Pengaduan & Penyelesaian',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Geist',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Perbandingan pengaduan masuk dan yang diselesaikan per bulan',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontFamily: 'Manrope',
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: true,
                    horizontalInterval: 20,
                    verticalInterval: 1,
                  ),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
                          if (value.toInt() >= 0 && value.toInt() < months.length) {
                            return Text(months[value.toInt()]);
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
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 65),
                        FlSpot(1, 78),
                        FlSpot(2, 90),
                        FlSpot(3, 81),
                        FlSpot(4, 95),
                        FlSpot(5, 102),
                      ],
                      isCurved: true,
                      color: const Color(0xFF6366F1),
                      barWidth: 2,
                      dotData: FlDotData(show: true),
                    ),
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 45),
                        FlSpot(1, 52),
                        FlSpot(2, 68),
                        FlSpot(3, 71),
                        FlSpot(4, 79),
                        FlSpot(5, 85),
                      ],
                      isCurved: true,
                      color: const Color(0xFF059669),
                      barWidth: 2,
                      dotData: FlDotData(show: true),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRutilahuAreaChart(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Akumulasi Rutilahu',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Geist',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Pertumbuhan data rumah tidak layak huni yang terdata',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontFamily: 'Manrope',
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: true),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
                          if (value.toInt() >= 0 && value.toInt() < months.length) {
                            return Text(months[value.toInt()]);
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
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 120),
                        FlSpot(1, 135),
                        FlSpot(2, 148),
                        FlSpot(3, 162),
                        FlSpot(4, 175),
                        FlSpot(5, 189),
                      ],
                      isCurved: true,
                      color: const Color(0xFFD97706),
                      barWidth: 2,
                      belowBarData: BarAreaData(
                        show: true,
                        color: const Color(0xFFD97706).withOpacity(0.3),
                      ),
                      dotData: FlDotData(show: true),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
