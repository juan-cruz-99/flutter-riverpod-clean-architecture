import 'package:flutter/material.dart';

import '../../domain/entities/task_entity.dart';

/// Displays a single [TaskEntity] row with completion toggle and navigation.
class TaskTile extends StatelessWidget {
  const TaskTile({
    required this.task,
    required this.onToggle,
    required this.onTap,
    super.key,
  });

  final TaskEntity task;
  final VoidCallback onToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ListTile(
      leading: Checkbox(
        value: task.completed,
        onChanged: (_) => onToggle(),
      ),
      title: Text(
        task.title,
        style: textTheme.bodyLarge?.copyWith(
          decoration: task.completed ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
