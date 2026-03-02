import 'package:flutter/material.dart';
import 'package:modern_date_picker/modern_date_picker.dart';

/// Demonstrates basic usage of the CustomDatePickerDialog.
class BasicExample extends StatefulWidget {
  const BasicExample({super.key});

  @override
  State<BasicExample> createState() => _BasicExampleState();
}

class _BasicExampleState extends State<BasicExample> {
  DateTime? _selectedDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Basic Usage'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Display selected date
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(
                        Icons.event,
                        size: 48,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _selectedDate != null
                            ? _formatDate(_selectedDate!)
                            : 'No date selected',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      if (_selectedDate != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          _getDayOfWeek(_selectedDate!),
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Open picker button
              FilledButton.icon(
                onPressed: _showDatePicker,
                icon: const Icon(Icons.calendar_month),
                label: const Text('Select Date'),
              ),
              const SizedBox(height: 16),

              // Code snippet
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const SelectableText(
                  '''final date = await CustomDatePickerDialog.show(
  context: context,
  initialDate: DateTime.now(),
);''',
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showDatePicker() async {
    final date = await CustomDatePickerDialog.show(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
    );

    if (date != null) {
      setState(() {
        _selectedDate = date;
      });
    }
  }

  String _formatDate(DateTime date) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String _getDayOfWeek(DateTime date) {
    const days = [
      'Monday', 'Tuesday', 'Wednesday', 'Thursday',
      'Friday', 'Saturday', 'Sunday'
    ];
    return days[date.weekday - 1];
  }
}
