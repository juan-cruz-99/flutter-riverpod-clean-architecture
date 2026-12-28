import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

/// Toggles the completion state of [task].
class ToggleTaskUseCase {
  const ToggleTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<TaskEntity> call(TaskEntity task) => _repository.toggleTask(task);
}
