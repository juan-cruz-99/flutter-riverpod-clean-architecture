import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/widgets/widgets.dart';
import '../providers/tasks_providers.dart';
import '../widgets/add_task_dialog.dart';
import '../widgets/task_tile.dart';

/// Main screen displaying the list of tasks.
class TasksScreen extends ConsumerWidget {
  const TasksScreen({super.key});

  Future<void> _showAddTaskDialog(BuildContext context, WidgetRef ref) async {
    final title = await showDialog<String>(
      context: context,
      builder: (_) => const AddTaskDialog(),
    );
    if (title == null || title.isEmpty) return;

    try {
      await ref.read(tasksProvider.notifier).createTask(title);
    } on Failure catch (failure) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(failure.message)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(tasksProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Tasks (Riverpod)')),
      body: tasksAsync.when(
        loading: () => const LoadingView(message: 'Loading tasks...'),
        error: (error, _) {
          final message = error is Failure
              ? error.message
              : 'Failed to load tasks.';
          return ErrorView(
            message: message,
            onRetry: () => ref.read(tasksProvider.notifier).refresh(),
          );
        },
        data: (tasks) {
          if (tasks.isEmpty) {
            return const Center(child: Text('No tasks yet.'));
          }

          return RefreshIndicator(
            onRefresh: () => ref.read(tasksProvider.notifier).refresh(),
            child: ListView.separated(
              itemCount: tasks.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final task = tasks[index];
                return TaskTile(
                  task: task,
                  onToggle: () =>
                      ref.read(tasksProvider.notifier).toggleTask(task),
                  onTap: () => context.push('/tasks/${task.id}', extra: task),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }
}
