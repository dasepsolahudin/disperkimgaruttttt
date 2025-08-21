import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart'; // <-- INI YANG BENAR
import '../../domain/models/dashboard_stats.dart';
import '../widgets/dashboard_sidebar.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/stats_card.dart';
import '../widgets/recent_complaints_card.dart';
import '../widgets/map_overview_card.dart';
import '../widgets/priority_alert_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool _isLoading = false;

  final List<DashboardStats> _stats = [
    DashboardStats(
      title: 'Total Pengaduan',
      value: '1,247',
      change: '+12%',
      changeLabel: 'dari bulan lalu',
      icon: LucideIcons.fileText,
      isPositive: true,
    ),
    DashboardStats(
      title: 'Rutilahu Terdata',
      value: '3,456',
      change: '+8%',
      changeLabel: 'dari bulan lalu',
      icon: LucideIcons.building2,
      isPositive: true,
    ),
    DashboardStats(
      title: 'Kecamatan Aktif',
      value: '42',
      change: '',
      changeLabel: 'dari 42 kecamatan',
      icon: LucideIcons.mapPin,
      isPositive: true,
    ),
    DashboardStats(
      title: 'Penanganan Selesai',
      value: '892',
      change: '71.5%',
      changeLabel: 'tingkat penyelesaian',
      icon: LucideIcons.trendingUp,
      isPositive: true,
    ),
  ];

  final List<RecentComplaint> _recentComplaints = [
    RecentComplaint(
      id: 'PG001',
      kecamatan: 'Tarogong Kidul',
      status: 'Baru',
      priority: 'Tinggi',
    ),
    RecentComplaint(
      id: 'PG002',
      kecamatan: 'Garut Kota',
      status: 'Proses',
      priority: 'Sedang',
    ),
    RecentComplaint(
      id: 'PG003',
      kecamatan: 'Karangpawitan',
      status: 'Baru',
      priority: 'Rendah',
    ),
  ];

  Future<void> _handleViewAllComplaints() async {
    setState(() => _isLoading = true);
    try {
      context.go('/pengaduan');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _handlePriorityComplaints() async {
    setState(() => _isLoading = true);
    try {
      context.go('/pengaduan?filter=priority&status=tinggi');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _handleComplaintClick(String complaintId) {
    context.go('/pengaduan?detail=$complaintId');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      drawer: MediaQuery.of(context).size.width < 768 
        ? const Drawer(
            child: DashboardSidebar(),
          )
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
                        // Welcome Section
                        Padding(
                          padding: const EdgeInsets.only(bottom: 32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Dashboard Sistem Informasi Perumahan',
                                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontFamily: 'Geist',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Pantau data perumahan dan kelola pengaduan rutilahu di seluruh kecamatan Kabupaten Garut',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontFamily: 'Manrope',
                                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Statistics Cards
                        Padding(
                          padding: const EdgeInsets.only(bottom: 32),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              int crossAxisCount = 1;
                              if (constraints.maxWidth >= 1024) {
                                crossAxisCount = 4;
                              } else if (constraints.maxWidth >= 768) {
                                crossAxisCount = 2;
                              }
                              
                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: crossAxisCount,
                                  crossAxisSpacing: 24,
                                  mainAxisSpacing: 24,
                                  childAspectRatio: 2.5,
                                ),
                                itemCount: _stats.length,
                                itemBuilder: (context, index) {
                                  return StatsCard(stats: _stats[index]);
                                },
                              );
                            },
                          ),
                        ),

                        // Quick Actions
                        Padding(
                          padding: const EdgeInsets.only(bottom: 32),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              if (constraints.maxWidth >= 1024) {
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: RecentComplaintsCard(
                                        complaints: _recentComplaints,
                                        onComplaintTap: _handleComplaintClick,
                                        onViewAll: _handleViewAllComplaints,
                                        isLoading: _isLoading,
                                      ),
                                    ),
                                    const SizedBox(width: 24),
                                    Expanded(
                                      child: MapOverviewCard(
                                        onMapTap: () => context.go('/peta'),
                                      ),
                                    ),
                                  ],
                                );
                              } else {
                                return Column(
                                  children: [
                                    RecentComplaintsCard(
                                      complaints: _recentComplaints,
                                      onComplaintTap: _handleComplaintClick,
                                      onViewAll: _handleViewAllComplaints,
                                      isLoading: _isLoading,
                                    ),
                                    const SizedBox(height: 24),
                                    MapOverviewCard(
                                      onMapTap: () => context.go('/peta'),
                                    ),
                                  ],
                                );
                              }
                            },
                          ),
                        ),

                        // Alert Section
                        PriorityAlertCard(
                          onViewPriority: _handlePriorityComplaints,
                          isLoading: _isLoading,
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

class RecentComplaint {
  final String id;
  final String kecamatan;
  final String status;
  final String priority;

  RecentComplaint({
    required this.id,
    required this.kecamatan,
    required this.status,
    required this.priority,
  });
}
