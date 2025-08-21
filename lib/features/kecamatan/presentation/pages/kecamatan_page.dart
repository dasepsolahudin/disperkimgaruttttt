import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart'; // <-- INI YANG BENAR
import '../../domain/models/district.dart';
import '../../data/districts_data.dart';
import '../../../dashboard/presentation/widgets/dashboard_sidebar.dart';
import '../../../dashboard/presentation/widgets/dashboard_header.dart';
import '../widgets/district_card.dart';
import '../widgets/district_summary_cards.dart';

class KecamatanPage extends StatefulWidget {
  const KecamatanPage({super.key});

  @override
  State<KecamatanPage> createState() => _KecamatanPageState();
}

class _KecamatanPageState extends State<KecamatanPage> {
  String _searchTerm = '';
  String _sortBy = 'name';

  List<District> get _filteredDistricts {
    var filtered = DistrictsData.districts
        .where((district) => 
            district.name.toLowerCase().contains(_searchTerm.toLowerCase()))
        .toList();

    switch (_sortBy) {
      case 'population':
        filtered.sort((a, b) => b.population.compareTo(a.population));
        break;
      case 'rutilahu':
        filtered.sort((a, b) => b.rutilahu.compareTo(a.rutilahu));
        break;
      case 'complaints':
        filtered.sort((a, b) => b.complaints.compareTo(a.complaints));
        break;
      default:
        filtered.sort((a, b) => a.name.compareTo(b.name));
    }

    return filtered;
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
                                      'Data Kecamatan',
                                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                        fontFamily: 'Geist',
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Kelola data perumahan dan demografis setiap kecamatan di Kabupaten Garut',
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
                                    OutlinedButton.icon(
                                      onPressed: () {
                                        // Handle export
                                      },
                                      icon: const Icon(LucideIcons.download, size: 16),
                                      label: const Text('Export Data'),
                                    ),
                                    const SizedBox(width: 8),
                                    ElevatedButton.icon(
                                      onPressed: () {
                                        // Handle update
                                      },
                                      icon: const Icon(LucideIcons.edit, size: 16),
                                      label: const Text('Update Data'),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),

                        // Summary Cards
                        const Padding(
                          padding: EdgeInsets.only(bottom: 32),
                          child: DistrictSummaryCards(),
                        ),

                        // Filters
                        Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: TextField(
                                          decoration: InputDecoration(
                                            hintText: 'Cari kecamatan...',
                                            hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                              fontFamily: 'Manrope',
                                              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                                            ),
                                            prefixIcon: Icon(
                                              LucideIcons.search,
                                              size: 16,
                                              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                                            ),
                                          ),
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            fontFamily: 'Manrope',
                                          ),
                                          onChanged: (value) {
                                            setState(() {
                                              _searchTerm = value;
                                            });
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      SizedBox(
                                        width: 200,
                                        child: DropdownButtonFormField<String>(
                                          value: _sortBy,
                                          decoration: const InputDecoration(
                                            labelText: 'Urutkan berdasarkan',
                                          ),
                                          items: const [
                                            DropdownMenuItem(value: 'name', child: Text('Nama A-Z')),
                                            DropdownMenuItem(value: 'population', child: Text('Populasi Terbesar')),
                                            DropdownMenuItem(value: 'rutilahu', child: Text('Rutilahu Terbanyak')),
                                            DropdownMenuItem(value: 'complaints', child: Text('Pengaduan Terbanyak')),
                                          ],
                                          onChanged: (value) {
                                            if (value != null) {
                                              setState(() {
                                                _sortBy = value;
                                              });
                                            }
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // Districts Grid
                        if (_filteredDistricts.isNotEmpty)
                          LayoutBuilder(
                            builder: (context, constraints) {
                              int crossAxisCount = 1;
                              if (constraints.maxWidth >= 1024) {
                                crossAxisCount = 2;
                              }
                              
                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: crossAxisCount,
                                  crossAxisSpacing: 24,
                                  mainAxisSpacing: 24,
                                  childAspectRatio: 1.2,
                                ),
                                itemCount: _filteredDistricts.length,
                                itemBuilder: (context, index) {
                                  return DistrictCard(
                                    district: _filteredDistricts[index],
                                    onTap: () {
                                      context.go('/kecamatan/${_filteredDistricts[index].id}');
                                    },
                                  );
                                },
                              );
                            },
                          )
                        else
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Column(
                                children: [
                                  Icon(
                                    LucideIcons.mapPin,
                                    size: 48,
                                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Tidak ada kecamatan ditemukan',
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontFamily: 'Geist',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Coba ubah kata kunci pencarian Anda',
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
