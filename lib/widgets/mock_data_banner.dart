import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

void showMockDataBanner(BuildContext context) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentMaterialBanner()
      ..showMaterialBanner(
        MaterialBanner(
          backgroundColor: AppColors.accent.withValues(alpha: 0.15),
          content: const Text(
            'Mostrando datos de demostración. Conéctate a la API para ver información en tiempo real.',
          ),
          leading: const Icon(Icons.cloud_off_outlined, color: AppColors.earth),
          actions: [
            TextButton(
              onPressed: () =>
                  ScaffoldMessenger.of(context).hideCurrentMaterialBanner(),
              child: const Text('Entendido'),
            ),
          ],
        ),
      );
  });
}
