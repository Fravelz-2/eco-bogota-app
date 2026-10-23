import 'package:flutter/material.dart';

import '../data/materials_data.dart';
import '../models/material_info.dart';
import '../theme/app_colors.dart';
import '../widgets/eco_card.dart';

class MaterialsScreen extends StatelessWidget {
  const MaterialsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Enciclopedia de materiales')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: MaterialsData.list.length,
        itemBuilder: (context, index) {
          final material = MaterialsData.list[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: EcoCard(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => MaterialDetailScreen(material: material),
                  ),
                );
              },
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.recycling_outlined,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          material.title,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        Text(
                          material.description,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class MaterialDetailScreen extends StatelessWidget {
  const MaterialDetailScreen({super.key, required this.material});

  final MaterialInfo material;

  static const _sections = [
    ('¿Qué es?', 'what'),
    ('¿Cómo reconocerlo?', 'howToRecognize'),
    ('¿Es reciclable?', 'recyclable'),
    ('¿Cuánto tarda en degradarse?', 'degradation'),
    ('¿Cómo reciclarlo?', 'howToRecycle'),
    ('¿Qué se fabrica con él?', 'whatIsMade'),
  ];

  @override
  Widget build(BuildContext context) {
    final enc = material.encyclopedia;
    return Scaffold(
      appBar: AppBar(title: Text(material.title)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            material.description,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: 20),
          ..._sections.map((section) {
            final text = switch (section.$2) {
              'what' => enc.what,
              'howToRecognize' => enc.howToRecognize,
              'recyclable' => enc.recyclable,
              'degradation' => enc.degradation,
              'howToRecycle' => enc.howToRecycle,
              'whatIsMade' => enc.whatIsMade,
              _ => '',
            };
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    section.$1,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(text, style: const TextStyle(height: 1.5)),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
