import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

class PriorityAlertCard extends StatelessWidget {
  final VoidCallback onViewPriority;
  final bool isLoading;

  const PriorityAlertCard({
    super.key,
    required this.onViewPriority,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      // FIX: Menggunakan withAlpha untuk opasitas
      color: Theme.of(context).colorScheme.error.withAlpha(13), // 0.05 opacity
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            // FIX: Menggunakan withAlpha untuk opasitas
            color: Theme.of(context).colorScheme.error.withAlpha(51), // 0.2 opacity
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    // FIX: Mengganti ikon ke shieldAlert untuk mengatasi error
                    LucideIcons.shieldAlert,
                    size: 20,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Perhatian Khusus',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontFamily: 'Geist',
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.error,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Terdapat 23 pengaduan dengan prioritas tinggi yang memerlukan penanganan segera di 5 kecamatan.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontFamily: 'Manrope',
                      // FIX: Menggunakan withAlpha untuk opasitas
                      color: Theme.of(context).colorScheme.error.withAlpha(204), // 0.8 opacity
                    ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: isLoading ? null : onViewPriority,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.error,
                  foregroundColor: Theme.of(context).colorScheme.onError,
                ),
                child: Text(
                  isLoading ? 'Memuat...' : 'Lihat Detail Pengaduan Prioritas',
                  style: const TextStyle(fontFamily: 'Geist'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
