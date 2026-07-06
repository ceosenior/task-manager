import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/enums/task_status.dart';
import '../../domain/enums/task_type.dart';
import '../models/task_model.dart';
import 'tasks_data_source.dart';

class TasksDataSourceImpl implements TasksDataSource {
  TasksDataSourceImpl({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  static const String _collectionName = 'tasks';

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection(_collectionName);

  String get _userId {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw StateError('Vazifalarga kirish uchun tizimga kiring');
    }
    return uid;
  }

  @override
  Stream<List<TaskEntity>> watchTasks() {
    final userId = _userId;

    return _collection.where('userId', isEqualTo: userId).snapshots().map(
      (snapshot) {
        final tasks = snapshot.docs
            .map(TaskModel.fromFirestore)
            .map((model) => model.toEntity())
            .toList()
          ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
        return tasks;
      },
    );
  }

  @override
  Future<void> addTask({
    required String title,
    required String description,
    required TaskType type,
    DateTime? date,
  }) async {
    final userId = _userId;

    await _collection.add({
      'userId': userId,
      'title': title,
      'description': description,
      'status': TaskStatus.todo.value,
      'type': type.value,
      'date': date != null ? Timestamp.fromDate(date) : null,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> updateTask({
    required String taskId,
    required String title,
    required String description,
    required TaskStatus status,
    required TaskType type,
    DateTime? date,
  }) async {
    await _collection.doc(taskId).update({
      'title': title,
      'description': description,
      'status': status.value,
      'type': type.value,
      'date': date != null ? Timestamp.fromDate(date) : null,
    });
  }

  @override
  Future<void> updateTaskStatus({
    required String taskId,
    required TaskStatus status,
  }) async {
    await _collection.doc(taskId).update({'status': status.value});
  }

  @override
  Future<void> deleteTask(String taskId) async {
    await _collection.doc(taskId).delete();
  }
}
