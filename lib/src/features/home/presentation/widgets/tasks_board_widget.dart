import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/enums/task_status.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import 'home_column_widget.dart';
import 'home_no_tasks_widget.dart';

class TasksBoardWidget extends StatelessWidget {
  const TasksBoardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (!state.isLoading &&
            state.errorMessage == null &&
            state.tasks.isEmpty) {
          return const HomeNoTasksWidget();
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: TaskStatus.values.map((status) {
              return HomeColumnWidget(
                status: status,
                tasks: state.tasksForColumn(status),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
