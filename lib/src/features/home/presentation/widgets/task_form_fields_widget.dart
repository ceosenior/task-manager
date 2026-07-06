import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_color_scheme.dart';
import '../../../../core/utils/form_validators.dart';
import '../../domain/enums/task_status.dart';
import '../../domain/enums/task_type.dart';

class TaskFormFieldsWidget extends StatelessWidget {
  const TaskFormFieldsWidget({
    super.key,
    required this.titleController,
    required this.descriptionController,
    required this.selectedType,
    required this.selectedDate,
    required this.onTypeChanged,
    required this.onPickDate,
    this.selectedStatus,
    this.onStatusChanged,
    this.showStatus = false,
  });

  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final TaskType selectedType;
  final DateTime? selectedDate;
  final ValueChanged<TaskType> onTypeChanged;
  final VoidCallback onPickDate;
  final TaskStatus? selectedStatus;
  final ValueChanged<TaskStatus>? onStatusChanged;
  final bool showStatus;

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.'
        '${date.month.toString().padLeft(2, '0')}.'
        '${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: titleController,
          style: GoogleFonts.inter(color: colors.textPrimary),
          decoration: const InputDecoration(labelText: 'Vazifa nomi'),
          validator: FormValidators.requiredTaskTitle,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: descriptionController,
          maxLines: 4,
          style: GoogleFonts.inter(color: colors.textPrimary),
          decoration: const InputDecoration(
            labelText: 'Tavsif',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 16),
        InkWell(
          onTap: onPickDate,
          borderRadius: BorderRadius.circular(12),
          child: InputDecorator(
            decoration: const InputDecoration(labelText: 'Sana'),
            child: Text(
              selectedDate == null
                  ? 'Sanani tanlang'
                  : _formatDate(selectedDate!),
              style: GoogleFonts.inter(color: colors.textPrimary),
            ),
          ),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<TaskType>(
          initialValue: selectedType,
          decoration: const InputDecoration(labelText: 'Turi'),
          items: TaskType.values
              .map(
                (type) => DropdownMenuItem(
                  value: type,
                  child: Text(type.displayName),
                ),
              )
              .toList(),
          onChanged: (value) {
            if (value != null) onTypeChanged(value);
          },
        ),
        if (showStatus && selectedStatus != null && onStatusChanged != null) ...[
          const SizedBox(height: 16),
          DropdownButtonFormField<TaskStatus>(
            initialValue: selectedStatus,
            decoration: const InputDecoration(labelText: 'Holati'),
            items: TaskStatus.values
                .map(
                  (status) => DropdownMenuItem(
                    value: status,
                    child: Text(status.displayName),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value != null) onStatusChanged!(value);
            },
          ),
        ],
      ],
    );
  }
}
