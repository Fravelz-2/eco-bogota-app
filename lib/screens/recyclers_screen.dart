import 'package:flutter/material.dart';

import '../models/recycler_point.dart';
import '../repositories/recyclers_repository.dart';
import '../theme/app_colors.dart';
import '../utils/url_utils.dart';
import '../widgets/eco_card.dart';
import '../widgets/mock_data_banner.dart';

class RecyclersScreen extends StatefulWidget {
  const RecyclersScreen({super.key});

  @override
  State<RecyclersScreen> createState() => _RecyclersScreenState();
}

class _RecyclersScreenState extends State<RecyclersScreen> {
  final _repo = RecyclersRepository();
  List<RecyclerPoint> _recyclers = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final result = await _repo.fetchVerified();
    if (!mounted) return;
    setState(() {
      _recyclers = result.data;
      _loading = false;
    });
    if (result.usedMock) showMockDataBanner(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recicladores verificados')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _recyclers.isEmpty
              ? const Center(
                  child: Text('No hay recicladores registrados aún.'),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: _recyclers.length,
                  itemBuilder: (context, index) {
                    final recycler = _recyclers[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _RecyclerCard(recycler: recycler),
                    );
                  },
                ),
    );
  }
}

class _RecyclerCard extends StatelessWidget {
  const _RecyclerCard({required this.recycler});

  final RecyclerPoint recycler;

  @override
  Widget build(BuildContext context) {
    return EcoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.verified, color: AppColors.accent, size: 18),
              const SizedBox(width: 6),
              Text(
                'Verificado',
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
          if (recycler.association != null) ...[
            const SizedBox(height: 4),
            Text(
              recycler.association!,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 13,
              ),
            ),
          ],
          const SizedBox(height: 8),
          Text(
            recycler.address,
            style: const TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 8),
          Text('Materiales: ${recycler.materials.join(', ')}'),
          Text('Horario: ${recycler.schedule}'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (recycler.phone != null)
                OutlinedButton.icon(
                  onPressed: () => openPhone(recycler.phone!),
                  icon: const Icon(Icons.phone_outlined, size: 18),
                  label: const Text('Llamar'),
                ),
              if (recycler.whatsapp != null)
                ElevatedButton.icon(
                  onPressed: () => openWhatsApp(recycler.whatsapp!),
                  icon: const Icon(Icons.chat_outlined, size: 18),
                  label: const Text('WhatsApp'),
                ),
              OutlinedButton.icon(
                onPressed: () => openMaps(
                  recycler.latitude,
                  recycler.longitude,
                  label: recycler.name,
                ),
                icon: const Icon(Icons.map_outlined, size: 18),
                label: const Text('Mapa'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
