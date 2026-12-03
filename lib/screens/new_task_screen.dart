import 'package:flutter/material.dart';

import '../models/task.dart';
import '../theme/app_theme.dart';
import '../utils/date_format.dart';

/// New Task screen: title, multi-line description, deadline and colour.
/// Pops with the new [Task] when Done is tapped, or with null when the
/// back arrow is used.
class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime _deadline = DateUtils.dateOnly(DateTime.now()).add(const Duration(days: 1));
  TaskColor _selectedColor = taskColors.first;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  /// Opens the date picker and stores the chosen deadline.
  Future<void> _pickDeadline() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadline,
      firstDate: today,
      lastDate: DateTime(today.year + 5),
      helpText: 'Pick a deadline',
    );
    if (picked != null) {
      setState(() => _deadline = DateUtils.dateOnly(picked));
    }
  }

  /// Validates the form. If the title is empty it shows an error and stays;
  /// otherwise it returns the new task to the Home screen.
  void _onDone() {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(
          content: Text('Please enter a title before tapping Done.'),
          backgroundColor: AppTheme.error,
        ));
      return;
    }
    final task = Task(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      deadline: _deadline,
      color: _selectedColor.color,
    );
    Navigator.pop(context, task);
  }

  @override
  Widget build(BuildContext context) {
    final labelStyle = Theme.of(context).textTheme.titleSmall?.copyWith(
          color: AppTheme.indigo,
          fontWeight: FontWeight.w700,
        );

    return Scaffold(
      // The default leading back arrow pops with null, so nothing is added.
      appBar: AppBar(title: const Text('New Task')),
      body: SafeArea(
        // SingleChildScrollView lets every field scroll into view when the keyboard is open.
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _titleController,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    prefixIcon: Icon(Icons.title),
                  ),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Title cannot be empty'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descriptionController,
                  keyboardType: TextInputType.multiline,
                  textCapitalization: TextCapitalization.sentences,
                  minLines: 4,
                  maxLines: 8,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 20),
                Text('Deadline', style: labelStyle),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: _pickDeadline,
                  icon: const Icon(Icons.calendar_month),
                  label: Text(formatDeadline(_deadline)),
                ),
                const SizedBox(height: 20),
                Text('Colour', style: labelStyle),
                const SizedBox(height: 8),
                _ColorPicker(
                  selected: _selectedColor,
                  onSelected: (color) => setState(() => _selectedColor = color),
                ),
                const SizedBox(height: 32),
                FilledButton.icon(
                  onPressed: _onDone,
                  icon: const Icon(Icons.check),
                  label: const Text('Done'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Row of round colour swatches; the selected one shows a tick and a thick border.
class _ColorPicker extends StatelessWidget {
  const _ColorPicker({required this.selected, required this.onSelected});

  final TaskColor selected;
  final ValueChanged<TaskColor> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 14,
      runSpacing: 10,
      children: [
        for (final option in taskColors)
          Semantics(
            label: option.name,
            selected: option == selected,
            button: true,
            child: GestureDetector(
              onTap: () => onSelected(option),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: option.color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: option == selected ? AppTheme.indigo : Colors.black12,
                    width: option == selected ? 3 : 1,
                  ),
                ),
                child: option == selected
                    ? const Icon(Icons.check, color: AppTheme.indigo)
                    : null,
              ),
            ),
          ),
      ],
    );
  }
}
