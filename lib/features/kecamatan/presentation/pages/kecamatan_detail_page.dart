import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart'; // <-- INI YANG BENARimport 'package:fl_chart/fl_chart.dart';

import '../../../dashboard/presentation/widgets/dashboard_sidebar.dart';
import '../../../dashboard/presentation/widgets/dashboard_header.dart';

class KecamatanDetailPage extends StatelessWidget {
  final String kecamatanId;

  const KecamatanDetailPage({
    super.key,
    required this.kecamatanId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      drawer: MediaQuery.of(context).size.width < 768 
        ? const Drawer(child: DashboardSidebar())
        : null,
      body: Row(
        children: [
          // Sidebar - Hidden on mobile
          if (MediaQuery.of(context).size.width >= 768)
            const SizedBox(
              width: 256,
              child: DashboardSidebar(),
            ),
          
          // Main Content
          Expanded(
            child: Column(
              children: [
                const DashboardHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header Section
                        Row(
                          children: [
                            OutlinedButton.icon(
                              onPressed: () => context.go('/kecamatan'),
                              icon: const Icon(LucideIcons.arrowLeft, size: 16),
                              label: const Text('Kembali'),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Kecamatan ${kecamatanId.replaceAll('-', ' ').split(' ').map((word) => word[0].toUpperCase() + word.substring(1)).join(' ')}',
                                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                      fontFamily: 'Geist',
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Data lengkap perumahan dan demografis',
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      fontFamily: 'Manrope',
                                      color: Theme.of(context).colorScheme.onSurface..withAlpha(26),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                OutlinedButton.icon(
                                  onPressed: () {
                                    // Handle export
                                  },
                                  icon: const Icon(LucideIcons.download, size: 16),
                                  label: const Text('Export'),
                                ),
                                const SizedBox(width: 8),
                                ElevatedButton.icon(
                                  onPressed: () {
                                    // Handle edit
                                  },
                                  icon: const Icon(LucideIcons.file_edit, size: 16),
                                  label: const Text('Edit Data'),
                                ),
                              ],
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Overview Cards
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: MediaQuery.of(context).size.width >= 1024 ? 4 : 2,
                          crossAxisSpacing: 24,
                          mainAxisSpacing: 24,
                          childAspectRatio: 2.5,
                          children: [
                            _buildOverviewCard(context, 'Populasi', '89,456', '12 desa/kelurahan', LucideIcons.users),
                            _buildOverviewCard(context, 'Total Rumah', '18,234', 'Luas wilayah 45.67 km²', LucideIcons.building2),
                            _buildOverviewCard(context, 'Rutilahu', '234', '1.3% dari total rumah', LucideIcons.alert_triangle, isError: true),
                            _buildOverviewCard(context, 'Pengaduan', '145', '98 selesai (68%)', LucideIcons.trendingUp),
                          ],
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Detailed Content Placeholder
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              children: [
                                Icon(
                                  LucideIcons.bar_chart_4
                                  size: 48,
                                  color: Theme.of(context).colorScheme.onSurface..withAlpha(26),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Detail Data Kecamatan',
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontFamily: 'Geist',
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Grafik dan analisis mendalam akan ditampilkan di sini',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontFamily: 'Manrope',
                                    color: Theme.of(context).colorScheme.onSurface..withAlpha(26),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewCard(
    BuildContext context,
    String title,
    String value,
    String subtitle,
    IconData icon, {
    bool isError = false,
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
                  color: Theme.of(context).colorScheme.onSurface..withAlpha(26),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontFamily: 'Geist',
                fontWeight: FontWeight.bold,
                color: isError ? Theme.of(context).colorScheme.error : null,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface..withAlpha(26),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
