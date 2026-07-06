enum TaskStatus {
  todo('todo'),
  inProgress('in_progress'),
  done('done');

  const TaskStatus(this.value);

  final String value;

  static TaskStatus fromValue(String value) {
    return TaskStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => TaskStatus.todo,
    );
  }

  String get displayName {
    switch (this) {
      case TaskStatus.todo:
        return 'Bajarish kerak';
      case TaskStatus.inProgress:
        return 'Jarayonda';
      case TaskStatus.done:
        return 'Bajarildi';
    }
  }

  String get emptyMessage {
    switch (this) {
      case TaskStatus.todo:
        return 'Bajarilishi kerak bo\'lgan vazifa yo\'q';
      case TaskStatus.inProgress:
        return 'Jarayondagi vazifa yo\'q';
      case TaskStatus.done:
        return 'Bajarilgan vazifa mavjud emas';
    }
  }

  TaskStatus? get previous {
    switch (this) {
      case TaskStatus.todo:
        return null;
      case TaskStatus.inProgress:
        return TaskStatus.todo;
      case TaskStatus.done:
        return TaskStatus.inProgress;
    }
  }

  TaskStatus? get next {
    switch (this) {
      case TaskStatus.todo:
        return TaskStatus.inProgress;
      case TaskStatus.inProgress:
        return TaskStatus.done;
      case TaskStatus.done:
        return null;
    }
  }
}
