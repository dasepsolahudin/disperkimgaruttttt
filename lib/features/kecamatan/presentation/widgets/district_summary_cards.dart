import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart'; // <-- INI YANG BENAR
class DistrictSummaryCards extends StatelessWidget {
  const DistrictSummaryCards({super.key});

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
            _buildSummaryCard(
              context,
              'Total Kecamatan',
              '42',
              'Semua kecamatan aktif',
              LucideIcons.mapPin,
            ),
            _buildSummaryCard(
              context,
              'Total Populasi',
              '2.8M',
              '+2.1% dari tahun lalu',
              LucideIcons.users,
              changeColor: const Color(0xFF059669),
            ),
            _buildSummaryCard(
              context,
              'Total Rumah',
              '687K',
              '+1.8% dari tahun lalu',
              LucideIcons.building2,
              changeColor: const Color(0xFF059669),
            ),
            _buildSummaryCard(
              context,
              'Rata-rata Rutilahu',
              '2.3%',
              '-0.5% dari tahun lalu',
              LucideIcons.alertTriangle,
              changeColor: const Color(0xFFDC2626),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSummaryCard(
    BuildContext context,
    String title,
    String value,
    String subtitle,
    IconData icon, {
    Color? changeColor,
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
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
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
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: changeColor ?? Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
