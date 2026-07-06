import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/enums/task_status.dart';
import '../../domain/enums/task_type.dart';
import '../../domain/repositories/tasks_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this._repository})
      : super(const HomeState());

  final TasksRepository _repository;
  StreamSubscription<List<TaskEntity>>? _tasksSubscription;

  void init() {
    refresh();
  }

  Future<void> refresh() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    await _tasksSubscription?.cancel();

    final completer = Completer<void>();
    _tasksSubscription = _repository.watchTasks().listen(
      (tasks) {
        emit(
          state.copyWith(
            tasks: tasks,
            isLoading: false,
            clearError: true,
          ),
        );
        if (!completer.isCompleted) completer.complete();
      },
      onError: (Object error) {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: _mapTaskError(error),
          ),
        );
        if (!completer.isCompleted) completer.complete();
      },
    );

    return completer.future;
  }

  Future<void> reset() async {
    await _tasksSubscription?.cancel();
    _tasksSubscription = null;
    emit(const HomeState());
  }

  void updateSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  Future<void> addTask({
    required String title,
    required String description,
    required TaskType type,
    DateTime? date,
  }) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) return;

    try {
      await _repository.addTask(
        title: trimmedTitle,
        description: description.trim(),
        type: type,
        date: date,
      );
    } catch (error) {
      emit(state.copyWith(errorMessage: error.toString()));
    }
  }

  Future<void> updateTask({
    required String taskId,
    required String title,
    required String description,
    required TaskStatus status,
    required TaskType type,
    DateTime? date,
  }) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) return;

    try {
      await _repository.updateTask(
        taskId: taskId,
        title: trimmedTitle,
        description: description.trim(),
        status: status,
        type: type,
        date: date,
      );
    } catch (error) {
      emit(state.copyWith(errorMessage: error.toString()));
    }
  }

  Future<void> moveTaskForward(String taskId) async {
    final task = state.tasks.firstWhere((item) => item.id == taskId);
    final nextStatus = task.status.next;
    if (nextStatus == null) return;

    try {
      await _repository.updateTaskStatus(taskId: taskId, status: nextStatus);
    } catch (error) {
      emit(state.copyWith(errorMessage: error.toString()));
    }
  }

  Future<void> moveTaskBackward(String taskId) async {
    final task = state.tasks.firstWhere((item) => item.id == taskId);
    final previousStatus = task.status.previous;
    if (previousStatus == null) return;

    try {
      await _repository.updateTaskStatus(
        taskId: taskId,
        status: previousStatus,
      );
    } catch (error) {
      emit(state.copyWith(errorMessage: error.toString()));
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      await _repository.deleteTask(taskId);
    } catch (error) {
      emit(state.copyWith(errorMessage: error.toString()));
    }
  }

  @override
  Future<void> close() {
    _tasksSubscription?.cancel();
    return super.close();
  }

  String _mapTaskError(Object error) {
    if (error is FirebaseException) {
      final message = error.message ?? '';
      if (error.code == 'failed-precondition' &&
          message.toLowerCase().contains('index')) {
        return 'Firestore indeksi hali tayyor emas. Biroz kutib, qayta urinib ko\'ring.';
      }
      if (error.code == 'permission-denied') {
        return 'Vazifalarni ko\'rish uchun ruxsat yo\'q';
      }
      return message.isNotEmpty ? message : 'Ma\'lumotlarni yuklab bo\'lmadi';
    }

    if (error is StateError) {
      return error.message;
    }

    return error.toString();
  }
}
