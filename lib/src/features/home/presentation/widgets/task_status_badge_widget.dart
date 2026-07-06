import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_color_scheme.dart';
import '../../domain/enums/task_status.dart';

class TaskStatusBadgeWidget extends StatelessWidget {
  const TaskStatusBadgeWidget({
    super.key,
    required this.status,
  });

  final TaskStatus status;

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
    final accent = _accentColor(colors);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.displayName,
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: accent,
        ),
      ),
    );
  }
}
