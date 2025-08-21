import 'package:flutter/material.dart';

import '../pages/dashboard_page.dart';

class RecentComplaintsCard extends StatelessWidget {
  final List<RecentComplaint> complaints;
  final Function(String) onComplaintTap;
  final VoidCallback onViewAll;
  final bool isLoading;

  const RecentComplaintsCard({
    super.key,
    required this.complaints,
    required this.onComplaintTap,
    required this.onViewAll,
    required this.isLoading,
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
              'Pengaduan Terbaru',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Geist',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Daftar pengaduan rutilahu yang baru masuk',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontFamily: 'Manrope',
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 16),
            ...complaints.map((complaint) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                onTap: () => onComplaintTap(complaint.id),
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFF6366F1), // chart-4 color
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              complaint.id,
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontFamily: 'Geist',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              complaint.kecamatan,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontFamily: 'Manrope',
                                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: complaint.status == 'Baru' 
                                ? Theme.of(context).colorScheme.error
                                : Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              complaint.status,
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: complaint.status == 'Baru'
                                  ? Theme.of(context).colorScheme.onError
                                  : Theme.of(context).colorScheme.onSurface,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              complaint.priority,
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            )),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: isLoading ? null : onViewAll,
                child: Text(
                  isLoading ? 'Memuat...' : 'Lihat Semua Pengaduan',
                  style: const TextStyle(fontFamily: 'Geist'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
