// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(taskRemoteDataSource)
final taskRemoteDataSourceProvider = TaskRemoteDataSourceProvider._();

final class TaskRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          TaskRemoteDataSource,
          TaskRemoteDataSource,
          TaskRemoteDataSource
        >
    with $Provider<TaskRemoteDataSource> {
  TaskRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'taskRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$taskRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<TaskRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TaskRemoteDataSource create(Ref ref) {
    return taskRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TaskRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TaskRemoteDataSource>(value),
    );
  }
}

String _$taskRemoteDataSourceHash() =>
    r'46599db8b87f1c50d5fbdaaebe4fd36df8db4a0b';

@ProviderFor(taskRepository)
final taskRepositoryProvider = TaskRepositoryProvider._();

final class TaskRepositoryProvider
    extends $FunctionalProvider<TaskRepository, TaskRepository, TaskRepository>
    with $Provider<TaskRepository> {
  TaskRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'taskRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$taskRepositoryHash();

  @$internal
  @override
  $ProviderElement<TaskRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TaskRepository create(Ref ref) {
    return taskRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TaskRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TaskRepository>(value),
    );
  }
}

String _$taskRepositoryHash() => r'97727287be6493a2b8c2ed91d5de272a706fa946';

@ProviderFor(getTasksUseCase)
final getTasksUseCaseProvider = GetTasksUseCaseProvider._();

final class GetTasksUseCaseProvider
    extends
        $FunctionalProvider<GetTasksUseCase, GetTasksUseCase, GetTasksUseCase>
    with $Provider<GetTasksUseCase> {
  GetTasksUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getTasksUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getTasksUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetTasksUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetTasksUseCase create(Ref ref) {
    return getTasksUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetTasksUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetTasksUseCase>(value),
    );
  }
}

String _$getTasksUseCaseHash() => r'037c85270e9450e2d214d653005f0610163580b9';

@ProviderFor(createTaskUseCase)
final createTaskUseCaseProvider = CreateTaskUseCaseProvider._();

final class CreateTaskUseCaseProvider
    extends
        $FunctionalProvider<
          CreateTaskUseCase,
          CreateTaskUseCase,
          CreateTaskUseCase
        >
    with $Provider<CreateTaskUseCase> {
  CreateTaskUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createTaskUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createTaskUseCaseHash();

  @$internal
  @override
  $ProviderElement<CreateTaskUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CreateTaskUseCase create(Ref ref) {
    return createTaskUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreateTaskUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreateTaskUseCase>(value),
    );
  }
}

String _$createTaskUseCaseHash() => r'30da0aa1ce95a757cc504b8de1932976d085c5bd';

@ProviderFor(toggleTaskUseCase)
final toggleTaskUseCaseProvider = ToggleTaskUseCaseProvider._();

final class ToggleTaskUseCaseProvider
    extends
        $FunctionalProvider<
          ToggleTaskUseCase,
          ToggleTaskUseCase,
          ToggleTaskUseCase
        >
    with $Provider<ToggleTaskUseCase> {
  ToggleTaskUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'toggleTaskUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$toggleTaskUseCaseHash();

  @$internal
  @override
  $ProviderElement<ToggleTaskUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ToggleTaskUseCase create(Ref ref) {
    return toggleTaskUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ToggleTaskUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ToggleTaskUseCase>(value),
    );
  }
}

String _$toggleTaskUseCaseHash() => r'fa3f39e808dcef7cc52733535a65b9059c160105';

/// Manages the async list of tasks via domain use cases.

@ProviderFor(TasksNotifier)
final tasksProvider = TasksNotifierProvider._();

/// Manages the async list of tasks via domain use cases.
final class TasksNotifierProvider
    extends $AsyncNotifierProvider<TasksNotifier, List<TaskEntity>> {
  /// Manages the async list of tasks via domain use cases.
  TasksNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tasksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tasksNotifierHash();

  @$internal
  @override
  TasksNotifier create() => TasksNotifier();
}

String _$tasksNotifierHash() => r'04e88edb837e56c6107b7b6dc7e89e5cb1b80050';

/// Manages the async list of tasks via domain use cases.

abstract class _$TasksNotifier extends $AsyncNotifier<List<TaskEntity>> {
  FutureOr<List<TaskEntity>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<TaskEntity>>, List<TaskEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<TaskEntity>>, List<TaskEntity>>,
              AsyncValue<List<TaskEntity>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
