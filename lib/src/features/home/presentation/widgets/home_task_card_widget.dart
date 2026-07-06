import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_color_scheme.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/task_entity.dart';
import 'edit_task_sheet.dart';
import 'home_task_actions_widget.dart';
import 'task_status_badge_widget.dart';

class HomeTaskCardWidget extends StatelessWidget {
  const HomeTaskCardWidget({
    super.key,
    required this.task,
  });

  final TaskEntity task;

  void _openEdit(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => EditTaskSheet(task: task),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return AppCard(
      onTap: () => _openEdit(context),
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  task.title,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              TaskStatusBadgeWidget(status: task.status),
            ],
          ),
          if (task.description.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              task.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: colors.textSecondary,
              ),
            ),
          ],
          if (task.date != null) ...[
            const SizedBox(height: 6),
            Text(
                'Sana: ${task.date!.day}.${task.date!.month}.${task.date!.year}',
              style: GoogleFonts.inter(
                fontSize: 11,
                color: colors.textHint,
              ),
            ),
          ],
          const SizedBox(height: 8),
          HomeTaskActionsWidget(task: task),
        ],
      ),
    );
  }
}
