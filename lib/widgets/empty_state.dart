import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Shown on the Home screen when there are no tasks: an image from
/// the project's assets and the message "No tasks here."
class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  static const String imagePath = 'assets/images/empty_tasks.png';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(imagePath, width: 220, semanticLabel: 'Empty clipboard'),
            const SizedBox(height: 16),
            Text(
              'No tasks here.',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppTheme.indigo,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
