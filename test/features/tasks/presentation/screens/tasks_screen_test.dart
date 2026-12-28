import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_clean_architecture/core/errors/failures.dart';
import 'package:flutter_riverpod_clean_architecture/features/tasks/domain/entities/task_entity.dart';
import 'package:flutter_riverpod_clean_architecture/features/tasks/domain/usecases/get_tasks_usecase.dart';
import 'package:flutter_riverpod_clean_architecture/features/tasks/presentation/providers/tasks_providers.dart';
import 'package:flutter_riverpod_clean_architecture/features/tasks/presentation/screens/tasks_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetTasksUseCase extends Mock implements GetTasksUseCase {}

void main() {
  late MockGetTasksUseCase mockGetTasks;

  setUp(() {
    mockGetTasks = MockGetTasksUseCase();
  });

  Widget buildSubject() {
    return ProviderScope(
      overrides: [
        getTasksUseCaseProvider.overrideWithValue(mockGetTasks),
      ],
      child: const MaterialApp(
        home: TasksScreen(),
      ),
    );
  }

  group('TasksScreen', () {
    testWidgets('renders LoadingView while loading', (tester) async {
      final completer = Completer<List<TaskEntity>>();
      when(() => mockGetTasks()).thenAnswer((_) => completer.future);

      await tester.pumpWidget(buildSubject());

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      completer.complete(const []);
    });

    testWidgets('renders task list when data loads', (tester) async {
      when(() => mockGetTasks()).thenAnswer(
        (_) async => const [
          TaskEntity(id: 1, title: 'Sample Riverpod task', completed: false),
        ],
      );

      await tester.pumpWidget(buildSubject());
      await tester.pumpAndSettle();

      expect(find.text('Sample Riverpod task'), findsOneWidget);
    });

    testWidgets('renders ErrorView when loading fails', (tester) async {
      when(() => mockGetTasks())
          .thenThrow(const NetworkFailure('Unable to reach server'));

      await tester.pumpWidget(buildSubject());
      await tester.pumpAndSettle();

      expect(find.text('Unable to reach server'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
    });
  });
}
