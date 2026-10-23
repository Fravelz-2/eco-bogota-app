class CitizenReport {
  const CitizenReport({
    required this.id,
    required this.type,
    required this.status,
    required this.description,
    required this.createdAt,
  });

  final String id;
  final String type;
  final String status;
  final String? description;
  final DateTime createdAt;

  factory CitizenReport.fromJson(Map<String, dynamic> json) {
    return CitizenReport(
      id: json['id'] as String,
      type: json['type'] as String,
      status: json['status'] as String,
      description: json['description'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
