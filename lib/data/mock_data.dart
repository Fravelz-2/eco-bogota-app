import 'package:latlong2/latlong.dart';

import '../models/recycling_point.dart';
import '../models/recycler_point.dart';
import '../models/user_stats.dart';
import '../models/waste_result.dart';

abstract final class MockData {
  static const bogotaCenter = LatLng(4.6097, -74.0817);

  static const userStats = UserStats(
    recycledKg: 12.5,
    co2AvoidedKg: 25.3,
    participationDays: 32,
    challengesCompleted: 8,
    classificationsCount: 47,
  );

  static const tipOfTheDay =
      'Separa los residuos orgánicos en una bolsa diferente. '
      'Así reduces olores y facilitas el compostaje.';

  static const educationCategories = [
    ('Separación correcta', 'Aprende qué va en cada contenedor', 'separacion-correcta'),
    ('Errores comunes', 'Evita los fallos más frecuentes', 'errores-comunes'),
    ('Videos', 'Contenido audiovisual educativo', 'videos-educativos'),
    ('Retos ambientales', 'Participa y gana puntos', 'retos-ambientales'),
  ];

  static const recyclingPoints = [
    RecyclingPoint(
      id: '1',
      name: 'Punto Verde Chapinero',
      location: LatLng(4.6486, -74.0628),
      address: 'Calle 63 # 13-45, Chapinero',
      materials: ['Plástico', 'Papel', 'Vidrio', 'Metal'],
      hours: 'Lun–Sáb 8:00–18:00',
      distanceKm: 1.2,
      category: PointCategory.general,
    ),
    RecyclingPoint(
      id: '2',
      name: 'Centro de Acopio Usaquén',
      location: LatLng(4.7110, -74.0321),
      address: 'Carrera 7 # 127-48, Usaquén',
      materials: ['Electrónicos', 'Pilas', 'Bombillos'],
      hours: 'Mar–Dom 9:00–17:00',
      distanceKm: 3.4,
      category: PointCategory.electronics,
    ),
    RecyclingPoint(
      id: '3',
      name: 'Punto Ropa Reutilizable',
      location: LatLng(4.5981, -74.0758),
      address: 'Av. Caracas # 45-12, Teusaquillo',
      materials: ['Ropa', 'Textiles', 'Calzado'],
      hours: 'Lun–Vie 10:00–16:00',
      distanceKm: 0.8,
      category: PointCategory.clothing,
    ),
    RecyclingPoint(
      id: '4',
      name: 'Recolección Aceite Usado',
      location: LatLng(4.6280, -74.0945),
      address: 'Calle 26 # 69-76, Engativá',
      materials: ['Aceite de cocina usado'],
      hours: 'Mié–Sáb 8:00–14:00',
      distanceKm: 2.1,
      category: PointCategory.oil,
    ),
    RecyclingPoint(
      id: '5',
      name: 'Punto Medicamentos Vencidos',
      location: LatLng(4.6512, -74.0575),
      address: 'Carrera 15 # 93-47, Chicó',
      materials: ['Medicamentos vencidos'],
      hours: 'Lun–Sáb 9:00–18:00',
      distanceKm: 2.7,
      category: PointCategory.medication,
    ),
  ];

  static const recyclers = [
    RecyclerPoint(
      id: 'r1',
      name: 'Asociación Recicladores Norte',
      latitude: 4.7110,
      longitude: -74.0321,
      address: 'Carrera 7 # 127-48, Usaquén',
      materials: ['Plástico', 'Papel', 'Cartón'],
      schedule: 'Lun–Sáb 7:00–17:00',
      phone: '3001234567',
      whatsapp: '573001234567',
      association: 'Asociación Norte Verde',
    ),
    RecyclerPoint(
      id: 'r2',
      name: 'Cooperativa EcoSur',
      latitude: 4.5981,
      longitude: -74.0758,
      address: 'Av. Caracas # 45-12, Teusaquillo',
      materials: ['Vidrio', 'Metal', 'Electrónicos'],
      schedule: 'Mar–Dom 8:00–16:00',
      phone: '3109876543',
      whatsapp: '573109876543',
      association: 'Cooperativa EcoSur',
    ),
  ];

  static const wasteCatalog = {
    'botella': WasteResult(
      name: 'Botella plástica (PET)',
      materialType: 'Plástico PET',
      isRecyclable: true,
      bin: 'Plástico',
      preparation: 'Enjuaga la botella y aplástala para reciclar mejor.',
      tip: 'Retira la tapa y deposítala por separado si es de otro material.',
    ),
    'lata': WasteResult(
      name: 'Lata de aluminio',
      materialType: 'Metal',
      isRecyclable: true,
      bin: 'Metal',
      preparation: 'Enjuaga y aplasta la lata para ahorrar espacio.',
      tip: 'Las latas de aluminio se reciclan infinitamente.',
    ),
    'papel': WasteResult(
      name: 'Papel y cartón',
      materialType: 'Papel',
      isRecyclable: true,
      bin: 'Papel / Cartón',
      preparation: 'Mantén el material seco y libre de restos de comida.',
      tip: 'No recicles papel manchado con grasa o aceite.',
    ),
    'vidrio': WasteResult(
      name: 'Botella de vidrio',
      materialType: 'Vidrio',
      isRecyclable: true,
      bin: 'Vidrio',
      preparation: 'Enjuaga y retira tapas de otros materiales.',
      tip: 'No mezcles vidrio roto con botellas enteras.',
    ),
    'organico': WasteResult(
      name: 'Residuo orgánico',
      materialType: 'Orgánico',
      isRecyclable: false,
      bin: 'Orgánico / Compost',
      preparation: 'Sepáralo en bolsa compostable o contenedor marrón.',
      tip: 'Los orgánicos pueden convertirse en abono para jardines.',
    ),
  };

  static const defaultWasteResult = WasteResult(
    name: 'Botella plástica (PET)',
    materialType: 'Plástico PET',
    isRecyclable: true,
    bin: 'Plástico',
    preparation: 'Enjuaga la botella y aplástala para reciclar mejor.',
    tip: 'Enjuaga la botella y aplástala para reciclar mejor.',
  );
}
