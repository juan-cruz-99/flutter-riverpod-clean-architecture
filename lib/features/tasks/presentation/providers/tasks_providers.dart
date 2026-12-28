import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_provider.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../../domain/usecases/create_task_usecase.dart';
import '../../domain/usecases/get_tasks_usecase.dart';
import '../../domain/usecases/toggle_task_usecase.dart';
import '../../infrastructure/datasources/task_remote_datasource.dart';
import '../../infrastructure/repositories/task_repository_impl.dart';

part 'tasks_providers.g.dart';

@riverpod
TaskRemoteDataSource taskRemoteDataSource(Ref ref) {
  return TaskRemoteDataSourceImpl(ref.watch(dioProvider));
}

@riverpod
TaskRepository taskRepository(Ref ref) {
  return TaskRepositoryImpl(ref.watch(taskRemoteDataSourceProvider));
}

@riverpod
GetTasksUseCase getTasksUseCase(Ref ref) {
  return GetTasksUseCase(ref.watch(taskRepositoryProvider));
}

@riverpod
CreateTaskUseCase createTaskUseCase(Ref ref) {
  return CreateTaskUseCase(ref.watch(taskRepositoryProvider));
}

@riverpod
ToggleTaskUseCase toggleTaskUseCase(Ref ref) {
  return ToggleTaskUseCase(ref.watch(taskRepositoryProvider));
}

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
