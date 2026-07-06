import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/enums/task_status.dart';
import '../../domain/enums/task_type.dart';

class TaskModel extends TaskEntity {
  const TaskModel({
    required super.id,
    required super.userId,
    required super.title,
    required super.status,
    required super.createdAt,
    super.description,
    super.date,
    super.type,
  });

  factory TaskModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    final dateTimestamp =
        (data['date'] as Timestamp?) ?? (data['dueDate'] as Timestamp?);

    return TaskModel(
      id: doc.id,
      userId: data['userId'] as String? ?? '',
      title: data['title'] as String? ?? '',
      description: data['description'] as String? ?? '',
      status: TaskStatus.fromValue(data['status'] as String? ?? 'todo'),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      date: dateTimestamp?.toDate(),
      type: TaskType.fromValue(data['type'] as String? ?? 'other'),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'title': title,
      'description': description,
      'status': status.value,
      'createdAt': Timestamp.fromDate(createdAt),
      'date': date != null ? Timestamp.fromDate(date!) : null,
      'type': type.value,
    };
  }

  TaskEntity toEntity() {
    return TaskEntity(
      id: id,
      userId: userId,
      title: title,
      description: description,
      status: status,
      createdAt: createdAt,
      date: date,
      type: type,
    );
  }
}
