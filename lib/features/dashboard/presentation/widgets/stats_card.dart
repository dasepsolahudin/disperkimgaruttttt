import 'package:flutter/material.dart';

import '../../domain/models/dashboard_stats.dart';

class StatsCard extends StatelessWidget {
  final DashboardStats stats;

  const StatsCard({
    super.key,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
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
                  stats.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Icon(
                  stats.icon,
                  size: 16,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              stats.value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontFamily: 'Geist',
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            if (stats.change.isNotEmpty || stats.changeLabel.isNotEmpty)
              RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.bodySmall,
                  children: [
                    if (stats.change.isNotEmpty)
                      TextSpan(
                        text: stats.change,
                        style: TextStyle(
                          color: stats.isPositive 
                            ? const Color(0xFF059669) // chart-1 color
                            : Theme.of(context).colorScheme.error,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    if (stats.change.isNotEmpty && stats.changeLabel.isNotEmpty)
                      const TextSpan(text: ' '),
                    if (stats.changeLabel.isNotEmpty)
                      TextSpan(
                        text: stats.changeLabel,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
