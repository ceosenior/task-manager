import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_color_scheme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/enums/task_status.dart';
import '../../domain/enums/task_type.dart';
import '../cubit/home_cubit.dart';
import 'task_form_fields_widget.dart';

class EditTaskSheet extends StatefulWidget {
  const EditTaskSheet({
    super.key,
    required this.task,
  });

  final TaskEntity task;

  @override
  State<EditTaskSheet> createState() => _EditTaskSheetState();
}

class _EditTaskSheetState extends State<EditTaskSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late TaskType _selectedType;
  late TaskStatus _selectedStatus;
  DateTime? _selectedDate;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _descriptionController =
        TextEditingController(text: widget.task.description);
    _selectedType = widget.task.type;
    _selectedStatus = widget.task.status;
    _selectedDate = widget.task.date;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );

    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    await context.read<HomeCubit>().updateTask(
          taskId: widget.task.id,
          title: _titleController.text,
          description: _descriptionController.text,
          status: _selectedStatus,
          type: _selectedType,
          date: _selectedDate,
        );

    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _delete() async {
    await context.read<HomeCubit>().deleteTask(widget.task.id);
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Vazifani tahrirlash',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              TaskFormFieldsWidget(
                titleController: _titleController,
                descriptionController: _descriptionController,
                selectedType: _selectedType,
                selectedDate: _selectedDate,
                onTypeChanged: (type) => setState(() => _selectedType = type),
                onPickDate: _pickDate,
                showStatus: true,
                selectedStatus: _selectedStatus,
                onStatusChanged: (status) =>
                    setState(() => _selectedStatus = status),
              ),
              const SizedBox(height: 24),
              AppButton(
                onPressed: _save,
                text: 'Saqlash',
                isLoading: _isSubmitting,
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: _delete,
                child: Text(
                  'Vazifani o\'chirish',
                  style: GoogleFonts.inter(color: colors.error),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
