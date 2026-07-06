import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_color_scheme.dart';
import '../../domain/entities/task_entity.dart';
import '../cubit/home_cubit.dart';

class HomeTaskActionsWidget extends StatelessWidget {
  const HomeTaskActionsWidget({
    super.key,
    required this.task,
  });

  final TaskEntity task;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final cubit = context.read<HomeCubit>();
    final canMoveBack = task.status.previous != null;
    final canMoveForward = task.status.next != null;

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (canMoveBack)
          _ActionIconButton(
            icon: Icons.arrow_back,
            tooltip: 'Oldingi ustunga ko\'chirish',
            onPressed: () => cubit.moveTaskBackward(task.id),
            color: colors.textSecondary,
          ),
        if (canMoveForward)
          _ActionIconButton(
            icon: Icons.arrow_forward,
            tooltip: 'Keyingi ustunga ko\'chirish',
            onPressed: () => cubit.moveTaskForward(task.id),
            color: colors.textSecondary,
          ),
        _ActionIconButton(
          icon: Icons.delete_outline,
          tooltip: 'Vazifani o\'chirish',
          color: colors.error,
          onPressed: () => cubit.deleteTask(task.id),
        ),
      ],
    );
  }
}

class _ActionIconButton extends StatelessWidget {
  const _ActionIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    required this.color,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, size: 18, color: color),
      tooltip: tooltip,
      visualDensity: VisualDensity.compact,
      onPressed: onPressed,
    );
  }
}
