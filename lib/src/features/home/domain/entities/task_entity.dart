import 'package:equatable/equatable.dart';
import '../enums/task_status.dart';
import '../enums/task_type.dart';

class TaskEntity extends Equatable {
  const TaskEntity({
    required this.id,
    required this.userId,
    required this.title,
    required this.status,
    required this.createdAt,
    this.description = '',
    this.date,
    this.type = TaskType.other,
  });

  final String id;
  final String userId;
  final String title;
  final String description;
  final TaskStatus status;
  final DateTime createdAt;
  final DateTime? date;
  final TaskType type;

  TaskEntity copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    TaskStatus? status,
    DateTime? createdAt,
    DateTime? date,
    TaskType? type,
    bool clearDate = false,
  }) {
    return TaskEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      date: clearDate ? null : (date ?? this.date),
      type: type ?? this.type,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        title,
        description,
        status,
        createdAt,
        date,
        type,
      ];
}
