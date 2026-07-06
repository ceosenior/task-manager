import '../../domain/entities/task_entity.dart';
import '../../domain/enums/task_status.dart';
import '../../domain/enums/task_type.dart';
import '../../domain/repositories/tasks_repository.dart';
import '../datasources/tasks_data_source.dart';

class TasksRepositoryImpl implements TasksRepository {
  TasksRepositoryImpl({required this._dataSource});

  final TasksDataSource _dataSource;

  @override
  Stream<List<TaskEntity>> watchTasks() => _dataSource.watchTasks();

  @override
  Future<void> addTask({
    required String title,
    required String description,
    required TaskType type,
    DateTime? date,
  }) =>
      _dataSource.addTask(
        title: title,
        description: description,
        type: type,
        date: date,
      );

  @override
  Future<void> updateTask({
    required String taskId,
    required String title,
    required String description,
    required TaskStatus status,
    required TaskType type,
    DateTime? date,
  }) =>
      _dataSource.updateTask(
        taskId: taskId,
        title: title,
        description: description,
        status: status,
        type: type,
        date: date,
      );

  @override
  Future<void> updateTaskStatus({
    required String taskId,
    required TaskStatus status,
  }) =>
      _dataSource.updateTaskStatus(taskId: taskId, status: status);

  @override
  Future<void> deleteTask(String taskId) => _dataSource.deleteTask(taskId);
}
