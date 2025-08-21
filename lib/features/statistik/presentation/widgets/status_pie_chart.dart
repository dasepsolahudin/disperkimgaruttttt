import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class StatusPieChart extends StatelessWidget {
  const StatusPieChart({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 1024) {
          return Row(
            children: [
              Expanded(child: _buildPieChart(context)),
              const SizedBox(width: 24),
              Expanded(child: _buildStatusDetails(context)),
            ],
          );
        } else {
          return Column(
            children: [
              Expanded(child: _buildPieChart(context)),
              const SizedBox(height: 24),
              Expanded(child: _buildStatusDetails(context)),
            ],
          );
        }
      },
    );
  }

  Widget _buildPieChart(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Distribusi Status Pengaduan',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Geist',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Breakdown status pengaduan saat ini',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontFamily: 'Manrope',
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(
                      value: 892,
                      title: 'Selesai\n69.1%',
                      color: const Color(0xFF059669),
                      radius: 80,
                    ),
                    PieChartSectionData(
                      value: 234,
                      title: 'Proses\n18.1%',
                      color: const Color(0xFFD97706),
                      radius: 80,
                    ),
                    PieChartSectionData(
                      value: 121,
                      title: 'Menunggu\n9.4%',
                      color: const Color(0xFF6366F1),
                      radius: 80,
                    ),
                    PieChartSectionData(
                      value: 45,
                      title: 'Ditolak\n3.5%',
                      color: const Color(0xFFDC2626),
                      radius: 80,
                    ),
                  ],
                  centerSpaceRadius: 40,
                  sectionsSpace: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusDetails(BuildContext context) {
    final statusData = [
      {'name': 'Selesai', 'value': 892, 'color': const Color(0xFF059669)},
      {'name': 'Dalam Proses', 'value': 234, 'color': const Color(0xFFD97706)},
      {'name': 'Menunggu', 'value': 121, 'color': const Color(0xFF6366F1)},
      {'name': 'Ditolak', 'value': 45, 'color': const Color(0xFFDC2626)},
    ];

    final total = statusData.fold<int>(0, (sum, item) => sum + (item['value'] as int));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Detail Status',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Geist',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Rincian jumlah per status pengaduan',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontFamily: 'Manrope',
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: statusData.length,
                itemBuilder: (context, index) {
                  final item = statusData[index];
                  final percentage = ((item['value'] as int) / total * 100).toStringAsFixed(1);
                  
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: item['color'] as Color,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              item['name'] as String,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontFamily: 'Manrope',
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              (item['value'] as int).toString(),
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontFamily: 'Geist',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '$percentage%',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
