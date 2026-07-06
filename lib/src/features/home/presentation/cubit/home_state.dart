import 'package:equatable/equatable.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/enums/task_status.dart';

class HomeState extends Equatable {
  const HomeState({
    this.tasks = const [],
    this.searchQuery = '',
    this.isLoading = true,
    this.errorMessage,
  });

  final List<TaskEntity> tasks;
  final String searchQuery;
  final bool isLoading;
  final String? errorMessage;

  List<TaskEntity> get filteredTasks {
    if (searchQuery.trim().isEmpty) return tasks;
    final query = searchQuery.trim().toLowerCase();
    return tasks
        .where(
          (task) =>
              task.title.toLowerCase().contains(query) ||
              task.description.toLowerCase().contains(query),
        )
        .toList();
  }

  List<TaskEntity> tasksForColumn(TaskStatus status) {
    return tasks.where((task) => task.status == status).toList();
  }

  HomeState copyWith({
    List<TaskEntity>? tasks,
    String? searchQuery,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HomeState(
      tasks: tasks ?? this.tasks,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [tasks, searchQuery, isLoading, errorMessage];
}
