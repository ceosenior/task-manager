import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/enums/task_type.dart';
import '../cubit/home_cubit.dart';
import '../widgets/task_form_fields_widget.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  TaskType _selectedType = TaskType.personal;
  DateTime? _selectedDate;
  bool _isSubmitting = false;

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
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );

    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    await context.read<HomeCubit>().addTask(
          title: _titleController.text,
          description: _descriptionController.text,
          type: _selectedType,
          date: _selectedDate,
        );

    if (mounted) {
      setState(() => _isSubmitting = false);
      _titleController.clear();
      _descriptionController.clear();
      _selectedDate = null;
      _selectedType = TaskType.personal;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Vazifa yaratildi', style: GoogleFonts.inter()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vazifa qo\'shish'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TaskFormFieldsWidget(
                titleController: _titleController,
                descriptionController: _descriptionController,
                selectedType: _selectedType,
                selectedDate: _selectedDate,
                onTypeChanged: (type) => setState(() => _selectedType = type),
                onPickDate: _pickDate,
              ),
              const SizedBox(height: 24),
              AppButton(
                onPressed: _submit,
                text: 'Vazifa yaratish',
                isLoading: _isSubmitting,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
