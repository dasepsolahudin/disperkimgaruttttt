import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import '../../../dashboard/presentation/widgets/dashboard_sidebar.dart';
import '../../../dashboard/presentation/widgets/dashboard_header.dart';

class PetaPage extends StatefulWidget {
  const PetaPage({super.key});

  @override
  State<PetaPage> createState() => _PetaPageState();
}

class _PetaPageState extends State<PetaPage> {
  String _selectedKecamatan = 'all';
  String _selectedStatus = 'all';

  final List<Map<String, dynamic>> _mapData = [
    {
      'id': 1,
      'kecamatan': 'Tarogong Kidul',
      'rutilahu': 45,
      'koordinat': '-7.2175, 107.9019',
      'status': 'Tinggi'
    },
    {
      'id': 2,
      'kecamatan': 'Garut Kota',
      'rutilahu': 32,
      'koordinat': '-7.2104, 107.8776',
      'status': 'Sedang'
    },
    {
      'id': 3,
      'kecamatan': 'Karangpawitan',
      'rutilahu': 28,
      'koordinat': '-7.1875, 107.9234',
      'status': 'Sedang'
    },
    {
      'id': 4,
      'kecamatan': 'Leles',
      'rutilahu': 67,
      'koordinat': '-7.1456, 107.8901',
      'status': 'Tinggi'
    },
    {
      'id': 5,
      'kecamatan': 'Banyuresmi',
      'rutilahu': 19,
      'koordinat': '-7.2567, 107.8456',
      'status': 'Rendah'
    },
  ];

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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Peta Sebaran Rutilahu',
                                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                    fontFamily: 'Geist',
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Visualisasi geografis sebaran rumah tidak layak huni',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontFamily: 'Manrope',
                                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                OutlinedButton.icon(
                                  onPressed: () {
                                    // Handle filter
                                  },
                                  icon: const Icon(LucideIcons.filter, size: 16),
                                  label: const Text('Filter'),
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
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Map and Controls
                        LayoutBuilder(
                          builder: (context, constraints) {
                            if (constraints.maxWidth >= 1024) {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: _buildMapCard(context),
                                  ),
                                  const SizedBox(width: 24),
                                  SizedBox(
                                    width: 300,
                                    child: Column(
                                      children: [
                                        _buildLegendCard(context),
                                        const SizedBox(height: 16),
                                        _buildFilterCard(context),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            } else {
                              return Column(
                                children: [
                                  _buildMapCard(context),
                                  const SizedBox(height: 24),
                                  Row(
                                    children: [
                                      Expanded(child: _buildLegendCard(context)),
                                      const SizedBox(width: 16),
                                      Expanded(child: _buildFilterCard(context)),
                                    ],
                                  ),
                                ],
                              );
                            }
                          },
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Data Table
                        _buildDataTable(context),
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

  Widget _buildMapCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Peta Interaktif',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Geist',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Klik pada marker untuk melihat detail kecamatan',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontFamily: 'Manrope',
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 400,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      LucideIcons.mapPin,
                      size: 48,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Peta akan ditampilkan di sini',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontFamily: 'Manrope',
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Integrasi dengan Google Maps atau OpenStreetMap',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontFamily: 'Manrope',
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Legenda',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Geist',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            _buildLegendItem(context, Colors.red, 'Tinggi >50 unit'),
            const SizedBox(height: 12),
            _buildLegendItem(context, Colors.orange, 'Sedang 20-50 unit'),
            const SizedBox(height: 12),
            _buildLegendItem(context, Colors.green, 'Rendah <20 unit'),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(BuildContext context, Color color, String label) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontFamily: 'Manrope',
          ),
        ),
      ],
    );
  }

  Widget _buildFilterCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Filter Tampilan',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Geist',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Kecamatan',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _selectedKecamatan,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'all', child: Text('Semua Kecamatan')),
                    DropdownMenuItem(value: 'tarogong-kidul', child: Text('Tarogong Kidul')),
                    DropdownMenuItem(value: 'garut-kota', child: Text('Garut Kota')),
                    DropdownMenuItem(value: 'karangpawitan', child: Text('Karangpawitan')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedKecamatan = value;
                      });
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Status',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _selectedStatus,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'all', child: Text('Semua Status')),
                    DropdownMenuItem(value: 'tinggi', child: Text('Tinggi')),
                    DropdownMenuItem(value: 'sedang', child: Text('Sedang')),
                    DropdownMenuItem(value: 'rendah', child: Text('Rendah')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedStatus = value;
                      });
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataTable(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Data Sebaran per Kecamatan',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Geist',
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Tabel detail jumlah rutilahu per kecamatan dengan koordinat',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontFamily: 'Manrope',
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(
                    label: Text(
                      'Kecamatan',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontFamily: 'Geist',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Jumlah Rutilahu',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontFamily: 'Geist',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Koordinat',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontFamily: 'Geist',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Status',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontFamily: 'Geist',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Aksi',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontFamily: 'Geist',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
                rows: _mapData.map((item) {
                  Color statusColor = Colors.grey;
                  if (item['status'] == 'Tinggi') {
                    statusColor = Theme.of(context).colorScheme.error;
                  } else if (item['status'] == 'Sedang') {
                    statusColor = Theme.of(context).colorScheme.secondary;
                  } else if (item['status'] == 'Rendah') {
                    statusColor = const Color(0xFF059669);
                  }

                  return DataRow(
                    cells: [
                      DataCell(
                        Text(
                          item['kecamatan'],
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontFamily: 'Manrope',
                          ),
                        ),
                      ),
                      DataCell(
                        Text(
                          '${item['rutilahu']} unit',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontFamily: 'Manrope',
                          ),
                        ),
                      ),
                      DataCell(
                        Text(
                          item['koordinat'],
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontFamily: 'mono',
                            fontSize: 12,
                          ),
                        ),
                      ),
                      DataCell(
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            item['status'],
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: statusColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      DataCell(
                        IconButton(
                          onPressed: () {
                            // Handle view details
                          },
                          icon: const Icon(LucideIcons.eye, size: 16),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
