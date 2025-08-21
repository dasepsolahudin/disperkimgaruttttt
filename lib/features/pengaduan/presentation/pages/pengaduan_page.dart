import 'package:disperkim_kab_garut/features/kecamatan/presentation/widgets/data/complaints_data.dart';
import 'package:disperkim_kab_garut/features/pengaduan/presentation/widgets/complaint_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../domain/models/complaint.dart';
// GANTI DENGAN BARIS INI
import '../widgets/complaint_form_dialog.dart';
import '../widgets/complaint_detail_dialog.dart';
import '../widgets/complaint_stats_cards.dart';
import '../../../dashboard/presentation/widgets/dashboard_sidebar.dart';
import '../../../dashboard/presentation/widgets/dashboard_header.dart';

class PengaduanPage extends StatefulWidget {
  const PengaduanPage({super.key, String? status, String? detailId, String? filter});

  @override
  State<PengaduanPage> createState() => _PengaduanPageState();
}

class _PengaduanPageState extends State<PengaduanPage> {
  String _searchTerm = '';
  String _statusFilter = 'semua';
  String _kecamatanFilter = 'semua';
  Complaint? _selectedComplaint;
  bool _isFormOpen = false;
  bool _isDetailOpen = false;
  bool _isLoading = false;

  List<Complaint> get _filteredComplaints {
    return complaintsData.where((complaint) {
      final matchesSearch = complaint.title.toLowerCase().contains(_searchTerm.toLowerCase()) ||
          complaint.reporter.toLowerCase().contains(_searchTerm.toLowerCase()) ||
          complaint.kecamatan.toLowerCase().contains(_searchTerm.toLowerCase());
      
      final matchesStatus = _statusFilter == 'semua' || complaint.status == _statusFilter;
      final matchesKecamatan = _kecamatanFilter == 'semua' || complaint.kecamatan == _kecamatanFilter;

      return matchesSearch && matchesStatus && matchesKecamatan;
    }).toList();
  }

  void _handleViewDetail(Complaint complaint) {
    setState(() {
      _selectedComplaint = complaint;
      _isDetailOpen = true;
    });
  }

  Future<void> _handleUpdateStatus(String complaintId, String newStatus) async {
    setState(() => _isLoading = true);
    
    try {
      await Future.delayed(const Duration(seconds: 1));
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Status berhasil diperbarui - Pengaduan $complaintId ke status $newStatus'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Gagal memperbarui status pengaduan'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // FIX 1: Gunakan Stack sebagai root widget untuk menumpuk dialog di atas Scaffold.
    return Stack(
      children: [
        Scaffold(
          backgroundColor: const Color(0xFFFAFAFA),
          body: Row(
            children: [
              // Sidebar
              Container(
                width: 256,
                decoration: const BoxDecoration(
                  color: Color(0xFFF8F9FA),
                  border: Border(right: BorderSide(color: Color(0xFFE5E7EB))),
                ),
                child: const DashboardSidebar(),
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
                                      'Pengaduan Rutilahu',
                                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xFF111827),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Kelola pengaduan rumah tidak layak huni dari staf kecamatan',
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                ),
                                ElevatedButton.icon(
                                  onPressed: () => setState(() => _isFormOpen = true),
                                  icon: const Icon(Icons.add, size: 16),
                                  label: const Text('Pengaduan Baru'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF3B82F6),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                  ),
                                ),
                              ],
                            ),
                            
                            const SizedBox(height: 32),
                            
                            // Filters
                            Card(
                              elevation: 1,
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: TextField(
                                            onChanged: (value) => setState(() => _searchTerm = value),
                                            decoration: const InputDecoration(
                                              hintText: 'Cari pengaduan, nama pelapor, atau kecamatan...',
                                              prefixIcon: Icon(Icons.search),
                                              border: OutlineInputBorder(),
                                              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        SizedBox(
                                          width: 160,
                                          child: DropdownButtonFormField<String>(
                                            value: _statusFilter,
                                            onChanged: (value) => setState(() => _statusFilter = value!),
                                            decoration: const InputDecoration(
                                              border: OutlineInputBorder(),
                                              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                            ),
                                            items: const [
                                              DropdownMenuItem(value: 'semua', child: Text('Semua Status')),
                                              DropdownMenuItem(value: 'baru', child: Text('Baru')),
                                              DropdownMenuItem(value: 'proses', child: Text('Dalam Proses')),
                                              DropdownMenuItem(value: 'selesai', child: Text('Selesai')),
                                              DropdownMenuItem(value: 'ditolak', child: Text('Ditolak')),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        SizedBox(
                                          width: 192,
                                          child: DropdownButtonFormField<String>(
                                            value: _kecamatanFilter,
                                            onChanged: (value) => setState(() => _kecamatanFilter = value!),
                                            decoration: const InputDecoration(
                                              border: OutlineInputBorder(),
                                              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                            ),
                                            items: const [
                                              DropdownMenuItem(value: 'semua', child: Text('Semua Kecamatan')),
                                              DropdownMenuItem(value: 'Tarogong Kidul', child: Text('Tarogong Kidul')),
                                              DropdownMenuItem(value: 'Garut Kota', child: Text('Garut Kota')),
                                              DropdownMenuItem(value: 'Karangpawitan', child: Text('Karangpawitan')),
                                              DropdownMenuItem(value: 'Leles', child: Text('Leles')),
                                              DropdownMenuItem(value: 'Banyuresmi', child: Text('Banyuresmi')),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Statistics Cards
                            const ComplaintStatsCards(),
                            
                            const SizedBox(height: 24),
                            
                            // FIX 2: Gunakan ternary operator (? :) untuk memilih widget yang akan ditampilkan.
                            _filteredComplaints.isEmpty
                                ? Card(
                                    child: Padding(
                                      padding: const EdgeInsets.all(32),
                                      child: Column(
                                        children: [
                                          const Icon(Icons.warning_amber, size: 48, color: Color(0xFF6B7280)),
                                          const SizedBox(height: 16),
                                          Text(
                                            'Tidak ada pengaduan ditemukan',
                                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            'Coba ubah filter atau kata kunci pencarian Anda',
                                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                              color: const Color(0xFF6B7280),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                : Column(
                                    children: _filteredComplaints.map((complaint) => 
                                      ComplaintCard(
                                        complaint: complaint,
                                        onViewDetail: () => _handleViewDetail(complaint),
                                        onUpdateStatus: () => _handleUpdateStatus(complaint.id, 'proses'),
                                        isLoading: _isLoading,
                                      )
                                    ).toList(),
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
        ),

        // Dialogs yang ditumpuk di atas Scaffold
        if (_isFormOpen)
          ComplaintFormDialog(
            onClose: () => setState(() => _isFormOpen = false),
          ),
        if (_isDetailOpen && _selectedComplaint != null)
          ComplaintDetailDialog(
            complaint: _selectedComplaint!,
            onClose: () => setState(() => _isDetailOpen = false),
            onUpdateStatus: _handleUpdateStatus,
            isLoading: _isLoading,
          ),
      ],
    );
  }
}