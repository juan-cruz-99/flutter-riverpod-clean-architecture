import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_clean_architecture/core/di/tasks_di_providers.dart';
import 'package:flutter_riverpod_clean_architecture/core/errors/failures.dart';
import 'package:flutter_riverpod_clean_architecture/features/tasks/domain/entities/task_entity.dart';
import 'package:flutter_riverpod_clean_architecture/features/tasks/domain/usecases/create_task_usecase.dart';
import 'package:flutter_riverpod_clean_architecture/features/tasks/domain/usecases/get_tasks_usecase.dart';
import 'package:flutter_riverpod_clean_architecture/features/tasks/domain/usecases/toggle_task_usecase.dart';
import 'package:flutter_riverpod_clean_architecture/features/tasks/presentation/providers/tasks_providers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetTasksUseCase extends Mock implements GetTasksUseCase {}

class MockCreateTaskUseCase extends Mock implements CreateTaskUseCase {}

class MockToggleTaskUseCase extends Mock implements ToggleTaskUseCase {}

void main() {
  late MockGetTasksUseCase mockGetTasks;
  late MockCreateTaskUseCase mockCreateTask;
  late MockToggleTaskUseCase mockToggleTask;

  const task1 = TaskEntity(id: 1, title: 'Task 1', completed: false);
  const task2 = TaskEntity(id: 2, title: 'Task 2', completed: true);

  setUpAll(() {
    registerFallbackValue(task1);
  });

  setUp(() {
    mockGetTasks = MockGetTasksUseCase();
    mockCreateTask = MockCreateTaskUseCase();
    mockToggleTask = MockToggleTaskUseCase();
  });

  ProviderContainer createContainer() {
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        getTasksUseCaseProvider.overrideWithValue(mockGetTasks),
        createTaskUseCaseProvider.overrideWithValue(mockCreateTask),
        toggleTaskUseCaseProvider.overrideWithValue(mockToggleTask),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  group('TasksNotifier', () {
    test('loads tasks on initialization', () async {
      when(() => mockGetTasks()).thenAnswer((_) async => [task1, task2]);
      final container = createContainer();

      final result = await container.read(tasksProvider.future);

      expect(result, [task1, task2]);
    });

    test('sets AsyncError when loading fails', () async {
      when(() => mockGetTasks()).thenAnswer(
        (_) async => throw const NetworkFailure('No connection'),
      );
      final container = createContainer();
      container.listen(tasksProvider, (_, _) {});

      await expectLater(
        container.read(tasksProvider.future),
        throwsA(isA<NetworkFailure>()),
      );
      expect(container.read(tasksProvider), isA<AsyncError<List<TaskEntity>>>());
    });

    test('createTask prepends newly created task', () async {
      when(() => mockGetTasks()).thenAnswer((_) async => [task1]);
      when(() => mockCreateTask('Task 2')).thenAnswer((_) async => task2);
      final container = createContainer();

      await container.read(tasksProvider.future);
      await container.read(tasksProvider.notifier).createTask('Task 2');

      expect(container.read(tasksProvider).value, [task2, task1]);
    });

    test('toggleTask updates the matching task in state', () async {
      when(() => mockGetTasks()).thenAnswer((_) async => [task1]);
      when(() => mockToggleTask(task1))
          .thenAnswer((_) async => task1.copyWith(completed: true));
      final container = createContainer();

      await container.read(tasksProvider.future);
      await container.read(tasksProvider.notifier).toggleTask(task1);

      expect(
        container.read(tasksProvider).value,
        [task1.copyWith(completed: true)],
      );
    });
  });
}
