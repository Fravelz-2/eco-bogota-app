import 'package:latlong2/latlong.dart';

enum PointCategory {
  general,
  batteries,
  bulbs,
  electronics,
  oil,
  medication,
  clothing,
}

class RecyclingPoint {
  const RecyclingPoint({
    required this.id,
    required this.name,
    required this.location,
    required this.address,
    required this.materials,
    required this.hours,
    required this.distanceKm,
    required this.category,
  });

  final String id;
  final String name;
  final LatLng location;
  final String address;
  final List<String> materials;
  final String hours;
  final double distanceKm;
  final PointCategory category;
}
