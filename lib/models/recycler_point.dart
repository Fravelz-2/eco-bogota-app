class RecyclerPoint {
  const RecyclerPoint({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.materials,
    required this.schedule,
    this.phone,
    this.whatsapp,
    this.association,
  });

  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final String address;
  final List<String> materials;
  final String schedule;
  final String? phone;
  final String? whatsapp;
  final String? association;
}
