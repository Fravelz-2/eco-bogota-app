import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';

import '../models/report_type.dart';
import '../repositories/reports_repository.dart';
import '../theme/app_colors.dart';
import '../widgets/eco_card.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final _reportsRepo = ReportsRepository();
  final _picker = ImagePicker();
  ReportType _selectedType = ReportType.illegalDump;
  final _descriptionController = TextEditingController();
  String? _photoPath;
  bool _submitting = false;
  String _location = 'Obteniendo ubicación...';
  double? _lat;
  double? _lng;

  @override
  void initState() {
    super.initState();
    _loadLocation();
  }

  Future<void> _loadLocation() async {
    try {
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        await Geolocator.requestPermission();
      }
      final pos = await Geolocator.getCurrentPosition();
      if (!mounted) return;
      setState(() {
        _lat = pos.latitude;
        _lng = pos.longitude;
        _location =
            'Bogotá (${pos.latitude.toStringAsFixed(4)}, ${pos.longitude.toStringAsFixed(4)})';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _lat = 4.6097;
        _lng = -74.0817;
        _location = 'Bogotá (ubicación por defecto)';
      });
    }
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final file = await _picker.pickImage(source: ImageSource.camera, imageQuality: 85);
    if (file == null || !mounted) return;
    setState(() => _photoPath = file.path);
  }

  Future<void> _submit() async {
    setState(() => _submitting = true);
    try {
      await _reportsRepo.submit(
        type: _selectedType,
        description: _descriptionController.text,
        latitude: _lat ?? 4.6097,
        longitude: _lng ?? -74.0817,
        address: _location,
        photoPath: _photoPath,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Reporte enviado. ¡Gracias por cuidar Bogotá!'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo enviar el reporte. Verifica tu conexión.'),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reportar problema')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Ayúdanos a mantener la ciudad limpia reportando problemas ambientales.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: 20),
          EcoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tipo de problema',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 8),
                RadioGroup<ReportType>(
                  groupValue: _selectedType,
                  onChanged: (value) {
                    if (value != null) setState(() => _selectedType = value);
                  },
                  child: Column(
                    children: ReportType.values
                        .map(
                          (type) => RadioListTile<ReportType>(
                            value: type,
                            title: Text(type.label),
                            contentPadding: EdgeInsets.zero,
                            activeColor: AppColors.primary,
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _pickPhoto,
            icon: Icon(_photoPath != null ? Icons.check_circle : Icons.camera_alt_outlined),
            label: Text(_photoPath != null ? 'Foto adjunta' : 'Tomar foto'),
          ),
          const SizedBox(height: 16),
          EcoCard(
            child: Row(
              children: [
                const Icon(Icons.location_on_outlined, color: AppColors.primary),
                const SizedBox(width: 8),
                Expanded(child: Text(_location)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _descriptionController,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: 'Descripción',
              filled: true,
              fillColor: AppColors.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _submitting ? null : _submit,
            child: _submitting
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Text('Enviar reporte'),
          ),
        ],
      ),
    );
  }
}
