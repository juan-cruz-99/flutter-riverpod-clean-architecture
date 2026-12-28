import 'package:dio/dio.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/network/dio_error_mapper.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_remote_datasource.dart';
import '../models/task_model.dart';

/// Concrete [TaskRepository] translating network models and errors for domain.
class TaskRepositoryImpl implements TaskRepository {
  const TaskRepositoryImpl(this._remoteDataSource);

  final TaskRemoteDataSource _remoteDataSource;

  @override
  Future<List<TaskEntity>> getTasks() async {
    try {
      final models = await _remoteDataSource.getTasks();
      return models.map((model) => model.toEntity()).toList(growable: false);
    } on DioException catch (e) {
      throw DioErrorMapper.map(e);
    } catch (_) {
      throw const UnexpectedFailure();
    }
  }

  @override
  Future<TaskEntity> createTask(String title) async {
    try {
      final model = await _remoteDataSource.createTask(title);
      return model.toEntity();
    } on DioException catch (e) {
      throw DioErrorMapper.map(e);
    } catch (_) {
      throw const UnexpectedFailure();
    }
  }

  @override
  Future<TaskEntity> toggleTask(TaskEntity task) async {
    try {
      final updated = TaskModel.fromEntity(
        task.copyWith(completed: !task.completed),
      );
      final model = await _remoteDataSource.updateTask(updated);
      return model.toEntity();
    } on DioException catch (e) {
      throw DioErrorMapper.map(e);
    } catch (_) {
      throw const UnexpectedFailure();
    }
  }
}
