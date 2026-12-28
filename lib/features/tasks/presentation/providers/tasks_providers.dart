import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/tasks_di_providers.dart';
import '../../domain/entities/task_entity.dart';

part 'tasks_providers.g.dart';

/// Manages the async list of tasks via domain use cases.
@riverpod
class TasksNotifier extends _$TasksNotifier {
  @override
  Future<List<TaskEntity>> build() {
    return ref.watch(getTasksUseCaseProvider).call();
  }

  /// Reloads the task list from the repository.
  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(getTasksUseCaseProvider).call(),
    );
  }

  /// Creates a new task and prepends it to the current list.
  Future<void> createTask(String title) async {
    final previous = state.value ?? const <TaskEntity>[];
    final created = await ref.read(createTaskUseCaseProvider).call(title);
    state = AsyncData([created, ...previous]);
  }

  /// Toggles the completion status of [task].
  Future<void> toggleTask(TaskEntity task) async {
    final previous = state.value ?? const <TaskEntity>[];
    final updated = await ref.read(toggleTaskUseCaseProvider).call(task);
    state = AsyncData(
      previous
          .map((item) => item.id == updated.id ? updated : item)
          .toList(growable: false),
    );
  }
}
