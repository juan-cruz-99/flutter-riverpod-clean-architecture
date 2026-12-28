import 'package:flutter/material.dart';

import '../../domain/entities/task_entity.dart';

/// Detail screen displaying information about a single [TaskEntity].
class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({
    required this.taskId,
    this.task,
    super.key,
  });

  final int taskId;
  final TaskEntity? task;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text('Task #$taskId')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: task == null
            ? Text('Task #$taskId', style: theme.textTheme.titleLarge)
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task!.title, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 12),
                  Chip(
                    label: Text(task!.completed ? 'Completed' : 'Pending'),
                  ),
                ],
              ),
      ),
    );
  }
}
