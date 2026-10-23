import 'package:flutter/material.dart';

import '../models/user_stats.dart';
import '../repositories/stats_repository.dart';
import '../widgets/eco_card.dart';
import '../widgets/impact_gauge.dart';
import '../widgets/mock_data_banner.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  final _repo = StatsRepository();
  late Future<UserStats> _statsFuture;
  bool _mockBannerShown = false;

  @override
  void initState() {
    super.initState();
    _statsFuture = _loadStats();
  }

  Future<UserStats> _loadStats() async {
    final result = await _repo.fetchStats();
    if (result.usedMock && mounted && !_mockBannerShown) {
      _mockBannerShown = true;
      showMockDataBanner(context);
    }
    return result.data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tu impacto')),
      body: FutureBuilder<UserStats>(
        future: _statsFuture,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final stats = snapshot.data;
          if (stats == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              EcoCard(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                child: ImpactGauge(
                  value: stats.recycledKg,
                  maxValue: 20,
                  label: 'Residuos reciclados',
                  unit: 'kg',
                ),
              ),
              const SizedBox(height: 16),
              StatTile(
                icon: Icons.cloud_outlined,
                label: 'CO₂ evitado',
                value: '${stats.co2AvoidedKg} kg',
              ),
              const SizedBox(height: 12),
              StatTile(
                icon: Icons.calendar_today_outlined,
                label: 'Días participando',
                value: '${stats.participationDays}',
              ),
              const SizedBox(height: 12),
              StatTile(
                icon: Icons.emoji_events_outlined,
                label: 'Retos completados',
                value: '${stats.challengesCompleted}',
              ),
              const SizedBox(height: 12),
              StatTile(
                icon: Icons.camera_alt_outlined,
                label: 'Clasificaciones realizadas',
                value: '${stats.classificationsCount}',
              ),
            ],
          );
        },
      ),
    );
  }
}
