import 'package:dio/dio.dart';

import '../models/task_model.dart';

/// Remote API contract for task operations.
abstract class TaskRemoteDataSource {
  Future<List<TaskModel>> getTasks();
  Future<TaskModel> createTask(String title);
  Future<TaskModel> updateTask(TaskModel task);
}

/// [Dio]-backed implementation of [TaskRemoteDataSource].
class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  const TaskRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<TaskModel>> getTasks() async {
    final response = await _dio.get<List<dynamic>>(
      '/todos',
      queryParameters: const {'_limit': 20},
    );
    final data = response.data ?? const [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TaskModel.fromJson)
        .toList(growable: false);
  }

  @override
  Future<TaskModel> createTask(String title) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/todos',
      data: {'title': title, 'completed': false, 'userId': 1},
    );
    return TaskModel.fromJson(response.data ?? const {});
  }

  @override
  Future<TaskModel> updateTask(TaskModel task) async {
    final response = await _dio.patch<Map<String, dynamic>>(
      '/todos/${task.id}',
      data: {'completed': task.completed},
    );
    return TaskModel.fromJson(response.data ?? task.toJson());
  }
}
