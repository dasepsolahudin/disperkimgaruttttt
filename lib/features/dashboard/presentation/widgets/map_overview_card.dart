import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart'; // <-- INI YANG BENAR
class MapOverviewCard extends StatelessWidget {
  final VoidCallback onMapTap;

  const MapOverviewCard({
    super.key,
    required this.onMapTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Peta Sebaran Rutilahu',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Geist',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Visualisasi sebaran rumah tidak layak huni per kecamatan',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontFamily: 'Manrope',
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: onMapTap,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      LucideIcons.mapPin,
                      size: 48,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Peta Interaktif Kabupaten Garut',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontFamily: 'Manrope',
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Klik untuk melihat detail',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontFamily: 'Manrope',
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 4,
              crossAxisSpacing: 16,
              mainAxisSpacing: 8,
              children: [
                _buildLegendItem(context, const Color(0xFFDC2626), 'Tinggi >100'), // chart-5
                _buildLegendItem(context, const Color(0xFFD97706), 'Sedang 50-100'), // chart-2
                _buildLegendItem(context, const Color(0xFF059669), 'Rendah <50'), // chart-1
                _buildLegendItem(context, Theme.of(context).colorScheme.onSurface.withOpacity(0.6), 'Tidak Ada Data'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(BuildContext context, Color color, String label) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontFamily: 'Manrope',
            ),
          ),
        ),
      ],
    );
  }
}
