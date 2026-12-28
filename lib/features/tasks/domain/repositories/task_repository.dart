import '../entities/task_entity.dart';

/// Contract defining task data operations for the domain layer.
abstract class TaskRepository {
  Future<List<TaskEntity>> getTasks();
  Future<TaskEntity> createTask(String title);
  Future<TaskEntity> toggleTask(TaskEntity task);
}
