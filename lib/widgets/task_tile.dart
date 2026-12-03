import 'package:flutter/material.dart';

import '../models/task.dart';
import '../theme/app_theme.dart';
import '../utils/date_format.dart';

/// A rounded card in the task's own colour showing its title, deadline and description.
class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.task, this.onLongPress});

  final Task task;

  /// Called when the user long-presses the tile (used to delete it).
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      color: task.color,
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                task.title,
                style: textTheme.titleMedium?.copyWith(
                  color: AppTheme.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.event, size: 16, color: AppTheme.ink),
                  const SizedBox(width: 6),
                  Text(
                    'Due ${formatDeadline(task.deadline)}',
                    style: textTheme.bodyMedium?.copyWith(color: AppTheme.ink),
                  ),
                ],
              ),
              if (task.description.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  task.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(color: AppTheme.ink),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
