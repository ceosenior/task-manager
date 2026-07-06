import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_scheme.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/enums/task_status.dart';
import 'home_column_header_widget.dart';
import 'home_empty_state_widget.dart';
import 'home_task_card_widget.dart';

class HomeColumnWidget extends StatelessWidget {
  const HomeColumnWidget({
    super.key,
    required this.status,
    required this.tasks,
  });

  final TaskStatus status;
  final List<TaskEntity> tasks;

  Color _backgroundColor(AppColorScheme colors) {
    switch (status) {
      case TaskStatus.todo:
        return colors.todoColumn;
      case TaskStatus.inProgress:
        return colors.inProgressColumn;
      case TaskStatus.done:
        return colors.doneColumn;
    }
  }

  Color _accentColor(AppColorScheme colors) {
    switch (status) {
      case TaskStatus.todo:
        return colors.todoAccent;
      case TaskStatus.inProgress:
        return colors.inProgressAccent;
      case TaskStatus.done:
        return colors.doneAccent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Container(
      width: 300,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HomeColumnHeaderWidget(
            title: status.displayName,
            count: tasks.length,
            accentColor: _accentColor(colors),
            backgroundColor: _backgroundColor(colors),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: tasks.isEmpty
                ? HomeEmptyStateWidget(status: status)
                : ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      return HomeTaskCardWidget(task: tasks[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
