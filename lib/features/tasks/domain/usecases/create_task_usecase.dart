import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

/// Creates a new task with the given [title].
class CreateTaskUseCase {
  const CreateTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<TaskEntity> call(String title) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(title, 'title', 'Task title cannot be empty.');
    }
    return _repository.createTask(trimmed);
  }
}
