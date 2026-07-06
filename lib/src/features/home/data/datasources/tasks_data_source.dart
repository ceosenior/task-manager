import '../../domain/entities/task_entity.dart';
import '../../domain/enums/task_status.dart';
import '../../domain/enums/task_type.dart';

abstract class TasksDataSource {
  Stream<List<TaskEntity>> watchTasks();

  Future<void> addTask({
    required String title,
    required String description,
    required TaskType type,
    DateTime? date,
  });

  Future<void> updateTask({
    required String taskId,
    required String title,
    required String description,
    required TaskStatus status,
    required TaskType type,
    DateTime? date,
  });

  Future<void> updateTaskStatus({
    required String taskId,
    required TaskStatus status,
  });

  Future<void> deleteTask(String taskId);
}
