import 'package:flutter/material.dart';
import 'dart:io';

class ComplaintFormDialog extends StatefulWidget {
  final VoidCallback onClose;

  const ComplaintFormDialog({
    super.key,
    required this.onClose,
  });

  @override
  State<ComplaintFormDialog> createState() => _ComplaintFormDialogState();
}

class _ComplaintFormDialogState extends State<ComplaintFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _reporterController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  String _position = '';
  String _kecamatan = '';
  String _priority = '';
  List<File> _uploadedFiles = [];
  bool _isSubmitting = false;

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() => _isSubmitting = true);
    
    try {
      await Future.delayed(const Duration(seconds: 2));
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pengaduan berhasil dikirim dan akan segera diproses'),
            backgroundColor: Colors.green,
          ),
        );
        widget.onClose();
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Gagal mengirim pengaduan'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54,
      child: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.8,
          height: MediaQuery.of(context).size.height * 0.9,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB))),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Form Pengaduan Rutilahu',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Isi form berikut untuk melaporkan kondisi rumah tidak layak huni',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: const Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: widget.onClose,
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              
              // Form Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Reporter and Phone
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Nama Staf Pelapor *', style: TextStyle(fontWeight: FontWeight.w500)),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: _reporterController,
                                    decoration: const InputDecoration(
                                      hintText: 'Masukkan nama lengkap staf',
                                      border: OutlineInputBorder(),
                                    ),
                                    validator: (value) => value?.isEmpty == true ? 'Nama harus diisi' : null,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Nomor Telepon *', style: TextStyle(fontWeight: FontWeight.w500)),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: _phoneController,
                                    decoration: const InputDecoration(
                                      hintText: '08xx-xxxx-xxxx',
                                      border: OutlineInputBorder(),
                                    ),
                                    validator: (value) => value?.isEmpty == true ? 'Nomor telepon harus diisi' : null,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Position
                        const Text('Jabatan/Posisi *', style: TextStyle(fontWeight: FontWeight.w500)),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          value: _position.isEmpty ? null : _position,
                          onChanged: (value) => setState(() => _position = value!),
                          decoration: const InputDecoration(
                            hintText: 'Pilih jabatan',
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) => value?.isEmpty == true ? 'Jabatan harus dipilih' : null,
                          items: const [
                            DropdownMenuItem(value: 'kepala-seksi', child: Text('Kepala Seksi')),
                            DropdownMenuItem(value: 'staf-pembangunan', child: Text('Staf Pembangunan')),
                            DropdownMenuItem(value: 'staf-kessos', child: Text('Staf Kesejahteraan Sosial')),
                            DropdownMenuItem(value: 'staf-infrastruktur', child: Text('Staf Infrastruktur')),
                            DropdownMenuItem(value: 'staf-umum', child: Text('Staf Umum')),
                          ],
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Kecamatan and Priority
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Kecamatan *', style: TextStyle(fontWeight: FontWeight.w500)),
                                  const SizedBox(height: 8),
                                  DropdownButtonFormField<String>(
                                    value: _kecamatan.isEmpty ? null : _kecamatan,
                                    onChanged: (value) => setState(() => _kecamatan = value!),
                                    decoration: const InputDecoration(
                                      hintText: 'Pilih kecamatan',
                                      border: OutlineInputBorder(),
                                    ),
                                    validator: (value) => value?.isEmpty == true ? 'Kecamatan harus dipilih' : null,
                                    items: const [
                                      DropdownMenuItem(value: 'tarogong-kidul', child: Text('Tarogong Kidul')),
                                      DropdownMenuItem(value: 'garut-kota', child: Text('Garut Kota')),
                                      DropdownMenuItem(value: 'karangpawitan', child: Text('Karangpawitan')),
                                      DropdownMenuItem(value: 'leles', child: Text('Leles')),
                                      DropdownMenuItem(value: 'banyuresmi', child: Text('Banyuresmi')),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Tingkat Prioritas', style: TextStyle(fontWeight: FontWeight.w500)),
                                  const SizedBox(height: 8),
                                  DropdownButtonFormField<String>(
                                    value: _priority.isEmpty ? null : _priority,
                                    onChanged: (value) => setState(() => _priority = value!),
                                    decoration: const InputDecoration(
                                      hintText: 'Pilih prioritas',
                                      border: OutlineInputBorder(),
                                    ),
                                    items: const [
                                      DropdownMenuItem(value: 'tinggi', child: Text('Tinggi - Berbahaya')),
                                      DropdownMenuItem(value: 'sedang', child: Text('Sedang - Perlu Perbaikan')),
                                      DropdownMenuItem(value: 'rendah', child: Text('Rendah - Pemeliharaan')),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Address
                        const Text('Alamat Lengkap *', style: TextStyle(fontWeight: FontWeight.w500)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _addressController,
                          decoration: const InputDecoration(
                            hintText: 'Jalan, RT/RW, Desa/Kelurahan',
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) => value?.isEmpty == true ? 'Alamat harus diisi' : null,
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Description
                        const Text('Deskripsi Kondisi *', style: TextStyle(fontWeight: FontWeight.w500)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _descriptionController,
                          maxLines: 4,
                          decoration: const InputDecoration(
                            hintText: 'Jelaskan kondisi rumah secara detail (kerusakan struktur, sanitasi, dll). Sertakan informasi sumber laporan (warga, survei, inspeksi)',
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) => value?.isEmpty == true ? 'Deskripsi harus diisi' : null,
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // File Upload
                        const Text('Upload Foto', style: TextStyle(fontWeight: FontWeight.w500)),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          height: 120,
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFD1D5DB), style: BorderStyle.solid, width: 2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.upload, size: 32, color: Color(0xFF6B7280)),
                              SizedBox(height: 8),
                              Text('Klik untuk upload foto atau drag & drop', style: TextStyle(color: Color(0xFF6B7280))),
                              Text('Format: JPG, PNG (Max 5MB per file)', style: TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Footer
              Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: _isSubmitting ? null : widget.onClose,
                      child: const Text('Batal'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: _isSubmitting ? null : _handleSubmit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3B82F6),
                        foregroundColor: Colors.white,
                      ),
                      child: Text(_isSubmitting ? 'Mengirim...' : 'Kirim Pengaduan'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _reporterController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
