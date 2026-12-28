import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

/// Fetches the list of tasks from the repository.
class GetTasksUseCase {
  const GetTasksUseCase(this._repository);

  final TaskRepository _repository;

  Future<List<TaskEntity>> call() => _repository.getTasks();
}
