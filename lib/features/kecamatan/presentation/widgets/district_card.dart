import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart'; // <-- INI YANG BENARimport 'package:intl/intl.dart';
import 'package:intl/intl.dart';
import '../../domain/models/district.dart';

class DistrictCard extends StatelessWidget {
  final District district;
  final VoidCallback onTap;

  const DistrictCard({
    super.key,
    required this.district,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final numberFormat = NumberFormat('#,###', 'id_ID');
    
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          district.name,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontFamily: 'Geist',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${district.villages} desa/kelurahan • ${district.area} km²',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontFamily: 'Manrope',
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      district.status.toUpperCase(),
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Key Metrics
              Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildMetric(
                            context,
                            'Populasi',
                            numberFormat.format(district.population),
                          ),
                        ),
                        Expanded(
                          child: _buildMetric(
                            context,
                            'Total Rumah',
                            numberFormat.format(district.totalHouses),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Rutilahu',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontFamily: 'Manrope',
                                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    district.rutilahu.toString(),
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontFamily: 'Geist',
                                      fontWeight: FontWeight.bold,
                                      color: Theme.of(context).colorScheme.error,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).colorScheme.error,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      '${((district.rutilahu / district.totalHouses) * 100).toStringAsFixed(1)}%',
                                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                        color: Theme.of(context).colorScheme.onError,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Pengaduan',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontFamily: 'Manrope',
                                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    district.complaints.toString(),
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontFamily: 'Geist',
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Theme.of(context).colorScheme.outline,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      '${district.resolved} selesai',
                                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Progress Bars
                    Column(
                      children: [
                        _buildProgressBar(
                          context,
                          'Tingkat Penyelesaian Pengaduan',
                          district.resolved / district.complaints,
                          const Color(0xFF059669), // chart-1 color
                        ),
                        const SizedBox(height: 8),
                        _buildProgressBar(
                          context,
                          'Kondisi Rumah Baik',
                          district.housing.goodCondition / district.totalHouses,
                          const Color(0xFFD97706), // chart-2 color
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Update terakhir: ${DateFormat('dd/MM/yyyy').format(DateTime.parse(district.lastUpdate))}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontFamily: 'Manrope',
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: onTap,
                        icon: const Icon(LucideIcons.eye, size: 14),
                        label: const Text('Detail'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          minimumSize: Size.zero,
                          textStyle: const TextStyle(fontSize: 12),
                        ),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: () {
                          // Handle edit
                        },
                        icon: const Icon(LucideIcons.edit, size: 14),
                        label: const Text('Edit'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          minimumSize: Size.zero,
                          textStyle: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetric(BuildContext context, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontFamily: 'Manrope',
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontFamily: 'Geist',
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressBar(BuildContext context, String label, double progress, Color color) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontFamily: 'Manrope',
              ),
            ),
            Text(
              '${(progress * 100).toStringAsFixed(0)}%',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontFamily: 'Manrope',
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Theme.of(context).colorScheme.surface,
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ],
    );
  }
}
