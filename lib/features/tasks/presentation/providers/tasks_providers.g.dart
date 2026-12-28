// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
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
  WhenComplete runBuild() {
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
    return element.handleCreate(ref, build);
  }
}
