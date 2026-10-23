import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../data/materials_data.dart';
import '../data/mock_data.dart';
import '../models/recycler_point.dart';
import '../models/recycling_point.dart';
import '../repositories/points_repository.dart';
import '../repositories/recyclers_repository.dart';
import '../theme/app_colors.dart';
import '../utils/url_utils.dart';
import '../widgets/eco_card.dart';
import '../widgets/mock_data_banner.dart';
import 'point_detail_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final _mapController = MapController();
  final _pointsRepo = PointsRepository();
  final _recyclersRepo = RecyclersRepository();

  List<RecyclingPoint> _points = [];
  List<RecyclerPoint> _recyclers = [];
  RecyclingPoint? _selectedPoint;
  RecyclerPoint? _selectedRecycler;
  bool _showRecyclers = true;
  String? _materialFilter;
  LatLng _center = MockData.bogotaCenter;
  bool _loading = true;

  static const _allMaterialsLabel = 'Todos los materiales';

  @override
  void initState() {
    super.initState();
    _initLocation();
  }

  Future<void> _initLocation() async {
    try {
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        await _load();
        return;
      }
      final pos = await Geolocator.getCurrentPosition();
      if (!mounted) return;
      setState(() => _center = LatLng(pos.latitude, pos.longitude));
    } catch (_) {
      // keep Bogotá default
    }
    await _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final pointsResult = await _pointsRepo.fetchPoints(
      lat: _center.latitude,
      lng: _center.longitude,
      material: _materialFilter,
    );
    final recyclersResult = await _recyclersRepo.fetchVerified();
    if (!mounted) return;
    final points = pointsResult.data;
    setState(() {
      _points = points;
      _recyclers = recyclersResult.data;
      _selectedPoint = points.isNotEmpty ? points.first : null;
      _loading = false;
    });
    if (pointsResult.usedMock) showMockDataBanner(context);
    if (recyclersResult.usedMock) showMockDataBanner(context);
  }

  void _onMaterialChanged(String? value) {
    setState(() {
      _materialFilter = value == _allMaterialsLabel ? null : value;
      _selectedPoint = null;
      _selectedRecycler = null;
    });
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final materialOptions = [
      _allMaterialsLabel,
      ...MaterialsData.list.map((m) => m.apiMaterial),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mapa de puntos ecológicos'),
        actions: [
          IconButton(
            tooltip: 'Recicladores',
            onPressed: () => setState(() => _showRecyclers = !_showRecyclers),
            icon: Icon(
              _showRecyclers ? Icons.people : Icons.people_outline,
              color: _showRecyclers ? Colors.white : Colors.white70,
            ),
          ),
        ],
      ),
      body: Semantics(
        label: 'Mapa de puntos ecológicos y recicladores en Bogotá',
        child: Stack(
          children: [
            if (_loading)
              const Center(child: CircularProgressIndicator())
            else
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: _center,
                  initialZoom: 12.5,
                  onTap: (_, _) => setState(() {
                    _selectedPoint = null;
                    _selectedRecycler = null;
                  }),
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.ecobogota.eco_bogota',
                  ),
                  MarkerLayer(
                    markers: [
                      ..._points.map((point) {
                        final selected = _selectedPoint?.id == point.id;
                        return Marker(
                          point: point.location,
                          width: 48,
                          height: 48,
                          child: Semantics(
                            button: true,
                            label: 'Punto ecológico ${point.name}',
                            child: GestureDetector(
                              onTap: () => setState(() {
                                _selectedPoint = point;
                                _selectedRecycler = null;
                              }),
                              child: Icon(
                                Icons.location_on,
                                size: selected ? 44 : 36,
                                color: selected
                                    ? AppColors.primaryDark
                                    : AppColors.primary,
                              ),
                            ),
                          ),
                        );
                      }),
                      if (_showRecyclers)
                        ..._recyclers.map((r) {
                          final selected = _selectedRecycler?.id == r.id;
                          return Marker(
                            point: LatLng(r.latitude, r.longitude),
                            width: 44,
                            height: 44,
                            child: Semantics(
                              button: true,
                              label: 'Reciclador ${r.name}',
                              child: GestureDetector(
                                onTap: () => setState(() {
                                  _selectedRecycler = r;
                                  _selectedPoint = null;
                                }),
                                child: Icon(
                                  Icons.recycling,
                                  size: selected ? 40 : 32,
                                  color: selected
                                      ? AppColors.accent
                                      : AppColors.earth,
                                ),
                              ),
                            ),
                          );
                        }),
                    ],
                  ),
                ],
              ),
            Positioned(
              top: 12,
              left: 16,
              right: 16,
              child: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      value: _materialFilter ?? _allMaterialsLabel,
                      items: materialOptions
                          .map(
                            (m) => DropdownMenuItem(
                              value: m,
                              child: Text(m),
                            ),
                          )
                          .toList(),
                      onChanged: (value) => _onMaterialChanged(value),
                    ),
                  ),
                ),
              ),
            ),
            if (_selectedPoint != null)
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: _PointDetailCard(
                  point: _selectedPoint!,
                  onOpenDetail: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            PointDetailScreen(point: _selectedPoint!),
                      ),
                    );
                  },
                ),
              ),
            if (_selectedRecycler != null)
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: _RecyclerDetailCard(recycler: _selectedRecycler!),
              ),
          ],
        ),
      ),
    );
  }
}

class _PointDetailCard extends StatelessWidget {
  const _PointDetailCard({
    required this.point,
    required this.onOpenDetail,
  });

  final RecyclingPoint point;
  final VoidCallback onOpenDetail;

  @override
  Widget build(BuildContext context) {
    return EcoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            point.name,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            point.address,
            style: const TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: point.materials
                .map(
                  (m) => Chip(
                    label: Text(m),
                    backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                    labelStyle: const TextStyle(
                      color: AppColors.primaryDark,
                      fontSize: 12,
                    ),
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.schedule, size: 16, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text(point.hours, style: const TextStyle(fontSize: 13)),
              const Spacer(),
              const Icon(Icons.directions_walk, size: 16, color: AppColors.primary),
              const SizedBox(width: 4),
              Text(
                '${point.distanceKm} km',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onOpenDetail,
                  icon: const Icon(Icons.info_outline, size: 18),
                  label: const Text('Detalle'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => openMaps(
                    point.location.latitude,
                    point.location.longitude,
                    label: point.name,
                  ),
                  icon: const Icon(Icons.map_outlined, size: 18),
                  label: const Text('Mapas'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RecyclerDetailCard extends StatelessWidget {
  const _RecyclerDetailCard({required this.recycler});

  final RecyclerPoint recycler;

  @override
  Widget build(BuildContext context) {
    return EcoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(Icons.verified, color: AppColors.accent, size: 18),
              const SizedBox(width: 6),
              Text(
                'Reciclador verificado',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.accent,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            recycler.name,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          Text(recycler.address, style: const TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          Text('Materiales: ${recycler.materials.join(', ')}'),
          Text('Horario: ${recycler.schedule}'),
          if (recycler.phone != null || recycler.whatsapp != null) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (recycler.phone != null)
                  OutlinedButton.icon(
                    onPressed: () => openPhone(recycler.phone!),
                    icon: const Icon(Icons.phone_outlined, size: 18),
                    label: Text(recycler.phone!),
                  ),
                if (recycler.whatsapp != null)
                  ElevatedButton.icon(
                    onPressed: () => openWhatsApp(recycler.whatsapp!),
                    icon: const Icon(Icons.chat_outlined, size: 18),
                    label: const Text('WhatsApp'),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
