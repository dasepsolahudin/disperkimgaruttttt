import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart'; // <-- INI YANG BENARimport 'package:fl_chart/fl_chart.dart';

import '../../../dashboard/presentation/widgets/dashboard_sidebar.dart';
import '../../../dashboard/presentation/widgets/dashboard_header.dart';
import '../widgets/statistics_metrics_cards.dart';
import '../widgets/trend_chart.dart';
import '../widgets/kecamatan_chart.dart';
import '../widgets/status_pie_chart.dart';
import '../widgets/priority_chart.dart';

class StatistikPage extends StatefulWidget {
  const StatistikPage({super.key});

  @override
  State<StatistikPage> createState() => _StatistikPageState();
}

class _StatistikPageState extends State<StatistikPage> with SingleTickerProviderStateMixin {
  String _selectedPeriod = '6bulan';
  String _selectedKecamatan = 'semua';
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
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
                        Padding(
                          padding: const EdgeInsets.only(bottom: 32),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Statistik & Laporan',
                                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                        fontFamily: 'Geist',
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Analisis data perumahan dan pengaduan rutilahu Kabupaten Garut',
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        fontFamily: 'Manrope',
                                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (MediaQuery.of(context).size.width >= 768) ...[
                                const SizedBox(width: 16),
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 120,
                                      child: DropdownButtonFormField<String>(
                                        value: _selectedPeriod,
                                        decoration: const InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                        ),
                                        items: const [
                                          DropdownMenuItem(value: '1bulan', child: Text('1 Bulan')),
                                          DropdownMenuItem(value: '3bulan', child: Text('3 Bulan')),
                                          DropdownMenuItem(value: '6bulan', child: Text('6 Bulan')),
                                          DropdownMenuItem(value: '1tahun', child: Text('1 Tahun')),
                                        ],
                                        onChanged: (value) {
                                          if (value != null) {
                                            setState(() {
                                              _selectedPeriod = value;
                                            });
                                          }
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    OutlinedButton.icon(
                                      onPressed: () {
                                        // Handle export
                                      },
                                      icon: const Icon(LucideIcons.download, size: 16),
                                      label: const Text('Export'),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),

                        // Key Metrics
                        const Padding(
                          padding: EdgeInsets.only(bottom: 32),
                          child: StatisticsMetricsCards(),
                        ),

                        // Charts Section
                        Column(
                          children: [
                            // Tab Bar
                            Container(
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.surface,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: TabBar(
                                controller: _tabController,
                                tabs: const [
                                  Tab(text: 'Trend Bulanan'),
                                  Tab(text: 'Per Kecamatan'),
                                  Tab(text: 'Status Pengaduan'),
                                  Tab(text: 'Tingkat Prioritas'),
                                ],
                                labelStyle: const TextStyle(fontFamily: 'Geist'),
                                unselectedLabelStyle: const TextStyle(fontFamily: 'Geist'),
                              ),
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Tab Content
                            SizedBox(
                              height: 500,
                              child: TabBarView(
                                controller: _tabController,
                                children: const [
                                  TrendChart(),
                                  KecamatanChart(),
                                  StatusPieChart(),
                                  PriorityChart(),
                                ],
                              ),
                            ),
                          ],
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
}
