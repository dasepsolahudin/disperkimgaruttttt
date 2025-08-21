import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

class StatisticsMetricsCards extends StatelessWidget {
  const StatisticsMetricsCards({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = 1;
        if (constraints.maxWidth >= 1024) {
          crossAxisCount = 4;
        } else if (constraints.maxWidth >= 768) {
          crossAxisCount = 2;
        }

        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 24,
          mainAxisSpacing: 24,
          childAspectRatio: 2.5,
          children: [
            _buildMetricCard(
              context,
              'Total Pengaduan',
              '1,292',
              '+12.5% dari periode sebelumnya',
              LucideIcons.alertTriangle, // Nama ikon sudah benar
              isPositive: true,
            ),
            _buildMetricCard(
              context,
              'Tingkat Penyelesaian',
              '69.1%',
              '+3.2% dari periode sebelumnya',
              LucideIcons.checkCircle, // Nama ikon sudah benar
              isPositive: true,
            ),
            _buildMetricCard(
              context,
              'Rata-rata Penanganan',
              '14.2',
              '-2.1 hari lebih cepat',
              LucideIcons.calendar,
              isPositive: true,
            ),
            _buildMetricCard(
              context,
              'Kecamatan Aktif',
              '42/42',
              '100% kecamatan berpartisipasi',
              LucideIcons.mapPin,
            ),
          ],
        );
      },
    );
  }

  Widget _buildMetricCard(
    BuildContext context,
    String title,
    String value,
    String subtitle,
    IconData icon, {
    bool isPositive = false,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.w500,
                      ),
                ),
                Icon(
                  icon,
                  size: 16,
                  color: Theme.of(context).colorScheme.onSurface.withAlpha(153), // Fixed opacity
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontFamily: 'Geist',
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                if (isPositive) ...[
                  Icon(
                    LucideIcons.trendingUp,
                    size: 12,
                    color: const Color(0xFF059669),
                  ),
                  const SizedBox(width: 4),
                ],
                Expanded(
                  child: Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isPositive
                              ? const Color(0xFF059669)
                              : Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withAlpha(153), // Fixed opacity
                        ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
