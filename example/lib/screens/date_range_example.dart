import 'package:flutter/material.dart';
import 'package:modern_date_picker/modern_date_picker.dart';

/// Demonstrates date range constraints (min/max dates).
class DateRangeExample extends StatefulWidget {
  const DateRangeExample({super.key});

  @override
  State<DateRangeExample> createState() => _DateRangeExampleState();
}

class _DateRangeExampleState extends State<DateRangeExample> {
  DateTime? _selectedDate;
  _RangeOption _selectedRange = _RangeOption.nextWeek;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Date Range Constraints'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Info card
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Use firstDate and lastDate to restrict the selectable date range. Dates outside the range will be disabled.',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Range selector
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select Date Range',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    ..._RangeOption.values.map((option) {
                      final isSelected = _selectedRange == option;
                      return ListTile(
                        leading: Icon(
                          isSelected
                              ? Icons.radio_button_checked
                              : Icons.radio_button_unchecked,
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : null,
                        ),
                        title: Text(option.label),
                        subtitle: Text(option.description),
                        selected: isSelected,
                        onTap: () {
                          setState(() {
                            _selectedRange = option;
                            _selectedDate = null;
                          });
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Current range display
            Card(
              child: ListTile(
                leading: const Icon(Icons.date_range),
                title: const Text('Active Range'),
                subtitle: Text(
                  '${_formatDate(_selectedRange.firstDate)} - ${_formatDate(_selectedRange.lastDate)}',
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Open picker button
            FilledButton.icon(
              onPressed: _showDatePicker,
              icon: const Icon(Icons.calendar_month),
              label: const Text('Select Date'),
            ),
            const SizedBox(height: 16),

            if (_selectedDate != null)
              Card(
                color: Theme.of(context).colorScheme.secondaryContainer,
                child: ListTile(
                  leading: Icon(
                    Icons.check_circle,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  title: const Text('Selected Date'),
                  subtitle: Text(_formatDate(_selectedDate!)),
                ),
              ),
            const SizedBox(height: 24),

            // Code example
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Code Example',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const SelectableText(
                        '''final date = await CustomDatePickerDialog.show(
  context: context,
  initialDate: DateTime.now(),
  firstDate: DateTime.now(), // Min date
  lastDate: DateTime.now().add(
    Duration(days: 30),
  ), // Max date
);''',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showDatePicker() async {
    final now = DateTime.now();
    final initial = _selectedDate ?? now;

    // Ensure initial date is within range
    DateTime adjustedInitial = initial;
    if (initial.isBefore(_selectedRange.firstDate)) {
      adjustedInitial = _selectedRange.firstDate;
    } else if (initial.isAfter(_selectedRange.lastDate)) {
      adjustedInitial = _selectedRange.lastDate;
    }

    final date = await CustomDatePickerDialog.show(
      context: context,
      initialDate: adjustedInitial,
      firstDate: _selectedRange.firstDate,
      lastDate: _selectedRange.lastDate,
    );

    if (date != null) {
      setState(() {
        _selectedDate = date;
      });
    }
  }

  String _formatDate(DateTime date) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
                    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}

enum _RangeOption {
  nextWeek('Next 7 Days', 'Today through next week'),
  nextMonth('Next 30 Days', 'Today through next month'),
  pastMonth('Past 30 Days', 'Last month through today'),
  thisYear('This Year', 'January 1 through December 31'),
  adult('18+ Years Ago', 'For age verification (18+)');

  final String label;
  final String description;

  const _RangeOption(this.label, this.description);

  DateTime get firstDate {
    final now = DateTime.now();
    switch (this) {
      case _RangeOption.nextWeek:
      case _RangeOption.nextMonth:
        return DateTime(now.year, now.month, now.day);
      case _RangeOption.pastMonth:
        return now.subtract(const Duration(days: 30));
      case _RangeOption.thisYear:
        return DateTime(now.year, 1, 1);
      case _RangeOption.adult:
        return DateTime(1900);
    }
  }

  DateTime get lastDate {
    final now = DateTime.now();
    switch (this) {
      case _RangeOption.nextWeek:
        return now.add(const Duration(days: 7));
      case _RangeOption.nextMonth:
        return now.add(const Duration(days: 30));
      case _RangeOption.pastMonth:
        return DateTime(now.year, now.month, now.day);
      case _RangeOption.thisYear:
        return DateTime(now.year, 12, 31);
      case _RangeOption.adult:
        return DateTime(now.year - 18, now.month, now.day);
    }
  }
}
