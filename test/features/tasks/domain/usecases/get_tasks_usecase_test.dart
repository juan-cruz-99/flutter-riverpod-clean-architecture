import 'package:flutter_riverpod_clean_architecture/features/tasks/domain/entities/task_entity.dart';
import 'package:flutter_riverpod_clean_architecture/features/tasks/domain/repositories/task_repository.dart';
import 'package:flutter_riverpod_clean_architecture/features/tasks/domain/usecases/get_tasks_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTaskRepository extends Mock implements TaskRepository {}

void main() {
  late MockTaskRepository mockRepository;
  late GetTasksUseCase useCase;

  setUp(() {
    mockRepository = MockTaskRepository();
    useCase = GetTasksUseCase(mockRepository);
  });

  group('GetTasksUseCase', () {
    const tasks = [
      TaskEntity(id: 1, title: 'Write clean architecture', completed: false),
      TaskEntity(id: 2, title: 'Add Riverpod tests', completed: true),
    ];

    test('should return tasks from repository', () async {
      when(() => mockRepository.getTasks()).thenAnswer((_) async => tasks);

      final result = await useCase();

      expect(result, tasks);
      verify(() => mockRepository.getTasks()).called(1);
    });
  });
}
