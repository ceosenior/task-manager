enum TaskType {
  personal('personal', 'Shaxsiy'),
  work('work', 'Ish'),
  study('study', 'O\'qish'),
  other('other', 'Boshqa');

  const TaskType(this.value, this.displayName);

  final String value;
  final String displayName;

  static TaskType fromValue(String value) {
    return TaskType.values.firstWhere(
      (type) => type.value == value,
      orElse: () => TaskType.other,
    );
  }
}
