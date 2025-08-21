class Complaint {
  final String id;
  final String title;
  final String reporter;
  final String position;
  final String phone;
  final String kecamatan;
  final String address;
  final String status;
  final String priority;
  final String date;
  final String description;
  final List<String> images;

  const Complaint({
    required this.id,
    required this.title,
    required this.reporter,
    required this.position,
    required this.phone,
    required this.kecamatan,
    required this.address,
    required this.status,
    required this.priority,
    required this.date,
    required this.description,
    required this.images,
  });

  Complaint copyWith({
    String? id,
    String? title,
    String? reporter,
    String? position,
    String? phone,
    String? kecamatan,
    String? address,
    String? status,
    String? priority,
    String? date,
    String? description,
    List<String>? images,
  }) {
    return Complaint(
      id: id ?? this.id,
      title: title ?? this.title,
      reporter: reporter ?? this.reporter,
      position: position ?? this.position,
      phone: phone ?? this.phone,
      kecamatan: kecamatan ?? this.kecamatan,
      address: address ?? this.address,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      date: date ?? this.date,
      description: description ?? this.description,
      images: images ?? this.images,
    );
  }
}
