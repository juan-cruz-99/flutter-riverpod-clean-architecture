import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/tasks/domain/repositories/task_repository.dart';
import '../../features/tasks/domain/usecases/create_task_usecase.dart';
import '../../features/tasks/domain/usecases/get_tasks_usecase.dart';
import '../../features/tasks/domain/usecases/toggle_task_usecase.dart';
import '../../features/tasks/infrastructure/datasources/task_remote_datasource.dart';
import '../../features/tasks/infrastructure/repositories/task_repository_impl.dart';
import '../network/dio_provider.dart';

part 'tasks_di_providers.g.dart';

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
